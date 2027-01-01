.class final Lcom/croodsoffline/Shelf$Plank;
.super Landroid/view/View;
.source "Shelf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/croodsoffline/Shelf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Plank"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final seed:I

.field private final selected:Z

.field stats:Lcom/croodsoffline/SaveStats;

.field private final sub:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .prologue
    .line 281
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 278
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    .line 282
    iput p2, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    .line 283
    iput-object p3, p0, Lcom/croodsoffline/Shelf$Plank;->title:Ljava/lang/String;

    .line 284
    iput-object p4, p0, Lcom/croodsoffline/Shelf$Plank;->sub:Ljava/lang/String;

    .line 285
    iput-boolean p5, p0, Lcom/croodsoffline/Shelf$Plank;->selected:Z

    .line 286
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    .line 289
    invoke-virtual {p0}, Lcom/croodsoffline/Shelf$Plank;->getWidth()I

    move-result v0

    int-to-float v7, v0

    invoke-virtual {p0}, Lcom/croodsoffline/Shelf$Plank;->getHeight()I

    move-result v0

    int-to-float v8, v0

    const/high16 v0, 0x42600000    # 56.0f

    div-float v9, v8, v0

    .line 290
    new-instance v10, Ljava/util/Random;

    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    int-to-long v0, v0

    const-wide/16 v2, 0x4d

    mul-long/2addr v0, v2

    invoke-direct {v10, v0, v1}, Ljava/util/Random;-><init>(J)V

    .line 291
    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_147

    const v0, 0x3fb33333    # 1.4f

    :goto_21
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v7, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v8, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 292
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 293
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 294
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v7

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 295
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v9

    sub-float v0, v7, v0

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 296
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr v0, v9

    sub-float v0, v7, v0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 297
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v9

    sub-float v0, v7, v0

    const/high16 v1, 0x41d80000    # 27.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 298
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, v9

    sub-float v0, v7, v0

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v9

    sub-float v1, v8, v1

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 299
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v7

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v9

    sub-float v1, v8, v1

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 300
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v9

    sub-float v1, v8, v1

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 301
    const/high16 v0, 0x41100000    # 9.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 302
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v9

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 303
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 304
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 305
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v1, 0x2d

    const/16 v2, 0x1a

    const/16 v3, 0xa

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 306
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 307
    const/4 v0, 0x0

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v9

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 308
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 309
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 310
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$Plank;->selected:Z

    if-eqz v0, :cond_14c

    const/16 v0, 0xa0

    const/16 v2, 0x70

    const/16 v3, 0x3a

    invoke-static {v0, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    :goto_d5
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 311
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 312
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 313
    invoke-virtual {p1, v11}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 314
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 315
    const/4 v0, 0x0

    move v6, v0

    :goto_ec
    const/16 v0, 0xe

    if-ge v6, v0, :cond_15c

    .line 316
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, v9

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, v9

    sub-float v2, v8, v2

    mul-float/2addr v1, v2

    add-float v2, v0, v1

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v0

    mul-float/2addr v0, v7

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v1, v0

    .line 317
    const v0, 0x3e19999a    # 0.15f

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    mul-float v3, v7, v0

    .line 318
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const v4, 0x3f19999a    # 0.6f

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v5

    add-float/2addr v4, v5

    mul-float/2addr v4, v9

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 319
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    rem-int/lit8 v0, v6, 0x3

    if-nez v0, :cond_158

    const v0, 0x40ffe0b0

    :goto_12c
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    add-float/2addr v3, v1

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v0, v4

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v0, v4

    mul-float/2addr v0, v9

    add-float v4, v2, v0

    iget-object v5, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 315
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_ec

    .line 291
    :cond_147
    const v0, -0x40733333    # -1.1f

    goto/16 :goto_21

    .line 310
    :cond_14c
    const/16 v0, 0x7a

    const/16 v2, 0x56

    const/16 v3, 0x32

    invoke-static {v0, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    goto/16 :goto_d5

    .line 319
    :cond_158
    const v0, 0x70301804

    goto :goto_12c

    .line 322
    :cond_15c
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 323
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v1, 0x32

    const/16 v2, 0x1c

    const/16 v3, 0xa

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 324
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr v0, v9

    sub-float v1, v7, v0

    const/high16 v0, 0x41800000    # 16.0f

    mul-float v2, v0, v9

    const/high16 v0, 0x41f00000    # 30.0f

    mul-float/2addr v0, v9

    sub-float v3, v7, v0

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v4, v0, v9

    iget-object v5, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 325
    const/high16 v0, 0x41f00000    # 30.0f

    mul-float/2addr v0, v9

    sub-float v1, v7, v0

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v2, v0, v9

    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, v9

    sub-float v3, v7, v0

    const/high16 v0, 0x41880000    # 17.0f

    mul-float v4, v0, v9

    iget-object v5, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 326
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 327
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 328
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/croodsoffline/Shelf$Plank;->selected:Z

    if-eqz v0, :cond_24d

    const/16 v0, 0xff

    const/16 v2, 0xcd

    const/16 v3, 0x50

    invoke-static {v0, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    :goto_1bf
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 330
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 331
    const/4 v0, 0x2

    new-array v1, v0, [F

    const/4 v0, 0x0

    const/high16 v2, 0x41700000    # 15.0f

    mul-float/2addr v2, v9

    aput v2, v1, v0

    const/4 v0, 0x1

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v9

    sub-float v2, v7, v2

    aput v2, v1, v0

    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    const/4 v2, 0x3

    if-le v0, v2, :cond_1ee

    const/4 v0, 0x1

    new-array v1, v0, [F

    const/4 v0, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v7, v2

    aput v2, v1, v0

    :cond_1ee
    array-length v2, v1

    const/4 v0, 0x0

    :goto_1f0
    if-ge v0, v2, :cond_259

    aget v3, v1, v0

    .line 332
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v5, 0x28

    const/16 v6, 0x1a

    const/16 v10, 0x12

    invoke-static {v5, v6, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v8, v4

    add-float/2addr v4, v9

    const/high16 v5, 0x40900000    # 4.5f

    mul-float/2addr v5, v9

    iget-object v6, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 334
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v5, 0x7e

    const/16 v6, 0x6c

    const/16 v10, 0x60

    invoke-static {v5, v6, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v8, v4

    const v5, 0x40666666    # 3.6f

    mul-float/2addr v5, v9

    iget-object v6, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 336
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v5, 0xd7

    const/16 v6, 0xc8

    const/16 v10, 0xb9

    invoke-static {v5, v6, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    sub-float/2addr v3, v9

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v8, v4

    sub-float/2addr v4, v9

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v9

    iget-object v6, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 331
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f0

    .line 328
    :cond_24d
    const/16 v0, 0x40

    const/16 v2, 0x26

    const/16 v3, 0x10

    invoke-static {v0, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    goto/16 :goto_1bf

    .line 339
    :cond_259
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 340
    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_2b0

    .line 341
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_4ac

    iget v2, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 342
    const/high16 v0, 0x41700000    # 15.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v8, v1

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v9

    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 343
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 345
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 346
    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    mul-float/2addr v1, v9

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v8, v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 348
    :cond_2b0
    iget v0, p0, Lcom/croodsoffline/Shelf$Plank;->seed:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_2bc

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, v9

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_2bc
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 349
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v9

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v1, v9, v9, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 350
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v1, 0xff

    const/16 v2, 0xe8

    const/16 v3, 0xb4

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41480000    # 12.5f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 352
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->title:Ljava/lang/String;

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v7, v1

    const/high16 v2, 0x41a80000    # 21.0f

    mul-float/2addr v2, v9

    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 353
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41180000    # 9.5f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 354
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->sub:Ljava/lang/String;

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v7, v1

    const/high16 v2, 0x42420000    # 48.5f

    mul-float/2addr v2, v9

    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 355
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    mul-float/2addr v1, v9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 356
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    if-eqz v0, :cond_4a6

    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    iget v0, v0, Lcom/croodsoffline/SaveStats;->level:I

    if-ltz v0, :cond_4a6

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    iget v1, v1, Lcom/croodsoffline/SaveStats;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    iget v1, v1, Lcom/croodsoffline/SaveStats;->coins:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/croodsoffline/Shelf$Plank;->stats:Lcom/croodsoffline/SaveStats;

    iget v2, v2, Lcom/croodsoffline/SaveStats;->gems:I

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 358
    iget-object v2, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 359
    const/high16 v2, 0x40e00000    # 7.0f

    mul-float/2addr v2, v9

    const/high16 v3, 0x41100000    # 9.0f

    mul-float v8, v3, v9

    .line 360
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, v2

    add-float/2addr v3, v8

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v9

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    add-float/2addr v3, v4

    add-float/2addr v3, v2

    add-float/2addr v3, v8

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v9

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    add-float/2addr v3, v4

    .line 361
    sub-float v3, v7, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x42120000    # 36.5f

    mul-float v7, v4, v9

    .line 362
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v7, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 363
    iget-object v4, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v2

    add-float/2addr v0, v3

    .line 364
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 365
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v4, 0xf6

    const/16 v5, 0xc4

    const/16 v10, 0x38

    invoke-static {v4, v5, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v8, v3

    add-float/2addr v3, v0

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v9

    sub-float v4, v7, v4

    const v5, 0x408ccccd    # 4.4f

    mul-float/2addr v5, v9

    iget-object v10, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 367
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v4, 0xb2

    const/16 v5, 0x80

    const/16 v10, 0x14

    invoke-static {v4, v5, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v8, v3

    add-float/2addr v3, v0

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v9

    sub-float v4, v7, v4

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v5, v9

    iget-object v10, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 369
    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v9

    add-float/2addr v3, v8

    add-float/2addr v0, v3

    .line 370
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v9

    const/high16 v5, -0x1000000

    invoke-virtual {v3, v4, v9, v9, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 371
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v4, 0xff

    const/16 v5, 0xe8

    const/16 v10, 0xb4

    invoke-static {v4, v5, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 372
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v7, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 373
    iget-object v3, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v1, v2

    add-float v10, v0, v1

    .line 374
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 375
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 376
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v8, v1

    add-float v3, v10, v1

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v9

    sub-float v4, v7, v1

    .line 377
    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v9

    sub-float v1, v4, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const v1, 0x40933333    # 4.6f

    mul-float/2addr v1, v9

    add-float/2addr v1, v3

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v2, v9

    sub-float v2, v4, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v9

    add-float/2addr v1, v4

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x40933333    # 4.6f

    mul-float/2addr v1, v9

    sub-float v1, v3, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v2, v9

    sub-float v2, v4, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 378
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v2, 0x56

    const/16 v5, 0xbe

    const/16 v11, 0xeb

    invoke-static {v2, v5, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 380
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v1, 0xc8

    const/16 v2, 0xee

    const/16 v5, 0xff

    invoke-static {v1, v2, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 381
    const v0, 0x40933333    # 4.6f

    mul-float/2addr v0, v9

    sub-float v1, v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v0, v9

    sub-float v2, v4, v0

    const v0, 0x40933333    # 4.6f

    mul-float/2addr v0, v9

    add-float/2addr v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v0, v9

    sub-float/2addr v4, v0

    iget-object v5, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 382
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v9

    add-float/2addr v0, v8

    add-float/2addr v0, v10

    .line 383
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v9

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v2, v9, v9, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 384
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    const/16 v3, 0xe8

    const/16 v4, 0xb4

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 385
    iget-object v1, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v0, v7, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 387
    :cond_4a6
    iget-object v0, p0, Lcom/croodsoffline/Shelf$Plank;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 388
    return-void

    .line 341
    :array_4ac
    .array-data 4
        -0xb170c6
        -0x47b5ce
        -0xc59158
    .end array-data
.end method
