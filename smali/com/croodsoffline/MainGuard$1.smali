.class Lcom/croodsoffline/MainGuard$1;
.super Ljava/lang/Object;
.source "MainGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/MainGuard;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 26
    const/4 v0, 0x0

    .line 29
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_5

    .line 30
    return-void

    .line 31
    :catch_5
    move-exception v1

    .line 32
    add-int/lit8 v0, v0, 0x1

    .line 33
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "main-thread exception swallowed (#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/croodsoffline/LocalServer;->note(Ljava/lang/String;)V

    .line 34
    # invokes: Lcom/croodsoffline/MainGuard;->isKnownHarmless(Ljava/lang/Throwable;)Z
    invoke-static {v1}, Lcom/croodsoffline/MainGuard;->access$000(Ljava/lang/Throwable;)Z

    move-result v2

    if-nez v2, :cond_35

    .line 35
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/croodsoffline/LocalServer;->noteCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 37
    :cond_35
    const/16 v2, 0x1f4

    if-gt v0, v2, :cond_3d

    instance-of v2, v1, Ljava/lang/OutOfMemoryError;

    if-eqz v2, :cond_1

    .line 38
    :cond_3d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "giving up"

    invoke-direct {v0, v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
