.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$10:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/json/JSONArray;

.field public final synthetic f$4:D

.field public final synthetic f$5:Z

.field public final synthetic f$6:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$7:Landroid/widget/TextView;

.field public final synthetic f$8:[Z

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Store$Msg;Landroid/widget/TextView;[ZZLcom/mimax/ai/Store$Msg;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$3:Lorg/json/JSONArray;

    iput-wide p5, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$4:D

    iput-boolean p7, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$5:Z

    iput-object p8, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$6:Lcom/mimax/ai/Store$Msg;

    iput-object p9, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$7:Landroid/widget/TextView;

    iput-object p10, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$8:[Z

    iput-boolean p11, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$9:Z

    iput-object p12, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$10:Lcom/mimax/ai/Store$Msg;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$3:Lorg/json/JSONArray;

    iget-wide v4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$4:D

    iget-boolean v6, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$5:Z

    iget-object v7, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$6:Lcom/mimax/ai/Store$Msg;

    iget-object v8, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$7:Landroid/widget/TextView;

    iget-object v9, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$8:[Z

    iget-boolean v10, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$9:Z

    iget-object v11, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;->f$10:Lcom/mimax/ai/Store$Msg;

    invoke-virtual/range {v0 .. v11}, Lcom/mimax/ai/MainActivity;->lambda$send$32$com-mimax-ai-MainActivity(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Store$Msg;Landroid/widget/TextView;[ZZLcom/mimax/ai/Store$Msg;)V

    return-void
.end method
