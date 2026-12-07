.class public final synthetic Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:[B

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lcom/mimax/ai/EditorScreen$Saver;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$2:[B

    iput-boolean p4, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$3:Z

    iput-object p5, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$4:Lcom/mimax/ai/EditorScreen$Saver;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$2:[B

    iget-boolean v3, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$3:Z

    iget-object v4, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;->f$4:Lcom/mimax/ai/EditorScreen$Saver;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mimax/ai/EditorScreen;->lambda$open$0(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method
