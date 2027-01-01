.class Lcom/croodsoffline/Diag$3;
.super Ljava/lang/Object;
.source "Diag.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/croodsoffline/Diag;->logcat()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bo:Ljava/io/ByteArrayOutputStream;

.field final synthetic val$in:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/io/ByteArrayOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 208
    iput-object p1, p0, Lcom/croodsoffline/Diag$3;->val$in:Ljava/io/InputStream;

    iput-object p2, p0, Lcom/croodsoffline/Diag$3;->val$bo:Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 211
    const/16 v0, 0x2000

    :try_start_2
    new-array v0, v0, [B

    .line 213
    :goto_4
    iget-object v1, p0, Lcom/croodsoffline/Diag$3;->val$in:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_26

    iget-object v2, p0, Lcom/croodsoffline/Diag$3;->val$bo:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const v3, 0x96000

    if-ge v2, v3, :cond_26

    .line 214
    iget-object v2, p0, Lcom/croodsoffline/Diag$3;->val$bo:Ljava/io/ByteArrayOutputStream;

    monitor-enter v2
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1a} :catch_25

    :try_start_1a
    iget-object v3, p0, Lcom/croodsoffline/Diag$3;->val$bo:Ljava/io/ByteArrayOutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    monitor-exit v2

    goto :goto_4

    :catchall_22
    move-exception v0

    monitor-exit v2
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_22

    :try_start_24
    throw v0
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_25} :catch_25

    .line 216
    :catch_25
    move-exception v0

    .line 217
    :cond_26
    return-void
.end method
