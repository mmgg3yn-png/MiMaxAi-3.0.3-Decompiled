.class Lcom/mimax/ai/MainActivity$Scr;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Scr"
.end annotation


# instance fields
.field final build:Ljava/lang/Runnable;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "b"    # Ljava/lang/Runnable;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$Scr;->title:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$Scr;->build:Ljava/lang/Runnable;

    return-void
.end method
