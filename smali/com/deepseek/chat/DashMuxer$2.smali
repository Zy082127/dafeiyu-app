.class Lcom/deepseek/chat/DashMuxer$2;
.super Ljava/lang/Object;
.source "DashMuxer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/deepseek/chat/DashMuxer;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$audioUrls:Ljava/lang/String;

.field final synthetic val$safeName:Ljava/lang/String;

.field final synthetic val$videoUrls:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/deepseek/chat/DashMuxer$2;->val$videoUrls:Ljava/lang/String;

    iput-object p3, p0, Lcom/deepseek/chat/DashMuxer$2;->val$audioUrls:Ljava/lang/String;

    iput-object p4, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 49
    const-string v0, "\\n"

    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 51
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dfy_v_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".m4s"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    new-instance v5, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dfy_a_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dfy_o_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".mp4"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    :try_start_64
    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$videoUrls:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smdownloadAny([Ljava/lang/String;Ljava/io/File;)V

    .line 56
    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$audioUrls:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smdownloadAny([Ljava/lang/String;Ljava/io/File;)V

    .line 57
    invoke-static {v4, v5, v6}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smmux(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V

    .line 58
    iget-object v0, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_86

    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    goto :goto_99

    :cond_86
    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_99
    invoke-static {v0, v6, v1}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smsaveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u4fdd\u5b58\u5230 DCIM/bili\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_b6
    .catchall {:try_start_64 .. :try_end_b6} :catchall_b7

    goto :goto_e3

    .line 60
    :catchall_b7
    move-exception v0

    .line 61
    :try_start_b8
    iget-object v1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_cd

    :cond_c5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_cd
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9ad8\u6e05\u5408\u5e76\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_e3
    .catchall {:try_start_b8 .. :try_end_e3} :catchall_ee

    .line 63
    :goto_e3
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 64
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 65
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 66
    nop

    .line 67
    return-void

    .line 63
    :catchall_ee
    move-exception v0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 64
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 65
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 66
    throw v0
.end method
