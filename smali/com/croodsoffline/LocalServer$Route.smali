.class final Lcom/croodsoffline/LocalServer$Route;
.super Ljava/lang/Object;
.source "LocalServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/croodsoffline/LocalServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Route"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final code:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/croodsoffline/LocalServer$Route;->code:I

    iput-object p2, p0, Lcom/croodsoffline/LocalServer$Route;->body:Ljava/lang/String;

    return-void
.end method
