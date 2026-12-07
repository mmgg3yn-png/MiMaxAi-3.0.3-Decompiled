.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:[Lcom/mimax/ai/engine/Detect$Info;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>([Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;->f$0:[Lcom/mimax/ai/engine/Detect$Info;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;->f$0:[Lcom/mimax/ai/engine/Detect$Info;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/mimax/ai/ImgScreen;->lambda$open$0([Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V

    return-void
.end method
