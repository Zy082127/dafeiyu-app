/* 大肥鱼 · B站扫码登录补丁 v1
 * 提供 window.__DFY_BILI_LOGIN__(onSuccess)：
 * 1) 调用 B 站官方 Web 扫码接口生成登录链接，并在本地 <canvas> 离线绘制二维码（不经过第三方二维码服务）
 * 2) 轮询扫码状态，确认登录后自动提取 SESSDATA，写入 localStorage('bili_sessdata')
 *    → 由 vault.js 透明加密存入 Android Keystore，LocalProxy 请求 api.bilibili.com 时自动附带 Cookie
 * 3) 同时支持「保存二维码图片」（方便单手机在 B 站相册扫码）、「手动填入 SESSDATA」、「退出登录」
 */
(function () {
  'use strict';
  if (window.__DFY_BILI_LOGIN__) return;

  var LS_SESS = 'bili_sessdata';

  function nv() {
    try {
      var n = window.__NATIVE__;
      if (n && typeof n.enabled === 'function' && n.enabled()) return n;
    } catch (e) {}
    return null;
  }

  function proxy(u) {
    var n = nv();
    if (n && typeof n.proxyPort === 'function') {
      return 'http://127.0.0.1:' + n.proxyPort() + '/proxy?u=' + encodeURIComponent(u) +
        (typeof n.proxyToken === 'function' ? '&t=' + n.proxyToken() : '');
    }
    return u;
  }

  function jget(u) {
    var ctl = window.AbortController ? new AbortController() : null;
    var timer = ctl ? setTimeout(function () { ctl.abort(); }, 12000) : 0;
    return fetch(proxy(u), ctl ? { signal: ctl.signal, cache: 'no-store' } : { cache: 'no-store' })
      .then(function (r) {
        clearTimeout(timer);
        if (!r.ok) throw new Error('HTTP ' + r.status);
        return r.json();
      }, function (e) {
        clearTimeout(timer);
        throw (e && e.name === 'AbortError') ? new Error('请求超时') : e;
      });
  }

  /* ================= 轻量离线 QR 编码器（Byte 模式，ECC-L，支持 Version 1-10，最多 271 字节） ================= */
  var QR = (function () {
    var EXP = new Uint8Array(512), LOG = new Uint8Array(256);
    for (var i = 0, x = 1; i < 255; i++) {
      EXP[i] = x; EXP[i + 255] = x; LOG[x] = i;
      x <<= 1; if (x & 256) x ^= 0x11d;
    }
    function gfMul(a, b) { return (a && b) ? EXP[LOG[a] + LOG[b]] : 0; }
    function rsPoly(ecLen) {
      var p = [1];
      for (var i = 0; i < ecLen; i++) {
        var np = new Array(p.length + 1).fill(0);
        for (var j = 0; j < p.length; j++) {
          np[j] ^= p[j];
          np[j + 1] ^= gfMul(p[j], EXP[i]);
        }
        p = np;
      }
      return p;
    }
    function rsEncode(data, ecLen) {
      var gen = rsPoly(ecLen), res = new Uint8Array(ecLen);
      for (var i = 0; i < data.length; i++) {
        var factor = data[i] ^ res[0];
        for (var j = 0; j < ecLen - 1; j++) res[j] = res[j + 1] ^ gfMul(gen[j + 1], factor);
        res[ecLen - 1] = gfMul(gen[ecLen], factor);
      }
      return res;
    }
    // [version, totalDataCodewords, ecPerBlock, blocksG1, dataG1, blocksG2, dataG2, alignPos]
    var VERS = [
      [1, 19, 7, 1, 19, 0, 0, []],
      [2, 34, 10, 1, 34, 0, 0, [6, 18]],
      [3, 55, 15, 1, 55, 0, 0, [6, 22]],
      [4, 80, 20, 1, 80, 0, 0, [6, 26]],
      [5, 108, 26, 1, 108, 0, 0, [6, 30]],
      [6, 136, 18, 2, 68, 0, 0, [6, 34]],
      [7, 156, 20, 2, 78, 0, 0, [6, 22, 38]],
      [8, 194, 24, 2, 97, 0, 0, [6, 24, 42]],
      [9, 232, 30, 2, 116, 0, 0, [6, 26, 46]],
      [10, 274, 18, 2, 68, 2, 69, [6, 28, 50]]
    ];
    // Version info bits for v7..10
    var VINFO = { 7: 0x07c94, 8: 0x085bc, 9: 0x09a99, 10: 0x0a4d3 };

    function encode(text) {
      var bytes = new TextEncoder().encode(text);
      var spec = null;
      for (var i = 0; i < VERS.length; i++) {
        var hdr = VERS[i][0] <= 9 ? 2 : 3;
        if (bytes.length + hdr <= VERS[i][1]) { spec = VERS[i]; break; }
      }
      if (!spec) throw new Error('QR 内容过长');
      var ver = spec[0], totalData = spec[1], ecLen = spec[2];
      var b1 = spec[3], d1 = spec[4], b2 = spec[5], d2 = spec[6], aligns = spec[7];

      var bits = [];
      function push(val, len) { for (var k = len - 1; k >= 0; k--) bits.push((val >> k) & 1); }
      push(4, 4); // Byte mode
      push(bytes.length, ver <= 9 ? 8 : 16);
      for (var bi = 0; bi < bytes.length; bi++) push(bytes[bi], 8);
      for (var ti = 0; ti < 4 && bits.length < totalData * 8; ti++) bits.push(0);
      while (bits.length % 8) bits.push(0);
      var cw = [];
      for (var ci = 0; ci < bits.length; ci += 8) {
        var v = 0; for (var k = 0; k < 8; k++) v = (v << 1) | bits[ci + k];
        cw.push(v);
      }
      for (var pad = 0; cw.length < totalData; pad++) cw.push(pad & 1 ? 0x11 : 0xec);

      var blocks = [], ecs = [], off = 0;
      for (var g = 0; g < b1; g++) { var sl = cw.slice(off, off + d1); blocks.push(sl); ecs.push(rsEncode(sl, ecLen)); off += d1; }
      for (var g2 = 0; g2 < b2; g2++) { var sl2 = cw.slice(off, off + d2); blocks.push(sl2); ecs.push(rsEncode(sl2, ecLen)); off += d2; }

      var stream = [], maxD = Math.max(d1, d2);
      for (var di = 0; di < maxD; di++) for (var bl = 0; bl < blocks.length; bl++) if (di < blocks[bl].length) stream.push(blocks[bl][di]);
      for (var ei = 0; ei < ecLen; ei++) for (var bl2 = 0; bl2 < ecs.length; bl2++) stream.push(ecs[bl2][ei]);

      var sz = ver * 4 + 17;
      var mod = new Uint8Array(sz * sz), res = new Uint8Array(sz * sz);
      function set(r, c, v, isRes) {
        if (r < 0 || c < 0 || r >= sz || c >= sz) return;
        mod[r * sz + c] = v ? 1 : 0;
        if (isRes) res[r * sz + c] = 1;
      }
      function finder(r0, c0) {
        for (var dr = -1; dr <= 7; dr++) for (var dc = -1; dc <= 7; dc++) {
          var v = (dr >= 0 && dr <= 6 && dc >= 0 && dc <= 6) &&
            (dr === 0 || dr === 6 || dc === 0 || dc === 6 || (dr >= 2 && dr <= 4 && dc >= 2 && dc <= 4));
          set(r0 + dr, c0 + dc, v, true);
        }
      }
      finder(0, 0); finder(0, sz - 7); finder(sz - 7, 0);
      for (var t = 8; t < sz - 8; t++) { set(6, t, t % 2 === 0, true); set(t, 6, t % 2 === 0, true); }
      set(sz - 8, 8, 1, true);
      for (var ai = 0; ai < aligns.length; ai++) for (var aj = 0; aj < aligns.length; aj++) {
        var ar = aligns[ai], ac = aligns[aj];
        if (res[ar * sz + ac]) continue;
        for (var dr2 = -2; dr2 <= 2; dr2++) for (var dc2 = -2; dc2 <= 2; dc2++) {
          set(ar + dr2, ac + dc2, Math.max(Math.abs(dr2), Math.abs(dc2)) !== 1, true);
        }
      }
      // Reserve format info
      for (var fi = 0; fi < 9; fi++) { res[8 * sz + fi] = 1; res[fi * sz + 8] = 1; }
      for (var fi2 = 0; fi2 < 8; fi2++) { res[8 * sz + (sz - 1 - fi2)] = 1; res[(sz - 1 - fi2) * sz + 8] = 1; }
      if (VINFO[ver]) {
        var vi = VINFO[ver];
        for (var k = 0; k < 18; k++) {
          var bit = (vi >> k) & 1, r = (k / 3) | 0, c = sz - 11 + (k % 3);
          set(r, c, bit, true); set(c, r, bit, true);
        }
      }

      // Place data bits (using mask 0: (r + c) % 2 === 0; ECC-L + mask 0 format = 0x77c4)
      var bitIdx = 0, totalBits = stream.length * 8, up = true;
      for (var col = sz - 1; col > 0; col -= 2) {
        if (col === 6) col--;
        for (var step = 0; step < sz; step++) {
          var row = up ? (sz - 1 - step) : step;
          for (var dx = 0; dx < 2; dx++) {
            var cc = col - dx;
            if (res[row * sz + cc]) continue;
            var b = bitIdx < totalBits ? ((stream[bitIdx >> 3] >> (7 - (bitIdx & 7))) & 1) : 0;
            bitIdx++;
            if (((row + cc) & 1) === 0) b ^= 1;
            mod[row * sz + cc] = b;
          }
        }
        up = !up;
      }

      // Write format info for ECC-L (01) + Mask 0 (000) -> 0x77c4 (MSB first: bit 14..0)
      var fmt = 0x77c4;
      var c1 = [[8,0],[8,1],[8,2],[8,3],[8,4],[8,5],[8,7],[8,8],[7,8],[5,8],[4,8],[3,8],[2,8],[1,8],[0,8]];
      var c2 = [[sz-1,8],[sz-2,8],[sz-3,8],[sz-4,8],[sz-5,8],[sz-6,8],[sz-7,8],[8,sz-8],[8,sz-7],[8,sz-6],[8,sz-5],[8,sz-4],[8,sz-3],[8,sz-2],[8,sz-1]];
      for (var fk = 0; fk < 15; fk++) {
        var fb = (fmt >> (14 - fk)) & 1;
        mod[c1[fk][0] * sz + c1[fk][1]] = fb;
        mod[c2[fk][0] * sz + c2[fk][1]] = fb;
      }
      return { size: sz, data: mod };
    }

    function draw(canvas, text) {
      var qr = encode(text), sz = qr.size, quiet = 4, scale = Math.max(4, Math.floor(220 / (sz + quiet * 2)));
      var dim = (sz + quiet * 2) * scale;
      canvas.width = dim; canvas.height = dim;
      var ctx = canvas.getContext('2d');
      ctx.fillStyle = '#ffffff'; ctx.fillRect(0, 0, dim, dim);
      ctx.fillStyle = '#000000';
      for (var r = 0; r < sz; r++) {
        for (var c = 0; c < sz; c++) {
          if (qr.data[r * sz + c]) ctx.fillRect((c + quiet) * scale, (r + quiet) * scale, scale, scale);
        }
      }
    }
    return { encode: encode, draw: draw };
  })();

  /* ================= 扫码登录弹窗 ================= */
  var mask = null, pollTimer = 0;

  function closeModal() {
    clearTimeout(pollTimer); pollTimer = 0;
    if (mask && mask.parentNode) mask.parentNode.removeChild(mask);
    mask = null;
  }

  function extractSess(url) {
    try {
      var m = /[?&]SESSDATA=([^&]+)/i.exec(url || '');
      return m ? decodeURIComponent(m[1]) : '';
    } catch (e) { return ''; }
  }

  window.__DFY_BILI_LOGIN__ = function (onSuccess) {
    closeModal();
    mask = document.createElement('div');
    mask.id = 'dfy-bili-login-mask';
    mask.style.cssText = 'position:fixed;inset:0;z-index:2147483001;background:rgba(17,24,39,.5);display:flex;align-items:flex-end;justify-content:center;font:14px/1.5 -apple-system,"PingFang SC",sans-serif';
    var logged = !!localStorage.getItem(LS_SESS);
    mask.innerHTML = [
      '<div style="width:100%;max-width:480px;background:#fff;border-radius:18px 18px 0 0;padding:16px 18px 22px;color:#111827;text-align:center">',
      '<div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:10px"><b style="font-size:16px">登录 B 站解锁 1080P</b><button type="button" class="x" style="border:0;background:transparent;font-size:22px;color:#9ca3af;padding:0 6px">×</button></div>',
      '<div class="st" style="font-size:13px;color:#4b5563;margin-bottom:10px">' + (logged ? '当前已登录 B 站（SESSDATA 已加密存放），重新扫码可覆盖' : '正在生成登录二维码…') + '</div>',
      '<canvas class="qr" style="width:210px;height:210px;border:1px solid #eef0f3;border-radius:10px;background:#fff;display:inline-block"></canvas>',
      '<div style="display:flex;gap:8px;justify-content:center;margin-top:12px;flex-wrap:wrap">',
      '<button type="button" class="b-save" style="height:36px;padding:0 12px;border:1px solid #dbe2ef;background:#fff;border-radius:9px;color:#4d6bfe;font-size:13px">保存二维码</button>',
      '<button type="button" class="b-ref" style="height:36px;padding:0 12px;border:1px solid #dbe2ef;background:#fff;border-radius:9px;color:#4d6bfe;font-size:13px">刷新二维码</button>',
      '<button type="button" class="b-man" style="height:36px;padding:0 12px;border:1px solid #dbe2ef;background:#fff;border-radius:9px;color:#374151;font-size:13px">手动填 Cookie</button>',
      (logged ? '<button type="button" class="b-out" style="height:36px;padding:0 12px;border:1px solid #fecaca;background:#fff;border-radius:9px;color:#ef4444;font-size:13px">退出登录</button>' : ''),
      '</div>',
      '<div style="font-size:12px;color:#9ca3af;margin-top:10px">用另一台手机 B 站扫码，或点「保存二维码」后在 B 站「扫一扫 → 相册」扫码。SESSDATA 仅存于本机系统 Keystore。</div>',
      '</div>'
    ].join('');
    document.body.appendChild(mask);

    var stEl = mask.querySelector('.st'), cv = mask.querySelector('.qr');
    mask.querySelector('.x').addEventListener('click', closeModal);
    mask.addEventListener('click', function (e) { if (e.target === mask) closeModal(); });

    function setStatus(msg, color) {
      if (!stEl) return;
      stEl.textContent = msg;
      stEl.style.color = color || '#4b5563';
    }

    function startQR() {
      clearTimeout(pollTimer);
      setStatus('正在生成登录二维码…');
      jget('https://passport.bilibili.com/x/passport-login/web/qrcode/generate').then(function (j) {
        if (!mask) return;
        if (!j || j.code !== 0 || !j.data || !j.data.url || !j.data.qrcode_key) {
          throw new Error((j && j.message) || '生成二维码失败');
        }
        QR.draw(cv, j.data.url);
        setStatus('请使用哔哩哔哩 App 扫码登录');
        var qkey = j.data.qrcode_key;
        function poll() {
          if (!mask) return;
          jget('https://passport.bilibili.com/x/passport-login/web/qrcode/poll?qrcode_key=' + encodeURIComponent(qkey))
            .then(function (r) {
              if (!mask) return;
              var d = (r && r.data) || {};
              if (d.code === 0) {
                var finishOk = function () {
                  setStatus('登录成功！已加密保存 SESSDATA，1080P 已解锁', '#10b981');
                  setTimeout(function () {
                    closeModal();
                    if (typeof onSuccess === 'function') onSuccess();
                  }, 900);
                };
                var sess = extractSess(d.url);
                if (sess) {
                  localStorage.setItem(LS_SESS, sess);
                  finishOk();
                  return;
                }
                /* LocalProxy 已在原生层自动捕获 passport.bilibili.com 响应头 Set-Cookie 中的 SESSDATA */
                if (localStorage.getItem(LS_SESS)) {
                  finishOk();
                  return;
                }
                if (d.url && /^https?:\/\//i.test(d.url)) {
                  setStatus('登录成功，正在同步登录态…', '#4d6bfe');
                  fetch(proxy(d.url), { cache: 'no-store' }).then(function () {
                    if (localStorage.getItem(LS_SESS)) finishOk();
                    else setStatus('登录成功但未提取到 SESSDATA，请手动填写', '#ef4444');
                  }, function () {
                    setStatus('登录成功但未提取到 SESSDATA，请手动填写', '#ef4444');
                  });
                  return;
                }
                setStatus('登录成功但未提取到 SESSDATA，请手动填写', '#ef4444');
                return;
              }
              if (d.code === 86090) {
                setStatus('已扫码，请在 B 站 App 上点击「确认登录」…', '#4d6bfe');
              } else if (d.code === 86038) {
                setStatus('二维码已过期，请点「刷新二维码」', '#ef4444');
                return;
              }
              pollTimer = setTimeout(poll, 2500);
            }).catch(function () {
              if (mask) pollTimer = setTimeout(poll, 3500);
            });
        }
        pollTimer = setTimeout(poll, 2500);
      }).catch(function (e) {
        if (mask) setStatus('生成二维码失败：' + (e && e.message || e), '#ef4444');
      });
    }

    mask.querySelector('.b-ref').addEventListener('click', startQR);
    mask.querySelector('.b-save').addEventListener('click', function () {
      try {
        var b64 = cv.toDataURL('image/png').replace(/^data:[^,]*,/, '');
        var n = nv();
        if (n && typeof n.saveImage === 'function' && n.saveImage(b64, 'image/png', 'bili-login-qr.png') === true) {
          setStatus('二维码已保存到相册，请打开 B 站「扫一扫 → 相册」', '#10b981');
        } else if (n && typeof n.saveFile === 'function' && n.saveFile(b64, 'image/png', 'bili-login-qr.png') === true) {
          setStatus('二维码已保存到 Download/bili-login-qr.png', '#10b981');
        } else {
          setStatus('保存失败，请直接截屏后用 B 站扫一扫', '#ef4444');
        }
      } catch (e) {
        setStatus('保存失败，请直接截屏后用 B 站扫一扫', '#ef4444');
      }
    });
    mask.querySelector('.b-man').addEventListener('click', function () {
      var cur = localStorage.getItem(LS_SESS) || '';
      var v = window.prompt('粘贴 B 站 SESSDATA（可直接粘贴整段 Cookie，会自动提取 SESSDATA；留空清除）', cur);
      if (v === null) return;
      v = v.trim();
      var m = /SESSDATA=([^;\s]+)/i.exec(v);
      if (m) v = m[1];
      if (v) {
        localStorage.setItem(LS_SESS, v);
        setStatus('已加密保存 SESSDATA，1080P 已解锁', '#10b981');
        setTimeout(function () { closeModal(); if (typeof onSuccess === 'function') onSuccess(); }, 700);
      } else {
        localStorage.removeItem(LS_SESS);
        setStatus('已清除 B 站登录状态');
      }
    });
    var bOut = mask.querySelector('.b-out');
    if (bOut) {
      bOut.addEventListener('click', function () {
        localStorage.removeItem(LS_SESS);
        setStatus('已退出 B 站登录');
        setTimeout(function () { closeModal(); if (typeof onSuccess === 'function') onSuccess(); }, 600);
      });
    }

    startQR();
  };
})();
