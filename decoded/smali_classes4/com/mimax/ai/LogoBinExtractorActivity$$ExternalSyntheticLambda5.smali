.class public final synthetic Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/LogoBinExtractorActivity;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/LogoBinExtractorActivity;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mimax/ai/LogoBinExtractorActivity;

    iput-object p2, p0, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mimax/ai/LogoBinExtractorActivity;

    iget-object v1, p0, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->lambda$extract$5$com-mimax-ai-LogoBinExtractorActivity(Landroid/net/Uri;)V

    return-void
.end method
