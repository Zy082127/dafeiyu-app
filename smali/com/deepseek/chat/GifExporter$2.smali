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


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/deepseek/chat/GifExporter$2;->val$mp4Url:Ljava/lang/String;

    iput-object p3, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 49
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 51
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dfy_g_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ".mp4"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    new-instance v4, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".gif"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    :try_start_44
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$2;->val$mp4Url:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smdownloadMp4(Ljava/lang/String;Ljava/io/File;)V

    .line 55
    invoke-static {v3, v4}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smmp4ToGif(Ljava/io/File;Ljava/io/File;)V

    .line 56
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    invoke-static {v0, v4, v1}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smsaveGif(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$gifName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u4fdd\u5b58 GIF \u5230\u76f8\u518c\uff1a"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6d
    .catchall {:try_start_44 .. :try_end_6d} :catchall_6e

    goto :goto_9a

    .line 58
    :catchall_6e
    move-exception v0

    .line 59
    :try_start_6f
    iget-object v1, p0, Lcom/deepseek/chat/GifExporter$2;->val$app:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7c

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_84

    :cond_7c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_84
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GIF \u8f6c\u6362\u5931\u8d25\uff1a"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/deepseek/chat/GifExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_9a
    .catchall {:try_start_6f .. :try_end_9a} :catchall_a2

    .line 61
    :goto_9a
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 62
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 63
    nop

    .line 64
    return-void

    .line 61
    :catchall_a2
    move-exception v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 62
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 63
    throw v0
.end method
