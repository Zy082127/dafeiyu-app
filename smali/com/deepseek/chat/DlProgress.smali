.class public final Lcom/deepseek/chat/DlProgress;
.super Ljava/lang/Object;
.source "DlProgress.java"


# static fields
.field private static final CH_ID:Ljava/lang/String; = "dfy_dl_progress"

.field private static final NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile actRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0xc1c

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/deepseek/chat/DlProgress;->NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindActivity(Landroid/app/Activity;)V
    .registers 2

    .line 28
    if-eqz p0, :cond_9

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/deepseek/chat/DlProgress;->actRef:Ljava/lang/ref/WeakReference;

    .line 29
    :cond_9
    return-void
.end method

.method private static builder(Landroid/content/Context;)Landroid/app/Notification$Builder;
    .registers 3

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    .line 64
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "dfy_dl_progress"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_13

    .line 65
    :cond_e
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 66
    :goto_13
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 67
    if-nez p0, :cond_1e

    const p0, 0x1080081

    .line 68
    :cond_1e
    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 69
    return-object v0
.end method

.method public static copyWithProgress(Landroid/content/Context;Ljava/net/HttpURLConnection;Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    invoke-static {v1, v2}, Lcom/deepseek/chat/DlProgress;->start(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 132
    if-eqz p1, :cond_f

    invoke-virtual/range {p1 .. p1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v4

    goto :goto_11

    :cond_f
    const-wide/16 v4, -0x1

    .line 133
    :goto_11
    const v0, 0x8000

    new-array v0, v0, [B

    .line 134
    nop

    .line 135
    const-wide/16 v6, 0x0

    move-wide v8, v6

    move-wide v10, v8

    .line 138
    :goto_1b
    move-object/from16 v12, p2

    :try_start_1d
    invoke-virtual {v12, v0}, Ljava/io/InputStream;->read([B)I

    move-result v13

    if-lez v13, :cond_a3

    .line 139
    const/4 v14, 0x0

    move-object/from16 v15, p3

    invoke-virtual {v15, v0, v14, v13}, Ljava/io/OutputStream;->write([BII)V

    .line 140
    int-to-long v13, v13

    add-long/2addr v8, v13

    .line 141
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 142
    sub-long v16, v13, v10

    const-wide/16 v18, 0x15e

    cmp-long v16, v16, v18

    if-ltz v16, :cond_9b

    .line 143
    nop

    .line 144
    cmp-long v10, v4, v6

    if-lez v10, :cond_7c

    .line 145
    const-wide/16 v10, 0x64

    mul-long/2addr v10, v8

    div-long/2addr v10, v4

    const-wide/16 v6, 0x63

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 146
    invoke-static {v8, v9}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v5}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v0

    const-string v0, "\u4e0b\u8f7d\u4e2d "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, "% \u00b7 "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " / "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v3, v2, v6, v0}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 147
    goto :goto_99

    .line 148
    :cond_7c
    move-object/from16 v18, v0

    invoke-static {v8, v9}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u4e0b\u8f7d\u4e2d \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, -0x1

    invoke-static {v1, v3, v2, v6, v0}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 151
    :goto_99
    move-wide v10, v13

    goto :goto_9d

    .line 142
    :cond_9b
    move-object/from16 v18, v0

    .line 151
    :goto_9d
    move-object/from16 v0, v18

    const-wide/16 v6, 0x0

    goto/16 :goto_1b

    .line 152
    :cond_a3
    invoke-static {v8, v9}, Lcom/deepseek/chat/DlProgress;->fmtMB(J)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e0b\u8f7d\u5b8c\u6210 \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v3, v2, v0}, Lcom/deepseek/chat/DlProgress;->done(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_bd} :catch_bf

    .line 156
    nop

    .line 157
    return-void

    .line 153
    :catch_bf
    move-exception v0

    .line 154
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_cb

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    goto :goto_cd

    :cond_cb
    const-string v4, "\u7f51\u7edc\u4e2d\u65ad"

    :goto_cd
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v2, v4}, Lcom/deepseek/chat/DlProgress;->fail(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 155
    throw v0
.end method

.method public static done(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 97
    if-nez p0, :cond_3

    return-void

    .line 99
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->ensureChannel(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 100
    if-nez v0, :cond_a

    return-void

    .line 101
    :cond_a
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->builder(Landroid/content/Context;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 102
    if-eqz p2, :cond_11

    goto :goto_13

    :cond_11
    const-string p2, "\u4e0b\u8f7d\u5b8c\u6210"

    :goto_13
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 103
    if-eqz p3, :cond_1a

    goto :goto_1c

    :cond_1a
    const-string p3, "\u5df2\u4fdd\u5b58\u5230\u624b\u673a\u76f8\u518c"

    :goto_1c
    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 104
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 105
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 106
    invoke-virtual {p0, p2, p2, p2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 107
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_36

    goto :goto_37

    .line 108
    :catchall_36
    move-exception p0

    :goto_37
    nop

    .line 109
    return-void
.end method

.method private static ensureChannel(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 5

    .line 49
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 50
    if-eqz p0, :cond_30

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_30

    .line 51
    const-string v0, "dfy_dl_progress"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_30

    .line 52
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u89c6\u9891\u4e0b\u8f7d\u8fdb\u5ea6"

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 53
    const-string v0, "\u663e\u793a\u89c6\u9891\u4e0e\u52a8\u56fe\u4e0b\u8f7d\u53ca\u5408\u5e76\u8fdb\u5ea6"

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 54
    const/4 v0, 0x0

    invoke-virtual {v1, v0, v0}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 55
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 56
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 59
    :cond_30
    return-object p0
.end method

.method public static fail(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 112
    if-nez p0, :cond_3

    return-void

    .line 114
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->ensureChannel(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 115
    if-nez v0, :cond_a

    return-void

    .line 116
    :cond_a
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->builder(Landroid/content/Context;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 117
    if-eqz p2, :cond_11

    goto :goto_13

    :cond_11
    const-string p2, "\u4e0b\u8f7d\u5931\u8d25"

    :goto_13
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 118
    if-eqz p3, :cond_1a

    goto :goto_1c

    :cond_1a
    const-string p3, "\u4e0b\u8f7d\u51fa\u9519"

    :goto_1c
    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 119
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 120
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 121
    invoke-virtual {p0, p2, p2, p2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 122
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_36

    goto :goto_37

    .line 123
    :catchall_36
    move-exception p0

    :goto_37
    nop

    .line 124
    return-void
.end method

.method public static fmtMB(J)Ljava/lang/String;
    .registers 5

    .line 127
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static requestPermIfNeeded(Landroid/content/Context;)V
    .registers 3

    .line 32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3c

    if-nez p0, :cond_9

    goto :goto_3c

    .line 33
    :cond_9
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_12

    return-void

    .line 34
    :cond_12
    sget-object p0, Lcom/deepseek/chat/DlProgress;->actRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_1f

    sget-object p0, Lcom/deepseek/chat/DlProgress;->actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    .line 35
    :goto_20
    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_3b

    .line 36
    :cond_29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/deepseek/chat/DlProgress$1;

    invoke-direct {v1, p0}, Lcom/deepseek/chat/DlProgress$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 46
    return-void

    .line 35
    :cond_3b
    :goto_3b
    return-void

    .line 32
    :cond_3c
    :goto_3c
    return-void
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    .line 73
    sget-object v0, Lcom/deepseek/chat/DlProgress;->NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 74
    if-nez p0, :cond_9

    return v0

    .line 75
    :cond_9
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->requestPermIfNeeded(Landroid/content/Context;)V

    .line 76
    const/4 v1, -0x1

    const-string v2, "\u51c6\u5907\u4e0b\u8f7d\u2026"

    invoke-static {p0, v0, p1, v1, v2}, Lcom/deepseek/chat/DlProgress;->update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V

    .line 77
    return v0
.end method

.method public static update(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;)V
    .registers 7

    .line 81
    if-nez p0, :cond_3

    return-void

    .line 83
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->ensureChannel(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 84
    if-nez v0, :cond_a

    return-void

    .line 85
    :cond_a
    invoke-static {p0}, Lcom/deepseek/chat/DlProgress;->builder(Landroid/content/Context;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 86
    if-eqz p2, :cond_11

    goto :goto_13

    :cond_11
    const-string p2, "\u5927\u80a5\u9c7c\u4e0b\u8f7d"

    :goto_13
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 87
    if-eqz p4, :cond_1a

    goto :goto_1c

    :cond_1a
    const-string p4, "\u4e0b\u8f7d\u4e2d\u2026"

    :goto_1c
    invoke-virtual {p0, p4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 88
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 89
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 90
    const/4 p4, 0x0

    const/16 v1, 0x64

    if-gez p3, :cond_32

    invoke-virtual {p0, v1, p4, p2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_3d

    .line 91
    :cond_32
    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, v1, p2, p4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 92
    :goto_3d
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_45

    goto :goto_46

    .line 93
    :catchall_45
    move-exception p0

    :goto_46
    nop

    .line 94
    return-void
.end method
