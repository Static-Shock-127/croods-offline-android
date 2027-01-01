.class final Lcom/croodsoffline/Shelf;
.super Ljava/lang/Object;
.source "Shelf.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/croodsoffline/Shelf$Copied;,
        Lcom/croodsoffline/Shelf$Plank;
    }
.end annotation


# static fields
.field private static final POLL:Ljava/lang/Runnable;

.field private static final UI:Landroid/os/Handler;

.field private static activity:Landroid/app/Activity;

.field private static cover:Landroid/view/View;

.field private static coverUntil:J

.field private static done:Z

.field private static hits:I

.field private static misses:I

.field private static polling:Z

.field private static shownOnce:Z

.field private static view:Landroid/view/View;

.field private static wrapped:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;

    .line 42
    new-instance v0, Lcom/croodsoffline/Shelf$2;

    invoke-direct {v0}, Lcom/croodsoffline/Shelf$2;-><init>()V

    sput-object v0, Lcom/croodsoffline/Shelf;->POLL:Ljava/lang/Runnable;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$002(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 1

    .prologue
    .line 17
    sput-object p0, Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;)V
    .registers 1

    .prologue
    .line 17
    invoke-static {p0}, Lcom/croodsoffline/Shelf;->showCover(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1000()I
    .registers 1

    .prologue
    .line 17
    sget v0, Lcom/croodsoffline/Shelf;->hits:I

    return v0
.end method

.method static synthetic access$1002(I)I
    .registers 1

    .prologue
    .line 17
    sput p0, Lcom/croodsoffline/Shelf;->hits:I

    return p0
.end method

.method static synthetic access$1008()I
    .registers 2

    .prologue
    .line 17
    sget v0, Lcom/croodsoffline/Shelf;->hits:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/croodsoffline/Shelf;->hits:I

    return v0
.end method

.method static synthetic access$1100()V
    .registers 0

    .prologue
    .line 17
    invoke-static {}, Lcom/croodsoffline/Shelf;->show()V

    return-void
.end method

.method static synthetic access$1200()J
    .registers 2

    .prologue
    .line 17
    sget-wide v0, Lcom/croodsoffline/Shelf;->coverUntil:J

    return-wide v0
.end method

.method static synthetic access$1300()V
    .registers 0

    .prologue
    .line 17
    invoke-static {}, Lcom/croodsoffline/Shelf;->uncover()V

    return-void
.end method

.method static synthetic access$1400(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 17
    invoke-static {p0, p1, p2}, Lcom/croodsoffline/Shelf;->copy(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V

    return-void
.end method

.method static synthetic access$1502(Z)Z
    .registers 1

    .prologue
    .line 17
    sput-boolean p0, Lcom/croodsoffline/Shelf;->done:Z

    return p0
.end method

.method static synthetic access$1600()V
    .registers 0

    .prologue
    .line 17
    invoke-static {}, Lcom/croodsoffline/Shelf;->hide()V

    return-void
.end method

.method static synthetic access$1700(Landroid/app/Activity;IZ)V
    .registers 3

    .prologue
    .line 17
    invoke-static {p0, p1, p2}, Lcom/croodsoffline/Shelf;->switchTo(Landroid/app/Activity;IZ)V

    return-void
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 17
    sget-boolean v0, Lcom/croodsoffline/Shelf;->polling:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 17
    sput-boolean p0, Lcom/croodsoffline/Shelf;->polling:Z

    return p0
.end method

.method static synthetic access$300()Ljava/lang/Runnable;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/croodsoffline/Shelf;->POLL:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500()Landroid/view/View;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$502(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .prologue
    .line 17
    sput-object p0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600()Landroid/view/View;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$602(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .prologue
    .line 17
    sput-object p0, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700()Z
    .registers 1

    .prologue
    .line 17
    sget-boolean v0, Lcom/croodsoffline/Shelf;->shownOnce:Z

    return v0
.end method

.method static synthetic access$702(Z)Z
    .registers 1

    .prologue
    .line 17
    sput-boolean p0, Lcom/croodsoffline/Shelf;->shownOnce:Z

    return p0
.end method

.method static synthetic access$800(Landroid/view/View;)Landroid/view/SurfaceView;
    .registers 2

    .prologue
    .line 17
    invoke-static {p0}, Lcom/croodsoffline/Shelf;->surface(Landroid/view/View;)Landroid/view/SurfaceView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Landroid/graphics/Bitmap;)Z
    .registers 2

    .prologue
    .line 17
    invoke-static {p0}, Lcom/croodsoffline/Shelf;->isLaunchPage(Landroid/graphics/Bitmap;)Z

    move-result v0

    return v0
.end method

.method private static copy(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 197
    const-string v0, "android.view.PixelCopy"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 198
    const-string v1, "android.view.PixelCopy$OnPixelCopyFinishedListener"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 199
    const-class v2, Lcom/croodsoffline/Shelf;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Class;

    aput-object v1, v3, v6

    new-instance v4, Lcom/croodsoffline/Shelf$6;

    invoke-direct {v4, p2}, Lcom/croodsoffline/Shelf$6;-><init>(Lcom/croodsoffline/Shelf$Copied;)V

    invoke-static {v2, v3, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    .line 209
    const-string v3, "request"

    new-array v4, v10, [Ljava/lang/Class;

    const-class v5, Landroid/view/SurfaceView;

    aput-object v5, v4, v6

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v4, v7

    aput-object v1, v4, v8

    const-class v1, Landroid/os/Handler;

    aput-object v1, v4, v9

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v3, v10, [Ljava/lang/Object;

    aput-object p0, v3, v6

    aput-object p1, v3, v7

    aput-object v2, v3, v8

    sget-object v2, Lcom/croodsoffline/Shelf;->UI:Landroid/os/Handler;

    aput-object v2, v3, v9

    .line 210
    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    return-void
.end method

.method private static gold(I)Z
    .registers 4

    .prologue
    const/16 v2, 0xaa

    .line 104
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/16 v1, 0xd7

    if-le v0, v1, :cond_18

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    if-le v0, v2, :cond_18

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    if-ge v0, v2, :cond_18

    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method private static hide()V
    .registers 2

    .prologue
    .line 120
    sget-object v0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    if-eqz v0, :cond_19

    sget-object v0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_19

    sget-object v0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 121
    :cond_19
    const/4 v0, 0x0

    sput-object v0, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;

    .line 122
    return-void
.end method

.method static install(Landroid/app/Application;)V
    .registers 2

    .prologue
    .line 26
    new-instance v0, Lcom/croodsoffline/Shelf$1;

    invoke-direct {v0}, Lcom/croodsoffline/Shelf$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 39
    return-void
.end method

.method private static isLaunchPage(Landroid/graphics/Bitmap;)Z
    .registers 7

    .prologue
    .line 96
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 97
    div-int/lit8 v2, v0, 0x2

    const v3, 0x3d9fbe77    # 0.078f

    int-to-float v4, v1

    mul-float/2addr v3, v4

    float-to-int v3, v3

    sub-int/2addr v2, v3

    const v3, 0x3f0e5604    # 0.556f

    int-to-float v4, v1

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    .line 98
    div-int/lit8 v3, v0, 0x2

    const v4, 0x3d3851ec    # 0.045f

    int-to-float v5, v1

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sub-int/2addr v3, v4

    const v4, 0x3edeb852    # 0.435f

    int-to-float v5, v1

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {p0, v3, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    .line 99
    const v4, 0x3e83126f    # 0.256f

    int-to-float v0, v0

    mul-float/2addr v0, v4

    float-to-int v0, v0

    const v4, 0x3d656042    # 0.056f

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v0

    .line 100
    invoke-static {v2}, Lcom/croodsoffline/Shelf;->gold(I)Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-static {v3}, Lcom/croodsoffline/Shelf;->gold(I)Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    const/16 v2, 0xe1

    if-le v1, v2, :cond_64

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    const/16 v2, 0xc3

    if-le v1, v2, :cond_64

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/16 v1, 0xf0

    if-ge v0, v1, :cond_64

    const/4 v0, 0x1

    :goto_63
    return v0

    :cond_64
    const/4 v0, 0x0

    goto :goto_63
.end method

.method private static show()V
    .registers 19

    .prologue
    .line 214
    sget-object v3, Lcom/croodsoffline/Shelf;->activity:Landroid/app/Activity;

    .line 215
    if-nez v3, :cond_5

    .line 270
    :goto_4
    return-void

    .line 217
    :cond_5
    :try_start_5
    invoke-static {}, Lcom/croodsoffline/Shelf;->hide()V

    .line 218
    invoke-static {v3}, Lcom/croodsoffline/Shelf;->watch(Landroid/app/Activity;)V

    .line 219
    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v11, v2, Landroid/util/DisplayMetrics;->density:F

    .line 220
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 221
    const/4 v2, 0x1

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 222
    invoke-virtual {v3}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v13

    .line 223
    invoke-static {v13}, Lcom/croodsoffline/SaveSlots;->current(Ljava/io/File;)I

    move-result v14

    .line 224
    new-instance v15, Ljava/text/SimpleDateFormat;

    const-string v2, "d MMM, h:mm a"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v15, v2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 225
    const/4 v4, 0x1

    :goto_30
    const/4 v2, 0x3

    if-gt v4, v2, :cond_10b

    .line 227
    invoke-static {v13, v4}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/croodsoffline/SaveSlots;->lastPlayed(Ljava/io/File;)J

    move-result-wide v16

    .line 228
    if-ne v4, v14, :cond_e2

    const/4 v7, 0x1

    :goto_3e
    const-wide/16 v8, 0x0

    cmp-long v2, v16, v8

    if-nez v2, :cond_e5

    const/4 v2, 0x1

    move v9, v2

    .line 229
    :goto_46
    new-instance v18, Landroid/widget/LinearLayout;

    move-object/from16 v0, v18

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    if-eqz v9, :cond_e9

    new-instance v2, Lcom/croodsoffline/SaveStats;

    invoke-direct {v2}, Lcom/croodsoffline/SaveStats;-><init>()V

    move-object v8, v2

    .line 231
    :goto_55
    new-instance v2, Lcom/croodsoffline/Shelf$Plank;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Slot "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  \u2022  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v7, :cond_f4

    if-nez v9, :cond_f4

    const-string v5, "CONTINUE"

    :goto_72
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 232
    if-eqz v9, :cond_fe

    const-string v6, "Empty"

    :goto_7e
    invoke-direct/range {v2 .. v7}, Lcom/croodsoffline/Shelf$Plank;-><init>(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;Z)V

    .line 233
    iput-object v8, v2, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    .line 234
    new-instance v5, Lcom/croodsoffline/Shelf$7;

    invoke-direct {v5, v7, v3, v4, v9}, Lcom/croodsoffline/Shelf$7;-><init>(ZLandroid/app/Activity;IZ)V

    invoke-virtual {v2, v5}, Lcom/croodsoffline/Shelf$Plank;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x43300000    # 176.0f

    mul-float/2addr v6, v11

    float-to-int v6, v6

    const/high16 v7, 0x42780000    # 62.0f

    mul-float/2addr v7, v11

    float-to-int v7, v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    if-nez v9, :cond_cc

    .line 243
    new-instance v5, Lcom/croodsoffline/Shelf$Plank;

    add-int/lit8 v7, v4, 0x3

    const-string v8, "\u2715"

    const-string v9, "New"

    const/4 v10, 0x0

    move-object v6, v3

    invoke-direct/range {v5 .. v10}, Lcom/croodsoffline/Shelf$Plank;-><init>(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;Z)V

    .line 244
    new-instance v2, Lcom/croodsoffline/Shelf$8;

    invoke-direct {v2, v3, v4}, Lcom/croodsoffline/Shelf$8;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v5, v2}, Lcom/croodsoffline/Shelf$Plank;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    mul-float/2addr v6, v11

    float-to-int v6, v6

    const/high16 v7, 0x42780000    # 62.0f

    mul-float/2addr v7, v11

    float-to-int v7, v7

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v11

    float-to-int v6, v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    move-object/from16 v0, v18

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    :cond_cc
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 259
    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v11

    float-to-int v5, v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 260
    move-object/from16 v0, v18

    invoke-virtual {v12, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_30

    .line 228
    :cond_e2
    const/4 v7, 0x0

    goto/16 :goto_3e

    :cond_e5
    const/4 v2, 0x0

    move v9, v2

    goto/16 :goto_46

    .line 230
    :cond_e9
    invoke-static {v13, v4}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/croodsoffline/SaveStats;->read(Ljava/io/File;)Lcom/croodsoffline/SaveStats;

    move-result-object v2

    move-object v8, v2

    goto/16 :goto_55

    .line 231
    :cond_f4
    if-eqz v9, :cond_fa

    const-string v5, "NEW GAME"

    goto/16 :goto_72

    :cond_fa
    const-string v5, "LOAD"

    goto/16 :goto_72

    .line 232
    :cond_fe
    new-instance v6, Ljava/util/Date;

    move-wide/from16 v0, v16

    invoke-direct {v6, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v15, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_7e

    .line 262
    :cond_10b
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x2

    const/16 v6, 0x33

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 263
    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v4, v11

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 264
    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v11

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 265
    invoke-virtual {v3, v12, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    sput-object v12, Lcom/croodsoffline/Shelf;->view:Landroid/view/View;
    :try_end_125
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_125} :catch_127

    goto/16 :goto_4

    .line 267
    :catch_127
    move-exception v2

    .line 268
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shelf failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/croodsoffline/LocalServer;->note(Ljava/lang/String;)V

    goto/16 :goto_4
.end method

.method private static showCover(Landroid/app/Activity;)V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/high16 v5, 0x42080000    # 34.0f

    const/4 v7, -0x1

    .line 126
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "cover.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_16

    .line 148
    :cond_15
    :goto_15
    return-void

    .line 128
    :cond_16
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 129
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 130
    if-eqz v1, :cond_15

    .line 131
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 133
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 134
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 135
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 137
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 140
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    mul-float v4, v5, v2

    float-to-int v4, v4

    mul-float/2addr v5, v2

    float-to-int v5, v5

    const/16 v6, 0x51

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 142
    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 143
    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    sput-object v1, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    sput-wide v0, Lcom/croodsoffline/Shelf;->coverUntil:J

    .line 147
    const/4 v0, 0x0

    sput v0, Lcom/croodsoffline/Shelf;->hits:I

    goto :goto_15
.end method

.method private static surface(Landroid/view/View;)Landroid/view/SurfaceView;
    .registers 3

    .prologue
    .line 108
    instance-of v0, p0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_7

    check-cast p0, Landroid/view/SurfaceView;

    .line 116
    :goto_6
    return-object p0

    .line 109
    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    .line 110
    check-cast p0, Landroid/view/ViewGroup;

    .line 111
    const/4 v0, 0x0

    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 112
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/Shelf;->surface(Landroid/view/View;)Landroid/view/SurfaceView;

    move-result-object v1

    .line 113
    if-eqz v1, :cond_20

    move-object p0, v1

    goto :goto_6

    .line 111
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 116
    :cond_23
    const/4 p0, 0x0

    goto :goto_6
.end method

.method private static switchTo(Landroid/app/Activity;IZ)V
    .registers 8

    .prologue
    .line 157
    new-instance v0, Lcom/croodsoffline/Shelf$4;

    invoke-direct {v0, p2, p0, p1}, Lcom/croodsoffline/Shelf$4;-><init>(ZLandroid/app/Activity;I)V

    .line 169
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/Shelf;->surface(Landroid/view/View;)Landroid/view/SurfaceView;

    move-result-object v1

    .line 170
    if-eqz v1, :cond_19

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-ge v2, v3, :cond_1d

    :cond_19
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 191
    :goto_1c
    return-void

    .line 171
    :cond_1d
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 174
    :try_start_2b
    new-instance v3, Lcom/croodsoffline/Shelf$5;

    invoke-direct {v3, p0, v2, v0}, Lcom/croodsoffline/Shelf$5;-><init>(Landroid/app/Activity;Landroid/graphics/Bitmap;Ljava/lang/Runnable;)V

    invoke-static {v1, v2, v3}, Lcom/croodsoffline/Shelf;->copy(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Lcom/croodsoffline/Shelf$Copied;)V
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_33} :catch_34

    goto :goto_1c

    .line 188
    :catch_34
    move-exception v1

    .line 189
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1c
.end method

.method private static uncover()V
    .registers 2

    .prologue
    .line 151
    sget-object v0, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_15

    sget-object v0, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 152
    :cond_15
    const/4 v0, 0x0

    sput-object v0, Lcom/croodsoffline/Shelf;->cover:Landroid/view/View;

    .line 153
    return-void
.end method

.method private static watch(Landroid/app/Activity;)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 67
    sget-boolean v0, Lcom/croodsoffline/Shelf;->wrapped:Z

    if-eqz v0, :cond_6

    .line 92
    :goto_5
    return-void

    .line 68
    :cond_6
    sput-boolean v3, Lcom/croodsoffline/Shelf;->wrapped:Z

    .line 69
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    .line 71
    const-class v2, Lcom/croodsoffline/Shelf;

    .line 72
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/view/Window$Callback;

    aput-object v5, v3, v4

    new-instance v4, Lcom/croodsoffline/Shelf$3;

    invoke-direct {v4, v1, v0}, Lcom/croodsoffline/Shelf$3;-><init>(Landroid/view/Window;Landroid/view/Window$Callback;)V

    .line 71
    invoke-static {v2, v3, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window$Callback;

    invoke-virtual {v1, v0}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    goto :goto_5
.end method
