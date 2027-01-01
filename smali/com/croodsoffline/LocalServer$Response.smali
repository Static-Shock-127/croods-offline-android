.class final Lcom/croodsoffline/LocalServer$Response;
.super Ljava/lang/Object;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/croodsoffline/LocalServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Response"
.end annotation


# instance fields
.field final code:I

.field final ctype:Ljava/lang/String;

.field final data:[B


# direct methods
.method constructor <init>(I[BLjava/lang/String;)V
    .registers 4

    .prologue
    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/croodsoffline/LocalServer$Response;->code:I

    iput-object p2, p0, Lcom/croodsoffline/LocalServer$Response;->data:[B

    iput-object p3, p0, Lcom/croodsoffline/LocalServer$Response;->ctype:Ljava/lang/String;

    return-void
.end method
