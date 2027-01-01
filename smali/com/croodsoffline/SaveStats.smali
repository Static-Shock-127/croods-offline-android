.class final Lcom/croodsoffline/SaveStats;
.super Ljava/lang/Object;
.source "SaveStats.java"


# instance fields
.field coins:I

.field gems:I

.field level:I


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, -0x1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput v0, p0, Lcom/croodsoffline/SaveStats;->level:I

    iput v0, p0, Lcom/croodsoffline/SaveStats;->coins:I

    iput v0, p0, Lcom/croodsoffline/SaveStats;->gems:I

    return-void
.end method

.method private static num(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .prologue
    .line 42
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_17
    return v0

    :cond_18
    const/4 v0, -0x1

    goto :goto_17
.end method

.method static read(Ljava/io/File;)Lcom/croodsoffline/SaveStats;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 13
    new-instance v0, Lcom/croodsoffline/SaveStats;

    invoke-direct {v0}, Lcom/croodsoffline/SaveStats;-><init>()V

    .line 15
    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 16
    if-nez v4, :cond_d

    .line 38
    :cond_c
    :goto_c
    return-object v0

    .line 17
    :cond_d
    array-length v5, v4

    move v3, v2

    :goto_f
    if-ge v3, v5, :cond_c

    aget-object v1, v4, v3

    .line 18
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".sav"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_29

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x64

    cmp-long v6, v6, v8

    if-gez v6, :cond_2d

    .line 17
    :cond_29
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_f

    .line 19
    :cond_2d
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v6, v6

    new-array v6, v6, [B

    .line 20
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_39} :catch_8b

    move v1, v2

    .line 23
    :goto_3a
    :try_start_3a
    array-length v8, v6

    if-ge v1, v8, :cond_47

    array-length v8, v6

    sub-int/2addr v8, v1

    invoke-virtual {v7, v6, v1, v8}, Ljava/io/FileInputStream;->read([BII)I
    :try_end_42
    .catchall {:try_start_3a .. :try_end_42} :catchall_a4

    move-result v8

    if-lez v8, :cond_47

    add-int/2addr v1, v8

    goto :goto_3a

    .line 25
    :cond_47
    :try_start_47
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 27
    new-instance v1, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v1, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v6, 0x8

    invoke-static {v1, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 28
    array-length v6, v1

    const/16 v7, 0xe

    if-lt v6, v7, :cond_29

    const/4 v6, 0x0

    aget-byte v6, v1, v6

    const/16 v7, 0x5d

    if-ne v6, v7, :cond_29

    .line 29
    new-instance v2, Ljava/lang/String;

    invoke-static {v1}, Lcom/croodsoffline/Lzma;->decode([B)[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 30
    const-string v1, "Coins = (\\d+)"

    invoke-static {v2, v1}, Lcom/croodsoffline/SaveStats;->num(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/croodsoffline/SaveStats;->coins:I

    .line 31
    const-string v1, "Rovios = (\\d+)"

    invoke-static {v2, v1}, Lcom/croodsoffline/SaveStats;->num(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/croodsoffline/SaveStats;->gems:I

    .line 32
    const-string v1, "playerXPData = \\{[\\s\\S]*?level = (\\d+)"

    invoke-static {v2, v1}, Lcom/croodsoffline/SaveStats;->num(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/croodsoffline/SaveStats;->level:I
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_8a} :catch_8b

    goto :goto_c

    .line 35
    :catch_8b
    move-exception v1

    .line 36
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stats failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->note(Ljava/lang/String;)V

    goto/16 :goto_c

    .line 25
    :catchall_a4
    move-exception v1

    :try_start_a5
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 26
    throw v1
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_a5 .. :try_end_a9} :catch_8b
.end method
