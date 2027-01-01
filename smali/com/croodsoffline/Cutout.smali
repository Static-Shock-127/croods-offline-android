.class final Lcom/croodsoffline/Cutout;
.super Ljava/lang/Object;
.source "Cutout.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .registers 1

    .prologue
    .line 15
    invoke-static {p0}, Lcom/croodsoffline/Cutout;->apply(Landroid/app/Activity;)V

    return-void
.end method

.method private static apply(Landroid/app/Activity;)V
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 32
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 33
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 34
    const-class v2, Landroid/view/WindowManager$LayoutParams;

    const-string v3, "layoutInDisplayCutoutMode"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 35
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-eq v3, v4, :cond_1e

    .line 36
    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 37
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1e} :catch_1f

    .line 42
    :cond_1e
    :goto_1e
    return-void

    .line 39
    :catch_1f
    move-exception v0

    goto :goto_1e
.end method

.method static install(Landroid/app/Application;)V
    .registers 2

    .prologue
    .line 19
    new-instance v0, Lcom/croodsoffline/Cutout$1;

    invoke-direct {v0}, Lcom/croodsoffline/Cutout$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 28
    return-void
.end method
