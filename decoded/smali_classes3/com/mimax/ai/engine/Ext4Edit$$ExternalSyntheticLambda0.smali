.class public final synthetic Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/engine/Ext4Edit$Patch;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final apply(Ljava/nio/ByteBuffer;[B)V
    .locals 1

    .line 0
    iget v0, p0, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda0;->f$0:I

    invoke-static {v0, p1, p2}, Lcom/mimax/ai/engine/Ext4Edit;->lambda$setMode$0(ILjava/nio/ByteBuffer;[B)V

    return-void
.end method
