.class final Lcom/croodsoffline/Lzma;
.super Ljava/lang/Object;
.source "Lzma.java"


# static fields
.field private static final ALIGN:I = 0x323

.field private static final IS_MATCH:I = 0x0

.field private static final IS_REP:I = 0xc0

.field private static final IS_REP0:I = 0xcc

.field private static final IS_REP0_LONG:I = 0xf0

.field private static final IS_REP1:I = 0xd8

.field private static final IS_REP2:I = 0xe4

.field private static final LEN:I = 0x333

.field private static final LITERAL:I = 0x737

.field private static final POS_SLOT:I = 0x1b0

.field private static final REP_LEN:I = 0x535

.field private static final SPEC_POS:I = 0x2b0


# instance fields
.field private code:I

.field private in:[B

.field private lc:I

.field private lp:I

.field private pb:I

.field private pos:I

.field private probs:[S

.field private range:I


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private bit(I)I
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/high16 v4, -0x80000000

    .line 17
    iget-object v0, p0, Lcom/croodsoffline/Lzma;->probs:[S

    aget-short v0, v0, p1

    const v2, 0xffff

    and-int/2addr v0, v2

    .line 18
    iget v2, p0, Lcom/croodsoffline/Lzma;->range:I

    ushr-int/lit8 v2, v2, 0xb

    mul-int/2addr v2, v0

    .line 20
    iget v3, p0, Lcom/croodsoffline/Lzma;->code:I

    xor-int/2addr v3, v4

    xor-int/2addr v4, v2

    if-ge v3, v4, :cond_4b

    .line 21
    iput v2, p0, Lcom/croodsoffline/Lzma;->range:I

    .line 22
    iget-object v2, p0, Lcom/croodsoffline/Lzma;->probs:[S

    rsub-int v3, v0, 0x800

    ushr-int/lit8 v3, v3, 0x5

    add-int/2addr v0, v3

    int-to-short v0, v0

    aput-short v0, v2, p1

    move v0, v1

    .line 30
    :goto_23
    iget v2, p0, Lcom/croodsoffline/Lzma;->range:I

    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    if-nez v2, :cond_4a

    .line 31
    iget v2, p0, Lcom/croodsoffline/Lzma;->range:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/croodsoffline/Lzma;->range:I

    .line 32
    iget v2, p0, Lcom/croodsoffline/Lzma;->code:I

    shl-int/lit8 v2, v2, 0x8

    iget v3, p0, Lcom/croodsoffline/Lzma;->pos:I

    iget-object v4, p0, Lcom/croodsoffline/Lzma;->in:[B

    array-length v4, v4

    if-ge v3, v4, :cond_47

    iget-object v1, p0, Lcom/croodsoffline/Lzma;->in:[B

    iget v3, p0, Lcom/croodsoffline/Lzma;->pos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/croodsoffline/Lzma;->pos:I

    aget-byte v1, v1, v3

    and-int/lit16 v1, v1, 0xff

    :cond_47
    or-int/2addr v1, v2

    iput v1, p0, Lcom/croodsoffline/Lzma;->code:I

    .line 34
    :cond_4a
    return v0

    .line 25
    :cond_4b
    iget v3, p0, Lcom/croodsoffline/Lzma;->range:I

    sub-int/2addr v3, v2

    iput v3, p0, Lcom/croodsoffline/Lzma;->range:I

    .line 26
    iget v3, p0, Lcom/croodsoffline/Lzma;->code:I

    sub-int v2, v3, v2

    iput v2, p0, Lcom/croodsoffline/Lzma;->code:I

    .line 27
    iget-object v2, p0, Lcom/croodsoffline/Lzma;->probs:[S

    ushr-int/lit8 v3, v0, 0x5

    sub-int/2addr v0, v3

    int-to-short v0, v0

    aput-short v0, v2, p1

    .line 28
    const/4 v0, 0x1

    goto :goto_23
.end method

.method static decode([B)[B
    .registers 2

    .prologue
    .line 13
    new-instance v0, Lcom/croodsoffline/Lzma;

    invoke-direct {v0}, Lcom/croodsoffline/Lzma;-><init>()V

    invoke-direct {v0, p0}, Lcom/croodsoffline/Lzma;->run([B)[B

    move-result-object v0

    return-object v0
.end method

.method private direct(I)I
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 54
    move v2, v1

    move v3, v1

    .line 55
    :goto_3
    if-ge v2, p1, :cond_50

    .line 56
    iget v0, p0, Lcom/croodsoffline/Lzma;->range:I

    ushr-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/croodsoffline/Lzma;->range:I

    .line 57
    iget v0, p0, Lcom/croodsoffline/Lzma;->code:I

    iget v4, p0, Lcom/croodsoffline/Lzma;->range:I

    sub-int/2addr v0, v4

    iput v0, p0, Lcom/croodsoffline/Lzma;->code:I

    .line 58
    iget v0, p0, Lcom/croodsoffline/Lzma;->code:I

    shr-int/lit8 v0, v0, 0x1f

    .line 59
    iget v4, p0, Lcom/croodsoffline/Lzma;->code:I

    iget v5, p0, Lcom/croodsoffline/Lzma;->range:I

    and-int/2addr v5, v0

    add-int/2addr v4, v5

    iput v4, p0, Lcom/croodsoffline/Lzma;->code:I

    .line 60
    shl-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v3, v0

    .line 61
    iget v0, p0, Lcom/croodsoffline/Lzma;->range:I

    const/high16 v4, -0x1000000

    and-int/2addr v0, v4

    if-nez v0, :cond_4a

    .line 62
    iget v0, p0, Lcom/croodsoffline/Lzma;->range:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/croodsoffline/Lzma;->range:I

    .line 63
    iget v0, p0, Lcom/croodsoffline/Lzma;->code:I

    shl-int/lit8 v4, v0, 0x8

    iget v0, p0, Lcom/croodsoffline/Lzma;->pos:I

    iget-object v5, p0, Lcom/croodsoffline/Lzma;->in:[B

    array-length v5, v5

    if-ge v0, v5, :cond_4e

    iget-object v0, p0, Lcom/croodsoffline/Lzma;->in:[B

    iget v5, p0, Lcom/croodsoffline/Lzma;->pos:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/croodsoffline/Lzma;->pos:I

    aget-byte v0, v0, v5

    and-int/lit16 v0, v0, 0xff

    :goto_47
    or-int/2addr v0, v4

    iput v0, p0, Lcom/croodsoffline/Lzma;->code:I

    .line 55
    :cond_4a
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_3

    :cond_4e
    move v0, v1

    .line 63
    goto :goto_47

    .line 66
    :cond_50
    return v3
.end method

.method private len(II)I
    .registers 6

    .prologue
    const/4 v2, 0x3

    .line 76
    invoke-direct {p0, p1}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v0

    if-nez v0, :cond_11

    add-int/lit8 v0, p1, 0x2

    shl-int/lit8 v1, p2, 0x3

    add-int/2addr v0, v1

    invoke-direct {p0, v0, v2}, Lcom/croodsoffline/Lzma;->tree(II)I

    move-result v0

    .line 78
    :goto_10
    return v0

    .line 77
    :cond_11
    add-int/lit8 v0, p1, 0x1

    invoke-direct {p0, v0}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v0

    if-nez v0, :cond_25

    add-int/lit16 v0, p1, 0x82

    shl-int/lit8 v1, p2, 0x3

    add-int/2addr v0, v1

    invoke-direct {p0, v0, v2}, Lcom/croodsoffline/Lzma;->tree(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    goto :goto_10

    .line 78
    :cond_25
    add-int/lit16 v0, p1, 0x102

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/croodsoffline/Lzma;->tree(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x10

    goto :goto_10
.end method

.method private rtree(II)I
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 44
    const/4 v3, 0x1

    move v0, v1

    move v2, v1

    .line 45
    :goto_4
    if-ge v0, p2, :cond_15

    .line 46
    add-int v1, p1, v3

    invoke-direct {p0, v1}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v1

    .line 47
    shl-int/lit8 v3, v3, 0x1

    or-int/2addr v3, v1

    .line 48
    shl-int/2addr v1, v0

    or-int/2addr v1, v2

    .line 45
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_4

    .line 50
    :cond_15
    return v2
.end method

.method private run([B)[B
    .registers 20

    .prologue
    .line 82
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/croodsoffline/Lzma;->in:[B

    .line 83
    const/4 v2, 0x0

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    .line 84
    rem-int/lit8 v3, v2, 0x9

    move-object/from16 v0, p0

    iput v3, v0, Lcom/croodsoffline/Lzma;->lc:I

    .line 85
    div-int/lit8 v2, v2, 0x9

    .line 86
    rem-int/lit8 v3, v2, 0x5

    move-object/from16 v0, p0

    iput v3, v0, Lcom/croodsoffline/Lzma;->lp:I

    .line 87
    div-int/lit8 v2, v2, 0x5

    move-object/from16 v0, p0

    iput v2, v0, Lcom/croodsoffline/Lzma;->pb:I

    .line 88
    const-wide/16 v2, 0x0

    .line 89
    const/4 v4, 0x0

    :goto_22
    const/16 v5, 0x8

    if-ge v4, v5, :cond_34

    add-int/lit8 v5, v4, 0x5

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    int-to-long v6, v5

    mul-int/lit8 v5, v4, 0x8

    shl-long/2addr v6, v5

    or-long/2addr v2, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 90
    :cond_34
    const/16 v4, 0xd

    move-object/from16 v0, p0

    iput v4, v0, Lcom/croodsoffline/Lzma;->pos:I

    .line 91
    const/16 v4, 0x300

    move-object/from16 v0, p0

    iget v5, v0, Lcom/croodsoffline/Lzma;->lc:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/croodsoffline/Lzma;->lp:I

    add-int/2addr v5, v6

    shl-int/2addr v4, v5

    add-int/lit16 v4, v4, 0x737

    new-array v4, v4, [S

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/croodsoffline/Lzma;->probs:[S

    .line 92
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/croodsoffline/Lzma;->probs:[S

    const/16 v5, 0x400

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([SS)V

    .line 93
    const/4 v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/croodsoffline/Lzma;->range:I

    .line 94
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Lcom/croodsoffline/Lzma;->code:I

    .line 95
    const/4 v4, 0x0

    :goto_62
    const/4 v5, 0x5

    if-ge v4, v5, :cond_85

    move-object/from16 v0, p0

    iget v5, v0, Lcom/croodsoffline/Lzma;->code:I

    shl-int/lit8 v5, v5, 0x8

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/croodsoffline/Lzma;->in:[B

    move-object/from16 v0, p0

    iget v7, v0, Lcom/croodsoffline/Lzma;->pos:I

    add-int/lit8 v8, v7, 0x1

    move-object/from16 v0, p0

    iput v8, v0, Lcom/croodsoffline/Lzma;->pos:I

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v5, v6

    move-object/from16 v0, p0

    iput v5, v0, Lcom/croodsoffline/Lzma;->code:I

    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 96
    :cond_85
    new-instance v16, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 97
    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    new-array v0, v4, [B

    move-object/from16 v17, v0

    .line 98
    const/4 v14, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 99
    const-wide/16 v10, 0x0

    cmp-long v7, v2, v10

    if-gez v7, :cond_a4

    const-wide/32 v2, 0x7fffffff

    :cond_a4
    move v15, v4

    .line 100
    :goto_a5
    int-to-long v10, v14

    cmp-long v4, v10, v2

    if-gez v4, :cond_15d

    .line 101
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iget v7, v0, Lcom/croodsoffline/Lzma;->pb:I

    shl-int/2addr v4, v7

    add-int/lit8 v4, v4, -0x1

    and-int v10, v14, v4

    .line 102
    shl-int/lit8 v4, v15, 0x4

    add-int/lit8 v4, v4, 0x0

    add-int/2addr v4, v10

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_132

    .line 103
    if-lez v14, :cond_119

    add-int/lit8 v4, v14, -0x1

    aget-byte v4, v17, v4

    and-int/lit16 v4, v4, 0xff

    .line 104
    :goto_c9
    const/4 v7, 0x1

    move-object/from16 v0, p0

    iget v10, v0, Lcom/croodsoffline/Lzma;->lp:I

    shl-int/2addr v7, v10

    add-int/lit8 v7, v7, -0x1

    and-int/2addr v7, v14

    move-object/from16 v0, p0

    iget v10, v0, Lcom/croodsoffline/Lzma;->lc:I

    shl-int/2addr v7, v10

    move-object/from16 v0, p0

    iget v10, v0, Lcom/croodsoffline/Lzma;->lc:I

    rsub-int/lit8 v10, v10, 0x8

    shr-int/2addr v4, v10

    add-int/2addr v4, v7

    mul-int/lit16 v4, v4, 0x300

    add-int/lit16 v10, v4, 0x737

    .line 105
    const/4 v4, 0x1

    .line 106
    const/4 v7, 0x7

    if-lt v15, v7, :cond_10a

    .line 107
    sub-int v7, v14, v9

    add-int/lit8 v7, v7, -0x1

    aget-byte v7, v17, v7

    and-int/lit16 v7, v7, 0xff

    .line 108
    :cond_ef
    const/16 v11, 0x100

    if-ge v4, v11, :cond_10a

    .line 109
    shr-int/lit8 v11, v7, 0x7

    and-int/lit8 v11, v11, 0x1

    .line 110
    shl-int/lit8 v7, v7, 0x1

    .line 111
    add-int/lit8 v12, v11, 0x1

    shl-int/lit8 v12, v12, 0x8

    add-int/2addr v12, v10

    add-int/2addr v12, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v12}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v12

    .line 112
    shl-int/lit8 v4, v4, 0x1

    or-int/2addr v4, v12

    .line 113
    if-eq v11, v12, :cond_ef

    .line 116
    :cond_10a
    :goto_10a
    const/16 v7, 0x100

    if-ge v4, v7, :cond_11b

    shl-int/lit8 v7, v4, 0x1

    add-int/2addr v4, v10

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    or-int/2addr v4, v7

    goto :goto_10a

    .line 103
    :cond_119
    const/4 v4, 0x0

    goto :goto_c9

    .line 117
    :cond_11b
    add-int/lit8 v10, v14, 0x1

    int-to-byte v4, v4

    aput-byte v4, v17, v14

    .line 118
    const/4 v4, 0x4

    if-ge v15, v4, :cond_128

    const/4 v4, 0x0

    :goto_124
    move v15, v4

    move v14, v10

    .line 119
    goto/16 :goto_a5

    .line 118
    :cond_128
    const/16 v4, 0xa

    if-ge v15, v4, :cond_12f

    add-int/lit8 v4, v15, -0x3

    goto :goto_124

    :cond_12f
    add-int/lit8 v4, v15, -0x6

    goto :goto_124

    .line 122
    :cond_132
    add-int/lit16 v4, v15, 0xc0

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_1bd

    .line 124
    const/16 v4, 0x333

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v10}, Lcom/croodsoffline/Lzma;->len(II)I

    move-result v5

    .line 125
    const/4 v4, 0x7

    if-ge v15, v4, :cond_16a

    const/4 v7, 0x7

    .line 126
    :goto_148
    const/4 v4, 0x4

    if-ge v5, v4, :cond_16d

    move v4, v5

    :goto_14c
    shl-int/lit8 v4, v4, 0x6

    add-int/lit16 v4, v4, 0x1b0

    const/4 v10, 0x6

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v10}, Lcom/croodsoffline/Lzma;->tree(II)I

    move-result v4

    .line 127
    const/4 v10, 0x4

    if-ge v4, v10, :cond_16f

    .line 134
    :goto_15a
    const/4 v10, -0x1

    if-ne v4, v10, :cond_1a0

    .line 160
    :cond_15d
    const/4 v2, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v2, v14}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 161
    invoke-virtual/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 125
    :cond_16a
    const/16 v7, 0xa

    goto :goto_148

    .line 126
    :cond_16d
    const/4 v4, 0x3

    goto :goto_14c

    .line 129
    :cond_16f
    shr-int/lit8 v10, v4, 0x1

    add-int/lit8 v10, v10, -0x1

    .line 130
    and-int/lit8 v11, v4, 0x1

    or-int/lit8 v11, v11, 0x2

    shl-int/2addr v11, v10

    .line 131
    const/16 v12, 0xe

    if-ge v4, v12, :cond_18a

    add-int/lit16 v12, v11, 0x2b0

    sub-int v4, v12, v4

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v10}, Lcom/croodsoffline/Lzma;->rtree(II)I

    move-result v4

    add-int/2addr v4, v11

    goto :goto_15a

    .line 132
    :cond_18a
    add-int/lit8 v4, v10, -0x4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->direct(I)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    const/16 v10, 0x323

    const/4 v12, 0x4

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v12}, Lcom/croodsoffline/Lzma;->rtree(II)I

    move-result v10

    add-int/2addr v4, v10

    add-int/2addr v4, v11

    goto :goto_15a

    :cond_1a0
    move v10, v5

    move v11, v6

    move v12, v8

    move v13, v9

    .line 157
    :goto_1a4
    add-int/lit8 v8, v10, 0x2

    .line 158
    const/4 v5, 0x0

    move v10, v14

    :goto_1a8
    if-ge v5, v8, :cond_21c

    int-to-long v14, v10

    cmp-long v6, v14, v2

    if-gez v6, :cond_21c

    sub-int v6, v10, v4

    add-int/lit8 v6, v6, -0x1

    aget-byte v6, v17, v6

    aput-byte v6, v17, v10

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v10, 0x1

    move v10, v6

    goto :goto_1a8

    .line 136
    :cond_1bd
    add-int/lit16 v4, v15, 0xcc

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_1e9

    .line 137
    shl-int/lit8 v4, v15, 0x4

    add-int/lit16 v4, v4, 0xf0

    add-int/2addr v4, v10

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_224

    .line 138
    const/4 v4, 0x7

    if-ge v15, v4, :cond_1e6

    const/16 v4, 0x9

    .line 139
    :goto_1d9
    sub-int v7, v14, v9

    add-int/lit8 v7, v7, -0x1

    aget-byte v7, v17, v7

    aput-byte v7, v17, v14

    .line 140
    add-int/lit8 v14, v14, 0x1

    move v15, v4

    .line 141
    goto/16 :goto_a5

    .line 138
    :cond_1e6
    const/16 v4, 0xb

    goto :goto_1d9

    .line 145
    :cond_1e9
    add-int/lit16 v4, v15, 0xd8

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_207

    move v4, v8

    :goto_1f4
    move v8, v9

    .line 154
    :goto_1f5
    const/16 v7, 0x535

    move-object/from16 v0, p0

    invoke-direct {v0, v7, v10}, Lcom/croodsoffline/Lzma;->len(II)I

    move-result v9

    .line 155
    const/4 v7, 0x7

    if-ge v15, v7, :cond_219

    const/16 v7, 0x8

    :goto_202
    move v10, v9

    move v11, v5

    move v12, v6

    move v13, v8

    goto :goto_1a4

    .line 147
    :cond_207
    add-int/lit16 v4, v15, 0xe4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v4

    if-nez v4, :cond_216

    move v4, v6

    move v7, v5

    :goto_213
    move v5, v7

    move v6, v8

    .line 149
    goto :goto_1f4

    :cond_216
    move v4, v5

    move v7, v6

    .line 148
    goto :goto_213

    .line 155
    :cond_219
    const/16 v7, 0xb

    goto :goto_202

    :cond_21c
    move v5, v11

    move v6, v12

    move v8, v13

    move v9, v4

    move v15, v7

    move v14, v10

    .line 159
    goto/16 :goto_a5

    :cond_224
    move v4, v9

    goto :goto_1f5
.end method

.method private tree(II)I
    .registers 7

    .prologue
    const/4 v2, 0x1

    .line 38
    .line 39
    const/4 v0, 0x0

    move v1, v2

    :goto_3
    if-ge v0, p2, :cond_10

    shl-int/lit8 v3, v1, 0x1

    add-int/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/croodsoffline/Lzma;->bit(I)I

    move-result v1

    or-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 40
    :cond_10
    shl-int v0, v2, p2

    sub-int v0, v1, v0

    return v0
.end method
