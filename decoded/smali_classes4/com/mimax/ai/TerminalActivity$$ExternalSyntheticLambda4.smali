.class public final synthetic Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/TerminalActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/TerminalActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/TerminalActivity;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/TerminalActivity;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimax/ai/TerminalActivity;->lambda$build$5$com-mimax-ai-TerminalActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
