.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda41;->f$0:Lcom/mimax/ai/MainActivity;

    return-void
.end method


# virtual methods
.method public final onInit(I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda41;->f$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MainActivity;->lambda$speak$25$com-mimax-ai-MainActivity(I)V

    return-void
.end method
