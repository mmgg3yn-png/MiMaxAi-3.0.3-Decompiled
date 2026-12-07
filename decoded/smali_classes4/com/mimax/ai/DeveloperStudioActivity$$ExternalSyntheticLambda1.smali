.class public final synthetic Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/DeveloperStudioActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/DeveloperStudioActivity;Z[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iput-boolean p2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$1:Z

    iput-object p3, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$2:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iget-boolean v1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$1:Z

    iget-object v2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;->f$2:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/mimax/ai/DeveloperStudioActivity;->lambda$createProject$4$com-mimax-ai-DeveloperStudioActivity(Z[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
