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
})();
