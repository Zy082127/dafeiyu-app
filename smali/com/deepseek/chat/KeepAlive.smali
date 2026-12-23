.class public Lcom/deepseek/chat/KeepAlive;
.super Ljava/lang/Object;
.source "KeepAlive.java"


# static fields
.field private static ov:Landroid/view/View;

.field private static wl:Landroid/os/PowerManager$WakeLock;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static askBattery(Landroid/content/Context;)V
    .registers 6

    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_39

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v3, v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_38} :catch_39

    goto :goto_39

    :catch_39
    :cond_39
    :goto_39
    return-void
.end method

.method public static askBatteryOnce(Landroid/content/Context;)V
    .registers 5

    :try_start_0
    const-string v0, "dfy_pref"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "batt_asked"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Edit;

    move-result-object v0

    const-string v1, "batt_asked"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Edit;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Edit;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Edit;->apply()V

    invoke-static {p0}, Lcom/deepseek/chat/KeepAlive;->askBattery(Landroid/content/Context;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_22

    goto :goto_22

    :catch_22
    :cond_22
    :goto_22
    return-void
.end method

.method public static begin(Landroid/content/Context;)V
    .registers 7

    if-nez p0, :cond_25

    :try_start_2
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_21

    const/4 v1, 0x1

    const-string v2, "dfy:download"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    const-wide/32 v3, 0x927c0

    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    sput-object v0, Lcom/deepseek/chat/KeepAlive;->wl:Landroid/os/PowerManager$WakeLock;

    :cond_21
    invoke-static {p0}, Lcom/deepseek/chat/KeepAlive;->overlay(Landroid/content/Context;)V
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_24} :catch_25

    goto :goto_25

    :catch_25
    :cond_25
    :goto_25
    return-void
.end method

.method public static end()V
    .registers 2

    :try_start_0
    sget-object v0, Lcom/deepseek/chat/KeepAlive;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v1, 0x0

    sput-object v1, Lcom/deepseek/chat/KeepAlive;->wl:Landroid/os/PowerManager$WakeLock;

    :cond_a
    invoke-static {}, Lcom/deepseek/chat/KeepAlive;->remove()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    return-void
.end method

.method public static overlay(Landroid/content/Context;)V
    .registers 3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1c

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/deepseek/chat/KeepAlive$1;

    invoke-direct {v1, p0}, Lcom/deepseek/chat/KeepAlive$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1c
    invoke-static {p0}, Lcom/deepseek/chat/KeepAlive;->overlayNow(Landroid/content/Context;)V

    return-void
.end method

.method public static overlayNow(Landroid/content/Context;)V
    .registers 9

    sget-object v0, Lcom/deepseek/chat/KeepAlive;->ov:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3a

    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-nez v0, :cond_3a

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    if-ge v5, v6, :cond_23

    const/16 v5, 0x7f6

    goto :goto_25

    :cond_23
    const/16 v5, 0x7d2

    :goto_25
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v6, 0x18

    const/4 v7, -0x3

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v3, 0x33

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v1, Lcom/deepseek/chat/KeepAlive;->ov:Landroid/view/View;

    sput-object v0, Lcom/deepseek/chat/KeepAlive;->wm:Landroid/view/WindowManager;

    :cond_3a
    return-void
.end method

.method public static remove()V
    .registers 2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1c

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/deepseek/chat/KeepAlive$2;

    invoke-direct {v1}, Lcom/deepseek/chat/KeepAlive$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1c
    invoke-static {}, Lcom/deepseek/chat/KeepAlive;->removeNow()V

    return-void
.end method

.method public static removeNow()V
    .registers 2

    :try_start_0
    sget-object v0, Lcom/deepseek/chat/KeepAlive;->ov:Landroid/view/View;

    if-eqz v0, :cond_10

    sget-object v1, Lcom/deepseek/chat/KeepAlive;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_b

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_b
    const/4 v1, 0x0

    sput-object v1, Lcom/deepseek/chat/KeepAlive;->ov:Landroid/view/View;

    sput-object v1, Lcom/deepseek/chat/KeepAlive;->wm:Landroid/view/WindowManager;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_11

    :cond_10
    return-void

    :catch_11
    return-void
.end method
