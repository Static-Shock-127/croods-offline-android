.class Lcom/croodsoffline/Cutout$1;
.super Ljava/lang/Object;
.source "Cutout.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Cutout;->install(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 20
    # invokes: Lcom/croodsoffline/Cutout;->apply(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/croodsoffline/Cutout;->access$000(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 26
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 23
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 22
    # invokes: Lcom/croodsoffline/Cutout;->apply(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/croodsoffline/Cutout;->access$000(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 25
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 21
    # invokes: Lcom/croodsoffline/Cutout;->apply(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/croodsoffline/Cutout;->access$000(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 24
    return-void
.end method
