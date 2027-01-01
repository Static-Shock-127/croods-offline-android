.class final Lcom/croodsoffline/Diag;
.super Ljava/lang/Object;
.source "Diag.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 31
    invoke-static {p0}, Lcom/croodsoffline/Diag;->run(Landroid/content/Context;)V

    return-void
.end method

.method private static fmt(J)Ljava/lang/String;
    .registers 6

    .prologue
    .line 246
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static logcat()Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v0, 0x0

    const/4 v6, 0x1

    .line 199
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 200
    new-array v3, v7, [[Ljava/lang/String;

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "logcat"

    aput-object v4, v1, v0

    const-string v4, "-d"

    aput-object v4, v1, v6

    const-string v4, "-v"

    aput-object v4, v1, v7

    const-string v4, "threadtime"

    aput-object v4, v1, v8

    const-string v4, "-b"

    aput-object v4, v1, v9

    const/4 v4, 0x5

    const-string v5, "main,crash"

    aput-object v5, v1, v4

    const/4 v4, 0x6

    const-string v5, "-t"

    aput-object v5, v1, v4

    const/4 v4, 0x7

    const-string v5, "2500"

    aput-object v5, v1, v4

    aput-object v1, v3, v0

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "logcat"

    aput-object v4, v1, v0

    const-string v4, "-d"

    aput-object v4, v1, v6

    const-string v4, "-v"

    aput-object v4, v1, v7

    const-string v4, "threadtime"

    aput-object v4, v1, v8

    const-string v4, "-t"

    aput-object v4, v1, v9

    const/4 v4, 0x5

    const-string v5, "2500"

    aput-object v5, v1, v4

    aput-object v1, v3, v6

    .line 203
    array-length v4, v3

    move v1, v0

    :goto_55
    if-ge v1, v4, :cond_ba

    aget-object v0, v3, v1

    .line 205
    :try_start_59
    new-instance v5, Ljava/lang/ProcessBuilder;

    invoke-direct {v5, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 207
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 208
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Lcom/croodsoffline/Diag$3;

    invoke-direct {v8, v5, v6}, Lcom/croodsoffline/Diag$3;-><init>(Ljava/io/InputStream;Ljava/io/ByteArrayOutputStream;)V

    invoke-direct {v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 219
    const/4 v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 220
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 221
    const-wide/16 v8, 0x1f40

    invoke-virtual {v7, v8, v9}, Ljava/lang/Thread;->join(J)V
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_86} :catch_a2

    .line 222
    :try_start_86
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_89} :catch_bf

    .line 224
    :goto_89
    :try_start_89
    monitor-enter v6
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_89 .. :try_end_8a} :catch_a2

    :try_start_8a
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    const-string v7, "UTF-8"

    invoke-direct {v0, v5, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    monitor-exit v6
    :try_end_96
    .catchall {:try_start_8a .. :try_end_96} :catchall_9f

    .line 225
    :try_start_96
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    :try_end_99
    .catch Ljava/lang/Throwable; {:try_start_96 .. :try_end_99} :catch_a2

    move-result v5

    const/16 v6, 0xc8

    if-le v5, v6, :cond_b6

    .line 231
    :goto_9e
    return-object v0

    .line 224
    :catchall_9f
    move-exception v0

    :try_start_a0
    monitor-exit v6
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    :try_start_a1
    throw v0
    :try_end_a2
    .catch Ljava/lang/Throwable; {:try_start_a1 .. :try_end_a2} :catch_a2

    .line 227
    :catch_a2
    move-exception v0

    .line 228
    const-string v5, "logcat failed: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    :goto_b2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_55

    .line 226
    :cond_b6
    :try_start_b6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_b6 .. :try_end_b9} :catch_a2

    goto :goto_b2

    .line 231
    :cond_ba
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9e

    .line 222
    :catch_bf
    move-exception v0

    goto :goto_89
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 255
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 256
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 258
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1f

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    if-ge v3, p1, :cond_1f

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_9

    .line 261
    :catchall_1a
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 262
    throw v0

    .line 259
    :cond_1f
    :try_start_1f
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_1a

    move-result-object v0

    .line 261
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 259
    return-object v0
.end method

.method private static readText(Ljava/io/File;I)Ljava/lang/String;
    .registers 5

    .prologue
    .line 267
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, ""

    .line 270
    :goto_8
    return-object v0

    .line 268
    :cond_9
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1, p1}, Lcom/croodsoffline/Diag;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_8

    .line 269
    :catch_1a
    move-exception v0

    .line 270
    const-string v0, ""

    goto :goto_8
