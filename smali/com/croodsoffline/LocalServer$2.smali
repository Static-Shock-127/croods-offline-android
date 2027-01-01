.class Lcom/croodsoffline/LocalServer$2;
.super Ljava/lang/Thread;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/LocalServer;->acceptLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/croodsoffline/LocalServer;

.field final synthetic val$c:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lcom/croodsoffline/LocalServer;Ljava/lang/String;Ljava/net/Socket;)V
    .registers 4

    .prologue
    .line 200
    iput-object p1, p0, Lcom/croodsoffline/LocalServer$2;->this$0:Lcom/croodsoffline/LocalServer;

    iput-object p3, p0, Lcom/croodsoffline/LocalServer$2;->val$c:Ljava/net/Socket;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 201
    iget-object v0, p0, Lcom/croodsoffline/LocalServer$2;->this$0:Lcom/croodsoffline/LocalServer;

    iget-object v1, p0, Lcom/croodsoffline/LocalServer$2;->val$c:Ljava/net/Socket;

    # invokes: Lcom/croodsoffline/LocalServer;->serve(Ljava/net/Socket;)V
    invoke-static {v0, v1}, Lcom/croodsoffline/LocalServer;->access$100(Lcom/croodsoffline/LocalServer;Ljava/net/Socket;)V

    return-void
.end method
