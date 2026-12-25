.class public Lcom/deepseek/chat/MainActivity$NativeBridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/deepseek/chat/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NativeBridge"
.end annotation


# instance fields
.field private final port:I

.field final synthetic this$0:Lcom/deepseek/chat/MainActivity;


# direct methods
.method constructor <init>(Lcom/deepseek/chat/MainActivity;I)V
    .registers 3

    .line 55
    iput-object p1, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput p2, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->port:I

    return-void
.end method


# virtual methods
.method public downloadDash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2, p3}, Lcom/deepseek/chat/DashMuxer;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public downloadGif(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/deepseek/chat/GifExporter;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public downloadVideo(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public enabled()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    return v0
.end method

.method public openUrl(Ljava/lang/String;)Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_10

    .line 99
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_10

    .line 102
    :cond_9
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1}, Lcom/deepseek/chat/MainActivity;->-$$Nest$mopenInBrowser(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_10
    :goto_10
    const/4 p1, 0x0

    return p1
.end method

.method public proxyPort()I
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 61
    iget v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->port:I

    return v0
.end method

.method public getSecret(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1}, Lcom/deepseek/chat/SecGuard;->getSecret(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setSecret(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/deepseek/chat/SecGuard;->putSecret(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public proxyToken()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget-object v0, Lcom/deepseek/chat/LocalProxy;->TOKEN:Ljava/lang/String;

    return-object v0
.end method

.method public saveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2, p3}, Lcom/deepseek/chat/MainActivity;->-$$Nest$msaveFileToDownloads(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public saveImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1, p2, p3}, Lcom/deepseek/chat/MainActivity;->-$$Nest$msaveImageToDownloads(Lcom/deepseek/chat/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public shareText(Ljava/lang/String;)Z
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/deepseek/chat/MainActivity$NativeBridge;->this$0:Lcom/deepseek/chat/MainActivity;

    invoke-static {v0, p1}, Lcom/deepseek/chat/ShareHelper;->shareText(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
