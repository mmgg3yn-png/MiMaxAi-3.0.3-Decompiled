.class public Lcom/mimax/ai/Store$Msg;
.super Ljava/lang/Object;
.source "Store.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/Store;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Msg"
.end annotation


# instance fields
.field public img:Landroid/graphics/Bitmap;

.field public r:Ljava/lang/String;

.field public t:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "r"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/String;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    return-void
.end method
