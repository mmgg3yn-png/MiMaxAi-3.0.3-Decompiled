.class public Lcom/mimax/ai/engine/Fetch$Opts;
.super Ljava/lang/Object;
.source "Fetch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Fetch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Opts"
.end annotation


# instance fields
.field public connectTimeout:I

.field public connections:I

.field public headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public maxRedirects:I

.field public minSplit:J

.field public readTimeout:I

.field public retries:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const/16 v0, 0x10

    iput v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->connections:I

    const/16 v0, 0x3a98

    iput v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->connectTimeout:I

    const/16 v0, 0x7530

    iput v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->readTimeout:I

    const/4 v0, 0x6

    iput v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->retries:I

    const/16 v0, 0xa

    iput v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->maxRedirects:I

    .line 37
    const-wide/32 v0, 0x100000

    iput-wide v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->minSplit:J

    .line 38
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Fetch$Opts;->headers:Ljava/util/Map;

    return-void
.end method
