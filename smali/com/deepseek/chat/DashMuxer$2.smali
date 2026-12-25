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

.field final synthetic val$nid:I

.field final synthetic val$safeName:Ljava/lang/String;

.field final synthetic val$videoUrls:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iput p2, p0, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iput-object p3, p0, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    iput-object p4, p0, Lcom/deepseek/chat/DashMuxer$2;->val$videoUrls:Ljava/lang/String;

    iput-object p5, p0, Lcom/deepseek/chat/DashMuxer$2;->val$audioUrls:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 24

    .line 50
    move-object/from16 v1, p0

    const-string v2, "\u9ad8\u6e05\u5408\u5e76\u5931\u8d25\uff1a"

    const-string v0, "\\n"

    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    .line 51
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 52
    new-instance v14, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dfy_v_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".m4s"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v14, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    new-instance v15, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dfy_a_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v15, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    new-instance v13, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dfy_o_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".mp4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v13, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    :try_start_68
    iget-object v6, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v7, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v8, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$videoUrls:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const-string v3, "\u4e0b\u8f7d\u89c6\u9891\u8f68"
    :try_end_76
    .catchall {:try_start_68 .. :try_end_76} :catchall_11f

    const/4 v11, 0x0

    const/16 v12, 0x46

    move-object v10, v14

    move-object v4, v13

    move-object v13, v3

    :try_start_7c
    invoke-static/range {v6 .. v13}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smdownloadAny(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V

    .line 57
    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v6, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v7, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    iget-object v8, v1, Lcom/deepseek/chat/DashMuxer$2;->val$audioUrls:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v18

    const-string v22, "\u4e0b\u8f7d\u97f3\u9891\u8f68"
    :try_end_8d
    .catchall {:try_start_7c .. :try_end_8d} :catchall_11d

    const/16 v20, 0x46

    const/16 v21, 0x55

    move-object v8, v15

    move-object v15, v3

    move/from16 v16, v6

    move-object/from16 v17, v7

    move-object/from16 v19, v8

    :try_start_99
    invoke-static/range {v15 .. v22}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smdownloadAny(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;Ljava/io/File;IILjava/lang/String;)V

    .line 58
    iget-object v0, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v6, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    const-string v7, "\u6b63\u5728\u65e0\u635f\u5408\u5e76 1080P \u97f3\u89c6\u9891\u2026"

    const/16 v9, 0x58

    invoke-static {v0, v3, v6, v9, v7}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 59
    invoke-static {v14, v8, v4}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smmux(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V

    .line 60
    iget-object v0, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v6, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    const-string v7, "\u6b63\u5728\u4fdd\u5b58\u5230\u76f8\u518c DCIM/bili\u2026"

    const/16 v9, 0x60

    invoke-static {v0, v3, v6, v9, v7}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 61
    iget-object v0, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c6

    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    goto :goto_d9

    :cond_c6
    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_d9
    invoke-static {v0, v4, v3}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smsaveToDcimBili(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 62
    iget-object v0, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v5, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5df2\u4fdd\u5b58\u5230 DCIM/bili \u00b7 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v3, v5, v6}, Lcom/deepseek/chat/DlProgress;->done(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 63
    iget-object v0, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u4fdd\u5b58\u5230 DCIM/bili\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_11a
    .catchall {:try_start_99 .. :try_end_11a} :catchall_11b

    goto :goto_165

    .line 64
    :catchall_11b
    move-exception v0

    goto :goto_122

    :catchall_11d
    move-exception v0

    goto :goto_121

    :catchall_11f
    move-exception v0

    move-object v4, v13

    :goto_121
    move-object v8, v15

    .line 65
    :goto_122
    :try_start_122
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_12d

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_135

    :cond_12d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 66
    :goto_135
    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    iget v5, v1, Lcom/deepseek/chat/DashMuxer$2;->val$nid:I

    iget-object v6, v1, Lcom/deepseek/chat/DashMuxer$2;->val$safeName:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v5, v6, v7}, Lcom/deepseek/chat/DlProgress;->fail(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v3, v1, Lcom/deepseek/chat/DashMuxer$2;->val$app:Landroid/content/Context;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/deepseek/chat/DashMuxer;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_165
    .catchall {:try_start_122 .. :try_end_165} :catchall_170

    .line 69
    :goto_165
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 70
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 71
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 72
    nop

    .line 73
    return-void

    .line 69
    :catchall_170
    move-exception v0

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 70
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 71
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 72
    throw v0
.end method
