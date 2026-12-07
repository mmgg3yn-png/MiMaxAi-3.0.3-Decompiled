.class public final synthetic Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/EditorScreen$Saver;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda33;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final save([B)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda33;->f$0:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/mimax/ai/FileScreen;->lambda$openText$13(Ljava/io/File;[B)V

    return-void
.end method
