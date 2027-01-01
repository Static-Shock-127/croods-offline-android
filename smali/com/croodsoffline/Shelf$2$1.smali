.class Lcom/croodsoffline/Shelf$2$1;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Lcom/croodsoffline/Shelf$Copied;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/croodsoffline/Shelf$2;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/croodsoffline/Shelf$2;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 51
    iput-object p1, p0, Lcom/croodsoffline/Shelf$2$1;->this$0:Lcom/croodsoffline/Shelf$2;

    iput-object p2, p0, Lcom/croodsoffline/Shelf$2$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Z)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 53
    if-nez p1, :cond_4

    .line 57
    :cond_3
    :goto_3
    return-void

    .line 54
    :cond_4
    iget-object v0, p0, Lcom/croodsoffline/Shelf$2$1;->val$b:Landroid/graphics/Bitmap;

    # invokes: Lcom/croodsoffline/Shelf;->isLaunchPage(Landroid/graphics/Bitmap;)Z
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$900(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_3e

    # operator++ for: Lcom/croodsoffline/Shelf;->hits:I
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1008()I

    .line 55
    :goto_f
    # getter for: Lcom/croodsoffline/Shelf;->hits:I
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1000()I

    move-result v0

    if-lt v0, v1, :cond_21

    # getter for: Lcom/croodsoffline/Shelf;->shownOnce:Z
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$700()Z

    move-result v0

    if-nez v0, :cond_21

    # setter for: Lcom/croodsoffline/Shelf;->shownOnce:Z
    invoke-static {v1}, Lcom/croodsoffline/Shelf;->access$702(Z)Z

    # invokes: Lcom/croodsoffline/Shelf;->show()V
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1100()V

    .line 56
    :cond_21
    # getter for: Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$600()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    # getter for: Lcom/croodsoffline/Shelf;->hits:I
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1000()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_3a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # getter for: Lcom/croodsoffline/Shelf;->coverUntil:J
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1200()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    :cond_3a
    # invokes: Lcom/croodsoffline/Shelf;->uncover()V
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1300()V

    goto :goto_3

    .line 54
    :cond_3e
    const/4 v0, 0x0

    # setter for: Lcom/croodsoffline/Shelf;->hits:I
    invoke-static {v0}, Lcom/croodsoffline/Shelf;->access$1002(I)I

    goto :goto_f
.end method
