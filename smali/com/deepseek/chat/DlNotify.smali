.class public Lcom/deepseek/chat/DlNotify;
.super Ljava/lang/Object;
.source "DlNotify.java"


# static fields
.field private static volatile ACTIVE:Z = false

.field private static final CHANNEL:Ljava/lang/String; = "dfy_dl"

.field private static final ID:I = 0x3e9


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ensure(Landroid/content/Context;)V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_21

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_21

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "dfy_dl"

    const-string v3, "\u89c6\u9891\u4e0b\u8f7d"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_21
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)V
    .registers 10

    if-nez p0, :cond_8b

    if-nez p1, :cond_8b

    const-string v0, "\u5f00\u59cb\u4e0b\u8f7d\u89c6\u9891"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    sput-boolean v0, Lcom/deepseek/chat/DlNotify;->ACTIVE:Z

    goto :goto_14

    :cond_10
    sget-boolean v0, Lcom/deepseek/chat/DlNotify;->ACTIVE:Z

    if-nez v0, :cond_8b

    :goto_14
    :try_start_14
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_8a

    invoke-static {p0}, Lcom/deepseek/chat/DlNotify;->ensure(Landroid/content/Context;)V

    const/4 v2, 0x1

    const-string v3, "\u5df2\u4fdd\u5b58"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2b

    const/4 v2, 0x0

    :cond_2b
    const-string v3, "\u5931\u8d25"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_34

    const/4 v2, 0x0

    :cond_34
    const-string v3, "\u65e0\u6548"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3d

    const/4 v2, 0x0

    :cond_3d
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge v3, v4, :cond_4b

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v3, "dfy_dl"

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_50

    :cond_4b
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_50
    sget v3, Landroid/R$drawable;->stat_sys_download:I

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "\u5927\u80a5\u9c7c \u00b7 \u89c6\u9891\u4e0b\u8f7d"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    xor-int/lit8 v3, v2, 0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    if-eqz v2, :cond_78

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v4, v5}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object v1

    :cond_78
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    const v3, 0x3e9

    invoke-virtual {v0, v3, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    if-eqz v2, :cond_8a

    const/4 v0, 0x0

    sput-boolean v0, Lcom/deepseek/chat/DlNotify;->ACTIVE:Z

    invoke-static {}, Lcom/deepseek/chat/KeepAlive;->end()V
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_8a} :catch_8b

    :cond_8a
    goto :goto_8b

    :catch_8b
    :cond_8b
    :goto_8b
    return-void
.end method
