.class public Lcom/mimax/ai/engine/Fetch$Info;
.super Ljava/lang/Object;
.source "Fetch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Fetch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public etag:Ljava/lang/String;

.field public finalUrl:Ljava/lang/String;

.field public lastModified:Ljava/lang/String;

.field public mime:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public ranges:Z

.field public total:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mimax/ai/engine/Fetch$Info;->total:J

    return-void
.end method
