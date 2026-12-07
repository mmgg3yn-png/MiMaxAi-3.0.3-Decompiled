.class Lcom/mimax/ai/TerminalActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "TerminalActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/TerminalActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/TerminalActivity;


# direct methods
.method constructor <init>(Lcom/mimax/ai/TerminalActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/TerminalActivity;

    .line 51
    iput-object p1, p0, Lcom/mimax/ai/TerminalActivity$1;->this$0:Lcom/mimax/ai/TerminalActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 53
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity$1;->this$0:Lcom/mimax/ai/TerminalActivity;

    invoke-static {v0}, Lcom/mimax/ai/TerminalActivity;->access$000(Lcom/mimax/ai/TerminalActivity;)V

    .line 54
    return-void
.end method
