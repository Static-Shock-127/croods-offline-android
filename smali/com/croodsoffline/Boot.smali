.class public Lcom/croodsoffline/Boot;
.super Landroid/app/Application;
.source "Boot.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 5

    .prologue
    .line 12
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 13
    sput-object p0, Lcom/croodsoffline/PlayLog;->ctx:Landroid/content/Context;

    .line 14
    invoke-static {p0}, Lcom/croodsoffline/Shelf;->install(Landroid/app/Application;)V

    .line 16
    :try_start_8
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/croodsoffline/Boot;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "croods_local.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    .line 17
    invoke-virtual {p0}, Lcom/croodsoffline/Boot;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "last_java_crash.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 16
    invoke-static {v0, v1}, Lcom/croodsoffline/LocalServer;->setDiagFiles(Ljava/io/File;Ljava/io/File;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_21} :catch_66

    .line 21
    :goto_21
    :try_start_21
    invoke-virtual {p0}, Lcom/croodsoffline/Boot;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/SaveSlots;->applyPending(Ljava/io/File;)V

    invoke-static {v0}, Lcom/croodsoffline/Rescue;->run(Ljava/io/File;)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_2b} :catch_64

    .line 25
    :goto_2b
    :try_start_2b
    invoke-virtual {p0}, Lcom/croodsoffline/Boot;->getPackageCodePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/croodsoffline/Boot;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/croodsoffline/LocalServer;->start(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_3a} :catch_44

    .line 30
    :goto_3a
    :try_start_3a
    invoke-static {p0}, Lcom/croodsoffline/Cutout;->install(Landroid/app/Application;)V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3d} :catch_5e

    .line 34
    :goto_3d
    :try_start_3d
    invoke-static {}, Lcom/croodsoffline/MainGuard;->install()V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_40} :catch_60

    .line 38
    :goto_40
    :try_start_40
    invoke-static {p0}, Lcom/croodsoffline/Diag;->start(Landroid/content/Context;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_43} :catch_62

    .line 41
    :goto_43
    return-void

    .line 26
    :catch_44
    move-exception v0

    .line 27
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "croods-local: boot failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_3a

    .line 31
    :catch_5e
    move-exception v0

    goto :goto_3d

    .line 35
    :catch_60
    move-exception v0

    goto :goto_40

    .line 39
    :catch_62
    move-exception v0

    goto :goto_43

    .line 22
    :catch_64
    move-exception v0

    goto :goto_2b

    .line 18
    :catch_66
    move-exception v0

    goto :goto_21
.end method
