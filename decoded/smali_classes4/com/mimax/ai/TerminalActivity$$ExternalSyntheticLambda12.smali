.class public final synthetic Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/TerminalActivity;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Shell;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/mimax/ai/TerminalSessionStore$Record;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/TerminalActivity;Lcom/mimax/ai/engine/Shell;Ljava/lang/String;Lcom/mimax/ai/TerminalSessionStore$Record;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$0:Lcom/mimax/ai/TerminalActivity;

    iput-object p2, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$1:Lcom/mimax/ai/engine/Shell;

    iput-object p3, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$3:Lcom/mimax/ai/TerminalSessionStore$Record;

    iput p5, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$0:Lcom/mimax/ai/TerminalActivity;

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$1:Lcom/mimax/ai/engine/Shell;

    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$3:Lcom/mimax/ai/TerminalSessionStore$Record;

    iget v4, p0, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimax/ai/TerminalActivity;->lambda$execute$12$com-mimax-ai-TerminalActivity(Lcom/mimax/ai/engine/Shell;Ljava/lang/String;Lcom/mimax/ai/TerminalSessionStore$Record;I)V

    return-void
.end method
