.class Lcom/deepseek/chat/MainActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/deepseek/chat/MainActivity;->configureWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/deepseek/chat/MainActivity;


# direct methods
.method constructor <init>(Lcom/deepseek/chat/MainActivity;)V
    .registers 2

    .line 334
    iput-object p1, p0, Lcom/deepseek/chat/MainActivity$2;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 339
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity$2;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {p1, p2}, Lcom/deepseek/chat/MainActivity;->-$$Nest$fputfilePathCallback(Lcom/deepseek/chat/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 341
    :try_start_5
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->createIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/*"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_dfy_keep_type

    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    :cond_dfy_keep_type
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_dfy_single

    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_dfy_single
    .line 342
    iget-object p2, p0, Lcom/deepseek/chat/MainActivity$2;->this$0:Lcom/deepseek/chat/MainActivity;

    const/16 p3, 0x3e9

    invoke-virtual {p2, p1, p3}, Lcom/deepseek/chat/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_12

    const/4 p1, 0x1

    return p1

    .line 345
    :catch_12
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity$2;->this$0:Lcom/deepseek/chat/MainActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/deepseek/chat/MainActivity;->-$$Nest$fputfilePathCallback(Lcom/deepseek/chat/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 346
    iget-object p1, p0, Lcom/deepseek/chat/MainActivity$2;->this$0:Lcom/deepseek/chat/MainActivity;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return p3
.end method
