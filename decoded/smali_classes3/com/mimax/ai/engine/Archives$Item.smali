.class public Lcom/mimax/ai/engine/Archives$Item;
.super Ljava/lang/Object;
.source "Archives.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Archives;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Item"
.end annotation


# instance fields
.field public crc:J

.field public dir:Z

.field public name:Ljava/lang/String;

.field public packed:J

.field public size:J

.field public stored:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
