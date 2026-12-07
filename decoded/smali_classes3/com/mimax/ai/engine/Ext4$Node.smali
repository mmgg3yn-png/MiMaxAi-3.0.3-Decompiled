.class public Lcom/mimax/ai/engine/Ext4$Node;
.super Ljava/lang/Object;
.source "Ext4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Ext4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Node"
.end annotation


# instance fields
.field public flags:I

.field public gid:I

.field public iblock:[B

.field public ino:J

.field public mode:I

.field public mtime:J

.field public raw:[B

.field public size:J

.field public uid:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isDir()Z
    .locals 2

    .line 24
    iget v0, p0, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    const v1, 0xf000

    and-int/2addr v0, v1

    const/16 v1, 0x4000

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLink()Z
    .locals 2

    .line 26
    iget v0, p0, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    const v1, 0xf000

    and-int/2addr v0, v1

    const v1, 0xa000

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReg()Z
    .locals 2

    .line 25
    iget v0, p0, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    const v1, 0xf000

    and-int/2addr v0, v1

    const v1, 0x8000

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
