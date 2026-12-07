.class final Lcom/mimax/ai/engine/LogoBin$Parsed;
.super Ljava/lang/Object;
.source "LogoBin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/LogoBin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Parsed"
.end annotation


# instance fields
.field ends:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field info:Lcom/mimax/ai/engine/LogoBin$Info;

.field offsets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/LogoBin$Parsed;->ends:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimax/ai/engine/LogoBin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/mimax/ai/engine/LogoBin$1;

    .line 45
    invoke-direct {p0}, Lcom/mimax/ai/engine/LogoBin$Parsed;-><init>()V

    return-void
.end method
