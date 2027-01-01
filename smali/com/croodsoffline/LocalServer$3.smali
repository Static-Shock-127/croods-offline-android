.class Lcom/croodsoffline/LocalServer$3;
.super Ljava/lang/Object;
.source "LocalServer.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/LocalServer;->installGuard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 216
    iput-object p1, p0, Lcom/croodsoffline/LocalServer$3;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    .prologue
    .line 218
    # invokes: Lcom/croodsoffline/LocalServer;->recordCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    invoke-static {p1, p2}, Lcom/croodsoffline/LocalServer;->access$200(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 219
    const-string v0, "main"

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    # invokes: Lcom/croodsoffline/LocalServer;->hasSecurityException(Ljava/lang/Throwable;)Z
    invoke-static {p2}, Lcom/croodsoffline/LocalServer;->access$300(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ignored SecurityException on thread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->access$400(Ljava/lang/String;)V

    .line 226
    :cond_39
    :goto_39
    return-void

    .line 223
    :cond_3a
    iget-object v0, p0, Lcom/croodsoffline/LocalServer$3;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_39

    .line 224
    iget-object v0, p0, Lcom/croodsoffline/LocalServer$3;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_39
.end method
