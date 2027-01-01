.class final Lcom/croodsoffline/Rescue;
.super Ljava/lang/Object;
.source "Rescue.java"


# static fields
.field private static final DATA:Ljava/lang/String; = ""

.field private static final NAME:Ljava/lang/String; = "5b6d795d2f5b636c69656e745d2f5b646973744368616e6e656c5d2f73746f6e655f736176655f3233.sav"


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 46
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 48
    :try_start_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 49
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 50
    :goto_e
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1e

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_19

    goto :goto_e

    .line 52
    :catchall_19
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0

    .line 51
    :cond_1e
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/croodsoffline/Rescue;->write(Ljava/io/File;[B)V
    :try_end_25
    .catchall {:try_start_1e .. :try_end_25} :catchall_19

    .line 52
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 53
    return-void
.end method

.method static guard(Ljava/io/File;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 38
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x55

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x64

    div-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_38

    .line 39
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".prewipe.bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/croodsoffline/Rescue;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_38} :catch_39

    .line 43
    :cond_38
    :goto_38
    return-void

    .line 40
    :catch_39
    move-exception v0

    .line 41
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "croods-local: backup failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_38
.end method

.method static run(Ljava/io/File;)V
    .registers 9

    .prologue
    const/4 v7, 0x3

    const/4 v5, 0x2

    const/4 v0, 0x1

    .line 11
    :try_start_3
    new-instance v2, Ljava/io/File;

    const-string v1, "rescue_slot2.done"

    invoke-direct {v2, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 12
    const-string v1, ""

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5c

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_5c

    .line 13
    const/4 v1, 0x2

    invoke-static {p0, v1}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v3

    .line 14
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 15
    new-instance v4, Ljava/io/File;

    const-string v1, "5b6d795d2f5b636c69656e745d2f5b646973744368616e6e656c5d2f73746f6e655f736176655f3233.sav"

    invoke-direct {v4, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 16
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-static {v3}, Lcom/croodsoffline/SaveStats;->read(Ljava/io/File;)Lcom/croodsoffline/SaveStats;

    move-result-object v1

    .line 17
    :goto_31
    if-eqz v1, :cond_37

    iget v1, v1, Lcom/croodsoffline/SaveStats;->level:I

    if-gt v1, v5, :cond_52

    .line 18
    :cond_37
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_47

    new-instance v1, Ljava/io/File;

    const-string v5, "5b6d795d2f5b636c69656e745d2f5b646973744368616e6e656c5d2f73746f6e655f736176655f3233.sav.before_rescue"

    invoke-direct {v1, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v1}, Lcom/croodsoffline/Rescue;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 19
    :cond_47
    const-string v1, ""

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v4, v1}, Lcom/croodsoffline/Rescue;->write(Ljava/io/File;[B)V

    .line 21
    :cond_52
    const/4 v1, 0x1

    new-array v1, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x1

    aput-byte v4, v1, v3

    invoke-static {v2, v1}, Lcom/croodsoffline/Rescue;->write(Ljava/io/File;[B)V

    .line 23
    :cond_5c
    :goto_5c
    if-gt v0, v7, :cond_bb

    .line 24
    invoke-static {p0, v0}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v1

    .line 25
    new-instance v2, Ljava/io/File;

    const-string v3, "5b6d795d2f5b636c69656e745d2f5b646973744368616e6e656c5d2f73746f6e655f736176655f3233.sav"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_74

    .line 23
    :cond_6f
    :goto_6f
    add-int/lit8 v0, v0, 0x1

    goto :goto_5c

    .line 16
    :cond_72
    const/4 v1, 0x0

    goto :goto_31

    .line 27
    :cond_74
    invoke-static {v1}, Lcom/croodsoffline/SaveStats;->read(Ljava/io/File;)Lcom/croodsoffline/SaveStats;

    move-result-object v3

    .line 28
    if-eqz v3, :cond_6f

    iget v4, v3, Lcom/croodsoffline/SaveStats;->level:I

    if-lt v4, v7, :cond_6f

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "5b6d795d2f5b636c69656e745d2f5b646973744368616e6e656c5d2f73746f6e655f736176655f3233.sav.L"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v3, v3, Lcom/croodsoffline/SaveStats;->level:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".bak"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lcom/croodsoffline/Rescue;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_a1} :catch_a2

    goto :goto_6f

    .line 30
    :catch_a2
    move-exception v0

    .line 31
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "croods-local: rescue failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 33
    :cond_bb
    return-void
.end method

.method private static write(Ljava/io/File;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 56
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".rtmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 58
    :try_start_21
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_4d

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 59
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_52

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot write "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :catchall_4d
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0

    .line 60
    :cond_52
    return-void
.end method
