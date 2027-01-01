.class Lcom/croodsoffline/Shelf$4;
.super Ljava/lang/Object;
.source "Shelf.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Shelf;->switchTo(Landroid/app/Activity;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$erase:Z

.field final synthetic val$n:I


# direct methods
.method constructor <init>(ZLandroid/app/Activity;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 157
    iput-boolean p1, p0, Lcom/croodsoffline/Shelf$4;->val$erase:Z

    iput-object p2, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    iput p3, p0, Lcom/croodsoffline/Shelf$4;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 159
    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$4;->val$erase:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget v1, p0, Lcom/croodsoffline/Shelf$4;->val$n:I

    invoke-static {v0, v1}, Lcom/croodsoffline/SaveSlots;->queueWipe(Ljava/io/File;I)V

    .line 160
    :cond_10
    iget-object v0, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget v1, p0, Lcom/croodsoffline/Shelf$4;->val$n:I

    invoke-static {v0, v1}, Lcom/croodsoffline/SaveSlots;->setCurrent(Ljava/io/File;I)V

    .line 161
    iget-object v0, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 162
    const v1, 0x10018000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 164
    iget-object v1, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 165
    iget-object v0, p0, Lcom/croodsoffline/Shelf$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0, v2, v2}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 166
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 167
    return-void
.end method
