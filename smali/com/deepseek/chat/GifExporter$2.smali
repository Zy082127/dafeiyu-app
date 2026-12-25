.class Lcom/deepseek/chat/GifExporter$2;
.super Ljava/lang/Object;
.source "GifExporter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/deepseek/chat/GifExporter;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$gifName:Ljava/lang/String;

.field final synthetic val$mp4Url:Ljava/lang/String;

.field final synthetic val$nid:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iput p2, p0, Lcom/deepseek/chat/GifExporter$2;->val$nid:I

    iput-object p3, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    iput-object p4, p0, Lcom/deepseek/chat/GifExporter$2;->val$mp4Url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 50
    const-string v0, "GIF \u8f6c\u6362\u5931\u8d25\uff1a"

    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 51
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 52
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dfy_g_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".mp4"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    new-instance v5, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".gif"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    :try_start_46
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$nid:I

    iget-object v3, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    const-string v6, "\u6b63\u5728\u4e0b\u8f7d\u539f\u89c6\u9891\u2026"

    const/16 v7, 0xf

    invoke-static {v1, v2, v3, v7, v6}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 56
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$mp4Url:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smdownloadMp4(Ljava/lang/String;Ljava/io/File;)V

    .line 57
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$nid:I

    iget-object v3, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smmp4ToGif(Landroid/content/Context;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)V

    .line 58
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    invoke-static {v1, v5, v2}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smsaveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 59
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$nid:I

    iget-object v3, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5df2\u4fdd\u5b58 GIF \u5230\u76f8\u518c \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v2, v3, v6}, Lcom/deepseek/chat/DlProgress;->done(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 60
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u4fdd\u5b58 GIF \u5230\u76f8\u518c\uff1a"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_a6
    .catchall {:try_start_46 .. :try_end_a6} :catchall_a7

    goto :goto_eb

    .line 61
    :catchall_a7
    move-exception v1

    .line 62
    :try_start_a8
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b3

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_bb

    :cond_b3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 63
    :goto_bb
    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget v3, p0, Lcom/deepseek/chat/GifExporter$2;->val$nid:I

    iget-object v6, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v3, v6, v7}, Lcom/deepseek/chat/DlProgress;->fail(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 64
    iget-object v2, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_eb
    .catchall {:try_start_a8 .. :try_end_eb} :catchall_f3

    .line 66
    :goto_eb
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 67
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 68
    nop

    .line 69
    return-void

    .line 66
    :catchall_f3
    move-exception v0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 67
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 68
    throw v0
.end method
