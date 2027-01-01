.class final Lcom/croodsoffline/LocalServer$Request;
.super Ljava/lang/Object;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/croodsoffline/LocalServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field body:[B

.field headers:Ljava/util/Map;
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

.field method:Ljava/lang/String;

.field target:Ljava/lang/String;

.field version:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/croodsoffline/LocalServer$Request;->headers:Ljava/util/Map;

    .line 95
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/croodsoffline/LocalServer$Request;->body:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/croodsoffline/LocalServer$1;)V
    .registers 2

    .prologue
    .line 90
    invoke-direct {p0}, Lcom/croodsoffline/LocalServer$Request;-><init>()V

    return-void
.end method
