.class public Lcom/mimax/ai/engine/Io$Corrupt;
.super Ljava/io/IOException;
.source "Io.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Corrupt"
.end annotation


# instance fields
.field public final truncated:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "m"    # Ljava/lang/String;

    .line 27
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0
    .param p1, "m"    # Ljava/lang/String;
    .param p2, "truncated"    # Z

    .line 28
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-boolean p2, p0, Lcom/mimax/ai/engine/Io$Corrupt;->truncated:Z

    return-void
.end method
