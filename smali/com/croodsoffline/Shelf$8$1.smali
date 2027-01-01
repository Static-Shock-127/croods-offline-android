.class Lcom/croodsoffline/Shelf$8$1;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/croodsoffline/Shelf$8;


# direct methods
.method constructor <init>(Lcom/croodsoffline/Shelf$8;)V
    .registers 2

    .prologue
    .line 249
    iput-object p1, p0, Lcom/croodsoffline/Shelf$8$1;->this$0:Lcom/croodsoffline/Shelf$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 250
    iget-object v0, p0, Lcom/croodsoffline/Shelf$8$1;->this$0:Lcom/croodsoffline/Shelf$8;

    iget-object v0, v0, Lcom/croodsoffline/Shelf$8;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/croodsoffline/Shelf$8$1;->this$0:Lcom/croodsoffline/Shelf$8;

    iget v1, v1, Lcom/croodsoffline/Shelf$8;->val$n:I

    const/4 v2, 0x1

    # invokes: Lcom/croodsoffline/Shelf;->switchTo(Landroid/app/Activity;IZ)V
    invoke-static {v0, v1, v2}, Lcom/croodsoffline/Shelf;->access$1700(Landroid/app/Activity;IZ)V

    return-void
.end method
