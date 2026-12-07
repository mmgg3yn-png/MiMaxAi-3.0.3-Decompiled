.class public final synthetic Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Txt;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/FileScreen;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;->f$0:Lcom/mimax/ai/FileScreen;

    iput-object p2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final on(Ljava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;->f$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/FileScreen;->lambda$renderDir$6$com-mimax-ai-FileScreen(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
