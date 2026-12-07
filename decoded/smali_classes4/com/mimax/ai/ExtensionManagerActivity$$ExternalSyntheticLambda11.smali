.class public final synthetic Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionManagerActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/ExtensionManagerActivity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/ExtensionManagerActivity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionManagerActivity$$ExternalSyntheticLambda11;->f$2:Ljava/util/ArrayList;

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/ExtensionManagerActivity;->lambda$showPermissionsAndLogs$11$com-mimax-ai-ExtensionManagerActivity(Ljava/lang/String;Ljava/util/ArrayList;Landroid/content/DialogInterface;IZ)V

    return-void
.end method
