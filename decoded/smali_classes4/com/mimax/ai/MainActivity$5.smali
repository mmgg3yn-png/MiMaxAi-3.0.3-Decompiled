.class Lcom/mimax/ai/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/MainActivity;->pFont(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/MainActivity;

.field final synthetic val$tl:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/MainActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1847
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$5;->this$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$5;->val$tl:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3
    .param p1, "s"    # Landroid/widget/SeekBar;
    .param p2, "v"    # I
    .param p3, "u"    # Z

    .line 1848
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$5;->val$tl:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u062e\u0637: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-int/lit8 v2, p2, 0x5

    add-int/lit8 v2, v2, 0x46

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 1849
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 1850
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0x46

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fontScale"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$5;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    return-void
.end method
