.class public final Lcom/croodsoffline/LocalServer;
.super Ljava/lang/Object;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/croodsoffline/LocalServer$Route;,
        Lcom/croodsoffline/LocalServer$Request;,
        Lcom/croodsoffline/LocalServer$Response;
    }
.end annotation


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "assets/offline/files/"

.field private static final ASSET_KEY:[B

.field private static final CMD_PREFIX:Ljava/lang/String; = "croods-cmd:"

.field private static final LATIN1:Ljava/nio/charset/Charset;

.field private static final MAX_BODY:I = 0x4000000

.field private static final ONCE_ENTRY:Ljava/lang/String; = "assets/offline/once/IAP"

.field public static final PORT:I = 0x492e

.field private static final ROUTES_DIR:Ljava/lang/String; = "assets/offline/"

.field private static final ROUTES_INDEX:Ljava/lang/String; = "assets/offline/routes.tsv"

.field private static final UTF8:Ljava/nio/charset/Charset;

.field private static volatile crashFile:Ljava/io/File;

.field private static instance:Lcom/croodsoffline/LocalServer;

.field private static volatile logFile:Ljava/io/File;


# instance fields
.field private final base:Ljava/lang/String;

.field private volatile curSlot:I

.field private final encAssets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private final encMd5:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final filesDir:Ljava/io/File;

.field private iapIsOnce:Z

.field private iapPlain:[B

.field private onceMarker:Ljava/io/File;

.field private oncePlain:[B

.field private pendingSlot:I

.field private pendingWipe:Z

.field private final port:I

.field private final routes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/croodsoffline/LocalServer$Route;",
            ">;"
        }
    .end annotation
.end field

.field private volatile saveDir:Ljava/io/File;

.field private final saveLock:Ljava/lang/Object;

.field private serverSocket:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 49
    const-string v0, "38a89ab39f107ae8a05e943442840399439631f86cf8c2a8874900178e2fdba5"

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->hex(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcom/croodsoffline/LocalServer;->ASSET_KEY:[B

    .line 52
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    .line 53
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/croodsoffline/LocalServer;->LATIN1:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->saveLock:Ljava/lang/Object;

    .line 66
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->encAssets:Ljava/util/Map;

    .line 73
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->encMd5:Ljava/util/Map;

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->routes:Ljava/util/Map;

    .line 121
    iput p3, p0, Lcom/croodsoffline/LocalServer;->port:I

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->base:Ljava/lang/String;

    .line 123
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    .line 124
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v0}, Lcom/croodsoffline/SaveSlots;->current(Ljava/io/File;)I

    move-result v0

    iput v0, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    .line 125
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    iget v1, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    invoke-static {v0, v1}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    .line 126
    new-instance v0, Ljava/io/File;

    const-string v1, "gemfix_v3.done"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->onceMarker:Ljava/io/File;

    .line 127
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_8b

    .line 128
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    :cond_8b
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 132
    :try_start_90
    invoke-direct {p0, v1}, Lcom/croodsoffline/LocalServer;->loadRoutes(Ljava/util/zip/ZipFile;)V

    .line 133
    invoke-direct {p0, v1}, Lcom/croodsoffline/LocalServer;->loadAssets(Ljava/util/zip/ZipFile;)V
    :try_end_96
    .catchall {:try_start_90 .. :try_end_96} :catchall_9a

    .line 135
    :try_start_96
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_99} :catch_9f

    .line 137
    :goto_99
    return-void

    .line 135
    :catchall_9a
    move-exception v0

    :try_start_9b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9e
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_9e} :catch_a1

    .line 136
    :goto_9e
    throw v0

    .line 135
    :catch_9f
    move-exception v0

    goto :goto_99

    :catch_a1
    move-exception v1

    goto :goto_9e
.end method

.method private acceptLoop()V
    .registers 4

    .prologue
    .line 194
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_15

    move-result-object v0

    .line 200
    new-instance v1, Lcom/croodsoffline/LocalServer$2;

    const-string v2, "croods-local-conn"

    invoke-direct {v1, p0, v2, v0}, Lcom/croodsoffline/LocalServer$2;-><init>(Lcom/croodsoffline/LocalServer;Ljava/lang/String;Ljava/net/Socket;)V

    .line 203
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 204
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 195
    :catch_15
    move-exception v0

    .line 196
    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-eqz v1, :cond_1f

    return-void

    .line 197
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "accept: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_0
.end method

.method static synthetic access$000(Lcom/croodsoffline/LocalServer;)V
    .registers 1

    .prologue
    .line 39
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->acceptLoop()V

    return-void
.end method

.method static synthetic access$100(Lcom/croodsoffline/LocalServer;Ljava/net/Socket;)V
    .registers 2

    .prologue
    .line 39
    invoke-direct {p0, p1}, Lcom/croodsoffline/LocalServer;->serve(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 39
    invoke-static {p0, p1}, Lcom/croodsoffline/LocalServer;->recordCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Throwable;)Z
    .registers 2

    .prologue
    .line 39
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->hasSecurityException(Ljava/lang/Throwable;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 39
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    return-void
.end method

.method private applyPendingSwitch()Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 558
    iget v0, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    if-ge v0, v2, :cond_8

    move v0, v1

    .line 569
    :goto_7
    return v0

    .line 559
    :cond_8
    iget v0, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    .line 560
    iget-object v3, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v3, v0}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v3

    .line 561
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_19

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 562
    :cond_19
    iget-boolean v4, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    if-eqz v4, :cond_20

    invoke-static {v3}, Lcom/croodsoffline/SaveSlots;->wipe(Ljava/io/File;)V

    .line 563
    :cond_20
    iput-object v3, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    .line 564
    iput v0, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    .line 565
    iget-object v3, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v3, v0}, Lcom/croodsoffline/SaveSlots;->setCurrent(Ljava/io/File;I)V

    .line 566
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "switched to slot "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v0, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    if-eqz v0, :cond_4f

    const-string v0, " (new game)"

    :goto_3e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 567
    iput v1, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    .line 568
    iput-boolean v1, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    move v0, v2

    .line 569
    goto :goto_7

    .line 566
    :cond_4f
    const-string v0, ""

    goto :goto_3e
.end method

.method private static baseName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 692
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 693
    if-gez v0, :cond_9

    :goto_8
    return-object p0

    :cond_9
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_8
.end method

