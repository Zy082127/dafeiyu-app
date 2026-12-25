.class public Lcom/deepseek/chat/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/deepseek/chat/MainActivity$NativeBridge;
    }
.end annotation


# static fields
.field private static final ASSET_PREFIX:Ljava/lang/String; = "/assets/"

.field private static final REQ_FILE_CHOOSER:I = 0x3e9

.field private static final REQ_MEDIA:I = 0x3eb

.field private static final REQ_STORAGE:I = 0x3ea

.field private static final TAG:Ljava/lang/String; = "DeepSeekChat"

.field private static final VIRTUAL_HOST:Ljava/lang/String; = "appassets.androidplatform.net"


# instance fields
.field private filePathCallback:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private localProxy:Lcom/deepseek/chat/LocalProxy;

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$bjsT_E5tx_k3RjCdV2OaKk9-aBk(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/deepseek/chat/MainActivity;->lambda$notifySaveResult$0(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfilePathCallback(Lcom/deepseek/chat/MainActivity;Landroid/webkit/ValueCallback;)V
    .registers 2

    iput-object p1, p0, Lcom/deepseek/chat/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$mguessMimeType(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/deepseek/chat/MainActivity;->guessMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mopenInBrowser(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/deepseek/chat/MainActivity;->openInBrowser(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msaveFileToDownloads(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/deepseek/chat/MainActivity;->saveFileToDownloads(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msaveImageToDownloads(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/deepseek/chat/MainActivity;->saveImageToDownloads(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private configureWebView()V
    .registers 6

    .line 226
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 229
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 232
    iget-object v2, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v3, Lcom/deepseek/chat/MainActivity$NativeBridge;

    const/16 v4, 0x22c3

    invoke-direct {v3, p0, v4}, Lcom/deepseek/chat/MainActivity$NativeBridge;-><init>(Lcom/deepseek/chat/MainActivity;I)V

    const-string v4, "__NATIVE__"

    invoke-virtual {v2, v3, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-gt v2, v3, :cond_2f

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 236
    invoke-virtual {p0, v2}, Lcom/deepseek/chat/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_2f

    .line 238
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x3ea

    invoke-virtual {p0, v2, v3}, Lcom/deepseek/chat/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 243
    :cond_2f
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 244
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    const/4 v2, -0x1

    .line 247
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 248
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 249
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    const/4 v2, 0x0

    .line 250
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 251
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 252
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 256
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    const/16 v1, 0x64

    .line 260
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 263
    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mobile"

    .line 264
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_73

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; Mobile DaFeiYu/1.1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 268
    :cond_73
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/deepseek/chat/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/deepseek/chat/MainActivity$1;-><init>(Lcom/deepseek/chat/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 334
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/deepseek/chat/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/deepseek/chat/MainActivity$2;-><init>(Lcom/deepseek/chat/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method

.method private extensionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 524
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "pdf"

    .line 525
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p1, ".pdf"

    return-object p1

    :cond_11
    const-string v0, "markdown"

    .line 526
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string p1, ".md"

    return-object p1

    :cond_1c
    const-string v0, "json"

    .line 527
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string p1, ".json"

    return-object p1

    :cond_27
    const-string v0, "jpeg"

    .line 528
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "jpg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    goto :goto_51

    :cond_38
    const-string v0, "png"

    .line 529
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_43

    const-string p1, ".png"

    return-object p1

    :cond_43
    const-string v0, "text"

    .line 530
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4e

    const-string p1, ".txt"

    return-object p1

    :cond_4e
    const-string p1, ".bin"

    return-object p1

    :cond_51
    :goto_51
    const-string p1, ".jpg"

    return-object p1
.end method

.method private guessMimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 536
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, ".html"

    .line 537
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, ".htm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_ba

    :cond_16
    const-string v0, ".js"

    .line 538
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p1, "application/javascript"

    return-object p1

    :cond_21
    const-string v0, ".css"

    .line 539
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p1, "text/css"

    return-object p1

    :cond_2c
    const-string v0, ".json"

    .line 540
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "application/json"

    if-eqz v0, :cond_37

    return-object v1

    :cond_37
    const-string v0, ".svg"

    .line 541
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p1, "image/svg+xml"

    return-object p1

    :cond_42
    const-string v0, ".png"

    .line 542
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p1, "image/png"

    return-object p1

    :cond_4d
    const-string v0, ".jpg"

    .line 543
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b7

    const-string v0, ".jpeg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    goto :goto_b7

    :cond_5e
    const-string v0, ".gif"

    .line 544
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_69

    const-string p1, "image/gif"

    return-object p1

    :cond_69
    const-string v0, ".webp"

    .line 545
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_74

    const-string p1, "image/webp"

    return-object p1

    :cond_74
    const-string v0, ".ico"

    .line 546
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7f

    const-string p1, "image/x-icon"

    return-object p1

    :cond_7f
    const-string v0, ".woff"

    .line 547
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8a

    const-string p1, "font/woff"

    return-object p1

    :cond_8a
    const-string v0, ".woff2"

    .line 548
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_95

    const-string p1, "font/woff2"

    return-object p1

    :cond_95
    const-string v0, ".ttf"

    .line 549
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a0

    const-string p1, "font/ttf"

    return-object p1

    :cond_a0
    const-string v0, ".wasm"

    .line 550
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ab

    const-string p1, "application/wasm"

    return-object p1

    :cond_ab
    const-string v0, ".map"

    .line 551
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b4

    return-object v1

    :cond_b4
    const-string p1, "application/octet-stream"

    return-object p1

    :cond_b7
    :goto_b7
    const-string p1, "image/jpeg"

    return-object p1

    :cond_ba
    :goto_ba
    const-string p1, "text/html"

    return-object p1
.end method

.method private synthetic lambda$notifySaveResult$0(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 441
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private loadPage()V
    .registers 3

    const-string v0, "https://appassets.androidplatform.net/assets/index.html"

    .line 557
    iget-object v1, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private notifySaveResult(ZLjava/lang/String;)V
    .registers 3

    .line 441
    new-instance p1, Lcom/deepseek/chat/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/deepseek/chat/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private openInBrowser(Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_7a

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_7a

    .line 126
    :cond_a
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 127
    new-instance v2, Landroid/content/Intent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 128
    invoke-virtual {v2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 130
    new-instance p1, Landroid/content/Intent;

    const-string v4, "http://www.example.com"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {p1, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v3, 0x10000

    .line 131
    invoke-virtual {v1, p1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p1

    const/4 v3, 0x1

    if-eqz p1, :cond_49

    .line 132
    iget-object v4, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_49

    .line 133
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 134
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    invoke-direct {p0, v4}, Lcom/deepseek/chat/MainActivity;->startSafely(Landroid/content/Intent;)Z

    move-result p1

    if-eqz p1, :cond_49

    return v3

    .line 141
    :cond_49
    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    .line 142
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_51
    :goto_51
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 143
    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v1, :cond_62

    goto :goto_51

    .line 146
    :cond_62
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 147
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 148
    invoke-direct {p0, v1}, Lcom/deepseek/chat/MainActivity;->startSafely(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_51

    return v3

    .line 152
    :cond_75
    invoke-direct {p0, v2}, Lcom/deepseek/chat/MainActivity;->startSafely(Landroid/content/Intent;)Z

    move-result p1

    return p1

    :cond_7a
    :goto_7a
    return v0
.end method

.method private requestMediaPermissions()V
    .registers 6

    .line 195
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_d

    const-string v0, "android.permission.READ_MEDIA_IMAGES"

    .line 196
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_13

    :cond_d
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 198
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 201
    :goto_13
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_16
    if-ge v3, v1, :cond_24

    aget-object v4, v0, v3

    .line 202
    invoke-virtual {p0, v4}, Lcom/deepseek/chat/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_25

    :cond_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_24
    const/4 v2, 0x1

    :goto_25
    if-nez v2, :cond_2c

    const/16 v1, 0x3eb

    .line 208
    invoke-virtual {p0, v0, v1}, Lcom/deepseek/chat/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_2c
    return-void
.end method

.method private requestNotifyPermission()V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_1a

    :try_start_6
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/deepseek/chat/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1a

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v2, 0x2711

    invoke-virtual {p0, v1, v2}, Lcom/deepseek/chat/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_19} :catch_1a

    goto :goto_1a

    :catch_1a
    :cond_1a
    :goto_1a
    return-void
.end method

.method private saveFileToDownloads(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12

    const-string v0, "is_pending"

    const-string v1, "DeepSeekChat"

    const/4 v2, 0x0

    if-eqz p1, :cond_146

    .line 449
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f

    goto/16 :goto_146

    :cond_f
    const/16 v3, 0x2c

    .line 454
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const-string v4, "data:"

    .line 455
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_25

    if-lez v3, :cond_25

    add-int/2addr v3, v5

    .line 456
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_25
    if-eqz p2, :cond_2d

    .line 460
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2f

    :cond_2d
    const-string p2, "application/octet-stream"

    .line 461
    :cond_2f
    invoke-direct {p0, p2}, Lcom/deepseek/chat/MainActivity;->extensionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz p3, :cond_49

    .line 462
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_40

    goto :goto_49

    :cond_40
    const-string v4, "[\\\\/:*?\"<>|]"

    const-string v6, "_"

    .line 464
    invoke-virtual {p3, v4, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_60

    .line 463
    :cond_49
    :goto_49
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v4, "export-"

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_60
    const-string v4, "."

    .line 465
    invoke-virtual {p3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_79

    .line 466
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 471
    :cond_79
    :try_start_79
    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_7d} :catch_13a

    .line 480
    :try_start_7d
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_ec

    .line 481
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "_display_name"

    .line 482
    invoke-virtual {v3, v4, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "mime_type"

    .line 483
    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "relative_path"

    .line 484
    sget-object p3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v3, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 486
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object p3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p2, p3, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_ae

    goto/16 :goto_12f

    .line 490
    :cond_ae
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p3
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_b6} :catch_129

    if-eqz p3, :cond_d9

    .line 492
    :try_start_b8
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 493
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V
    :try_end_be
    .catchall {:try_start_b8 .. :try_end_be} :catchall_d7

    if-eqz p3, :cond_c3

    .line 494
    :try_start_c0
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 495
    :cond_c3
    invoke-virtual {v3}, Landroid/content/ContentValues;->clear()V

    .line 496
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 497
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p1, p2, v3, p3, p3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_d5} :catch_129

    :goto_d5
    move v2, v5

    goto :goto_12f

    :catchall_d7
    move-exception p1

    goto :goto_e1

    .line 491
    :cond_d9
    :try_start_d9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_e1
    .catchall {:try_start_d9 .. :try_end_e1} :catchall_d7

    :goto_e1
    if-eqz p3, :cond_eb

    .line 490
    :try_start_e3
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e7

    goto :goto_eb

    :catchall_e7
    move-exception p2

    :try_start_e8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_eb
    :goto_eb
    throw p1

    .line 501
    :cond_ec
    sget-object p2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_fd

    .line 502
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_fd

    .line 503
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 505
    :cond_fd
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 506
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_e8 .. :try_end_107} :catch_129

    .line 507
    :try_start_107
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 508
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_10d
    .catchall {:try_start_107 .. :try_end_10d} :catchall_11f

    .line 509
    :try_start_10d
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 510
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_10d .. :try_end_11e} :catch_129

    goto :goto_d5

    :catchall_11f
    move-exception p1

    .line 506
    :try_start_120
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_123
    .catchall {:try_start_120 .. :try_end_123} :catchall_124

    goto :goto_128

    :catchall_124
    move-exception p2

    :try_start_125
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_128
    throw p1
    :try_end_129
    .catch Ljava/lang/Exception; {:try_start_125 .. :try_end_129} :catch_129

    :catch_129
    move-exception p1

    const-string p2, "\u4fdd\u5b58\u6587\u4ef6\u5931\u8d25"

    .line 514
    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_12f
    if-eqz v2, :cond_134

    const-string p1, "\u5df2\u4fdd\u5b58\u5230 Download \u6587\u4ef6\u5939"

    goto :goto_136

    :cond_134
    const-string p1, "\u4fdd\u5b58\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    .line 518
    :goto_136
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2

    :catch_13a
    move-exception p1

    const-string p2, "base64 \u89e3\u7801\u5931\u8d25"

    .line 473
    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "\u6587\u4ef6\u6570\u636e\u89e3\u6790\u5931\u8d25"

    .line 474
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2

    :cond_146
    :goto_146
    const-string p1, "\u6587\u4ef6\u5185\u5bb9\u4e3a\u7a7a"

    .line 450
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2
.end method

.method private saveImageToDownloads(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    const-string v0, "is_pending"

    const-string v1, "DeepSeekChat"

    const/4 v2, 0x0

    if-eqz p1, :cond_184

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f

    goto/16 :goto_184

    :cond_f
    const/16 v3, 0x2c

    .line 366
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const-string v4, "data:"

    .line 367
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_25

    if-lez v3, :cond_25

    add-int/2addr v3, v5

    .line 368
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_25
    if-eqz p2, :cond_2d

    .line 372
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2f

    :cond_2d
    const-string p2, "image/png"

    .line 373
    :cond_2f
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "jpeg"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, ".png"

    const-string v6, ".jpg"

    if-nez v3, :cond_52

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "jpg"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_52

    :cond_50
    move-object v3, v4

    goto :goto_53

    :cond_52
    :goto_52
    move-object v3, v6

    :goto_53
    if-eqz p3, :cond_69

    .line 375
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_60

    goto :goto_69

    :cond_60
    const-string v7, "[\\\\/:*?\"<>|]"

    const-string v8, "_"

    .line 377
    invoke-virtual {p3, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_80

    .line 376
    :cond_69
    :goto_69
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v7, "generated-"

    invoke-direct {p3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {p3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 378
    :goto_80
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b7

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 379
    invoke-virtual {p3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b7

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 380
    invoke-virtual {p3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v6, ".jpeg"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b7

    .line 381
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 386
    :cond_b7
    :try_start_b7
    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_bb} :catch_178

    .line 395
    :try_start_bb
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_12a

    .line 396
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "_display_name"

    .line 397
    invoke-virtual {v3, v4, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "mime_type"

    .line 398
    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "relative_path"

    .line 399
    sget-object p3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v3, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 401
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object p3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p2, p3, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_ec

    goto/16 :goto_16d

    .line 405
    :cond_ec
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p3
    :try_end_f4
    .catch Ljava/lang/Exception; {:try_start_bb .. :try_end_f4} :catch_167

    if-eqz p3, :cond_117

    .line 407
    :try_start_f6
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 408
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V
    :try_end_fc
    .catchall {:try_start_f6 .. :try_end_fc} :catchall_115

    if-eqz p3, :cond_101

    .line 409
    :try_start_fe
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 410
    :cond_101
    invoke-virtual {v3}, Landroid/content/ContentValues;->clear()V

    .line 411
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 412
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p1, p2, v3, p3, p3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_113
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_113} :catch_167

    :goto_113
    move v2, v5

    goto :goto_16d

    :catchall_115
    move-exception p1

    goto :goto_11f

    .line 406
    :cond_117
    :try_start_117
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u8f93\u51fa\u6d41"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11f
    .catchall {:try_start_117 .. :try_end_11f} :catchall_115

    :goto_11f
    if-eqz p3, :cond_129

    .line 405
    :try_start_121
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    goto :goto_129

    :catchall_125
    move-exception p2

    :try_start_126
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_129
    :goto_129
    throw p1

    .line 416
    :cond_12a
    sget-object p2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_13b

    .line 417
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_13b

    .line 418
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 420
    :cond_13b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 421
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_145
    .catch Ljava/lang/Exception; {:try_start_126 .. :try_end_145} :catch_167

    .line 422
    :try_start_145
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 423
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_14b
    .catchall {:try_start_145 .. :try_end_14b} :catchall_15d

    .line 424
    :try_start_14b
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 426
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_15c
    .catch Ljava/lang/Exception; {:try_start_14b .. :try_end_15c} :catch_167

    goto :goto_113

    :catchall_15d
    move-exception p1

    .line 421
    :try_start_15e
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_161
    .catchall {:try_start_15e .. :try_end_161} :catchall_162

    goto :goto_166

    :catchall_162
    move-exception p2

    :try_start_163
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_166
    throw p1
    :try_end_167
    .catch Ljava/lang/Exception; {:try_start_163 .. :try_end_167} :catch_167

    :catch_167
    move-exception p1

    const-string p2, "\u4fdd\u5b58\u56fe\u7247\u5931\u8d25"

    .line 430
    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_16d
    if-eqz v2, :cond_172

    const-string p1, "\u56fe\u7247\u5df2\u4fdd\u5b58\u5230 Download \u6587\u4ef6\u5939"

    goto :goto_174

    :cond_172
    const-string p1, "\u4fdd\u5b58\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    .line 435
    :goto_174
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2

    :catch_178
    move-exception p1

    const-string p2, "base64 \u89e3\u7801\u5931\u8d25"

    .line 388
    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "\u56fe\u7247\u6570\u636e\u89e3\u6790\u5931\u8d25"

    .line 389
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2

    :cond_184
    :goto_184
    const-string p1, "\u56fe\u7247\u6570\u636e\u4e3a\u7a7a"

    .line 361
    invoke-direct {p0, v2, p1}, Lcom/deepseek/chat/MainActivity;->notifySaveResult(ZLjava/lang/String;)V

    return v2
.end method

.method private setupStatusBar()V
    .registers 3

    .line 213
    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 214
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v1, -0x80000000

    .line 215
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const-string v1, "#FFFFFF"

    .line 217
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 220
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x2000

    .line 221
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private startSafely(Landroid/content/Intent;)Z
    .registers 5

    .line 157
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p1, 0x1

    return p1

    :catch_5
    move-exception v0

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u542f\u52a8\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DeepSeekChat"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public diagLog(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_20

    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.__DFY_DIAG__&&window.__DFY_DIAG__("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ");"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_1f} :catch_20

    goto :goto_20

    :catch_20
    :cond_20
    :goto_20
    return-void
.end method

.method public flushPendingShare()V
    .registers 4

    invoke-static {}, Lcom/deepseek/chat/ShareHelper;->buildJs()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_e

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_e
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    .line 562
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_50

    .line 564
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    if-nez p1, :cond_c

    return-void

    :cond_c
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_48

    if-eqz p3, :cond_48

    .line 567
    invoke-virtual {p3}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_23

    const/4 p3, 0x1

    new-array p3, p3, [Landroid/net/Uri;

    .line 569
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    aput-object p1, p3, p2

    goto :goto_49

    .line 570
    :cond_23
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p1

    if-eqz p1, :cond_48

    .line 571
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    .line 572
    new-array v1, p1, [Landroid/net/Uri;

    :goto_33
    if-ge p2, p1, :cond_46

    .line 574
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    aput-object v2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_33

    :cond_46
    move-object p3, v1

    goto :goto_49

    :cond_48
    move-object p3, v0

    .line 578
    :goto_49
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 579
    iput-object v0, p0, Lcom/deepseek/chat/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    :cond_50
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 167
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/deepseek/chat/SecGuard;->init(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->bindActivity(Landroid/app/Activity;)V

    .line 170
    new-instance p1, Lcom/deepseek/chat/LocalProxy;

    invoke-direct {p1}, Lcom/deepseek/chat/LocalProxy;-><init>()V

    iput-object p1, p0, Lcom/deepseek/chat/MainActivity;->localProxy:Lcom/deepseek/chat/LocalProxy;

    .line 171
    invoke-virtual {p1}, Lcom/deepseek/chat/LocalProxy;->start()V

    .line 173
    invoke-direct {p0}, Lcom/deepseek/chat/MainActivity;->setupStatusBar()V

    .line 175
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    .line 176
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 177
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-virtual {p0, p1}, Lcom/deepseek/chat/MainActivity;->setContentView(Landroid/view/View;)V

    .line 182
    invoke-direct {p0}, Lcom/deepseek/chat/MainActivity;->configureWebView()V

    .line 183
    invoke-direct {p0}, Lcom/deepseek/chat/MainActivity;->requestMediaPermissions()V

    invoke-direct {p0}, Lcom/deepseek/chat/MainActivity;->requestNotifyPermission()V

    invoke-static {p0}, Lcom/deepseek/chat/KeepAlive;->askBatteryOnce(Landroid/content/Context;)V

    .line 184
    invoke-direct {p0}, Lcom/deepseek/chat/MainActivity;->loadPage()V

    invoke-static {p0}, Lcom/deepseek/chat/ShareHelper;->captureIntent(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 612
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->localProxy:Lcom/deepseek/chat/LocalProxy;

    if-eqz v0, :cond_7

    .line 613
    invoke-virtual {v0}, Lcom/deepseek/chat/LocalProxy;->stop()V

    .line 615
    :cond_7
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_e

    .line 616
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 618
    :cond_e
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_12

    .line 603
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 604
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    const/4 p1, 0x1

    return p1

    .line 607
    :cond_12
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/deepseek/chat/ShareHelper;->captureIntent(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lcom/deepseek/chat/MainActivity;->flushPendingShare()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 6

    .line 585
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x3ea

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_1d

    .line 587
    array-length p1, p3

    if-lez p1, :cond_11

    aget p1, p3, v1

    if-nez p1, :cond_11

    move v1, v0

    :cond_11
    if-nez v1, :cond_34

    const-string p1, "\u672a\u6388\u4e88\u5b58\u50a8\u6743\u9650\uff0c\u56fe\u7247\u5c06\u65e0\u6cd5\u4fdd\u5b58\u5230 Download"

    .line 590
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_34

    :cond_1d
    const/16 p2, 0x3eb

    if-ne p1, p2, :cond_34

    .line 593
    array-length p1, p3

    if-lez p1, :cond_29

    aget p1, p3, v1

    if-nez p1, :cond_29

    move v1, v0

    :cond_29
    if-nez v1, :cond_34

    const-string p1, "\u672a\u6388\u4e88\u56fe\u7247/\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\uff0c\u4ecd\u53ef\u901a\u8fc7\u7cfb\u7edf\u9009\u62e9\u5668\u6dfb\u52a0\u9644\u4ef6"

    .line 596
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_34
    :goto_34
    return-void
.end method
