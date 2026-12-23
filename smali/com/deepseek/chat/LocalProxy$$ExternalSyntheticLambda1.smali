.class public final synthetic Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/deepseek/chat/LocalProxy;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Lcom/deepseek/chat/LocalProxy;Ljava/net/Socket;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;->f$0:Lcom/deepseek/chat/LocalProxy;

    iput-object p2, p0, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;->f$0:Lcom/deepseek/chat/LocalProxy;

    iget-object v1, p0, Lcom/deepseek/chat/LocalProxy$$ExternalSyntheticLambda1;->f$1:Ljava/net/Socket;

    invoke-static {v0, v1}, Lcom/deepseek/chat/LocalProxy;->$r8$lambda$rVAx_loFLpFdFMit_KtlDztx5Go(Lcom/deepseek/chat/LocalProxy;Ljava/net/Socket;)V

    return-void
.end method
