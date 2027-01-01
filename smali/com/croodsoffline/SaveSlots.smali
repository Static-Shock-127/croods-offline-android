.class final Lcom/croodsoffline/SaveSlots;
.super Ljava/lang/Object;
.source "SaveSlots.java"


# static fields
.field static final COUNT:I = 0x3

.field private static final CURRENT:Ljava/lang/String; = "slot_current.txt"

.field private static final PENDING:Ljava/lang/String; = "slot_wipe.txt"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applyPending(Ljava/io/File;)V
    .registers 7

    .prologue
    .line 43
    new-instance v1, Ljava/io/File;

    const-string v0, "slot_wipe.txt"

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 44
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_e

    .line 54
    :goto_d
    return-void

    .line 46
    :cond_e
    :try_start_e
    invoke-static {v1}, Lcom/croodsoffline/SaveSlots;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1a
    if-ge v0, v3, :cond_3a

    aget-object v4, v2, v0

    .line 47
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_27

    .line 46
    :cond_24
    :goto_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 48
    :cond_27
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 49
    const/4 v5, 0x1

    if-lt v4, v5, :cond_24

    const/4 v5, 0x3

    if-gt v4, v5, :cond_24

    invoke-static {p0, v4}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lcom/croodsoffline/SaveSlots;->wipe(Ljava/io/File;)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_38} :catch_39

    goto :goto_24

    .line 51
    :catch_39
    move-exception v0

    .line 53
    :cond_3a
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_d
.end method

.method static current(Ljava/io/File;)I
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 23
    :try_start_1
    new-instance v0, Ljava/io/File;

    const-string v2, "slot_current.txt"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/croodsoffline/SaveSlots;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_13} :catch_1a

    move-result v0

    .line 24
    if-lt v0, v1, :cond_1b

    const/4 v2, 0x3

    if-gt v0, v2, :cond_1b

    .line 27
    :goto_19
    return v0

    .line 25
    :catch_1a
    move-exception v0

    :cond_1b
    move v0, v1

    .line 27
    goto :goto_19
.end method

.method static dirFor(Ljava/io/File;I)Ljava/io/File;
    .registers 5

    .prologue
    .line 18
    new-instance v1, Ljava/io/File;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    const-string v0, "offline_saves"

    :goto_7
    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "offline_saves_s"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7
.end method

.method static lastPlayed(Ljava/io/File;)J
    .registers 11

    .prologue
    const-wide/16 v2, 0x0

    .line 67
    .line 68
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 69
    if-nez v5, :cond_a

    move-wide v0, v2

    .line 73
    :cond_9
    return-wide v0

    .line 70
    :cond_a
    array-length v6, v5

    const/4 v4, 0x0

    move-wide v0, v2

    :goto_d
    if-ge v4, v6, :cond_9

    aget-object v7, v5, v4

    .line 71
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".sav"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_31

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    cmp-long v8, v8, v2

    if-lez v8, :cond_31

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v8, v8, v0

    if-lez v8, :cond_31

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 70
    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_d
.end method

.method static queueWipe(Ljava/io/File;I)V
    .registers 5

    .prologue
    .line 36
    new-instance v1, Ljava/io/File;

    const-string v0, "slot_wipe.txt"

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 37
    const-string v0, ""

    .line 38
    :try_start_9
    invoke-static {v1}, Lcom/croodsoffline/SaveSlots;->read(Ljava/io/File;)Ljava/lang/String;
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_c} :catch_28

    move-result-object v0

    .line 39
    :goto_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/croodsoffline/SaveSlots;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    return-void

    .line 38
    :catch_28
    move-exception v2

    goto :goto_d
.end method

.method private static read(Ljava/io/File;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 77
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 79
    :try_start_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 80
    const/16 v2, 0x100

    new-array v2, v2, [B

    .line 82
    :goto_e
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1e

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_19

    goto :goto_e

    .line 85
    :catchall_19
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 86
    throw v0

    .line 83
    :cond_1e
    :try_start_1e
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_29
    .catchall {:try_start_1e .. :try_end_29} :catchall_19

    .line 85
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 83
    return-object v2
.end method

.method static setCurrent(Ljava/io/File;I)V
    .registers 4

    .prologue
    .line 31
    new-instance v0, Ljava/io/File;

    const-string v1, "slot_current.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/croodsoffline/SaveSlots;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method static wipe(Ljava/io/File;)V
    .registers 7

    .prologue
    .line 57
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 58
    if-nez v1, :cond_7

    .line 63
    :cond_6
    return-void

    .line 59
    :cond_7
    array-length v2, v1

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v2, :cond_6

    aget-object v3, v1, v0

    .line 60
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 61
    const-string v5, ".sav"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_21

    const-string v5, ".tmp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_24

    :cond_21
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 59
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_9
.end method

.method private static write(Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 91
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_17

    .line 92
    :try_start_5
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_12

    :try_start_e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 95
    :goto_11
    return-void

    .line 92
    :catchall_12
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_17} :catch_17

    .line 93
    :catch_17
    move-exception v0

    goto :goto_11
.end method
