/* 大肥鱼 · 密钥保险箱补丁 v1
 * 必须在主包之前同步执行（不带 defer）。
 * 作用：拦截 localStorage 中敏感密钥（对话 API Key、生图 API Key、QQ 音乐会员 Cookie），
 * 透明转存到 Android Keystore（AES-256-GCM 硬件/系统级加密，不落 WebView 明文 localStorage）。
 * 旧版已存的明文会在首次启动时自动迁移并从 localStorage 擦除。
 */
(function () {
  'use strict';
  if (window.__DFY_VAULT__) return;

  var SECRET_KEYS = {
    'chat-demo:api-key': 1,
    'chat-demo:image-api-key': 1,
    'dfy_qq_cookie': 1,
    'bili_sessdata': 1
  };

  function bridge() {
    try {
      var n = window.__NATIVE__;
      if (n && typeof n.enabled === 'function' && n.enabled() &&
          typeof n.getSecret === 'function' && typeof n.setSecret === 'function') {
        return n;
      }
    } catch (e) {}
    return null;
  }

  var nv = bridge();
  if (!nv) return;

  var ls = window.localStorage;
  if (!ls) return;

  var rawGet = ls.getItem.bind(ls);
  var rawSet = ls.setItem.bind(ls);
  var rawDel = ls.removeItem.bind(ls);
  var rawClr = ls.clear.bind(ls);

  /* 一次性迁移旧版明文 → Keystore，并擦除 WebView 明文 */
  Object.keys(SECRET_KEYS).forEach(function (k) {
    try {
      var legacy = rawGet(k);
      if (legacy !== null && legacy !== '') {
        var cur = nv.getSecret(k);
        if (!cur) nv.setSecret(k, legacy);
        rawDel(k);
      }
    } catch (e) {}
  });

  try {
    var proto = Object.getPrototypeOf(ls) || window.Storage && window.Storage.prototype;
    if (proto) {
      var pGet = proto.getItem, pSet = proto.setItem, pDel = proto.removeItem, pClr = proto.clear;
      proto.getItem = function (k) {
        if (this === ls && SECRET_KEYS[k]) {
          try {
            var v = nv.getSecret(String(k));
            return v === '' ? null : v;
          } catch (e) { return null; }
        }
        return pGet.apply(this, arguments);
      };
      proto.setItem = function (k, v) {
        if (this === ls && SECRET_KEYS[k]) {
          var s = v === null || v === undefined ? '' : String(v);
          try {
            if (nv.setSecret(String(k), s)) {
              try { rawDel(String(k)); } catch (e) {}
              return;
            }
          } catch (e) {}
        }
        return pSet.apply(this, arguments);
      };
      proto.removeItem = function (k) {
        if (this === ls && SECRET_KEYS[k]) {
          try { nv.setSecret(String(k), ''); } catch (e) {}
        }
        return pDel.apply(this, arguments);
      };
      proto.clear = function () {
        if (this === ls) {
          Object.keys(SECRET_KEYS).forEach(function (k) {
            try { nv.setSecret(k, ''); } catch (e) {}
          });
        }
        return pClr.apply(this, arguments);
      };
    }
  } catch (e) {}

  window.__DFY_VAULT__ = {
    keys: Object.keys(SECRET_KEYS),
    exportSecrets: function () {
      var out = {};
      Object.keys(SECRET_KEYS).forEach(function (k) {
        try {
          var v = nv.getSecret(k);
          if (v) out[k] = v;
        } catch (e) {}
      });
      return out;
    },
    importSecrets: function (map) {
      if (!map || typeof map !== 'object') return;
      Object.keys(SECRET_KEYS).forEach(function (k) {
        if (Object.prototype.hasOwnProperty.call(map, k)) {
          try {
            nv.setSecret(k, map[k] || '');
            rawDel(k);
          } catch (e) {}
        }
      });
    }
  };
})();
