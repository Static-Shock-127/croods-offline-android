.class Lcom/croodsoffline/Shelf$7;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$empty:Z

.field final synthetic val$n:I

.field final synthetic val$sel:Z


# direct methods
.method constructor <init>(ZLandroid/app/Activity;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 234
    iput-boolean p1, p0, Lcom/croodsoffline/Shelf$7;->val$sel:Z

    iput-object p2, p0, Lcom/croodsoffline/Shelf$7;->val$a:Landroid/app/Activity;

    iput p3, p0, Lcom/croodsoffline/Shelf$7;->val$n:I

    iput-boolean p4, p0, Lcom/croodsoffline/Shelf$7;->val$empty:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 236
    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$7;->val$sel:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/croodsoffline/Shelf$7;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/croodsoffline/Shelf$7;->val$n:I

    # invokes: Lcom/croodsoffline/Shelf;->switchTo(Landroid/app/Activity;IZ)V
    invoke-static {v0, v1, v2}, Lcom/croodsoffline/Shelf;->access$1700(Landroid/app/Activity;IZ)V

    .line 238
    :cond_c
    :goto_c
    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$7;->val$sel:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/croodsoffline/Shelf$7;->val$a:Landroid/app/Activity;

    const-string v1, "Ready - press Play"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 239
    :cond_1b
    return-void

    .line 237
    :cond_1c
    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$7;->val$empty:Z

    if-nez v0, :cond_c

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_c
.end method
