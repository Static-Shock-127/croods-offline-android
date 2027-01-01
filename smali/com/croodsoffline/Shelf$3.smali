.class Lcom/croodsoffline/Shelf$3;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf;->watch(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$real:Landroid/view/Window$Callback;

.field final synthetic val$w:Landroid/view/Window;


# direct methods
.method constructor <init>(Landroid/view/Window;Landroid/view/Window$Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 73
    iput-object p1, p0, Lcom/croodsoffline/Shelf$3;->val$w:Landroid/view/Window;

    iput-object p2, p0, Lcom/croodsoffline/Shelf$3;->val$real:Landroid/view/Window$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 75
    # getter for: Lcom/croodsoffline/Shelf;->view:Landroid/view/View;
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$500()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5b

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dispatchTouchEvent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 76
    const/4 v0, 0x0

    aget-object v0, p3, v0

    check-cast v0, Landroid/view/MotionEvent;

    .line 77
    iget-object v1, p0, Lcom/croodsoffline/Shelf$3;->val$w:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 78
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v3, v1

    .line 79
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v4, :cond_5b

    const v0, 0x3edc28f6    # 0.43f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_5b

    const v0, 0x3f11eb85    # 0.57f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_5b

    const v0, 0x3ebd70a4    # 0.37f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_5b

    const v0, 0x3f2147ae    # 0.63f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_5b

    .line 81
    # setter for: Lcom/croodsoffline/Shelf;->done:Z
    invoke-static {v4}, Lcom/croodsoffline/Shelf;->access$1502(Z)Z

    .line 82
    # invokes: Lcom/croodsoffline/Shelf;->hide()V
    invoke-static {}, Lcom/croodsoffline/Shelf;->access$1600()V

    .line 86
    :cond_5b
    :try_start_5b
    iget-object v0, p0, Lcom/croodsoffline/Shelf$3;->val$real:Landroid/view/Window$Callback;

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_5b .. :try_end_60} :catch_62

    move-result-object v0

    return-object v0

    .line 87
    :catch_62
    move-exception v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    throw v0
.end method
