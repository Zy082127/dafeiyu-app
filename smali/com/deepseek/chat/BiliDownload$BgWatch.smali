.class public Lcom/deepseek/chat/BiliDownload$BgWatch;
.super Ljava/lang/Thread;
.source "BiliDownload.java"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final id:J

.field private final name:Ljava/lang/String;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->ctx:Landroid/content/Context;

    iput-wide p2, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->id:J

    iput-object p4, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->url:Ljava/lang/String;

    iput-object p5, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    :try_start_0
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_7

    :catch_6
    return-void

    :goto_7
    iget-object v0, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->ctx:Landroid/content/Context;

    const-string v1, "download"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    if-nez v0, :cond_90

    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    iget-wide v4, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->id:J

    aput-wide v4, v2, v3

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_90

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_8d

    const-string v3, "status"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const-string v4, "bytes_so_far"

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    iget-object v9, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->ctx:Landroid/content/Context;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u2462 5\u79d2\u540e status="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " bytes="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/deepseek/chat/BiliDownload;->diag(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v3, 0x10

    if-ne v5, v3, :cond_69

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I

    goto :goto_76

    :cond_69
    const/4 v3, 0x1

    if-ne v5, v3, :cond_85

    const-wide/16 v3, 0x0

    cmp-long v8, v6, v3

    if-nez v8, :cond_85

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I

    goto :goto_76

    :goto_76
    iget-object v3, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->url:Ljava/lang/String;

    iget-object v5, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->name:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/deepseek/chat/BiliDownload;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    const-string v4, "\u7cfb\u7edf\u4e0b\u8f7d\u5668\u6ca1\u8dd1\u8d77\u6765\uff0c\u5df2\u6539\u7528\u5e94\u7528\u5185\u4e0b\u8f7d"

    invoke-static {v3, v4}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_85
    iget-object v3, p0, Lcom/deepseek/chat/BiliDownload$BgWatch;->ctx:Landroid/content/Context;

    const-string v4, "\u5df2\u5728\u540e\u53f0\u4e0b\u8f7d\uff0c\u901a\u77e5\u680f\u53ef\u67e5\u770b\u8fdb\u5ea6"

    invoke-static {v3, v4}, Lcom/deepseek/chat/BiliDownload;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_8d
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_90
    return-void
.end method
