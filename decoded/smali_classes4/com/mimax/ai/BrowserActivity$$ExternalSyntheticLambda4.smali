.class public final synthetic Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BrowserActivity;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BrowserActivity;Lorg/json/JSONArray;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$2:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/BrowserActivity;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;->f$2:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/mimax/ai/BrowserActivity;->lambda$manageSiteShortcuts$18$com-mimax-ai-BrowserActivity(Lorg/json/JSONArray;Landroid/content/SharedPreferences;Landroid/content/DialogInterface;I)V

    return-void
.end method
