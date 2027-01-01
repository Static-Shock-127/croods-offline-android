.class Lcom/croodsoffline/Shelf$2;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/croodsoffline/Shelf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 44
    # getter for: Lcom/croodsoffline/Shelf;->polling:Z
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$200()Z

    move-result v0

    if-nez v0, :cond_7

    .line 62
    :cond_6
    :goto_6
    return-void

    .line 45
    :cond_7
    # getter for: Lcom/croodsoffline/Shelf;->shownOnce:Z
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$700()Z

    move-result v0

    if-eqz v0, :cond_18

    # getter for: Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$600()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    # setter for: Lcom/croodsoffline/Shelf;->polling:Z
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$202(Z)Z

    goto :goto_6

    .line 46
    :cond_18
    # getter for: Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$400()Landroid/os/Handler;

    move-result-object v2

    # getter for: Lcom/croodsoffline/Shelf;->shownOnce:Z
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$700()Z

    move-result v0

    if-eqz v0, :cond_6f

    const-wide/16 v0, 0xfa

    :goto_24
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 47
    # getter for: Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$000()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_72

    const/4 v0, 0x0

    .line 48
    :goto_2e
    if-eqz v0, :cond_6

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_6

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 49
    const/16 v1, 0xea

    const/16 v2, 0x6c

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 51
    :try_start_4e
    new-instance v2, Lcom/croodsoffline/Shelf$2$1;

    invoke-direct {v2, p0, v1}, Lcom/croodsoffline/Shelf$2$1;-><init>(Lcom/croodsoffline/Shelf$2;Landroid/graphics/Bitmap;)V

    # invokes: Lcom/croodsoffline/Shelf;->copy(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V
    invoke-static {v0, v1, v2}, Lcom/croodsoffline/Shelf;->access$1400(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_56} :catch_57

    goto :goto_6

    .line 59
    :catch_57
    move-exception v0

    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shelf poll: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->note(Ljava/lang/String;)V

    goto :goto_6

    .line 46
    :cond_6f
    const-wide/16 v0, 0x96

    goto :goto_24

    .line 47
    :cond_72
    # getter for: Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$000()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    # invokes: Lcom/croodsoffline/Shelf;->surface(Landroid/view/View;)Landroid/view/SurfaceView;
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$800(Landroid/view/View;)Landroid/view/SurfaceView;

    move-result-object v0

    goto :goto_2e
.end method
