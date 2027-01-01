.class Lcom/croodsoffline/Shelf$1;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf;->install(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 34
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 33
    # getter for: Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$000()Landroid/app/Activity;

    move-result-object v0

    if-ne v0, p1, :cond_11

    # setter for: Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/croodsoffline/Shelf;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    # setter for: Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;
    invoke-static {v1}, Lcom/croodsoffline/Shelf;->access$602(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    # setter for: Lcom/croodsoffline/Shelf;->view:Landroid/view/View;
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$502(Landroid/view/View;)Landroid/view/View;

    :cond_11
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 32
    const/4 v0, 0x0

    # setter for: Lcom/croodsoffline/Shelf;->polling:Z
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$202(Z)Z

    # getter for: Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$400()Landroid/os/Handler;

    move-result-object v0

    # getter for: Lcom/croodsoffline/Shelf;->POLL:Ljava/lang/Runnable;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$300()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 28
    # setter for: Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lcom/croodsoffline/Shelf;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    .line 29
    # invokes: Lcom/croodsoffline/Shelf;->showCover(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/croodsoffline/Shelf;->access$100(Landroid/app/Activity;)V

    .line 30
    # getter for: Lcom/croodsoffline/Shelf;->polling:Z
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$200()Z

    move-result v0

    if-nez v0, :cond_1b

    const/4 v0, 0x1

    # setter for: Lcom/croodsoffline/Shelf;->polling:Z
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$202(Z)Z

    # getter for: Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$400()Landroid/os/Handler;

    move-result-object v0

    # getter for: Lcom/croodsoffline/Shelf;->POLL:Ljava/lang/Runnable;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$300()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 31
    :cond_1b
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 37
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 35
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 36
    return-void
.end method
