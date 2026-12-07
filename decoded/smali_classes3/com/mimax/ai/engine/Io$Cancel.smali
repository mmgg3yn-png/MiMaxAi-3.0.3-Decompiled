.class public Lcom/mimax/ai/engine/Io$Cancel;
.super Ljava/lang/Object;
.source "Io.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Cancel"
.end annotation


# instance fields
.field public volatile cancelled:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/mimax/ai/engine/Io$CancelledException;
        }
    .end annotation

    .line 18
    iget-boolean v0, p0, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/mimax/ai/engine/Io$CancelledException;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$CancelledException;-><init>()V

    throw v0
.end method
