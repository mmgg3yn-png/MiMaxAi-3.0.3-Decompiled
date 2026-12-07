.class public Lcom/mimax/ai/engine/BootImg$Info;
.super Ljava/lang/Object;
.source "BootImg.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/BootImg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public cmdline:Ljava/lang/String;

.field public comps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/BootImg$Comp;",
            ">;"
        }
    .end annotation
.end field

.field public kind:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public osVersion:Ljava/lang/String;

.field public pageSize:J

.field public size:J

.field public version:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/engine/BootImg$Info;->osVersion:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/engine/BootImg$Info;->name:Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public comp(Ljava/lang/String;)Lcom/mimax/ai/engine/BootImg$Comp;
    .locals 3
    .param p1, "n"    # Ljava/lang/String;

    .line 35
    iget-object v0, p0, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/engine/BootImg$Comp;

    .local v1, "c":Lcom/mimax/ai/engine/BootImg$Comp;
    iget-object v2, v1, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .end local v1    # "c":Lcom/mimax/ai/engine/BootImg$Comp;
    :cond_0
    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method
