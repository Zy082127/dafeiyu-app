# 大肥鱼（dafeiyu-app）

把网页版装进原生外壳的 Android 应用：内层是打包好的 React 单页应用，外层是很薄的原生壳（Kotlin + WebView），再用两个 JS 补丁把系统能力接进来。

## 基本信息

| 项 | 值 |
| --- | --- |
| 应用名 | 大肥鱼 |
| 包名 | `dfy.DeepSeek` |
| 版本 | 1.2（versionCode 2） |
| 主 Activity | `com.deepseek.chat.MainActivity` |
| 技术 | Kotlin + WebView 外壳，React 产物放在 `assets/` |
| 大小 | 约 5.1 MB |
| 权限 | INTERNET、WAKE_LOCK |
| 原生桥 | `window.__NATIVE__`（enabled / proxyPort / proxyToken / getSecret / setSecret / saveFile / saveImage / downloadVideo / shareText / openUrl） |

## 安全说明

- **本地代理鉴权与防 SSRF**：`127.0.0.1:8899` 每次启动生成随机 UUID 令牌，请求必须带 `&t=令牌`（经 `window.__NATIVE__.proxyToken()` 注入）；同时 `SecGuard.isPublicUrl` 拦截回环、内网、链路本地与保留地址，CORS `Access-Control-Allow-Origin` 限定为 `https://appassets.androidplatform.net`。
- **API 密钥与 Cookie 系统级加密**：对话 API Key、生图 API Key 与 QQ 音乐会员 Cookie 通过 `vault.js` + `SecGuard` 存入 Android Keystore（AES-256-GCM 加密），不再明文落盘在 WebView `localStorage`（旧版明文在首次启动时自动迁移并擦除）。
- **应用级防护**：`allowBackup=false`（禁止 adb 备份导出）；WebView 未开启远程调试、`setAllowFileAccess(false)`、外部链接强制跳系统浏览器；`WAKE_LOCK` 带 10 分钟上限并在任务结束时释放。

## 功能

### 一、AI 对话

- **多轮对话**：新建对话、历史会话列表、重命名、删除（二次确认）、消息复制、编辑后重新生成、继续生成、多版本消息来回切换
- **角色设定**：可写助手名、性格与说话方式、场景、开场白、示例对话
- **长期记忆 + 历史会话参考**：把过往内容带进新对话
- **联网搜索**：搜索、图像搜索、结果面板（搜索中/已停止/暂不可用都有对应状态）
- **图表与代码**：图表渲染、图表/代码互相切换
- **文件与附件**：上传文件、图片选择、附件随对话保存到本机
- **对话导出**

### 二、生图

- **对话中自动调用生图**：无需手动切「生图」开关，直接对聊天 AI 说「画一张…」，聊天模型会自动生成优化提示词并调用生图接口渲染图片（附带图片时自动走图生图）
- **配置复用与独立并存**：「数据管理 → 生图 API 配置」保留独立配置能力；若生图 Key 留空则自动复用当前聊天 API Key 与中转站地址
- 兼容 OpenAI（自动补全 `/v1/images/generations`、`b64_json` 不支持时自动回退、签名直链免 Auth 拉取）与 Gemini（`inlineData` / `inline_data` / Markdown 图片链接）

### 三、视频解析

- 粘贴抖音 / B站 / 推特(X) 分享链接（或口令、BV/av 号）直接解析；B站支持多 P 分集选择（识别 `?p=`）、扫码登录 B 站自动拉取 `SESSDATA`（存入 Keystore）解锁 1080P、清晰度降档/需登录提示、仅提取音频（`.m4a`）、优先选 `upos` 节点避开 PCDN、失败退避重试与错误码翻译
- 抖音视频下载前可选清晰度（默认推荐 / 各档位及体积）；经原生 `downloadVideo` 保存；图文作品一键保存全部图片（`save.js`）
- 抖音接口失败自动退避重试，403 时不再无效重试
- 推特/X 支持原图批量保存、多码率视频/GIF 选择下载及图文混合推文（`fxtwitter` + `vxtwitter` 双通道）

### 四、模型与线路

- 模型列表拉取、切换
- 支持自定义中转站、兼容第三方接口（如智谱），可填接口地址与密钥
- 余额不足时提供充值跳转

### 五、外观

- 浅色 / 深色 / 自定义主题

## 补丁脚本（`assets/patch/`）

- **`bili_login.js` — B站扫码登录补丁 v1**
  离线生成 B 站登录二维码并轮询登录状态，成功后自动提取 `SESSDATA` 经 `vault.js` 加密存入 Android Keystore；原生 `LocalProxy` 访问 `api.bilibili.com` 时自动附带 Cookie 解锁 1080P
- **`vault.js` — 密钥保险箱补丁 v1**
  在主包之前同步执行，透明接管 `localStorage` 中的 API Key 与会员 Cookie，改走原生 `getSecret` / `setSecret`（Android Keystore AES-256-GCM 加密），并自动迁移旧版明文
- **`tools.js` — 工具箱补丁 v1**
  「添加文件」菜单里的「记录与备份」：③常用语（保存常用提示词，一键填入输入框）④检查更新（启动时每 12 小时自动查一次 GitHub Release，也可手动查）；其中：①下载记录（最近 50 条，可重下/删除/清空）②备份与恢复（localStorage + 全部 IndexedDB，含附件，导出到 `Download/大肥鱼备份-时间.json`；恢复后自动重启页面）。备份文件含密钥明文，勿外传
- **`save.js` — 通用保存补丁 v1**
  `__DFY_SAVE__(url, mime, name)` 经本地代理取回文件，再用原生 `saveFile` 按真实类型落盘（音乐不再变成 `xxx.mp3.mp4`）；`__DFY_SAVE_IMAGES__` 用于图文保存；`__DFY_PICK_QUALITY__` 为清晰度选择弹层。需在 `music.js` 之前加载
- **`share.js` — 系统分享补丁 v1**
  消息工具栏注入「分享」按钮，并接收系统分享进来的文本填入输入框；依赖原生桥 `shareText`，当前原生桥未提供该方法时自动不生效
- **`music.js` — 音乐下载补丁 v2**
  QQ 双音源 + 网易云换源，支持填 VIP cookie；下载后可同时保存同名 `.lrc` 歌词（网易云接口，面板右上角可开关）；请求经原生 `proxyPort` 转发（`/proxy?u=`）绕开网页跨域限制；接口请求带 10 秒超时，且仅允许 QQ 音乐 / 网易云的接口域名

## 目录说明

- `dafeiyu-app.apk` — 可直接安装的构建产物
- `README.md` — 本文件

## 安装

1. 下载 `dafeiyu-app.apk` 传到手机
2. 允许「安装未知应用」后点击安装
3. 首次启动按提示授予网络权限
4. 在设置里配置模型接口与生图服务后再使用

> 自用分发，未上架任何应用商店。
