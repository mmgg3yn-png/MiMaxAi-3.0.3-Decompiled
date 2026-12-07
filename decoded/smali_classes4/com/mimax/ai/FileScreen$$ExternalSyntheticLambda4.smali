.class public final synthetic Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/FileScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[[B


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;[[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/FileScreen;

    iput-object p2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$2:[[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;->f$2:[[B

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/FileScreen;->lambda$openText$14$com-mimax-ai-FileScreen(Ljava/io/File;[[B)V

    return-void
.end method
