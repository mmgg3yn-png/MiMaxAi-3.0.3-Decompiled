.class public Lcom/mimax/ai/engine/Ext4$Report;
.super Ljava/lang/Object;
.source "Ext4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Ext4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Report"
.end annotation


# instance fields
.field public bytes:J

.field public dirs:J

.field public errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public files:J

.field public links:J

.field public special:J

.field public symlinkManifest:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method
