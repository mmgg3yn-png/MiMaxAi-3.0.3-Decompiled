.class public Lcom/mimax/ai/Store$Chat;
.super Ljava/lang/Object;
.source "Store.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/Store;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Chat"
.end annotation


# instance fields
.field public id:Ljava/lang/String;

.field public msgs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/Store$Msg;",
            ">;"
        }
    .end annotation
.end field

.field public title:Ljava/lang/String;

.field public ts:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-static {}, Lcom/mimax/ai/Store;->newId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/Store$Chat;->id:Ljava/lang/String;

    .line 26
    const-string v0, "\u0645\u062d\u0627\u062f\u062b\u0629 \u062c\u062f\u064a\u062f\u0629"

    iput-object v0, p0, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimax/ai/Store$Chat;->ts:J

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    return-void
.end method
