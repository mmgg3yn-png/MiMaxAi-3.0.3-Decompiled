.class public Lcom/mimax/ai/engine/Detect$Info;
.super Ljava/lang/Object;
.source "Detect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Detect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public detail:Ljava/lang/String;

.field public evidence:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public kind:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field public rawSize:J

.field public size:J

.field public sparse:Z

.field public status:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    const-string v0, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->label:Ljava/lang/String;

    const-string v0, "unsupported"

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public statusAr()Ljava/lang/String;
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "corrupt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_1
    const-string v1, "valid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "incomplete"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 24
    const-string v0, "\u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629"

    return-object v0

    .line 23
    :pswitch_0
    const-string v0, "\u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644\u0629 (\u0645\u0628\u062a\u0648\u0631\u0629)"

    return-object v0

    .line 22
    :pswitch_1
    const-string v0, "\u062a\u0627\u0644\u0641\u0629"

    return-object v0

    .line 21
    :pswitch_2
    const-string v0, "\u0635\u0627\u0644\u062d\u0629"

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x3c33b6a2 -> :sswitch_2
        0x6ac8ffc -> :sswitch_1
        0x38eee60d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
