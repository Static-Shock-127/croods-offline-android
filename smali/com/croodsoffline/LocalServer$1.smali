.class Lcom/croodsoffline/LocalServer$1;
.super Ljava/lang/Thread;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/LocalServer;->begin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/croodsoffline/LocalServer;


# direct methods
.method constructor <init>(Lcom/croodsoffline/LocalServer;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 183
    iput-object p1, p0, Lcom/croodsoffline/LocalServer$1;->this$0:Lcom/croodsoffline/LocalServer;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 184
    iget-object v0, p0, Lcom/croodsoffline/LocalServer$1;->this$0:Lcom/croodsoffline/LocalServer;

    # invokes: Lcom/croodsoffline/LocalServer;->acceptLoop()V
    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->access$000(Lcom/croodsoffline/LocalServer;)V

    return-void
.end method
