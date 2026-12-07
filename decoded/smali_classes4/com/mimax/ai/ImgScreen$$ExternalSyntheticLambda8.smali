.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ImgScreen$SrcJob;


# instance fields
.field public final synthetic f$0:[Lcom/mimax/ai/engine/Ext4$Report;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Io$Progress;

.field public final synthetic f$3:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$0:[Lcom/mimax/ai/engine/Ext4$Report;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    iput-object p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$0:[Lcom/mimax/ai/engine/Ext4$Report;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimax/ai/ImgScreen;->lambda$extractAllExt$31([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Vsrc;)V

    return-void
.end method
