/* 大肥鱼 · 工具箱补丁 v1：下载记录 + 数据备份/恢复
 * 入口：「添加文件」菜单里的「记录与备份」
 * 备份范围：localStorage 全部 + IndexedDB 全部库（附件等 Blob 以 base64 内嵌）
 * 注意：备份文件含 API 密钥 / Cookie 明文，请妥善保管。
 */
(function () {
  'use strict';
  if (window.__DFY_TOOLS__) return;
  window.__DFY_TOOLS__ = 1;

  var MARK = 'data-dfy-tools';
  var LS_HIST = 'dfy_history';
  var MAX_HIST = 50;
  var VERSION = '1.2';                 /* 与 APK versionName 保持一致 */
  var REPO = 'Zy082127/dafeiyu-app';
  var LS_PROMPTS = 'dfy_prompts';
  var LS_UPD = 'dfy_upd_check';

  function nv() {
    try {
      var n = window.__NATIVE__;
      if (n && typeof n.enabled === 'function' && n.enabled()) return n;
    } catch (e) {}
    return null;
  }
  function toast(msg) {
    var d = document.getElementById('dfy-tools-toast');
    if (!d) {
      d = document.createElement('div');
      d.id = 'dfy-tools-toast';
      d.style.cssText = 'position:fixed;left:50%;bottom:96px;transform:translateX(-50%);background:rgba(0,0,0,.84);' +
        'color:#fff;font-size:13px;line-height:1.5;padding:9px 14px;border-radius:10px;z-index:2147483647;' +
        'max-width:80vw;word-break:break-word;text-align:center';
      document.body.appendChild(d);
    }
    d.textContent = msg; d.style.display = 'block';
    clearTimeout(d._t); d._t = setTimeout(function () { d.style.display = 'none'; }, 3000);
  }
  function pad(n) { return n < 10 ? '0' + n : '' + n; }
  function stamp(t) {
    var d = new Date(t || Date.now());
    return d.getFullYear() + pad(d.getMonth() + 1) + pad(d.getDate()) + '-' + pad(d.getHours()) + pad(d.getMinutes());
  }
  function fmtTime(t) {
    var d = new Date(t);
    return (d.getMonth() + 1) + '/' + d.getDate() + ' ' + pad(d.getHours()) + ':' + pad(d.getMinutes());
  }

  /* ================= 下载记录 ================= */
  function loadHist() {
    try { var a = JSON.parse(localStorage.getItem(LS_HIST) || '[]'); return Array.isArray(a) ? a : []; }
    catch (e) { return []; }
  }
  function saveHist(a) {
    try { localStorage.setItem(LS_HIST, JSON.stringify(a.slice(0, MAX_HIST))); } catch (e) {}
  }
  window.__DFY_HIST__ = {
    add: function (it) {
      try {
        it.ts = Date.now();
        var a = loadHist();
        a.unshift(it);
        saveHist(a);
      } catch (e) {}
    }
  };
  function wrapNative() {
    try {
      var n = window.__NATIVE__;
      if (!n || n.__dfyWrapped || typeof n.downloadVideo !== 'function') return;
      var o = n.downloadVideo.bind(n);
      n.downloadVideo = function (u, f) {
        var r = o(u, f);
        if (r === true) window.__DFY_HIST__.add({ kind: 'video', url: u, name: f });
        return r;
      };
      n.__dfyWrapped = true;
    } catch (e) {}
  }
  function retry(it) {
    var n = nv();
    if (it.kind === 'save' && window.__DFY_SAVE__) {
      toast('重新下载中…');
      window.__DFY_SAVE__(it.url, it.mime, it.name, { noHist: true })
        .then(function () { toast('已保存：' + it.name); },
          function (e) { toast('失败：' + (e && e.message || e) + '（链接可能已过期，请重新解析/搜索）'); });
    } else if (it.kind === 'video' && n && n.downloadVideo) {
      toast(n.downloadVideo(it.url, it.name) === true ? '已重新发起下载' : '失败（链接可能已过期，请重新解析）');
    } else if (it.kind === 'images' && window.__DFY_SAVE_IMAGES__) {
      window.__DFY_SAVE_IMAGES__(it.urls, it.name, true);
    }
  }
  var KIND = { save: '文件', video: '视频', images: '图片' };

  /* ================= 备份 / 恢复 ================= */
  function blobToB64(b) {
    return new Promise(function (ok, no) {
      var r = new FileReader();
      r.onload = function () { ok(String(r.result || '').replace(/^data:[^,]*,/, '')); };
      r.onerror = function () { no(new Error('读取失败')); };
      r.readAsDataURL(b);
    });
  }
  function b64ToBytes(s) {
    var bin = atob(s), u = new Uint8Array(bin.length);
    for (var i = 0; i < bin.length; i++) u[i] = bin.charCodeAt(i);
    return u;
  }
  function enc(v) {
    if (v === null || typeof v !== 'object') {
      if (typeof v === 'undefined') return { __t: 'undef' };
      return v;
    }
    if (v instanceof Blob) return blobToB64(v).then(function (d) { return { __t: 'blob', type: v.type, d: d }; });
    if (v instanceof ArrayBuffer) return blobToB64(new Blob([v])).then(function (d) { return { __t: 'ab', d: d }; });
    if (ArrayBuffer.isView(v)) {
      return blobToB64(new Blob([v.buffer.slice(v.byteOffset, v.byteOffset + v.byteLength)]))
        .then(function (d) { return { __t: 'view', k: v.constructor.name, d: d }; });
    }
    if (v instanceof Date) return { __t: 'date', d: v.getTime() };
    if (Array.isArray(v)) return Promise.all(v.map(enc));
    var keys = Object.keys(v);
    return Promise.all(keys.map(function (k) { return enc(v[k]); })).then(function (vals) {
      var o = {};
      keys.forEach(function (k, i) { o[k] = vals[i]; });
      return o;
    });
  }
  function dec(v) {
    if (v === null || typeof v !== 'object') return v;
    if (Array.isArray(v)) return v.map(dec);
    if (v.__t === 'undef') return undefined;
    if (v.__t === 'blob') return new Blob([b64ToBytes(v.d)], { type: v.type || '' });
    if (v.__t === 'ab') return b64ToBytes(v.d).buffer;
    if (v.__t === 'view') {
      var C = window[v.k] || Uint8Array, u = b64ToBytes(v.d);
      return new C(u.buffer);
    }
    if (v.__t === 'date') return new Date(v.d);
    var o = {};
    Object.keys(v).forEach(function (k) { o[k] = dec(v[k]); });
    return o;
  }
  function req(r) {
    return new Promise(function (ok, no) {
      r.onsuccess = function () { ok(r.result); };
      r.onerror = function () { no(r.error || new Error('IDB 请求失败')); };
    });
  }
  function openDB(name) {
    return new Promise(function (ok, no) {
      var r = indexedDB.open(name);
      r.onsuccess = function () { ok(r.result); };
      r.onerror = function () { no(r.error); };
      r.onblocked = function () { no(new Error('数据库被占用')); };
    });
  }
  function dumpStore(db, sname) {
    return new Promise(function (ok, no) {
      var tx = db.transaction(sname, 'readonly'), st = tx.objectStore(sname), raw = [];
      var c = st.openCursor();
      c.onsuccess = function () {
        var cur = c.result;
        if (cur) { raw.push([cur.key, cur.value]); cur.continue(); }
      };
      tx.oncomplete = function () {
        Promise.all(raw.map(function (kv) { return Promise.all([enc(kv[0]), enc(kv[1])]); }))
          .then(function (entries) {
            ok({ keyPath: st.keyPath, autoInc: st.autoIncrement, entries: entries });
          }, no);
      };
      tx.onerror = tx.onabort = function () { no(tx.error || new Error('读取失败')); };
    });
  }
  function makeBackup() {
    var out = { app: 'dafeiyu', fmt: 1, time: Date.now(), ls: {}, idb: {} };
    for (var i = 0; i < localStorage.length; i++) {
      var k = localStorage.key(i);
      out.ls[k] = localStorage.getItem(k);
    }
    if (window.__DFY_VAULT__ && typeof window.__DFY_VAULT__.exportSecrets === 'function') {
      var sec = window.__DFY_VAULT__.exportSecrets();
      Object.keys(sec).forEach(function (sk) { out.ls[sk] = sec[sk]; });
    }
    if (!indexedDB.databases) return Promise.resolve(out);
    return indexedDB.databases().then(function (list) {
      return list.reduce(function (p, info) {
        return p.then(function () {
          return openDB(info.name).then(function (db) {
            var names = Array.prototype.slice.call(db.objectStoreNames);
            out.idb[info.name] = {};
            return names.reduce(function (pp, s) {
              return pp.then(function () {
                return dumpStore(db, s).then(function (d) { out.idb[info.name][s] = d; });
              });
            }, Promise.resolve()).then(function () { db.close(); }, function (e) { db.close(); throw e; });
          });
        });
      }, Promise.resolve());
    }).then(function () { return out; });
  }
  function writeFileOut(text, name) {
    var blob = new Blob([text], { type: 'application/json' });
    var n = nv();
    if (n && typeof n.saveFile === 'function') {
      return blobToB64(blob).then(function (b64) {
        if (n.saveFile(b64, 'application/json', name) !== true) throw new Error('原生保存失败');
      });
    }
    var a = document.createElement('a');
    a.href = URL.createObjectURL(blob); a.download = name;
    document.body.appendChild(a); a.click(); a.remove();
    return Promise.resolve();
  }
  function doBackup(setTip) {
    setTip('正在打包数据，请稍候…');
    return makeBackup().then(function (data) {
      var text = JSON.stringify(data);
      var name = '大肥鱼备份-' + stamp() + '.json';
      return writeFileOut(text, name).then(function () {
        setTip('已保存到 Download/：' + name + '（' + (text.length / 1048576).toFixed(1) + ' MB）。含密钥明文，请勿外传', 'ok');
      });
    }).catch(function (e) { setTip('备份失败：' + (e && e.message || e), 'err'); });
  }
  function restoreStore(db, sname, d) {
    var entries = d.entries.map(function (kv) { return [dec(kv[0]), dec(kv[1])]; });
    return new Promise(function (ok, no) {
      var tx = db.transaction(sname, 'readwrite'), st = tx.objectStore(sname);
      st.clear();
      var inline = st.keyPath !== null && st.keyPath !== undefined;
      entries.forEach(function (kv) { if (inline) st.put(kv[1]); else st.put(kv[1], kv[0]); });
      tx.oncomplete = function () { ok(); };
      tx.onerror = tx.onabort = function () { no(tx.error || new Error('写入失败')); };
    });
  }
  function doRestore(file, setTip) {
    var reader = new FileReader();
    reader.onerror = function () { setTip('读取文件失败', 'err'); };
    reader.onload = function () {
      var data;
      try { data = JSON.parse(String(reader.result)); } catch (e) { setTip('不是有效的备份文件', 'err'); return; }
      if (!data || data.app !== 'dafeiyu' || data.fmt !== 1) { setTip('不是大肥鱼的备份文件', 'err'); return; }
      var nLs = Object.keys(data.ls || {}).length, nDb = Object.keys(data.idb || {}).length;
      if (!window.confirm('备份时间：' + new Date(data.time).toLocaleString() + '\n包含 ' + nLs + ' 项设置、' + nDb +
        ' 个数据库。\n\n恢复会覆盖当前的同名数据，完成后自动重启页面。继续？')) return;
      setTip('正在恢复…');
      var p = Promise.resolve();
      Object.keys(data.idb || {}).forEach(function (dbName) {
        p = p.then(function () {
          return openDB(dbName).then(function (db) {
            var have = Array.prototype.slice.call(db.objectStoreNames), q = Promise.resolve();
            Object.keys(data.idb[dbName]).forEach(function (s) {
              if (have.indexOf(s) === -1) return;
              q = q.then(function () { return restoreStore(db, s, data.idb[dbName][s]); });
            });
            return q.then(function () { db.close(); }, function (e) { db.close(); throw e; });
          });
        });
      });
      p.then(function () {
        Object.keys(data.ls || {}).forEach(function (k) {
          try { localStorage.setItem(k, data.ls[k]); } catch (e) {}
        });
        setTip('恢复完成，即将重启页面…', 'ok');
        setTimeout(function () { location.reload(); }, 900);
      }).catch(function (e) { setTip('恢复失败：' + (e && e.message || e), 'err'); });
    };
    reader.readAsText(file);
  }

  /* ================= 检查更新 ================= */
  function cmpVer(a, b) {
    var x = String(a).replace(/^v/i, '').split('.'), y = String(b).replace(/^v/i, '').split('.');
    for (var i = 0; i < Math.max(x.length, y.length); i++) {
      var d = (parseInt(x[i], 10) || 0) - (parseInt(y[i], 10) || 0);
      if (d) return d;
    }
    return 0;
  }
  function checkUpdate(manual, setTip) {
    var api = 'https://api.github.com/repos/' + REPO + '/releases/latest';
    var n = nv(), url = api;
    if (n && typeof n.proxyPort === 'function') url = 'http://127.0.0.1:' + n.proxyPort() + '/proxy?u=' + encodeURIComponent(api) + (typeof n.proxyToken === 'function' ? '&t=' + n.proxyToken() : '');
    var ctl = window.AbortController ? new AbortController() : null;
    var timer = ctl ? setTimeout(function () { ctl.abort(); }, 10000) : 0;
    var say = function (m, c) { if (manual) { if (setTip) setTip(m, c); else toast(m); } };
    say('正在检查更新…');
    return fetch(url, ctl ? { signal: ctl.signal, cache: 'no-store' } : { cache: 'no-store' }).then(function (r) {
      clearTimeout(timer);
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.json();
    }).then(function (j) {
      try { localStorage.setItem(LS_UPD, String(Date.now())); } catch (e) {}
      var tag = j && j.tag_name;
      if (!tag) throw new Error('无版本信息');
      if (cmpVer(tag, VERSION) > 0) {
        var page = j.html_url || ('https://github.com/' + REPO + '/releases');
        if (window.confirm('发现新版本 ' + tag + '（当前 ' + VERSION + '）。\n\n' + String(j.body || '').slice(0, 300) + '\n\n前往下载页？')) {
          var w = null;
          try { w = window.open(page, '_blank'); } catch (e) {}
          if (!w) { try { navigator.clipboard.writeText(page); } catch (e) {} toast('下载页链接已复制：' + page); }
        }
      } else say('已是最新版本（' + VERSION + '）', 'ok');
    }).catch(function (e) {
      clearTimeout(timer);
      say('检查更新失败：' + ((e && e.name === 'AbortError') ? '超时' : (e && e.message || e)), 'err');
    });
  }
  function autoCheck() {
    try {
      var last = parseInt(localStorage.getItem(LS_UPD) || '0', 10);
      if (Date.now() - last < 12 * 3600 * 1000) return;
    } catch (e) {}
    setTimeout(function () { checkUpdate(false); }, 4000);
  }

  /* ================= 常用语 ================= */
  function loadPrompts() {
    try { var a = JSON.parse(localStorage.getItem(LS_PROMPTS) || '[]'); return Array.isArray(a) ? a : []; }
    catch (e) { return []; }
  }
  function savePrompts(a) { try { localStorage.setItem(LS_PROMPTS, JSON.stringify(a)); } catch (e) {} }
  function findInput() {
    var el = document.querySelector('[contenteditable="true"]');
    if (el && el.getClientRects().length) return el;
    var list = document.querySelectorAll('textarea');
    for (var i = 0; i < list.length; i++) if (list[i].getClientRects().length && !list[i].disabled) return list[i];
    return null;
  }
  function insertPrompt(text) {
    var el = findInput();
    if (!el) { try { navigator.clipboard.writeText(text); } catch (e) {} toast('找不到输入框，内容已复制'); return false; }
    try { el.focus(); } catch (e) {}
    try {
      if (el.tagName === 'TEXTAREA' || el.tagName === 'INPUT') {
        var proto = el.tagName === 'TEXTAREA' ? window.HTMLTextAreaElement.prototype : window.HTMLInputElement.prototype;
        var cur = el.value || '';
        Object.getOwnPropertyDescriptor(proto, 'value').set.call(el, cur ? cur + '\n' + text : text);
        el.dispatchEvent(new Event('input', { bubbles: true }));
      } else {
        var sel = window.getSelection(), range = document.createRange();
        range.selectNodeContents(el); range.collapse(false);
        sel.removeAllRanges(); sel.addRange(range);
        if (!document.execCommand('insertText', false, text)) {
          el.textContent = (el.textContent ? el.textContent + '\n' : '') + text;
          el.dispatchEvent(new InputEvent('input', { bubbles: true, data: text, inputType: 'insertText' }));
        }
      }
      return true;
    } catch (e) { try { navigator.clipboard.writeText(text); } catch (x) {} toast('已复制，请手动粘贴'); return false; }
  }

  /* ================= 面板 ================= */
  var CSS = [
    '#dfy-tools-mask{position:fixed;inset:0;z-index:2147483000;background:rgba(17,24,39,.45);display:flex;align-items:flex-end;justify-content:center;font:15px/1.5 -apple-system,"PingFang SC","Noto Sans CJK SC",sans-serif}',
    '#dfy-tools-mask .p{width:100%;max-width:560px;max-height:86vh;background:#fff;border-radius:18px 18px 0 0;display:flex;flex-direction:column;overflow:hidden;color:#111827}',
    '#dfy-tools-mask .h{display:flex;align-items:center;justify-content:space-between;padding:14px 16px 8px}',
    '#dfy-tools-mask .h b{font-size:16px}',
    '#dfy-tools-mask .x{border:0;background:transparent;font-size:22px;color:#9ca3af;padding:2px 6px}',
    '#dfy-tools-mask .tabs{display:flex;gap:8px;padding:0 16px 8px}',
    '#dfy-tools-mask .tabs button{flex:1;height:34px;padding:0 2px;border:1px solid #dbe2ef;background:#fff;border-radius:10px;color:#4b5563;font-size:14px}',
    '#dfy-tools-mask .tabs button.on{background:#4d6bfe;border-color:#4d6bfe;color:#fff}',
    '#dfy-tools-mask .b{flex:1;overflow-y:auto;padding:4px 16px 8px}',
    '#dfy-tools-mask .it{display:flex;align-items:center;gap:8px;padding:9px 0;border-bottom:1px solid #f1f3f6}',
    '#dfy-tools-mask .it .m{flex:1;min-width:0}',
    '#dfy-tools-mask .it .t{font-size:14px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}',
    '#dfy-tools-mask .it .d{font-size:12px;color:#9ca3af}',
    '#dfy-tools-mask .it button,#dfy-tools-mask .act{height:32px;padding:0 12px;border:1px solid #dbe2ef;background:#fff;border-radius:9px;color:#4d6bfe;font-size:13px}',
    '#dfy-tools-mask .it button.del{color:#9ca3af}',
    '#dfy-tools-mask .act{display:block;width:100%;height:42px;margin:8px 0;font-size:15px}',
    '#dfy-tools-mask .act.pri{background:#4d6bfe;color:#fff;border-color:#4d6bfe}',
    '#dfy-tools-mask .note{font-size:12px;color:#9ca3af;padding:6px 0}',
    '#dfy-tools-mask .tip{padding:6px 16px 14px;font-size:12px;color:#9ca3af;min-height:18px;word-break:break-all}',
    '#dfy-tools-mask .tip.err{color:#ef4444}#dfy-tools-mask .tip.ok{color:#10b981}',
    '#dfy-tools-mask .empty{padding:28px 0;text-align:center;color:#9ca3af;font-size:13px}'
  ].join('\n');
  var mask = null;
  function close() { if (mask && mask.parentNode) mask.parentNode.removeChild(mask); mask = null; }
  function open(tab) {
    if (mask) close();
    if (!document.getElementById('dfy-tools-style')) {
      var s = document.createElement('style'); s.id = 'dfy-tools-style'; s.textContent = CSS; document.head.appendChild(s);
    }
    wrapNative();
    mask = document.createElement('div');
    mask.id = 'dfy-tools-mask';
    mask.innerHTML = '<div class="p"><div class="h"><b>记录与备份</b><button type="button" class="x" aria-label="关闭">×</button></div>' +
      '<div class="tabs"><button type="button" data-t="h">下载记录</button><button type="button" data-t="p">常用语</button><button type="button" data-t="b">备份/更新</button></div>' +
      '<div class="b"></div><div class="tip"></div></div>';
    document.body.appendChild(mask);
    var body = mask.querySelector('.b'), tipEl = mask.querySelector('.tip');
    function setTip(m, c) { tipEl.textContent = m || ''; tipEl.className = 'tip' + (c ? ' ' + c : ''); }
    mask.querySelector('.x').addEventListener('click', close);
    mask.addEventListener('click', function (e) { if (e.target === mask) close(); });
    function show(t) {
      Array.prototype.forEach.call(mask.querySelectorAll('.tabs button'), function (b) {
        b.className = b.getAttribute('data-t') === t ? 'on' : '';
      });
      setTip('');
      body.innerHTML = '';
      if (t === 'h') renderHist(body, setTip); else if (t === 'p') renderPrompts(body, setTip); else renderBackup(body, setTip);
    }
    mask.querySelectorAll('.tabs button').forEach(function (b) {
      b.addEventListener('click', function () { show(b.getAttribute('data-t')); });
    });
    show(tab || 'h');
  }
  function renderHist(body, setTip) {
    var a = loadHist();
    if (!a.length) { body.innerHTML = '<div class="empty">暂无下载记录</div>'; return; }
    a.forEach(function (it, i) {
      var row = document.createElement('div');
      row.className = 'it';
      row.innerHTML = '<div class="m"><div class="t"></div><div class="d"></div></div><button type="button">重下</button><button type="button" class="del">删除</button>';
      row.querySelector('.t').textContent = it.name || '(未命名)';
      row.querySelector('.d').textContent = (KIND[it.kind] || '') + ' · ' + fmtTime(it.ts) + (it.count ? ' · ' + it.count + ' 张' : '');
      var bs = row.querySelectorAll('button');
      bs[0].addEventListener('click', function () { retry(it); });
      bs[1].addEventListener('click', function () {
        var x = loadHist(); x.splice(i, 1); saveHist(x); body.innerHTML = ''; renderHist(body, setTip);
      });
      body.appendChild(row);
    });
    var clr = document.createElement('button');
    clr.type = 'button'; clr.className = 'act'; clr.textContent = '清空记录';
    clr.addEventListener('click', function () {
      if (window.confirm('清空全部下载记录？')) { saveHist([]); body.innerHTML = ''; renderHist(body, setTip); }
    });
    body.appendChild(clr);
    var nt = document.createElement('div');
    nt.className = 'note'; nt.textContent = '最多保留 ' + MAX_HIST + ' 条；音乐/视频的直链有时效，过期后需重新搜索或解析。';
    body.appendChild(nt);
  }
  function renderPrompts(body, setTip) {
    var a = loadPrompts();
    var add = document.createElement('button');
    add.type = 'button'; add.className = 'act pri'; add.textContent = '+ 新增常用语';
    add.addEventListener('click', function () {
      var title = window.prompt('标题（便于识别，如「翻译成英文」）');
      if (!title || !title.trim()) return;
      var text = window.prompt('内容（点击时会填入输入框）');
      if (!text || !text.trim()) return;
      var x = loadPrompts(); x.push({ title: title.trim().slice(0, 30), text: text.trim() }); savePrompts(x);
      body.innerHTML = ''; renderPrompts(body, setTip);
    });
    body.appendChild(add);
    if (!a.length) {
      var em = document.createElement('div'); em.className = 'empty'; em.textContent = '还没有常用语，点上面新增';
      body.appendChild(em); return;
    }
    a.forEach(function (it, i) {
      var row = document.createElement('div');
      row.className = 'it';
      row.innerHTML = '<div class="m"><div class="t"></div><div class="d"></div></div><button type="button">填入</button><button type="button" class="del">删除</button>';
      row.querySelector('.t').textContent = it.title;
      row.querySelector('.d').textContent = it.text.replace(/\s+/g, ' ').slice(0, 40);
      var bs = row.querySelectorAll('button');
      bs[0].addEventListener('click', function () { if (insertPrompt(it.text)) { close(); toast('已填入输入框'); } });
      bs[1].addEventListener('click', function () {
        var x = loadPrompts(); x.splice(i, 1); savePrompts(x); body.innerHTML = ''; renderPrompts(body, setTip);
      });
      body.appendChild(row);
    });
  }
  function renderBackup(body, setTip) {
    body.innerHTML = '<button type="button" class="act pri">备份全部数据到文件</button>' +
      '<button type="button" class="act">从备份文件恢复</button>' +
      '<div class="note">备份内容：对话、角色设定、中转站与密钥、主题等设置、附件。保存到 Download/。<br>' +
      '换设备、重装或换签名前先备份；恢复后页面会自动重启。<br>备份文件含 API 密钥 / Cookie 明文，请勿发给他人。</div>' +
      '<button type="button" class="act upd">检查更新（当前 ' + VERSION + '）</button>' +
      '<input type="file" accept=".json,application/json" style="display:none">';
    var bs = body.querySelectorAll('.act'), fi = body.querySelector('input');
    bs[0].addEventListener('click', function () {
      bs[0].disabled = true;
      doBackup(setTip).then(function () { bs[0].disabled = false; });
    });
    bs[1].addEventListener('click', function () { fi.value = ''; fi.click(); });
    body.querySelector('.upd').addEventListener('click', function () { checkUpdate(true, setTip); });
    fi.addEventListener('change', function () { if (fi.files && fi.files[0]) doRestore(fi.files[0], setTip); });
  }

  /* ================= 菜单注入 ================= */
  function injectMenu() {
    var btns = document.querySelectorAll('[role="menuitem"]');
    for (var i = 0; i < btns.length; i++) {
      var b = btns[i];
      if (b.getAttribute('data-dfy-music') || b.getAttribute(MARK)) continue;
      if ((b.textContent || '').replace(/\s+/g, '') !== '添加文件') continue;
      var last = b, has = false, s = b.nextElementSibling;
      while (s && /^data-dfy/.test(s.getAttributeNames().filter(function (n) { return /^data-dfy/.test(n); })[0] || '')) {
        if (s.getAttribute(MARK)) has = true;
        last = s; s = s.nextElementSibling;
      }
      if (has) continue;
      var c = b.cloneNode(true);
      c.setAttribute(MARK, '1');
      var svg = c.querySelector('svg');
      if (svg) svg.outerHTML = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v12m0 0l-4-4m4 4l4-4"/><path d="M4 17v3h16v-3"/></svg>';
      var sp = c.querySelector('span');
      if (sp) sp.textContent = '记录与备份'; else c.textContent = '记录与备份';
      c.addEventListener('click', function (e) {
        e.preventDefault(); e.stopPropagation();
        if (e.stopImmediatePropagation) e.stopImmediatePropagation();
        open('h');
      }, true);
      if (b.parentNode) b.parentNode.insertBefore(c, last.nextSibling);
    }
  }
  function boot() {
    wrapNative();
    autoCheck();
    injectMenu();
    new MutationObserver(injectMenu).observe(document.documentElement, { childList: true, subtree: true });
    var t = 0, iv = setInterval(function () { injectMenu(); wrapNative(); if (++t > 40) clearInterval(iv); }, 500);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', boot);
  else boot();
})();
