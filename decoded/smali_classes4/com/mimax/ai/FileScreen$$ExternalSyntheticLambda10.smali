.class public final synthetic Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ZipScreen$Act;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/FileScreen;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/FileScreen;Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$0:Lcom/mimax/ai/FileScreen;

    iput-object p2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final go()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/FileScreen;->lambda$menu$22$com-mimax-ai-FileScreen(Lorg/json/JSONObject;Ljava/io/File;)V

    return-void
.end method
