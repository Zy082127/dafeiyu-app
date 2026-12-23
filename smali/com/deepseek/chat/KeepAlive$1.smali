.class final Lcom/deepseek/chat/KeepAlive$1;
.super Ljava/lang/Object;
.source "KeepAlive.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/deepseek/chat/KeepAlive$1;->val$ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/deepseek/chat/KeepAlive$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/deepseek/chat/KeepAlive;->overlayNow(Landroid/content/Context;)V

    return-void
.end method
