.class public final synthetic Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/mimax/ai/engine/Ext4$Run;

    check-cast p2, Lcom/mimax/ai/engine/Ext4$Run;

    invoke-static {p1, p2}, Lcom/mimax/ai/engine/Ext4;->lambda$runs$0(Lcom/mimax/ai/engine/Ext4$Run;Lcom/mimax/ai/engine/Ext4$Run;)I

    move-result p1

    return p1
.end method