.method private begin()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 179
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V

    .line 180
    invoke-virtual {v0, v4}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 181
    new-instance v1, Ljava/net/InetSocketAddress;

    const/4 v2, 0x4

    new-array v2, v2, [B

    fill-array-data v2, :array_30

    invoke-static {v2}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v2

    iget v3, p0, Lcom/croodsoffline/LocalServer;->port:I

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 182
    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->serverSocket:Ljava/net/ServerSocket;

    .line 183
    new-instance v0, Lcom/croodsoffline/LocalServer$1;

    const-string v1, "croods-local-accept"

    invoke-direct {v0, p0, v1}, Lcom/croodsoffline/LocalServer$1;-><init>(Lcom/croodsoffline/LocalServer;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 187
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 188
    return-void

    .line 181
    nop

    :array_30
    .array-data 1
        0x7ft
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method private static encrypt([B)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 673
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 674
    const/4 v1, 0x1

    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    sget-object v3, Lcom/croodsoffline/LocalServer;->ASSET_KEY:[B

    const-string v4, "AES"

    invoke-direct {v2, v3, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v3, Ljavax/crypto/spec/IvParameterSpec;

    const/16 v4, 0x10

    new-array v4, v4, [B

    invoke-direct {v3, v4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    invoke-virtual {v0, v1, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 675
    invoke-virtual {v0, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    return-object v0
.end method

.method private handle(Lcom/croodsoffline/LocalServer$Request;)Lcom/croodsoffline/LocalServer$Response;
    .registers 8

    .prologue
    const/16 v5, 0x23

    const/4 v4, 0x0

    .line 401
    iget-object v2, p1, Lcom/croodsoffline/LocalServer$Request;->method:Ljava/lang/String;

    .line 402
    const-string v0, "GET"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    const-string v0, "POST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    const-string v0, "PUT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    const-string v0, "DELETE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 403
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    const/16 v1, 0x1f5

    const-string v2, "Unsupported method"

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "text/plain"

    invoke-direct {v0, v1, v2, v3}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    .line 419
    :goto_36
    return-object v0

    .line 405
    :cond_37
    iget-object v1, p1, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    .line 406
    const-string v0, ""

    .line 407
    const/16 v3, 0x3f

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 408
    if-ltz v3, :cond_4d

    .line 409
    add-int/lit8 v0, v3, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 410
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 412
    :cond_4d
    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 413
    if-ltz v3, :cond_57

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 414
    :cond_57
    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 415
    if-ltz v3, :cond_61

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 417
    :cond_61
    iget-object v3, p1, Lcom/croodsoffline/LocalServer$Request;->body:[B

    invoke-direct {p0, v2, v1, v0, v3}, Lcom/croodsoffline/LocalServer;->route(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lcom/croodsoffline/LocalServer$Response;

    move-result-object v0

    .line 418
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/croodsoffline/LocalServer$Response;->code:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_36
.end method

.method private handleCmd(Ljava/lang/String;)V
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 537
    :try_start_2
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 538
    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 539
    if-lt v3, v0, :cond_14

    const/4 v4, 0x3

    if-le v3, v4, :cond_15

    .line 554
    :cond_14
    :goto_14
    return-void

    .line 540
    :cond_15
    const-string v4, "switch"

    const/4 v5, 0x0

    aget-object v5, v2, v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_64

    iput v3, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    .line 550
    :cond_25
    :goto_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "slot command "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (applies on next load)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_41} :catch_42

    goto :goto_14

    .line 551
    :catch_42
    move-exception v0

    .line 552
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad slot command "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_14

    .line 541
    :cond_64
    :try_start_64
    const-string v4, "new"

    const/4 v5, 0x0

    aget-object v5, v2, v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_75

    iput v3, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    goto :goto_25

    .line 542
    :cond_75
    const-string v4, "pick"

    const/4 v5, 0x0

    aget-object v5, v2, v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    .line 543
    iput v3, p0, Lcom/croodsoffline/LocalServer;->pendingSlot:I

    .line 544
    iget v2, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    if-eq v3, v2, :cond_a2

    iget-object v2, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/croodsoffline/SaveSlots;->lastPlayed(Ljava/io/File;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_a2

    :goto_96
    iput-boolean v0, p0, Lcom/croodsoffline/LocalServer;->pendingWipe:Z

    .line 546
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->applyPendingSwitch()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->rebuildIap()V

    goto :goto_25

    :cond_a2
    move v0, v1

    .line 544
    goto :goto_96

    .line 548
    :cond_a4
    const-string v0, "export"

    const/4 v1, 0x0

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v0}, Lcom/croodsoffline/PlayLog;->export(Ljava/io/File;)V
    :try_end_b4
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_b4} :catch_42

    goto/16 :goto_14
.end method

.method private static hasSecurityException(Ljava/lang/Throwable;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 231
    move v1, v0

    .line 232
    :goto_2
    if-eqz p0, :cond_f

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0xa

    if-ge v1, v3, :cond_f

    .line 233
    instance-of v1, p0, Ljava/lang/SecurityException;

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    .line 236
    :cond_f
    return v0

    .line 234
    :cond_10
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    move v1, v2

    goto :goto_2
.end method

.method private static hex(Ljava/lang/String;)[B
    .registers 5

    .prologue
    .line 786
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    .line 787
    const/4 v0, 0x0

    :goto_9
    array-length v2, v1

    if-ge v0, v2, :cond_22

    .line 788
    mul-int/lit8 v2, v0, 0x2

    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 787
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 790
    :cond_22
    return-object v1
.end method

.method private static installGuard()V
    .registers 2

    .prologue
    .line 215
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 216
    new-instance v1, Lcom/croodsoffline/LocalServer$3;

    invoke-direct {v1, v0}, Lcom/croodsoffline/LocalServer$3;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 228
    return-void
.end method

.method static jstr(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v5, 0x22

    .line 698
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 699
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 700
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_72

    .line 701
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 702
    sparse-switch v1, :sswitch_data_7c

    .line 711
    const/16 v3, 0x20

    if-lt v1, v3, :cond_26

    const/16 v3, 0x7e

    if-le v1, v3, :cond_6e

    .line 712
    :cond_26
    const-string v3, "\\u"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 713
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 714
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    :goto_33
    const/4 v4, 0x4

    if-ge v1, v4, :cond_6a

    const/16 v4, 0x30

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 703
    :sswitch_3e
    const-string v1, "\\\""

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 700
    :goto_43
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 704
    :sswitch_46
    const-string v1, "\\\\"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 705
    :sswitch_4c
    const-string v1, "\\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 706
    :sswitch_52
    const-string v1, "\\r"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 707
    :sswitch_58
    const-string v1, "\\t"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 708
    :sswitch_5e
    const-string v1, "\\b"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 709
    :sswitch_64
    const-string v1, "\\f"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 715
    :cond_6a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 717
    :cond_6e
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 721
    :cond_72
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 702
    nop

    :sswitch_data_7c
    .sparse-switch
        0x8 -> :sswitch_5e
        0x9 -> :sswitch_58
        0xa -> :sswitch_4c
        0xc -> :sswitch_64
        0xd -> :sswitch_52
        0x22 -> :sswitch_3e
        0x5c -> :sswitch_46
    .end sparse-switch
.end method

.method private loadAssets(Ljava/util/zip/ZipFile;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 153
    :try_start_0
    invoke-virtual {p1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .line 154
    :cond_4
    :goto_4
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 155
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 156
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 157
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "assets/offline/files/"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 158
    const-string v0, "assets/offline/files/"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x2f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_4

    .line 160
    invoke-static {p1, v2}, Lcom/croodsoffline/LocalServer;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v2

    .line 161
    const-string v3, "IAP"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48

    iput-object v2, p0, Lcom/croodsoffline/LocalServer;->iapPlain:[B

    .line 162
    :cond_48
    invoke-static {v2}, Lcom/croodsoffline/LocalServer;->encrypt([B)[B

    move-result-object v2

    .line 163
    iget-object v3, p0, Lcom/croodsoffline/LocalServer;->encAssets:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    iget-object v3, p0, Lcom/croodsoffline/LocalServer;->encMd5:Ljava/util/Map;

    invoke-static {v2}, Lcom/croodsoffline/LocalServer;->md5hex([B)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5a} :catch_5b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5a} :catch_79

    goto :goto_4

    .line 171
    :catch_5b
    move-exception v0

    .line 172
    throw v0

    .line 166
    :cond_5d
    :try_start_5d
    const-string v0, "assets/offline/once/IAP"

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 167
    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->onceMarker:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_75

    .line 168
    const-string v0, "assets/offline/once/IAP"

    invoke-static {p1, v0}, Lcom/croodsoffline/LocalServer;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/croodsoffline/LocalServer;->oncePlain:[B

    .line 170
    :cond_75
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->rebuildIap()V
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_78} :catch_5b
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_78} :catch_79

    .line 176
    return-void

    .line 173
    :catch_79
    move-exception v0

    .line 174
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "asset load failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private loadRoutes(Ljava/util/zip/ZipFile;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 140
    new-instance v0, Ljava/lang/String;

    const-string v2, "assets/offline/routes.tsv"

    invoke-static {p1, v2}, Lcom/croodsoffline/LocalServer;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v2

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 141
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v0, v1

    :goto_16
    if-ge v0, v3, :cond_63

    aget-object v4, v2, v0

    .line 142
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_23

    .line 141
    :cond_20
    :goto_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 143
    :cond_23
    const-string v5, "\t"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 144
    array-length v5, v4

    const/4 v6, 0x3

    if-ne v5, v6, :cond_20

    .line 145
    const/4 v5, 0x1

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 146
    new-instance v6, Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "assets/offline/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x2

    aget-object v8, v4, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v7}, Lcom/croodsoffline/LocalServer;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v7

    sget-object v8, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v7, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 147
    iget-object v7, p0, Lcom/croodsoffline/LocalServer;->routes:Ljava/util/Map;

    aget-object v4, v4, v1

    new-instance v8, Lcom/croodsoffline/LocalServer$Route;

    invoke-direct {v8, v5, v6}, Lcom/croodsoffline/LocalServer$Route;-><init>(ILjava/lang/String;)V

    invoke-interface {v7, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20

    .line 149
    :cond_63
    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 811
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "croods-local: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 812
    sget-object v0, Lcom/croodsoffline/LocalServer;->logFile:Ljava/io/File;

    .line 813
    if-nez v0, :cond_1d

    .line 831
    :goto_1c
    return-void

    .line 815
    :cond_1d
    :try_start_1d
    const-class v1, Lcom/croodsoffline/LocalServer;

    monitor-enter v1
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_8d

    .line 816
    :try_start_20
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x32000

    cmp-long v2, v2, v4

    if-lez v2, :cond_4d

    .line 817
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 818
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 819
    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 821
    :cond_4d
    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_53
    .catchall {:try_start_20 .. :try_end_53} :catchall_8a

    .line 823
    :try_start_53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MM-dd HH:mm:ss.SSS"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 824
    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 823
    invoke-virtual {v2, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_85
    .catchall {:try_start_53 .. :try_end_85} :catchall_8f

    .line 826
    :try_start_85
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 828
    monitor-exit v1

    goto :goto_1c

    :catchall_8a
    move-exception v0

    monitor-exit v1
    :try_end_8c
    .catchall {:try_start_85 .. :try_end_8c} :catchall_8a

    :try_start_8c
    throw v0
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_8c .. :try_end_8d} :catch_8d

    .line 829
    :catch_8d
    move-exception v0

    goto :goto_1c

    .line 826
    :catchall_8f
    move-exception v0

    :try_start_90
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 827
    throw v0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_8a
.end method

.method private static md5hex([B)Ljava/lang/String;
    .registers 8

    .prologue
    .line 680
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 681
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 682
    array-length v3, v1

    const/4 v0, 0x0

    :goto_13
    if-ge v0, v3, :cond_33

    aget-byte v4, v1, v0

    .line 683
    shr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 682
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 685
    :cond_33
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_38

    move-result-object v0

    return-object v0

    .line 686
    :catch_38
    move-exception v0

    .line 687
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static note(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 803
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 804
    return-void
.end method

.method public static noteCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 807
    invoke-static {p0, p1}, Lcom/croodsoffline/LocalServer;->recordCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 808
    return-void
.end method

.method static parseForm([B)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 770
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 771
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/croodsoffline/LocalServer;->LATIN1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v2, v3

    :goto_15
    if-ge v2, v6, :cond_58

    aget-object v0, v5, v2

    .line 772
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_23

    .line 771
    :goto_1f
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_15

    .line 773
    :cond_23
    const/16 v1, 0x3d

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 774
    if-gez v7, :cond_4c

    move-object v1, v0

    .line 775
    :goto_2c
    if-gez v7, :cond_51

    const-string v0, ""

    .line 776
    :goto_30
    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 777
    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 778
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 779
    if-nez v0, :cond_48

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 780
    :cond_48
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 774
    :cond_4c
    invoke-virtual {v0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_2c

    .line 775
    :cond_51
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    .line 782
    :cond_58
    return-object v4
.end method

.method static parseQs(Ljava/lang/String;)Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    const/16 v10, 0x2b

    const/16 v9, 0x20

    const/4 v3, 0x0

    .line 751
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 752
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_14

    :cond_12
    move-object v0, v1

    .line 765
    :goto_13
    return-object v0

    .line 753
    :cond_14
    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v3

    :goto_1c
    if-ge v2, v5, :cond_66

    aget-object v0, v4, v2

    .line 754
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2a

    .line 753
    :cond_26
    :goto_26
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1c

    .line 755
    :cond_2a
    const/16 v6, 0x3d

    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 756
    if-ltz v6, :cond_26

    .line 757
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 758
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_26

    .line 759
    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v10, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 760
    invoke-virtual {v7, v10, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 761
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 762
    if-nez v0, :cond_62

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 763
    :cond_62
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_66
    move-object v0, v1

    .line 765
    goto :goto_13
.end method

.method static pick(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 526
    sget-object v0, Lcom/croodsoffline/LocalServer;->instance:Lcom/croodsoffline/LocalServer;

    .line 527
    if-nez v0, :cond_5

    .line 532
    :goto_4
    return-void

    .line 528
    :cond_5
    iget-object v1, v0, Lcom/croodsoffline/LocalServer;->saveLock:Ljava/lang/Object;

    monitor-enter v1

    .line 529
    :try_start_8
    invoke-direct {v0, p0}, Lcom/croodsoffline/LocalServer;->handleCmd(Ljava/lang/String;)V

    .line 530
    invoke-direct {v0}, Lcom/croodsoffline/LocalServer;->applyPendingSwitch()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-direct {v0}, Lcom/croodsoffline/LocalServer;->rebuildIap()V

    .line 531
    :cond_14
    monitor-exit v1

    goto :goto_4

    :catchall_16
    move-exception v0

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_16

    throw v0
.end method

.method private static readChunked(Ljava/io/InputStream;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 347
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 349
    :cond_6
    :goto_6
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 350
    if-nez v0, :cond_14

    new-instance v0, Ljava/io/IOException;

    const-string v1, "eof in chunk header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 351
    :cond_14
    const/16 v3, 0x3b

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 352
    if-ltz v3, :cond_20

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 353
    :cond_20
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 354
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_6

    .line 355
    const/16 v3, 0x10

    invoke-static {v0, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 356
    if-nez v3, :cond_43

    .line 358
    :cond_32
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_32

    .line 372
    :cond_3e
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 361
    :cond_43
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    int-to-long v4, v0

    int-to-long v6, v3

    add-long/2addr v4, v6

    const-wide/32 v6, 0x4000000

    cmp-long v0, v4, v6

    if-lez v0, :cond_59

    new-instance v0, Ljava/io/IOException;

    const-string v1, "body too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 362
    :cond_59
    new-array v4, v3, [B

    move v0, v1

    .line 364
    :goto_5c
    if-ge v0, v3, :cond_70

    .line 365
    sub-int v5, v3, v0

    invoke-virtual {p0, v4, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    .line 366
    if-gez v5, :cond_6e

    new-instance v0, Ljava/io/IOException;

    const-string v1, "eof in chunk"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 367
    :cond_6e
    add-int/2addr v0, v5

    .line 368
    goto :goto_5c

    .line 369
    :cond_70
    invoke-virtual {v2, v4, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 370
    invoke-static {p0}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    goto :goto_6
.end method

.method private static readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 658
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 659
    if-nez v0, :cond_1f

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "missing in apk: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 660
    :cond_1f
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    .line 662
    :try_start_23
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    const/16 v3, 0x40

    const-wide/16 v4, 0x0

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 663
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 665
    :goto_3d
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_4d

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_47
    .catchall {:try_start_23 .. :try_end_47} :catchall_48

    goto :goto_3d

    .line 668
    :catchall_48
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 669
    throw v0

    .line 666
    :cond_4d
    :try_start_4d
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_48

    move-result-object v0

    .line 668
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 666
    return-object v0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 273
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 275
    :cond_7
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    .line 276
    if-gez v1, :cond_15

    .line 277
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-nez v1, :cond_19

    const/4 v0, 0x0

    .line 287
    :goto_14
    return-object v0

    .line 280
    :cond_15
    const/16 v2, 0xa

    if-ne v1, v2, :cond_34

    .line 284
    :cond_19
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 285
    array-length v0, v2

    .line 286
    if-lez v0, :cond_2a

    add-int/lit8 v1, v0, -0x1

    aget-byte v1, v2, v1

    const/16 v3, 0xd

    if-ne v1, v3, :cond_2a

    add-int/lit8 v0, v0, -0x1

    .line 287
    :cond_2a
    new-instance v1, Ljava/lang/String;

    const/4 v3, 0x0

    sget-object v4, Lcom/croodsoffline/LocalServer;->LATIN1:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    move-object v0, v1

    goto :goto_14

    .line 281
    :cond_34
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 282
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_7

    new-instance v0, Ljava/io/IOException;

    const-string v1, "line too long"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readRequest(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/croodsoffline/LocalServer$Request;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v6, 0x2

    const/4 v4, 0x1

    const-wide/16 v8, 0x0

    const/4 v2, 0x0

    .line 291
    invoke-static {p1}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 292
    :goto_a
    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_17

    .line 293
    invoke-static {p1}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    goto :goto_a

    .line 295
    :cond_17
    if-nez v1, :cond_1a

    .line 343
    :goto_19
    return-object v0

    .line 296
    :cond_1a
    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 297
    array-length v3, v1

    if-ge v3, v6, :cond_2b

    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad request line"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 298
    :cond_2b
    new-instance v5, Lcom/croodsoffline/LocalServer$Request;

    invoke-direct {v5, v0}, Lcom/croodsoffline/LocalServer$Request;-><init>(Lcom/croodsoffline/LocalServer$1;)V

    .line 299
    aget-object v0, v1, v2

    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->method:Ljava/lang/String;

    .line 300
    aget-object v0, v1, v4

    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    .line 301
    array-length v0, v1

    const/4 v3, 0x3

    if-lt v0, v3, :cond_7b

    aget-object v0, v1, v6

    :goto_3e
    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->version:Ljava/lang/String;

    .line 302
    iget-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_54

    iget-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 303
    :cond_54
    iget-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    const/16 v1, 0x2f

    iget-object v3, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    const-string v6, "//"

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 304
    if-gez v0, :cond_7e

    const-string v0, "/"

    :goto_6a
    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    :cond_6c
    move v0, v2

    .line 308
    :cond_6d
    :goto_6d
    invoke-static {p1}, Lcom/croodsoffline/LocalServer;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 309
    if-nez v1, :cond_85

    new-instance v0, Ljava/io/IOException;

    const-string v1, "eof in headers"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 301
    :cond_7b
    const-string v0, "HTTP/1.0"

    goto :goto_3e

    .line 304
    :cond_7e
    iget-object v1, v5, Lcom/croodsoffline/LocalServer$Request;->target:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6a

    .line 310
    :cond_85
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_fb

    .line 316
    iget-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    const-string v1, "expect"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 317
    iget-object v1, v5, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    const-string v3, "transfer-encoding"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 318
    if-eqz v1, :cond_12e

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v3, "chunked"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12e

    move v3, v4

    .line 319
    :goto_ae
    iget-object v1, v5, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    const-string v6, "content-length"

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 321
    if-eqz v1, :cond_164

    .line 322
    :try_start_ba
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_c1
    .catch Ljava/lang/NumberFormatException; {:try_start_ba .. :try_end_c1} :catch_131

    move-result-wide v6

    .line 324
    :goto_c2
    if-nez v3, :cond_c8

    cmp-long v1, v6, v8

    if-lez v1, :cond_134

    .line 325
    :cond_c8
    :goto_c8
    if-eqz v4, :cond_f0

    if-eqz v0, :cond_f0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "100-continue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f0

    const-string v0, "HTTP/1.1"

    iget-object v1, v5, Lcom/croodsoffline/LocalServer$Request;->version:Ljava/lang/String;

    .line 326
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f0

    .line 327
    const-string v0, "HTTP/1.1 100 Continue\r\n\r\n"

    sget-object v1, Lcom/croodsoffline/LocalServer;->LATIN1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 328
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 330
    :cond_f0
    if-eqz v3, :cond_136

    .line 331
    invoke-static {p1}, Lcom/croodsoffline/LocalServer;->readChunked(Ljava/io/InputStream;)[B

    move-result-object v0

    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->body:[B

    :cond_f8
    :goto_f8
    move-object v0, v5

    .line 343
    goto/16 :goto_19

    .line 311
    :cond_fb
    add-int/lit8 v0, v0, 0x1

    const/16 v3, 0xc8

    if-le v0, v3, :cond_109

    new-instance v0, Ljava/io/IOException;

    const-string v1, "too many headers"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 312
    :cond_109
    const/16 v3, 0x3a

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 313
    if-lez v3, :cond_6d

    .line 314
    iget-object v6, v5, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_6d

    :cond_12e
    move v3, v2

    .line 318
    goto/16 :goto_ae

    .line 322
    :catch_131
    move-exception v1

    move-wide v6, v8

    goto :goto_c2

    :cond_134
    move v4, v2

    .line 324
    goto :goto_c8

    .line 332
    :cond_136
    cmp-long v0, v6, v8

    if-lez v0, :cond_f8

    .line 333
    const-wide/32 v0, 0x4000000

    cmp-long v0, v6, v0

    if-lez v0, :cond_149

    new-instance v0, Ljava/io/IOException;

    const-string v1, "body too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 334
    :cond_149
    long-to-int v0, v6

    new-array v0, v0, [B

    .line 336
    :goto_14c
    array-length v1, v0

    if-ge v2, v1, :cond_161

    .line 337
    array-length v1, v0

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 338
    if-gez v1, :cond_15f

    new-instance v0, Ljava/io/IOException;

    const-string v1, "eof in body"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 339
    :cond_15f
    add-int/2addr v2, v1

    .line 340
    goto :goto_14c

    .line 341
    :cond_161
    iput-object v0, v5, Lcom/croodsoffline/LocalServer$Request;->body:[B

    goto :goto_f8

    :cond_164
    move-wide v6, v8

    goto/16 :goto_c2
.end method

.method private readSave(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 636
    invoke-direct {p0, p1}, Lcom/croodsoffline/LocalServer;->saveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 637
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_c

    .line 651
    :goto_b
    return-object v0

    .line 639
    :cond_c
    :try_start_c
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_2a

    .line 641
    :try_start_11
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 642
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 644
    :goto_1a
    invoke-virtual {v2, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_42

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_24
    .catchall {:try_start_11 .. :try_end_24} :catchall_25

    goto :goto_1a

    .line 647
    :catchall_25
    move-exception v1

    :try_start_26
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 648
    throw v1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2a} :catch_2a

    .line 649
    :catch_2a
    move-exception v1

    .line 650
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "save read failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_b

    .line 645
    :cond_42
    :try_start_42
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    sget-object v4, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_4d
    .catchall {:try_start_42 .. :try_end_4d} :catchall_25

    .line 647
    :try_start_4d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_50} :catch_2a

    move-object v0, v1

    .line 645
    goto :goto_b
.end method

.method private static reason(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 376
    sparse-switch p0, :sswitch_data_16

    .line 382
    const-string v0, "OK"

    :goto_5
    return-object v0

    .line 377
    :sswitch_6
    const-string v0, "OK"

    goto :goto_5

    .line 378
    :sswitch_9
    const-string v0, "No Content"

    goto :goto_5

    .line 379
    :sswitch_c
    const-string v0, "Not Found"

    goto :goto_5

    .line 380
    :sswitch_f
    const-string v0, "Internal Server Error"

    goto :goto_5

    .line 381
    :sswitch_12
    const-string v0, "Not Implemented"

    goto :goto_5

    .line 376
    nop

    :sswitch_data_16
    .sparse-switch
        0xc8 -> :sswitch_6
        0xcc -> :sswitch_9
        0x194 -> :sswitch_c
        0x1f4 -> :sswitch_f
        0x1f5 -> :sswitch_12
    .end sparse-switch
.end method

.method private declared-synchronized rebuildIap()V
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 586
    monitor-enter p0

    :try_start_2
    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->oncePlain:[B

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->onceMarker:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_18

    const/4 v0, 0x1

    move v1, v0

    .line 587
    :goto_10
    if-eqz v1, :cond_1a

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->oncePlain:[B
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_14} :catch_51
    .catchall {:try_start_2 .. :try_end_14} :catchall_69

    .line 588
    :goto_14
    if-nez v0, :cond_1d

    .line 600
    :goto_16
    monitor-exit p0

    return-void

    :cond_18
    move v1, v0

    .line 586
    goto :goto_10

    .line 587
    :cond_1a
    :try_start_1a
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->iapPlain:[B

    goto :goto_14

    .line 589
    :cond_1d
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->slotsLua()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 590
    array-length v3, v2

    array-length v4, v0

    add-int/2addr v3, v4

    new-array v3, v3, [B

    .line 591
    const/4 v4, 0x0

    const/4 v5, 0x0

    array-length v6, v2

    invoke-static {v2, v4, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 592
    const/4 v4, 0x0

    array-length v2, v2

    array-length v5, v0

    invoke-static {v0, v4, v3, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 593
    invoke-static {v3}, Lcom/croodsoffline/LocalServer;->encrypt([B)[B

    move-result-object v0

    .line 594
    iget-object v2, p0, Lcom/croodsoffline/LocalServer;->encAssets:Ljava/util/Map;

    const-string v3, "IAP"

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    iget-object v2, p0, Lcom/croodsoffline/LocalServer;->encMd5:Ljava/util/Map;

    const-string v3, "IAP"

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->md5hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    iput-boolean v1, p0, Lcom/croodsoffline/LocalServer;->iapIsOnce:Z
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_50} :catch_51
    .catchall {:try_start_1a .. :try_end_50} :catchall_69

    goto :goto_16

    .line 597
    :catch_51
    move-exception v0

    .line 598
    :try_start_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "iap rebuild failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    :try_end_68
    .catchall {:try_start_52 .. :try_end_68} :catchall_69

    goto :goto_16

    .line 586
    :catchall_69
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static recordCrash(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 7

    .prologue
    .line 834
    sget-object v1, Lcom/croodsoffline/LocalServer;->crashFile:Ljava/io/File;

    .line 835
    if-nez v1, :cond_5

    .line 851
    :goto_4
    return-void

    .line 837
    :cond_5
    :try_start_5
    new-instance v2, Ljava/io/StringWriter;

    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V

    .line 838
    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "time="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " thread="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez p0, :cond_5d

    const-string v0, "?"

    :goto_2d
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 840
    invoke-virtual {p1, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 841
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 842
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_43} :catch_5b

    .line 844
    :try_start_43
    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 845
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_57
    .catchall {:try_start_43 .. :try_end_57} :catchall_62

    .line 847
    :try_start_57
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    goto :goto_4

    .line 849
    :catch_5b
    move-exception v0

    goto :goto_4

    .line 839
    :cond_5d
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    .line 847
    :catchall_62
    move-exception v0

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 848
    throw v0
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_67} :catch_5b
.end method

.method private route(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lcom/croodsoffline/LocalServer$Response;
    .registers 13

    .prologue
    const/16 v5, 0x194

    const/16 v4, 0xcc

    const/4 v1, 0x1

    const/16 v7, 0xc8

    const/4 v3, 0x0

    .line 423
    const-string v0, "/assets/2.0/asset"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 424
    invoke-static {p3}, Lcom/croodsoffline/LocalServer;->parseQs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "assetNames"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 425
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v2, "{\"assets\": ["

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 427
    if-eqz v0, :cond_ad

    .line 428
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v2, v1

    :goto_2a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ad

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 429
    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 430
    iget-object v6, p0, Lcom/croodsoffline/LocalServer;->encMd5:Ljava/util/Map;

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 431
    if-nez v1, :cond_5b

    .line 432
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "missing asset "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_2a

    .line 435
    :cond_5b
    if-nez v2, :cond_62

    const-string v2, ", "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    :cond_62
    const-string v2, "{\"name\": "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ", \"hash\": "

    .line 438
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \"cdnURL\": "

    .line 439
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/croodsoffline/LocalServer;->base:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "/cdn/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \"os\": \"android\", \"distributionChannel\": \"google\", \"clientVersion\": \"1.3.1\"}"

    .line 440
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    .line 441
    goto/16 :goto_2a

    .line 443
    :cond_ad
    const-string v0, "]}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {v0, v7, v1, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    .line 473
    :goto_c3
    return-object v0

    .line 446
    :cond_c4
    const-string v0, "/cdn/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 447
    const-string v0, "/cdn/"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 448
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->encAssets:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 449
    const-string v2, "IAP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_103

    iget-boolean v1, p0, Lcom/croodsoffline/LocalServer;->iapIsOnce:Z

    if-eqz v1, :cond_103

    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->onceMarker:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_103

    .line 450
    :try_start_f6
    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->onceMarker:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_fb
    .catch Ljava/lang/Throwable; {:try_start_f6 .. :try_end_fb} :catch_10f

    .line 451
    :goto_fb
    const-string v1, "served one-time IAP variant"

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 452
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->rebuildIap()V

    .line 454
    :cond_103
    if-nez v0, :cond_127

    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    new-array v1, v3, [B

    const-string v2, "application/json"

    invoke-direct {v0, v5, v1, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    goto :goto_c3

    .line 450
    :catch_10f
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "marker failed: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    goto :goto_fb

    .line 455
    :cond_127
    new-instance v1, Lcom/croodsoffline/LocalServer$Response;

    const-string v2, "application/octet-stream"

    invoke-direct {v1, v7, v0, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    move-object v0, v1

    goto :goto_c3

    .line 457
    :cond_130
    const-string v0, "/storage/state"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    .line 458
    invoke-direct {p0, p1, p3, p4}, Lcom/croodsoffline/LocalServer;->storage(Ljava/lang/String;Ljava/lang/String;[B)Lcom/croodsoffline/LocalServer$Response;

    move-result-object v0

    goto :goto_c3

    .line 460
    :cond_13d
    const-string v0, "/identityLevel2/profile/own"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a3

    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->routes:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1a3

    .line 463
    iget v0, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    if-le v0, v1, :cond_19f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Grug "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 464
    :goto_167
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->routes:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/croodsoffline/LocalServer$Route;

    iget-object v0, v0, Lcom/croodsoffline/LocalServer$Route;->body:Ljava/lang/String;

    const-string v2, "\"Grug\""

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 465
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    sget-object v2, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {v0, v7, v1, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    goto/16 :goto_c3

    .line 463
    :cond_19f
    const-string v0, "Grug"

    move-object v1, v0

    goto :goto_167

    .line 467
    :cond_1a3
    iget-object v0, p0, Lcom/croodsoffline/LocalServer;->routes:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/croodsoffline/LocalServer$Route;

    .line 468
    if-nez v0, :cond_1be

    .line 469
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    const-string v1, "{\"error\": \"unknown\"}"

    sget-object v2, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {v0, v5, v1, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    goto/16 :goto_c3

    .line 471
    :cond_1be
    iget v1, v0, Lcom/croodsoffline/LocalServer$Route;->code:I

    if-ne v1, v4, :cond_1cd

    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    new-array v1, v3, [B

    const-string v2, "application/json"

    invoke-direct {v0, v4, v1, v2}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    goto/16 :goto_c3

    .line 472
    :cond_1cd
    iget-object v1, v0, Lcom/croodsoffline/LocalServer$Route;->body:Ljava/lang/String;

    const-string v2, "\"__NOW__\""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 473
    new-instance v1, Lcom/croodsoffline/LocalServer$Response;

    iget v0, v0, Lcom/croodsoffline/LocalServer$Route;->code:I

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "application/json"

    invoke-direct {v1, v0, v2, v3}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_c3
.end method

.method private saveFile(Ljava/lang/String;)Ljava/io/File;
    .registers 9

    .prologue
    const/16 v6, 0x10

    .line 605
    sget-object v0, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 606
    new-instance v2, Ljava/lang/StringBuilder;

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x4

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 607
    array-length v3, v1

    const/4 v0, 0x0

    :goto_14
    if-ge v0, v3, :cond_30

    aget-byte v4, v1, v0

    .line 608
    shr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 607
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 610
    :cond_30
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "00"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    :cond_3b
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/croodsoffline/LocalServer;->saveDir:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".sav"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private serve(Ljava/net/Socket;)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 243
    const/4 v0, 0x1

    :try_start_3
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 244
    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/16 v3, 0x2000

    invoke-direct {v4, v0, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 245
    new-instance v5, Ljava/io/BufferedOutputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const/16 v3, 0x2000

    invoke-direct {v5, v0, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 247
    :cond_1c
    invoke-direct {p0, v4, v5}, Lcom/croodsoffline/LocalServer;->readRequest(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/croodsoffline/LocalServer$Request;
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_1f} :catch_92
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_1f} :catch_99
    .catchall {:try_start_3 .. :try_end_1f} :catchall_b8

    move-result-object v6

    .line 248
    if-nez v6, :cond_26

    .line 268
    :goto_22
    :try_start_22
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_bd

    .line 270
    :goto_25
    return-void

    .line 251
    :cond_26
    :try_start_26
    invoke-direct {p0, v6}, Lcom/croodsoffline/LocalServer;->handle(Lcom/croodsoffline/LocalServer$Request;)Lcom/croodsoffline/LocalServer$Response;
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_29} :catch_54
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_92
    .catchall {:try_start_26 .. :try_end_29} :catchall_b8

    move-result-object v0

    move-object v3, v0

    .line 256
    :goto_2b
    :try_start_2b
    iget-object v0, v6, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    const-string v7, "connection"

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 257
    const-string v7, "HTTP/1.1"

    iget-object v6, v6, Lcom/croodsoffline/LocalServer$Request;->version:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 258
    if-eqz v6, :cond_80

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v6, "close"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7e

    :cond_4d
    move v0, v2

    .line 260
    :goto_4e
    invoke-direct {p0, v5, v3, v0}, Lcom/croodsoffline/LocalServer;->writeResponse(Ljava/io/OutputStream;Lcom/croodsoffline/LocalServer$Response;Z)V

    .line 261
    if-nez v0, :cond_1c

    goto :goto_22

    .line 252
    :catch_54
    move-exception v0

    .line 253
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handler error: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 254
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    const/16 v3, 0x1f4

    const-string v7, "{\"error\": \"internal\"}"

    sget-object v8, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v8, "application/json"

    invoke-direct {v0, v3, v7, v8}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    move-object v3, v0

    goto :goto_2b

    :cond_7e
    move v0, v1

    .line 258
    goto :goto_4e

    .line 259
    :cond_80
    if-eqz v0, :cond_90

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v6, "keep-alive"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_8b
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_8b} :catch_92
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_8b} :catch_99
    .catchall {:try_start_2b .. :try_end_8b} :catchall_b8

    move-result v0

    if-eqz v0, :cond_90

    move v0, v2

    goto :goto_4e

    :cond_90
    move v0, v1

    goto :goto_4e

    .line 263
    :catch_92
    move-exception v0

    .line 268
    :try_start_93
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_96} :catch_97

    goto :goto_25

    :catch_97
    move-exception v0

    goto :goto_25

    .line 265
    :catch_99
    move-exception v0

    .line 266
    :try_start_9a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connection error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    :try_end_b0
    .catchall {:try_start_9a .. :try_end_b0} :catchall_b8

    .line 268
    :try_start_b0
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_b3} :catch_b5

    goto/16 :goto_25

    :catch_b5
    move-exception v0

    goto/16 :goto_25

    :catchall_b8
    move-exception v0

    :try_start_b9
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_b9 .. :try_end_bc} :catch_c0

    .line 269
    :goto_bc
    throw v0

    .line 268
    :catch_bd
    move-exception v0

    goto/16 :goto_25

    :catch_c0
    move-exception v1

    goto :goto_bc
.end method

.method public static setDiagFiles(Ljava/io/File;Ljava/io/File;)V
    .registers 2

    .prologue
    .line 798
    sput-object p0, Lcom/croodsoffline/LocalServer;->logFile:Ljava/io/File;

    .line 799
    sput-object p1, Lcom/croodsoffline/LocalServer;->crashFile:Ljava/io/File;

    .line 800
    return-void
.end method

.method private slotsLua()Ljava/lang/String;
    .registers 10

    .prologue
    const/16 v8, 0x22

    const/4 v1, 0x1

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "_G.CROODS_SLOTS = {current="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", info={"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 574
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v0, "d MMM HH:mm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v0, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move v0, v1

    .line 575
    :goto_20
    const/4 v4, 0x3

    if-gt v0, v4, :cond_57

    .line 576
    iget-object v4, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    invoke-static {v4, v0}, Lcom/croodsoffline/SaveSlots;->dirFor(Ljava/io/File;I)Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lcom/croodsoffline/SaveSlots;->lastPlayed(Ljava/io/File;)J

    move-result-wide v4

    .line 577
    if-le v0, v1, :cond_34

    const/16 v6, 0x2c

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 578
    :cond_34
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :cond_42

    const-string v4, "false"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 578
    :cond_42
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3f

    .line 580
    :cond_57
    const-string v0, "}}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized start(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 102
    const-class v0, Lcom/croodsoffline/LocalServer;

    monitor-enter v0

    const/16 v1, 0x492e

    :try_start_5
    invoke-static {p0, p1, v1}, Lcom/croodsoffline/LocalServer;->start(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_a

    .line 103
    monitor-exit v0

    return-void

    .line 102
    :catchall_a
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized start(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .prologue
    .line 106
    const-class v1, Lcom/croodsoffline/LocalServer;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/croodsoffline/LocalServer;->instance:Lcom/croodsoffline/LocalServer;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_45

    if-eqz v0, :cond_9

    .line 118
    :goto_7
    monitor-exit v1

    return-void

    .line 109
    :cond_9
    :try_start_9
    invoke-static {}, Lcom/croodsoffline/LocalServer;->installGuard()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_45

    .line 111
    :try_start_c
    new-instance v0, Lcom/croodsoffline/LocalServer;

    invoke-direct {v0, p0, p1, p2}, Lcom/croodsoffline/LocalServer;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 112
    invoke-direct {v0}, Lcom/croodsoffline/LocalServer;->begin()V

    .line 113
    sput-object v0, Lcom/croodsoffline/LocalServer;->instance:Lcom/croodsoffline/LocalServer;

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "listening on 127.0.0.1:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_2c} :catch_2d
    .catchall {:try_start_c .. :try_end_2c} :catchall_45

    goto :goto_7

    .line 115
    :catch_2d
    move-exception v0

    .line 116
    :try_start_2e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "start failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_2e .. :try_end_44} :catchall_45

    goto :goto_7

    .line 106
    :catchall_45
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private storage(Ljava/lang/String;Ljava/lang/String;[B)Lcom/croodsoffline/LocalServer$Response;
    .registers 17

    .prologue
    .line 479
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 480
    const/4 v3, 0x1

    .line 481
    const/4 v4, 0x0

    .line 482
    iget-object v9, p0, Lcom/croodsoffline/LocalServer;->saveLock:Ljava/lang/Object;

    monitor-enter v9

    .line 483
    :try_start_c
    const-string v0, "POST"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 484
    invoke-static/range {p3 .. p3}, Lcom/croodsoffline/LocalServer;->parseForm([B)Ljava/util/Map;

    move-result-object v2

    .line 485
    const-string v0, "key"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 486
    const-string v1, "value"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 487
    const-string v5, "hash"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 488
    if-nez v0, :cond_186

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 489
    :goto_37
    if-nez v1, :cond_183

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v1

    .line 490
    :goto_3f
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 491
    const/4 v0, 0x0

    move v6, v0

    :goto_4d
    if-ge v6, v10, :cond_de

    .line 492
    const-string v0, "__croods_log"

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lua "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 491
    :cond_77
    :goto_77
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_4d

    .line 493
    :cond_7b
    const-string v0, "__croods_cmd"

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/croodsoffline/LocalServer;->handleCmd(Ljava/lang/String;)V

    goto :goto_77

    .line 513
    :catchall_91
    move-exception v0

    monitor-exit v9
    :try_end_93
    .catchall {:try_start_c .. :try_end_93} :catchall_91

    throw v0

    .line 494
    :cond_94
    :try_start_94
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/croodsoffline/LocalServer;->writeSave(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    iget-object v11, p0, Lcom/croodsoffline/LocalServer;->filesDir:Ljava/io/File;

    iget v12, p0, Lcom/croodsoffline/LocalServer;->curSlot:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v11, v12, v0, v1}, Lcom/croodsoffline/PlayLog;->record(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;)V

    .line 496
    if-eqz v2, :cond_dc

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_dc

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 497
    :goto_c4
    if-eqz v0, :cond_77

    const-string v1, "croods-cmd:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_77

    const-string v1, "croods-cmd:"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/croodsoffline/LocalServer;->handleCmd(Ljava/lang/String;)V

    goto :goto_77

    .line 496
    :cond_dc
    const/4 v0, 0x0

    goto :goto_c4

    :cond_de
    move v2, v4

    move-object v0, v5

    .line 504
    :goto_e0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v3

    :cond_e5
    :goto_e5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_152

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 505
    invoke-direct {p0, v0}, Lcom/croodsoffline/LocalServer;->readSave(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 506
    if-eqz v3, :cond_e5

    .line 507
    if-nez v1, :cond_fe

    const-string v1, ", "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 508
    :cond_fe
    const/4 v1, 0x0

    .line 509
    const-string v5, "{\"key\": "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", \"hash\": "

    .line 510
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v5, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-static {v5}, Lcom/croodsoffline/LocalServer;->md5hex([B)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", \"value\": "

    .line 511
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lcom/croodsoffline/LocalServer;->jstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e5

    .line 500
    :cond_139
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->applyPendingSwitch()Z

    move-result v1

    .line 501
    invoke-static {p2}, Lcom/croodsoffline/LocalServer;->parseQs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "key"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 502
    if-nez v0, :cond_180

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v2, v1

    goto :goto_e0

    .line 513
    :cond_152
    monitor-exit v9
    :try_end_153
    .catchall {:try_start_94 .. :try_end_153} :catchall_91

    .line 514
    const-string v0, "]"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    if-eqz v2, :cond_15d

    invoke-direct {p0}, Lcom/croodsoffline/LocalServer;->rebuildIap()V

    .line 516
    :cond_15d
    if-eqz v1, :cond_16c

    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    const/16 v1, 0xcc

    const/4 v2, 0x0

    new-array v2, v2, [B

    const-string v3, "application/json"

    invoke-direct {v0, v1, v2, v3}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    .line 517
    :goto_16b
    return-object v0

    :cond_16c
    new-instance v0, Lcom/croodsoffline/LocalServer$Response;

    const/16 v1, 0xc8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "application/json"

    invoke-direct {v0, v1, v2, v3}, Lcom/croodsoffline/LocalServer$Response;-><init>(I[BLjava/lang/String;)V

    goto :goto_16b

    :cond_180
    move v2, v1

    goto/16 :goto_e0

    :cond_183
    move-object v7, v1

    goto/16 :goto_3f

    :cond_186
    move-object v5, v0

    goto/16 :goto_37
.end method

.method static unquote(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .prologue
    const/16 v9, 0x25

    const/16 v8, 0x10

    .line 726
    invoke-virtual {p0, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_b

    .line 746
    :goto_a
    return-object p0

    .line 727
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 728
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 729
    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 730
    :goto_1e
    if-ge v0, v3, :cond_7c

    .line 731
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 732
    if-ne v4, v9, :cond_5f

    add-int/lit8 v5, v0, 0x2

    if-ge v5, v3, :cond_5f

    add-int/lit8 v5, v0, 0x1

    .line 733
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    if-ltz v5, :cond_5f

    add-int/lit8 v5, v0, 0x2

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    if-ltz v5, :cond_5f

    .line 734
    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    add-int/lit8 v5, v0, 0x2

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 735
    add-int/lit8 v0, v0, 0x3

    .line 736
    goto :goto_1e

    .line 738
    :cond_5f
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    if-lez v5, :cond_76

    .line 739
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    sget-object v7, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 742
    :cond_76
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 743
    add-int/lit8 v0, v0, 0x1

    .line 744
    goto :goto_1e

    .line 745
    :cond_7c
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_90

    new-instance v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 746
    :cond_90
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_a
.end method

.method private writeResponse(Ljava/io/OutputStream;Lcom/croodsoffline/LocalServer$Response;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 388
    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/croodsoffline/LocalServer$Response;->code:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/croodsoffline/LocalServer$Response;->code:I

    invoke-static {v2}, Lcom/croodsoffline/LocalServer;->reason(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    const-string v1, "Content-Type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/croodsoffline/LocalServer$Response;->ctype:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    const-string v1, "Content-Length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/croodsoffline/LocalServer$Response;->data:[B

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    if-nez p3, :cond_52

    const-string v1, "Connection: close\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    :cond_52
    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/croodsoffline/LocalServer;->LATIN1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 394
    iget-object v0, p2, Lcom/croodsoffline/LocalServer$Response;->data:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 395
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 396
    return-void
.end method

.method private writeSave(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 615
    invoke-direct {p0, p1}, Lcom/croodsoffline/LocalServer;->saveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/croodsoffline/Rescue;->guard(Ljava/io/File;Ljava/lang/String;)V

    .line 616
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 618
    :try_start_23
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_28} :catch_69

    .line 620
    :try_start_28
    sget-object v3, Lcom/croodsoffline/LocalServer;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 621
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 622
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3b
    .catchall {:try_start_28 .. :try_end_3b} :catchall_81

    .line 624
    :try_start_3b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 626
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_80

    .line 627
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_86

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot replace "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_69} :catch_69

    .line 630
    :catch_69
    move-exception v0

    .line 631
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "save write failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/croodsoffline/LocalServer;->log(Ljava/lang/String;)V

    .line 633
    :cond_80
    return-void

    .line 624
    :catchall_81
    move-exception v0

    :try_start_82
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 625
    throw v0

    .line 628
    :cond_86
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_80

    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot rename "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a5
    .catch Ljava/io/IOException; {:try_start_82 .. :try_end_a5} :catch_69
.end method
