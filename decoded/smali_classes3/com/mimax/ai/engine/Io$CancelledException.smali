.class public Lcom/mimax/ai/engine/Io$CancelledException;
.super Ljava/io/IOException;
.source "Io.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CancelledException"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    const-string v0, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0639\u0645\u0644\u064a\u0629"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
