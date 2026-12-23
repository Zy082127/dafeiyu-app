.class final Lcom/deepseek/chat/KeepAlive$2;
.super Ljava/lang/Object;
.source "KeepAlive.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    invoke-static {}, Lcom/deepseek/chat/KeepAlive;->removeNow()V

    return-void
.end method
