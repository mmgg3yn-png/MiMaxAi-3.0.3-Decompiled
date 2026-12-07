.class public final synthetic Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$3:Lcom/mimax/ai/EditorScreen$Saver;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;[Ljava/lang/String;Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/EditorScreen$Saver;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$2:Lcom/mimax/ai/MainActivity;

    iput-object p4, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$3:Lcom/mimax/ai/EditorScreen$Saver;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$2:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;->f$3:Lcom/mimax/ai/EditorScreen$Saver;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimax/ai/EditorScreen;->lambda$build$8(Landroid/widget/EditText;[Ljava/lang/String;Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/EditorScreen$Saver;Landroid/view/View;)V

    return-void
.end method
