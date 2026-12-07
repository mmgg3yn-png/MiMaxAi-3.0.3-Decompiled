.class public Lcom/mimax/ai/engine/CobaltClient$Result;
.super Ljava/lang/Object;
.source "CobaltClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/CobaltClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public audio:Ljava/lang/String;

.field public filename:Ljava/lang/String;

.field public kind:Ljava/lang/String;

.field public picker:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/CobaltClient$Item;",
            ">;"
        }
    .end annotation
.end field

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/CobaltClient$Result;->picker:Ljava/util/List;

    return-void
.end method
