.class public Lcom/mimax/ai/engine/Lp$Part;
.super Ljava/lang/Object;
.source "Lp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Lp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Part"
.end annotation


# instance fields
.field public attrs:I

.field public group:I

.field public name:Ljava/lang/String;

.field public segs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Vsrc$Seg;",
            ">;"
        }
    .end annotation
.end field

.field public size:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    return-void
.end method