.end method

.method private static reasonName(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 235
    packed-switch p0, :pswitch_data_30

    .line 241
    const-string v0, "?"

    :goto_5
    return-object v0

    .line 236
    :pswitch_6
    const-string v0, "UNKNOWN"

    goto :goto_5

    :pswitch_9
    const-string v0, "EXIT_SELF"

    goto :goto_5

    :pswitch_c
    const-string v0, "SIGNALED"

    goto :goto_5

    .line 237
    :pswitch_f
    const-string v0, "LOW_MEMORY"

    goto :goto_5

    :pswitch_12
    const-string v0, "CRASH"

    goto :goto_5

    :pswitch_15
    const-string v0, "CRASH_NATIVE"

    goto :goto_5

    .line 238
    :pswitch_18
    const-string v0, "ANR"

    goto :goto_5

    :pswitch_1b
    const-string v0, "INITIALIZATION_FAILURE"

    goto :goto_5

    :pswitch_1e
    const-string v0, "PERMISSION_CHANGE"

    goto :goto_5

    .line 239
    :pswitch_21
    const-string v0, "EXCESSIVE_RESOURCE_USAGE"

    goto :goto_5

    :pswitch_24
    const-string v0, "USER_REQUESTED"

    goto :goto_5

    .line 240
    :pswitch_27
    const-string v0, "USER_STOPPED"

    goto :goto_5

    :pswitch_2a
    const-string v0, "DEPENDENCY_DIED"

    goto :goto_5

    :pswitch_2d
    const-string v0, "OTHER"

    goto :goto_5

    .line 235
    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
        :pswitch_12
        :pswitch_15
        :pswitch_18
        :pswitch_1b
        :pswitch_1e
        :pswitch_21
        :pswitch_24
        :pswitch_27
        :pswitch_2a
        :pswitch_2d
    .end packed-switch
.end method

.method private static run(Landroid/content/Context;)V
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 49
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    .line 50
    new-instance v14, Ljava/io/File;

    const-string v4, "diag_last_reported"

    invoke-direct {v14, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    new-instance v15, Ljava/io/File;

    const-string v4, "last_java_crash.txt"

    invoke-direct {v15, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    new-instance v16, Ljava/io/File;

    const-string v4, "croods_local.log"

    move-object/from16 v0, v16

    invoke-direct {v0, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    const-wide/16 v4, -0x1

    .line 55
    const/16 v6, 0x40

    :try_start_1f
    invoke-static {v14, v6}, Lcom/croodsoffline/Diag;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_2a} :catch_265

    move-result-wide v4

    move-wide v6, v4

    .line 57
    :goto_2c
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    const/4 v8, 0x0

    .line 60
    const/4 v5, 0x0

    .line 62
    :try_start_33
    const-string v4, "activity"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 63
    const-class v10, Landroid/app/ActivityManager;

    const-string v11, "getHistoricalProcessExitReasons"

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/Class;

    const/4 v13, 0x0

    const-class v18, Ljava/lang/String;

    aput-object v18, v12, v13

    const/4 v13, 0x1

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v18, v12, v13

    const/4 v13, 0x2

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v18, v12, v13

    invoke-virtual {v10, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 65
    const/4 v11, 0x3

    new-array v11, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v11, v12

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v12

    const/4 v12, 0x2

    const/16 v13, 0x8

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v12

    invoke-virtual {v10, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_78} :catch_269

    .line 69
    :goto_78
    new-instance v18, Ljava/lang/StringBuilder;

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    if-eqz v4, :cond_29a

    .line 71
    const/4 v5, 0x0

    .line 72
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    move-wide v10, v6

    :goto_85
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_29b

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .line 73
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v21

    .line 74
    const-string v4, "getTimestamp"

    const/4 v12, 0x0

    new-array v12, v12, [Ljava/lang/Class;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v12, 0x0

    new-array v12, v12, [Ljava/lang/Object;

    move-object/from16 v0, v20

    invoke-virtual {v4, v0, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .line 75
    const-string v4, "getReason"

    const/16 v22, 0x0

    move/from16 v0, v22

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v22, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v0, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/16 v22, 0x0

    move/from16 v0, v22

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v22, v0

    move-object/from16 v0, v20

    move-object/from16 v1, v22

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v22

    .line 76
    const-string v4, "getStatus"

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v23, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    move-object/from16 v0, v20

    move-object/from16 v1, v23

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v23

    .line 77
    const-string v4, "getImportance"

    const/16 v24, 0x0

    move/from16 v0, v24

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v24, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v24

    invoke-virtual {v0, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/16 v24, 0x0

    move/from16 v0, v24

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v24, v0

    move-object/from16 v0, v20

    move-object/from16 v1, v24

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 78
    const-string v24, "getDescription"

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v25, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    move-object/from16 v0, v24

    move-object/from16 v1, v20

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v24

    .line 79
    const-string v25, "getProcessName"

    const/16 v26, 0x0

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v26, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v25

    move-object/from16 v2, v26

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v25

    const/16 v26, 0x0

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v26, v0

    move-object/from16 v0, v25

    move-object/from16 v1, v20

    move-object/from16 v2, v26

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v25

    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v25

    .line 80
    sget-object v26, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v27, "#%d time=%s reason=%d(%s) status=%d importance=%d process=%s desc=%s\n"

    const/16 v28, 0x8

    move/from16 v0, v28

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    .line 82
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v28, v29

    const/16 v29, 0x1

    invoke-static {v12, v13}, Lcom/croodsoffline/Diag;->fmt(J)Ljava/lang/String;

    move-result-object v30

    aput-object v30, v28, v29

    const/16 v29, 0x2

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v28, v29

    const/16 v29, 0x3

    invoke-static/range {v22 .. v22}, Lcom/croodsoffline/Diag;->reasonName(I)Ljava/lang/String;

    move-result-object v30

    aput-object v30, v28, v29

    const/16 v29, 0x4

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v28, v29

    const/16 v29, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v28, v29

    const/4 v4, 0x6

    aput-object v25, v28, v4

    const/4 v4, 0x7

    aput-object v24, v28, v4

    .line 80
    invoke-static/range {v26 .. v28}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    cmp-long v4, v12, v6

    if-lez v4, :cond_27e

    const/4 v4, 0x1

    .line 84
    :goto_1c5
    if-eqz v4, :cond_202

    const/16 v24, 0x2

    move/from16 v0, v22

    move/from16 v1, v24

    if-ne v0, v1, :cond_1d7

    const/16 v24, 0x9

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_201

    :cond_1d7
    const/16 v24, 0x4

    move/from16 v0, v22

    move/from16 v1, v24

    if-eq v0, v1, :cond_201

    const/16 v24, 0x5

    move/from16 v0, v22

    move/from16 v1, v24

    if-eq v0, v1, :cond_201

    const/16 v24, 0x6

    move/from16 v0, v22

    move/from16 v1, v24

    if-eq v0, v1, :cond_201

    const/16 v24, 0x7

    move/from16 v0, v22

    move/from16 v1, v24

    if-eq v0, v1, :cond_201

    const/16 v24, 0x1

    move/from16 v0, v22

    move/from16 v1, v24

    if-ne v0, v1, :cond_202

    if-eqz v23, :cond_202

    .line 85
    :cond_201
    const/4 v8, 0x1

    .line 86
    :cond_202
    if-eqz v4, :cond_25b

    const/4 v4, 0x5

    move/from16 v0, v22

    if-ne v0, v4, :cond_25b

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-nez v4, :cond_25b

    .line 88
    :try_start_20f
    const-string v4, "getTraceInputStream"

    const/16 v22, 0x0

    move/from16 v0, v22

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v22, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v0, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/InputStream;

    .line 89
    if-eqz v4, :cond_25b

    .line 90
    const v20, 0x4b000

    move/from16 v0, v20

    invoke-static {v4, v0}, Lcom/croodsoffline/Diag;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v4

    .line 91
    const-string v20, "--- native crash trace (protobuf tombstone, base64) ---\n"

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    const/16 v20, 0x0

    move/from16 v0, v20

    invoke-static {v4, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    const-string v4, "\n--- end trace ---\n"

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_25b
    .catch Ljava/lang/Throwable; {:try_start_20f .. :try_end_25b} :catch_281

    .line 99
    :cond_25b
    :goto_25b
    cmp-long v4, v12, v10

    if-lez v4, :cond_260

    move-wide v10, v12

    .line 100
    :cond_260
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    .line 101
    goto/16 :goto_85

    .line 55
    :catch_265
    move-exception v6

    move-wide v6, v4

    goto/16 :goto_2c

    .line 66
    :catch_269
    move-exception v4

    .line 67
    const-string v10, "exit reasons unavailable: "

    move-object/from16 v0, v17

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v10, 0xa

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object v4, v5

    goto/16 :goto_78

    .line 83
    :cond_27e
    const/4 v4, 0x0

    goto/16 :goto_1c5

    .line 95
    :catch_281
    move-exception v4

    .line 96
    const-string v20, "trace read failed: "

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v20, 0xa

    move/from16 v0, v20

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_25b

    :cond_29a
    move-wide v10, v6

    .line 103
    :cond_29b
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2de

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-lez v4, :cond_2de

    const/4 v4, 0x1

    move v7, v4

    .line 104
    :goto_2ab
    if-eqz v7, :cond_2b9

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v4, v4, v10

    if-lez v4, :cond_2b9

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    .line 106
    :cond_2b9
    invoke-static {}, Lcom/croodsoffline/Diag;->logcat()Ljava/lang/String;

    move-result-object v12

    .line 107
    const-string v5, ""

    .line 108
    const-string v4, "\n"

    invoke-virtual {v12, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    array-length v0, v13

    move/from16 v19, v0

    const/4 v4, 0x0

    move v6, v4

    :goto_2ca
    move/from16 v0, v19

    if-ge v6, v0, :cond_2e1

    aget-object v4, v13, v6

    .line 109
    const-string v20, "LUAERR"

    move-object/from16 v0, v20

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v20

    if-eqz v20, :cond_541

    .line 108
    :goto_2da
    add-int/lit8 v6, v6, 0x1

    move-object v5, v4

    goto :goto_2ca

    .line 103
    :cond_2de
    const/4 v4, 0x0

    move v7, v4

    goto :goto_2ab

    .line 111
    :cond_2e1
    new-instance v13, Ljava/io/File;

    const-string v4, "diag_last_lua"

    invoke-direct {v13, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_303

    const/16 v4, 0xfa0

    invoke-static {v13, v4}, Lcom/croodsoffline/Diag;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_303

    const/4 v4, 0x1

    move v6, v4

    .line 113
    :goto_2fc
    if-nez v8, :cond_306

    if-nez v7, :cond_306

    if-nez v6, :cond_306

    .line 158
    :cond_302
    :goto_302
    return-void

    .line 112
    :cond_303
    const/4 v4, 0x0

    move v6, v4

    goto :goto_2fc

    .line 114
    :cond_306
    if-eqz v6, :cond_30b

    :try_start_308
    invoke-static {v13, v5}, Lcom/croodsoffline/Diag;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_30b
    .catch Ljava/lang/Throwable; {:try_start_308 .. :try_end_30b} :catch_53c

    .line 116
    :cond_30b
    :goto_30b
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    const-string v4, "The Croods Offline - crash report\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string v4, "generated "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/croodsoffline/Diag;->fmt(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 119
    const-string v4, "device: "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " | android "

    .line 120
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " sdk "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " | build "

    .line 121
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    const-string v4, "abis: "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    :try_start_372
    const-class v4, Landroid/os/Build;

    const-string v5, "SUPPORTED_ABIS"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 125
    array-length v0, v4

    move/from16 v19, v0

    const/4 v5, 0x0

    :goto_385
    move/from16 v0, v19

    if-ge v5, v0, :cond_39f

    aget-object v20, v4, v5

    move-object/from16 v0, v20

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const/16 v21, 0x20

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_396
    .catch Ljava/lang/Throwable; {:try_start_372 .. :try_end_396} :catch_399

    add-int/lit8 v5, v5, 0x1

    goto :goto_385

    .line 126
    :catch_399
    move-exception v4

    sget-object v4, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    :cond_39f
    const/16 v4, 0xa

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 129
    :try_start_3a4
    const-string v4, "android.system.Os"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "sysconf"

    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Class;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    sget-object v21, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v21, v19, v20

    move-object/from16 v0, v19

    invoke-virtual {v4, v5, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    const-string v21, "android.system.OsConstants"

    .line 130
    invoke-static/range {v21 .. v21}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v21

    const-string v22, "_SC_PAGESIZE"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v21

    const/16 v22, 0x0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v19, v20

    move-object/from16 v0, v19

    invoke-virtual {v4, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 131
    const-string v5, "page size: "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3f8
    .catch Ljava/lang/Throwable; {:try_start_3a4 .. :try_end_3f8} :catch_4b5

    .line 133
    :goto_3f8
    const-string v4, "\n=== previous process exits ===\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 134
    const-string v4, "\n=== last java crash ===\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v7, :cond_411

    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4bd

    :cond_411
    const v4, 0x9c40

    invoke-static {v15, v4}, Lcom/croodsoffline/Diag;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    :goto_418
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    const-string v4, "\n=== server log ===\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    new-instance v4, Ljava/io/File;

    const-string v5, "croods_local.log.1"

    invoke-direct {v4, v9, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const v5, 0x186a0

    invoke-static {v4, v5}, Lcom/croodsoffline/Diag;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1f40

    invoke-static {v4, v5}, Lcom/croodsoffline/Diag;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    const v4, 0x186a0

    move-object/from16 v0, v16

    invoke-static {v0, v4}, Lcom/croodsoffline/Diag;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x4e20

    invoke-static {v4, v5}, Lcom/croodsoffline/Diag;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    const-string v4, "\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 140
    :try_start_454
    new-instance v4, Ljava/io/File;

    const-string v5, "offline_saves"

    invoke-direct {v4, v9, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 142
    if-eqz v5, :cond_4d1

    .line 143
    const-string v4, "\n=== saves ===\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    array-length v9, v5

    const/4 v4, 0x0

    :goto_468
    if-ge v4, v9, :cond_4d1

    aget-object v15, v5, v4

    .line 145
    const-string v16, "--- "

    move-object/from16 v0, v16

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, " ("

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v18

    move-object/from16 v0, v16

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, " bytes, base64) ---\n"

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    new-instance v16, Ljava/io/FileInputStream;

    move-object/from16 v0, v16

    invoke-direct {v0, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const v15, 0x64000

    move-object/from16 v0, v16

    invoke-static {v0, v15}, Lcom/croodsoffline/Diag;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v15

    const/16 v16, 0x2

    invoke-static/range {v15 .. v16}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const/16 v16, 0xa

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_4b2
    .catch Ljava/lang/Throwable; {:try_start_454 .. :try_end_4b2} :catch_4c1

    .line 144
    add-int/lit8 v4, v4, 0x1

    goto :goto_468

    .line 132
    :catch_4b5
    move-exception v4

    const-string v4, "page size: ?\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3f8

    .line 134
    :cond_4bd
    const-string v4, "(none)\n"

    goto/16 :goto_418

    .line 149
    :catch_4c1
    move-exception v4

    .line 150
    const-string v5, "saves dump failed: "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 152
    :cond_4d1
    const-string v4, "\n=== logcat ===\n"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "croods_report_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyyMMdd_HHmmss"

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v9, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".txt"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 155
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v9, "UTF-8"

    invoke-virtual {v5, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    move-object/from16 v0, p0

    invoke-static {v0, v4, v5}, Lcom/croodsoffline/Diag;->save(Landroid/content/Context;Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v4

    .line 156
    :try_start_515
    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lcom/croodsoffline/Diag;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_51c
    .catch Ljava/lang/Throwable; {:try_start_515 .. :try_end_51c} :catch_53f

    .line 157
    :goto_51c
    if-nez v8, :cond_522

    if-nez v7, :cond_522

    if-eqz v6, :cond_302

    :cond_522
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Croods crash report saved: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lcom/croodsoffline/Diag;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_302

    .line 114
    :catch_53c
    move-exception v4

    goto/16 :goto_30b

    .line 156
    :catch_53f
    move-exception v5

    goto :goto_51c

    :cond_541
    move-object v4, v5

    goto/16 :goto_2da
.end method

.method static save(Landroid/content/Context;Ljava/lang/String;[B)Ljava/lang/String;
    .registers 7

    .prologue
    .line 162
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 163
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 164
    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v2, "mime_type"

    const-string v3, "text/plain"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    const-string v2, "relative_path"

    const-string v3, "Download/"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    const-string v2, "content://media/external/downloads"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 168
    if-eqz v1, :cond_64

    .line 169
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b} :catch_4b

    move-result-object v0

    .line 170
    :try_start_2c
    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_46

    :try_start_2f
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Downloads/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 184
    :goto_45
    return-object v0

    .line 170
    :catchall_46
    move-exception v1

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_4b} :catch_4b

    .line 173
    :catch_4b
    move-exception v0

    .line 174
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "croods-local: downloads save failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 177
    :cond_64
    const/4 v0, 0x0

    :try_start_65
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 178
    if-nez v0, :cond_6f

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 179
    :cond_6f
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_79} :catch_89

    .line 181
    :try_start_79
    invoke-virtual {v0, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_84

    :try_start_7c
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 182
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_45

    .line 181
    :catchall_84
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw v1
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_7c .. :try_end_89} :catch_89

    .line 183
    :catch_89
    move-exception v0

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(could not save: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_45
.end method

.method static start(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 35
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/croodsoffline/Diag$1;

    invoke-direct {v1, p0}, Lcom/croodsoffline/Diag$1;-><init>(Landroid/content/Context;)V

    const-string v2, "croods-diag"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 44
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 45
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 46
    return-void
.end method

.method private static tail(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 250
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    :goto_6
    return-object p0

    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_6
.end method

.method static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 190
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/croodsoffline/Diag$2;

    invoke-direct {v1, p0, p1}, Lcom/croodsoffline/Diag$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_11} :catch_12

    .line 196
    :goto_11
    return-void

    .line 195
    :catch_12
    move-exception v0

    goto :goto_11
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 275
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 276
    :try_start_5
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_12

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 277
    return-void

    .line 276
    :catchall_12
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
.end method
