/* 大肥鱼 · 通用保存补丁 v1
 * 提供 window.__DFY_SAVE__(url, mime, filename, opt)：经本地代理取回文件 → 原生 saveFile 按真实类型落盘。
 * 解决：downloadVideo 会强行追加 .mp4（音乐变成 xxx.mp3.mp4）。
 * 同时提供 window.__DFY_SAVE_IMAGES__(urls, title)：图文作品一键保存全部图片。
 * 加载顺序：需在 music.js 之前。
 */
(function () {
  'use strict';
  if (window.__DFY_SAVE__) return;

  function nv() {
    try {
      var n = window.__NATIVE__;
      if (n && typeof n.enabled === 'function' && n.enabled()) return n;
    } catch (e) {}
    return null;
  }
  function safeHost(u) {
    var m = /^https?:\/\/([^\/:?#]+)/i.exec(u);
    if (!m) return false;
    var h = m[1].toLowerCase();
    if (h === 'localhost' || /^127\./.test(h) || /^10\./.test(h) || /^192\.168\./.test(h) ||
        /^169\.254\./.test(h) || /^172\.(1[6-9]|2\d|3[01])\./.test(h) || h === '0.0.0.0' || h === '[::1]') return false;
    return true;
  }
  function proxy(u) {
    var n = nv();
    if (n && typeof n.proxyPort === 'function') {
      return 'http://127.0.0.1:' + n.proxyPort() + '/proxy?u=' + encodeURIComponent(u) + (typeof n.proxyToken === 'function' ? '&t=' + n.proxyToken() : '');
    }
    return u;
  }
  function toB64(blob) {
    return new Promise(function (ok, no) {
      var r = new FileReader();
      r.onload = function () { ok(String(r.result || '').replace(/^data:[^,]*,/, '')); };
      r.onerror = function () { no(new Error('读取文件失败')); };
      r.readAsDataURL(blob);
    });
  }

  /* 返回 Promise<true>；失败 reject。opt: {timeout, minSize} */
  window.__DFY_SAVE__ = function (url, mime, filename, opt) {
    opt = opt || {};
    var n = nv();
    if (!n || typeof n.saveFile !== 'function') return Promise.reject(new Error('NO_NATIVE'));
    if (!safeHost(url)) return Promise.reject(new Error('不允许的下载地址'));
    var ctl = window.AbortController ? new AbortController() : null;
    var timer = ctl ? setTimeout(function () { ctl.abort(); }, opt.timeout || 120000) : 0;
    var o = { cache: 'no-store', credentials: 'omit' };
    if (ctl) o.signal = ctl.signal;
    return fetch(proxy(url), o).then(function (r) {
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.blob();
    }).then(function (b) {
      clearTimeout(timer);
      if (b.size < (opt.minSize || 1024)) throw new Error('下载内容异常（文件过小）');
      var ct = (b.type || '').toLowerCase();
      if (ct.indexOf('text/') === 0 || ct.indexOf('json') !== -1) throw new Error('下载内容异常（不是媒体文件）');
      return toB64(b);
    }).then(function (b64) {
      if (n.saveFile(b64, mime, filename) !== true) throw new Error('原生保存失败');
      if (!opt.noHist && window.__DFY_HIST__) window.__DFY_HIST__.add({ kind: 'save', url: url, mime: mime, name: filename });
      return true;
    }).catch(function (e) {
      clearTimeout(timer);
      throw (e && e.name === 'AbortError') ? new Error('下载超时') : e;
    });
  };

  /* 保存文本文件（歌词等）：window.__DFY_SAVE_TEXT__(text, mime, filename) → Promise */
  window.__DFY_SAVE_TEXT__ = function (text, mime, filename) {
    var n = nv();
    if (!n || typeof n.saveFile !== 'function') return Promise.reject(new Error('NO_NATIVE'));
    return toB64(new Blob([text], { type: mime + ';charset=utf-8' })).then(function (b64) {
      if (n.saveFile(b64, mime, filename) !== true) throw new Error('原生保存失败');
      return true;
    });
  };

  function toast(msg) {
    var d = document.getElementById('dfy-save-toast');
    if (!d) {
      d = document.createElement('div');
      d.id = 'dfy-save-toast';
      d.style.cssText = 'position:fixed;left:50%;bottom:96px;transform:translateX(-50%);background:rgba(0,0,0,.84);' +
        'color:#fff;font-size:13px;line-height:1.5;padding:9px 14px;border-radius:10px;z-index:2147483647;' +
        'max-width:80vw;word-break:break-word;text-align:center';
      document.body.appendChild(d);
    }
    d.textContent = msg;
    d.style.display = 'block';
    clearTimeout(d._t);
    d._t = setTimeout(function () { d.style.display = 'none'; }, 2800);
  }

  window.__DFY_SAVE_IMAGES__ = function (urls, title, noHist) {
    var base = String(title || '图文').replace(/[\\\/:*?"<>|\r\n]/g, '_').slice(0, 40) || '图文';
    var ok = 0, fail = 0, i = 0;
    function next() {
      if (i >= urls.length) {
        if (!noHist && ok && window.__DFY_HIST__) window.__DFY_HIST__.add({ kind: 'images', urls: urls, name: base, count: ok });
        toast('图片保存完成：成功 ' + ok + ' 张' + (fail ? '，失败 ' + fail + ' 张' : '') + '（Download/）');
        return;
      }
      var idx = i++;
      toast('保存图片 ' + (idx + 1) + '/' + urls.length + '…');
      window.__DFY_SAVE__(urls[idx], 'image/jpeg', base + '-' + (idx + 1) + '.jpg', { minSize: 512, timeout: 60000, noHist: true })
        .then(function () { ok++; }, function () { fail++; })
        .then(next);
    }
    if (!nv()) { toast('请在 App 内保存图片'); return; }
    next();
  };

  /* 清晰度选择底部弹层：list=[{label,url}]，选中后回调 cb(item) */
  window.__DFY_PICK_QUALITY__ = function (list, cb) {
    var old = document.getElementById('dfy-pick-mask');
    if (old) old.remove();
    var m = document.createElement('div');
    m.id = 'dfy-pick-mask';
    m.style.cssText = 'position:fixed;inset:0;z-index:2147483000;background:rgba(17,24,39,.45);display:flex;align-items:flex-end;justify-content:center;font:15px/1.5 -apple-system,"PingFang SC",sans-serif';
    var box = document.createElement('div');
    box.style.cssText = 'width:100%;max-width:560px;max-height:70vh;overflow-y:auto;background:#fff;border-radius:18px 18px 0 0;padding:14px 16px 18px;color:#111827';
    var h = document.createElement('div');
    h.textContent = '选择清晰度';
    h.style.cssText = 'font-weight:600;font-size:16px;margin-bottom:8px';
    box.appendChild(h);
    function btn(text, fn, sub) {
      var b = document.createElement('button');
      b.type = 'button'; b.textContent = text;
      b.style.cssText = 'display:block;width:100%;height:44px;margin:6px 0;border:1px solid #dbe2ef;border-radius:10px;background:' +
        (sub ? '#fff;color:#6b7280' : '#fff;color:#4d6bfe') + ';font-size:15px';
      b.addEventListener('click', fn); box.appendChild(b);
    }
    list.forEach(function (q) {
      btn(q.label, function () { m.remove(); cb(q); });
    });
    btn('取消', function () { m.remove(); }, true);
    m.appendChild(box);
    m.addEventListener('click', function (e) { if (e.target === m) m.remove(); });
    document.body.appendChild(m);
  };

  /* 推特文字帖渲染为高清卡片 PNG 并保存到相册 */
  window.__DFY_TWEET_CARD__ = function (m) {
    toast('正在生成推特卡片图片…');
    var W = 1080, PAD = 56, CARD_PAD = 52;
    var CW = W - PAD * 2, TW = CW - CARD_PAD * 2;
    var fontBody = '400 36px -apple-system,"PingFang SC","Noto Sans CJK SC",sans-serif';
    var fontName = '600 34px -apple-system,"PingFang SC","Noto Sans CJK SC",sans-serif';
    var fontSub = '400 26px -apple-system,"PingFang SC","Noto Sans CJK SC",sans-serif';

    var tmp = document.createElement('canvas').getContext('2d');
    tmp.font = fontBody;
    var lines = [];
    String(m.desc || m.title || '').split(/\r?\n/).forEach(function (para) {
      if (!para) { lines.push(''); return; }
      var cur = '';
      for (var i = 0; i < para.length; i++) {
        var ch = para[i];
        if (tmp.measureText(cur + ch).width > TW && cur) {
          lines.push(cur); cur = ch;
        } else {
          cur += ch;
        }
      }
      if (cur) lines.push(cur);
    });
    if (!lines.length) lines = ['(无正文)'];

    var lineH = 54;
    var headerH = 96;
    var textH = lines.length * lineH;
    var metaH = 72;
    var cardH = CARD_PAD + headerH + 28 + textH + 36 + metaH + CARD_PAD;
    var H = cardH + PAD * 2;

    var loadAvatar = function () {
      if (!m.avatar || !/^https?:\/\//i.test(m.avatar)) return Promise.resolve(null);
      return fetch(proxy(m.avatar), { cache: 'no-store' }).then(function (r) {
        if (!r.ok) return null;
        return r.blob();
      }).then(function (b) {
        if (!b) return null;
        return new Promise(function (ok) {
          var u = URL.createObjectURL(b), img = new Image();
          img.onload = function () { URL.revokeObjectURL(u); ok(img); };
          img.onerror = function () { URL.revokeObjectURL(u); ok(null); };
          img.src = u;
        });
      }).catch(function () { return null; });
    };

    loadAvatar().then(function (avImg) {
      var cv = document.createElement('canvas');
      cv.width = W; cv.height = H;
      var c = cv.getContext('2d');

      // Outer subtle background
      c.fillStyle = '#f3f4f6';
      c.fillRect(0, 0, W, H);

      // Rounded white card
      var x = PAD, y = PAD, r = 32;
      c.save();
      c.shadowColor = 'rgba(0,0,0,0.08)';
      c.shadowBlur = 28;
      c.shadowOffsetY = 8;
      c.fillStyle = '#ffffff';
      c.beginPath();
      c.moveTo(x + r, y);
      c.arcTo(x + CW, y, x + CW, y + cardH, r);
      c.arcTo(x + CW, y + cardH, x, y + cardH, r);
      c.arcTo(x, y + cardH, x, y, r);
      c.arcTo(x, y, x + CW, y, r);
      c.closePath();
      c.fill();
      c.restore();

      var cx = x + CARD_PAD, cy = y + CARD_PAD;
      // Avatar circle
      var avSize = 84;
      c.save();
      c.beginPath();
      c.arc(cx + avSize / 2, cy + avSize / 2, avSize / 2, 0, Math.PI * 2);
      c.closePath();
      c.clip();
      if (avImg) {
        c.drawImage(avImg, cx, cy, avSize, avSize);
      } else {
        c.fillStyle = '#1d9bf0';
        c.fillRect(cx, cy, avSize, avSize);
        c.fillStyle = '#ffffff';
        c.font = '600 38px sans-serif';
        c.textAlign = 'center';
        c.textBaseline = 'middle';
        c.fillText(String(m.author || 'X').slice(0, 1).toUpperCase(), cx + avSize / 2, cy + avSize / 2 + 2);
      }
      c.restore();

      // Author name & @handle
      c.textAlign = 'left';
      c.textBaseline = 'alphabetic';
      c.fillStyle = '#0f1419';
      c.font = fontName;
      c.fillText(String(m.author || 'Twitter'), cx + avSize + 22, cy + 38);
      c.fillStyle = '#536471';
      c.font = fontSub;
      c.fillText('@' + String(m.handle || 'x'), cx + avSize + 22, cy + 74);

      // X mark on top-right
      c.fillStyle = '#0f1419';
      c.font = '700 40px sans-serif';
      c.textAlign = 'right';
      c.fillText('𝕏', x + CW - CARD_PAD, cy + 48);

      // Tweet body
      c.textAlign = 'left';
      c.fillStyle = '#0f1419';
      c.font = fontBody;
      var ty = cy + headerH + 28 + 36;
      for (var i = 0; i < lines.length; i++) {
        c.fillText(lines[i], cx, ty + i * lineH);
      }

      // Divider & meta
      var my = cy + headerH + 28 + textH + 20;
      c.strokeStyle = '#eff3f4';
      c.lineWidth = 2;
      c.beginPath(); c.moveTo(cx, my); c.lineTo(x + CW - CARD_PAD, my); c.stroke();

      c.fillStyle = '#536471';
      c.font = fontSub;
      var metaParts = [];
      if (m.createdAt) {
        try {
          var dt = new Date(m.createdAt);
          if (!isNaN(dt.getTime())) metaParts.push(dt.toLocaleString('zh-CN'));
        } catch (e) {}
      }
      if (m.replies) metaParts.push('回复 ' + m.replies);
      if (m.retweets) metaParts.push('转推 ' + m.retweets);
      if (m.likes) metaParts.push('喜欢 ' + m.likes);
      c.fillText(metaParts.join('  ·  ') || 'X / Twitter', cx, my + 48);

      var b64 = cv.toDataURL('image/png').replace(/^data:[^,]*,/, '');
      var fname = (String(m.author || '推特') + '-' + String(m.awemeId || Date.now())).replace(/[\\/:*?"<>|\r\n]/g, '_').slice(0, 55) + '.png';
      var n = nv();
      if (n && typeof n.saveImage === 'function' && n.saveImage(b64, 'image/png', fname) === true) {
        toast('已保存推特卡片图到相册：' + fname);
      } else if (n && typeof n.saveFile === 'function' && n.saveFile(b64, 'image/png', fname) === true) {
        toast('已保存到 Download/：' + fname);
      } else {
        var a = document.createElement('a');
        a.href = 'data:image/png;base64,' + b64;
        a.download = fname;
        document.body.appendChild(a); a.click(); a.remove();
        toast('已导出推特卡片图');
      }
    });
  };
})();
