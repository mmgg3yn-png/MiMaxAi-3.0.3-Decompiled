.class Lcom/mimax/ai/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/MainActivity;

.field final synthetic val$t:Lcom/mimax/ai/MainActivity$Txt;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/MainActivity$Txt;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/MainActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 435
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$1;->this$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$1;->val$t:Lcom/mimax/ai/MainActivity$Txt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2
    .param p1, "e"    # Landroid/text/Editable;

    .line 438
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$1;->val$t:Lcom/mimax/ai/MainActivity$Txt;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimax/ai/MainActivity$Txt;->on(Ljava/lang/String;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "a"    # I
    .param p3, "b"    # I
    .param p4, "c"    # I

    .line 436
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "a"    # I
    .param p3, "b"    # I
    .param p4, "c"    # I

    .line 437
    return-void
.end method
