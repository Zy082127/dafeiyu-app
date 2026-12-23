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
      return 'http://127.0.0.1:' + n.proxyPort() + '/proxy?u=' + encodeURIComponent(u);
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
      return true;
    }).catch(function (e) {
      clearTimeout(timer);
      throw (e && e.name === 'AbortError') ? new Error('下载超时') : e;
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

  window.__DFY_SAVE_IMAGES__ = function (urls, title) {
    var base = String(title || '图文').replace(/[\\\/:*?"<>|\r\n]/g, '_').slice(0, 40) || '图文';
    var ok = 0, fail = 0, i = 0;
    function next() {
      if (i >= urls.length) {
        toast('图片保存完成：成功 ' + ok + ' 张' + (fail ? '，失败 ' + fail + ' 张' : '') + '（Download/）');
        return;
      }
      var idx = i++;
      toast('保存图片 ' + (idx + 1) + '/' + urls.length + '…');
      window.__DFY_SAVE__(urls[idx], 'image/jpeg', base + '-' + (idx + 1) + '.jpg', { minSize: 512, timeout: 60000 })
        .then(function () { ok++; }, function () { fail++; })
        .then(next);
    }
    if (!nv()) { toast('请在 App 内保存图片'); return; }
    next();
  };
})();
