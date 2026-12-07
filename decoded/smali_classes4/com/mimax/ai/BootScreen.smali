.class Lcom/mimax/ai/BootScreen;
.super Ljava/lang/Object;
.source "BootScreen.java"


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field cache:Ljava/io/File;

.field cpio:Ljava/io/File;

.field idx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Cpio$Entry;",
            ">;"
        }
    .end annotation
.end field

.field img:Ljava/io/File;

.field info:Lcom/mimax/ai/engine/BootImg$Info;

.field final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field rdComp:Ljava/lang/String;

.field rdName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->idx:Ljava/util/List;

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->rdName:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->rdComp:Ljava/lang/String;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    .line 29
    iput-object p1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    return-void
.end method

.method static delRec(Ljava/io/File;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;

    .line 43
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 44
    .local v0, "l":[Ljava/io/File;
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .local v3, "x":Ljava/io/File;
    invoke-static {v3}, Lcom/mimax/ai/BootScreen;->delRec(Ljava/io/File;)V

    .end local v3    # "x":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 46
    return-void
.end method


# virtual methods
.method applyPending()V
    .locals 6

    .line 142
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->newOut()Ljava/io/File;

    move-result-object v0

    .line 143
    .local v0, "out":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 144
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;)V

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;)V

    const-string v5, "\u062c\u0627\u0631\u064d \u0628\u0646\u0627\u0621 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629\u2026"

    invoke-virtual {v2, v5, v1, v3, v4}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 155
    return-void
.end method

.method canEditRamdisk()Z
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v0, v0, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    const-string v1, "vendor_boot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget v0, v0, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method editCmdline()V
    .locals 4

    .line 83
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v1, v1, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    new-instance v2, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/BootScreen;)V

    const-string v3, "\u0633\u0637\u0631 \u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0646\u0648\u0627\u0629"

    invoke-virtual {v0, v3, v1, v2}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    .line 89
    return-void
.end method

.method extractAll()V
    .locals 7

    .line 92
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimax/ai/ZipScreen;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_unpacked"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 93
    .local v0, "dest":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 94
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    const/4 v2, 0x1

    new-array v2, v2, [Lcom/mimax/ai/engine/BootImg$Result;

    .line 95
    .local v2, "r":[Lcom/mimax/ai/engine/BootImg$Result;
    iget-object v3, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/BootScreen;[Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v5, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0, v2, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/BootScreen;[Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;)V

    const-string v6, "\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c\u2026"

    invoke-virtual {v3, v6, v1, v4, v5}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 100
    return-void
.end method

.method synthetic lambda$applyPending$15$com-mimax-ai-BootScreen(Ljava/io/File;)V
    .locals 6
    .param p1, "out"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    const-string v2, "new.cpio"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v0, "c2":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    const-string v3, "new.cpio.gz"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    .local v1, "gz":Ljava/io/File;
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->cpio:Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/BootScreen;->idx:Ljava/util/List;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5, v0}, Lcom/mimax/ai/engine/Cpio;->rewrite(Ljava/io/File;Ljava/util/List;Ljava/util/Map;Ljava/util/Set;Ljava/io/File;)V

    .line 147
    invoke-static {v0, v1}, Lcom/mimax/ai/engine/Archives;->gzip(Ljava/io/File;Ljava/io/File;)V

    .line 148
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-static {v2, p1, v1}, Lcom/mimax/ai/engine/BootImg;->replaceRamdisk(Ljava/io/File;Ljava/io/File;Ljava/io/File;)V

    .line 149
    return-void
.end method

.method synthetic lambda$applyPending$16$com-mimax-ai-BootScreen(Ljava/io/File;)V
    .locals 3
    .param p1, "out"    # Ljava/io/File;

    .line 150
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 151
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n\u0627\u0644\u0623\u0635\u0644 \u0644\u0645 \u064a\u062a\u063a\u064a\u0631. \u062a\u062d\u062a\u0627\u062c bootloader \u0645\u0641\u062a\u0648\u062d\u0627\u064b \u0648\u062a\u0639\u0637\u064a\u0644 vbmeta \u0644\u062a\u062c\u0631\u0628\u062a\u0647\u0627\u060c \u0648\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0627 \u064a\u0641\u0644\u0651\u0634 \u0634\u064a\u0626\u0627\u064b."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 153
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/MainActivity$Scr;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity$Scr;->build:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 154
    return-void
.end method

.method synthetic lambda$editCmdline$3$com-mimax-ai-BootScreen(Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .param p1, "out"    # Ljava/io/File;
    .param p2, "cmd"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-static {v0, p1, p2}, Lcom/mimax/ai/engine/BootImg;->setCmdline(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editCmdline$4$com-mimax-ai-BootScreen(Ljava/io/File;)V
    .locals 3
    .param p1, "out"    # Ljava/io/File;

    .line 87
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u062d\u0641\u0638 \u0646\u0633\u062e\u0629 \u0628\u0627\u0644\u0633\u0637\u0631 \u0627\u0644\u062c\u062f\u064a\u062f:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n\u0627\u0644\u0623\u0635\u0644 \u0644\u0645 \u064a\u062a\u063a\u064a\u0631."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editCmdline$5$com-mimax-ai-BootScreen(Ljava/lang/String;)V
    .locals 7
    .param p1, "s"    # Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 85
    .local v0, "cmd":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->newOut()Ljava/io/File;

    move-result-object v1

    .line 86
    .local v1, "out":Ljava/io/File;
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v1}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;)V

    const-string v5, "\u062c\u0627\u0631\u064d \u0625\u0646\u0634\u0627\u0621 \u0646\u0633\u062e\u0629 \u062c\u062f\u064a\u062f\u0629\u2026"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v3, v4}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 88
    return-void
.end method

.method synthetic lambda$extractAll$6$com-mimax-ai-BootScreen([Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 3
    .param p1, "r"    # [Lcom/mimax/ai/engine/BootImg$Result;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    const/4 v2, 0x1

    invoke-static {v0, v1, p2, v2, p3}, Lcom/mimax/ai/engine/BootImg;->extract(Ljava/io/File;Lcom/mimax/ai/engine/BootImg$Info;Ljava/io/File;ZLcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/BootImg$Result;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$extractAll$7$com-mimax-ai-BootScreen([Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;)V
    .locals 4
    .param p1, "r"    # [Lcom/mimax/ai/engine/BootImg$Result;
    .param p2, "dest"    # Ljava/io/File;

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget-object v2, p1, v1

    iget-boolean v2, v2, Lcom/mimax/ai/engine/BootImg$Result;->ok:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0645 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0625\u0644\u0649:\n"

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0643\u062a\u0645\u0644 \u0645\u0639 \u0623\u062e\u0637\u0627\u0621. \u0627\u0644\u0645\u062c\u0644\u062f:\n"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    .local v0, "sb":Ljava/lang/StringBuilder;
    aget-object v1, p1, v1

    iget-object v1, v1, Lcom/mimax/ai/engine/BootImg$Result;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .local v2, "l":Ljava/lang/String;
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 98
    .end local v2    # "l":Ljava/lang/String;
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method synthetic lambda$openEntry$12$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;[[B)V
    .locals 4
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .param p2, "box"    # [[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    iget-object v1, p1, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 137
    .local v0, "pend":[B
    if-eqz v0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->cpio:Ljava/io/File;

    const-wide/32 v2, 0x200000

    invoke-static {v1, p1, v2, v3}, Lcom/mimax/ai/engine/Cpio;->read(Ljava/io/File;Lcom/mimax/ai/engine/Cpio$Entry;J)[B

    move-result-object v1

    :goto_0
    const/4 v2, 0x0

    aput-object v1, p2, v2

    .line 138
    return-void
.end method

.method synthetic lambda$openEntry$13$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;[B)V
    .locals 2
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    iget-object v1, p1, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method synthetic lambda$openEntry$14$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;[[B)V
    .locals 5
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .param p2, "box"    # [[B

    .line 138
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p1, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v2, p2, v2

    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->canEditRamdisk()Z

    move-result v3

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, p1}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mimax/ai/EditorScreen;->open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method synthetic lambda$openRamdisk$8$com-mimax-ai-BootScreen([[Ljava/lang/Object;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 3
    .param p1, "box"    # [[Ljava/lang/Object;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    invoke-static {v0, v1, p2, v2, p3}, Lcom/mimax/ai/engine/BootImg;->ramdiskCpio(Ljava/io/File;Lcom/mimax/ai/engine/BootImg$Info;Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 108
    aget-object v0, p1, v1

    aget-object v0, v0, v1

    check-cast v0, Ljava/io/File;

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->cpio:Ljava/io/File;

    .line 109
    aget-object v0, p1, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->rdComp:Ljava/lang/String;

    .line 110
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->cpio:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/engine/Cpio;->index(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->idx:Ljava/util/List;

    .line 111
    iput-object p2, p0, Lcom/mimax/ai/BootScreen;->rdName:Ljava/lang/String;

    .line 112
    return-void
.end method

.method synthetic lambda$openRamdisk$9$com-mimax-ai-BootScreen()V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/BootScreen;)V

    const-string v2, "ramdisk"

    invoke-virtual {v0, v2, v1}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$render$0$com-mimax-ai-BootScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 69
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->editCmdline()V

    return-void
.end method

.method synthetic lambda$render$1$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/BootImg$Comp;Landroid/view/View;)V
    .locals 1
    .param p1, "c"    # Lcom/mimax/ai/engine/BootImg$Comp;
    .param p2, "v"    # Landroid/view/View;

    .line 75
    iget-object v0, p1, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/BootScreen;->openRamdisk(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$2$com-mimax-ai-BootScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 77
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->extractAll()V

    return-void
.end method

.method synthetic lambda$renderRamdisk$10$com-mimax-ai-BootScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 122
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->applyPending()V

    return-void
.end method

.method synthetic lambda$renderRamdisk$11$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;Landroid/view/View;)V
    .locals 0
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;
    .param p2, "v"    # Landroid/view/View;

    .line 128
    invoke-virtual {p0, p1}, Lcom/mimax/ai/BootScreen;->openEntry(Lcom/mimax/ai/engine/Cpio$Entry;)V

    return-void
.end method

.method newOut()Ljava/io/File;
    .locals 11

    .line 51
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 52
    .local v0, "dir":Ljava/io/File;
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 53
    .local v1, "n":Ljava/lang/String;
    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 54
    .local v2, "i":I
    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v1

    .local v3, "base":Ljava/lang/String;
    :goto_0
    if-lez v2, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    const-string v4, ".img"

    .line 55
    .local v4, "ext":Ljava/lang/String;
    :goto_1
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_edited"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    .local v5, "o":Ljava/io/File;
    const/4 v6, 0x2

    .line 57
    .local v6, "k":I
    :goto_2
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2

    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    add-int/lit8 v10, v6, 0x1

    .end local v6    # "k":I
    .local v10, "k":I
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v8

    move v6, v10

    goto :goto_2

    .line 58
    .end local v10    # "k":I
    .restart local v6    # "k":I
    :cond_2
    return-object v5
.end method

.method open(Ljava/io/File;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 32
    iput-object p1, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    .line 33
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 34
    :try_start_0
    invoke-static {p1}, Lcom/mimax/ai/engine/BootImg;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/BootImg$Info;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    nop

    .line 36
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "boot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    .line 37
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/BootScreen;->delRec(Ljava/io/File;)V

    .line 38
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->cache:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 39
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/BootScreen;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 40
    return-void

    .line 35
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0635\u0648\u0631\u0629 \u0627\u0644\u0625\u0642\u0644\u0627\u0639:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method openEntry(Lcom/mimax/ai/engine/Cpio$Entry;)V
    .locals 6
    .param p1, "e"    # Lcom/mimax/ai/engine/Cpio$Entry;

    .line 134
    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 135
    .local v0, "box":[[B
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;[[B)V

    new-instance v3, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, p1, v0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;[[B)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 139
    return-void
.end method

.method openRamdisk(Ljava/lang/String;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;

    .line 103
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->rdName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 104
    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [[Ljava/lang/Object;

    .line 105
    .local v0, "box":[[Ljava/lang/Object;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 106
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v0, p1, v1}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/BootScreen;[[Ljava/lang/Object;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/BootScreen;)V

    const-string v5, "\u062c\u0627\u0631\u064d \u0641\u0643 \u0636\u063a\u0637 ramdisk\u2026"

    invoke-virtual {v2, v5, v1, v3, v4}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 113
    return-void
.end method

.method render()V
    .locals 13

    .line 62
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 63
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 64
    .local v0, "p":Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    const-string v5, "boot"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "BOOT"

    goto :goto_0

    :cond_0
    const-string v4, "VBOOT"

    :goto_0
    iget-object v6, p0, Lcom/mimax/ai/BootScreen;->img:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    iget-object v8, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v8, v8, Lcom/mimax/ai/engine/BootImg$Info;->kind:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u0635\u0648\u0631\u0629 \u0625\u0642\u0644\u0627\u0639"

    goto :goto_1

    :cond_1
    const-string v5, "vendor_boot"

    :goto_1
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u2014 \u062a\u0631\u0648\u064a\u0633\u0629 v"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget v7, v7, Lcom/mimax/ai/engine/BootImg$Info;->version:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u2014 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v8, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-wide v8, v8, Lcom/mimax/ai/engine/BootImg$Info;->size:J

    invoke-static {v8, v9}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 64
    const/4 v8, 0x0

    invoke-virtual {v1, v4, v6, v5, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-wide v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->pageSize:J

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, "PAGE"

    const-string v6, "\u062d\u062c\u0645 \u0627\u0644\u0635\u0641\u062d\u0629"

    invoke-virtual {v1, v5, v6, v4, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v1, v1, Lcom/mimax/ai/engine/BootImg$Info;->osVersion:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->osVersion:Ljava/lang/String;

    const-string v5, "OS"

    const-string v6, "\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0646\u0638\u0627\u0645"

    invoke-virtual {v1, v5, v6, v4, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v1, v1, Lcom/mimax/ai/engine/BootImg$Info;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->name:Ljava/lang/String;

    const-string v5, "NAME"

    const-string v6, "\u0627\u0644\u0627\u0633\u0645"

    invoke-virtual {v1, v5, v6, v4, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    :cond_3
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "(\u0641\u0627\u0631\u063a)"

    goto :goto_2

    :cond_4
    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/BootImg$Info;->cmdline:Ljava/lang/String;

    :goto_2
    new-instance v5, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/BootScreen;)V

    const-string v6, "CMD"

    const-string v9, "\u0633\u0637\u0631 \u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0646\u0648\u0627\u0629 (\u0627\u0636\u063a\u0637 \u0644\u0644\u062a\u0639\u062f\u064a\u0644)"

    invoke-virtual {v1, v6, v9, v4, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v4, "\u0627\u0644\u0645\u0643\u0648\u0646\u0627\u062a (\u0627\u0636\u063a\u0637 \u0639\u0644\u0649 ramdisk \u0644\u0645\u0639\u0627\u064a\u0646\u0629 \u0645\u0644\u0641\u0627\u062a\u0647 \u0648\u062a\u0639\u062f\u064a\u0644\u0647\u0627):"

    invoke-virtual {v1, v4}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->info:Lcom/mimax/ai/engine/BootImg$Info;

    iget-object v1, v1, Lcom/mimax/ai/engine/BootImg$Info;->comps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/engine/BootImg$Comp;

    .line 72
    .local v4, "c":Lcom/mimax/ai/engine/BootImg$Comp;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v9, v4, Lcom/mimax/ai/engine/BootImg$Comp;->len:J

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u2014 \u0627\u0644\u0625\u0632\u0627\u062d\u0629 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v9, v4, Lcom/mimax/ai/engine/BootImg$Comp;->off:J

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, v4, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-eqz v6, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, v4, Lcom/mimax/ai/engine/BootImg$Comp;->note:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_5
    const-string v6, ""

    :goto_4
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 73
    .local v5, "sub":Ljava/lang/String;
    iget-object v6, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    const-string v9, "ramdisk"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-boolean v6, v4, Lcom/mimax/ai/engine/BootImg$Comp;->truncated:Z

    if-nez v6, :cond_6

    move v6, v2

    goto :goto_5

    :cond_6
    move v6, v3

    .line 74
    .local v6, "rd":Z
    :goto_5
    iget-object v9, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v10, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x5

    if-le v10, v11, :cond_7

    iget-object v10, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    invoke-virtual {v10, v3, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_6

    :cond_7
    iget-object v10, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    :goto_6
    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v4, Lcom/mimax/ai/engine/BootImg$Comp;->name:Ljava/lang/String;

    .line 75
    if-eqz v6, :cond_8

    new-instance v12, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;

    invoke-direct {v12, p0, v4}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/BootImg$Comp;)V

    goto :goto_7

    :cond_8
    move-object v12, v8

    .line 74
    :goto_7
    invoke-virtual {v9, v10, v11, v5, v12}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    .end local v4    # "c":Lcom/mimax/ai/engine/BootImg$Comp;
    .end local v5    # "sub":Ljava/lang/String;
    .end local v6    # "rd":Z
    goto/16 :goto_3

    .line 77
    :cond_9
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v2, v2, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v3, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v4, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/BootScreen;)V

    const-string v5, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0643\u0644 \u0627\u0644\u0645\u0643\u0648\u0646\u0627\u062a \u0648\u0641\u0631\u062f ramdisk"

    invoke-virtual {v1, v5, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u0644\u0627 \u064a\u064f\u0643\u062a\u0628 \u0641\u0648\u0642 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0623\u0635\u0644\u064a\u0629 \u0623\u0628\u062f\u0627\u064b: \u0627\u0644\u062a\u0639\u062f\u064a\u0644\u0627\u062a \u062a\u064f\u062d\u0641\u0638 \u0641\u064a \u0645\u0644\u0641 \u062c\u062f\u064a\u062f \u0628\u062c\u0627\u0646\u0628\u0647\u0627 (_edited). \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0645\u0639\u062f\u0651\u0644\u0629 \u062a\u062d\u062a\u0627\u062c bootloader \u0645\u0641\u062a\u0648\u062d\u0627\u064b \u0648\u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 (vbmeta) \u0643\u064a \u062a\u064f\u0642\u0644\u0639\u060c \u0648\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0627 \u064a\u0641\u0644\u0651\u0634 \u0623\u064a \u0642\u0633\u0645."

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 80
    return-void
.end method

.method renderRamdisk()V
    .locals 9

    .line 116
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen;->rdName:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 117
    iget-object v0, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 118
    .local v0, "p":Landroid/widget/LinearLayout;
    invoke-virtual {p0}, Lcom/mimax/ai/BootScreen;->canEditRamdisk()Z

    move-result v1

    .line 119
    .local v1, "ed":Z
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->idx:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0645\u062f\u062e\u0644 \u2014 \u0636\u063a\u0637 ramdisk: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->rdComp:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ""

    if-eqz v1, :cond_0

    move-object v5, v4

    goto :goto_0

    :cond_0
    const-string v5, "\n\u062a\u0639\u062f\u064a\u0644 ramdisk \u0641\u064a vendor_boot v4 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 (\u0645\u0639\u0627\u064a\u0646\u0629 \u0641\u0642\u0637)."

    :goto_0
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 120
    if-eqz v1, :cond_1

    iget-object v5, p0, Lcom/mimax/ai/BootScreen;->rdComp:Ljava/lang/String;

    const-string v6, "gzip"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/mimax/ai/BootScreen;->rdComp:Ljava/lang/String;

    const-string v6, "cpio"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v4, "\n\u0639\u0646\u062f \u0627\u0644\u062d\u0641\u0638 \u0633\u064a\u064f\u0636\u063a\u0637 ramdisk \u0628\u0640 gzip (\u062a\u0642\u0628\u0644\u0647 \u0627\u0644\u0646\u0648\u0627\u0629)."

    :cond_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 119
    invoke-virtual {v2, v3}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_2

    .line 122
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062d\u0641\u0638 \u0635\u0648\u0631\u0629 \u062c\u062f\u064a\u062f\u0629 \u0628\u0627\u0644\u062a\u0639\u062f\u064a\u0644\u0627\u062a ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v5, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v5, v5, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v6, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/BootScreen;)V

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    :cond_2
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->idx:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Cpio$Entry;

    .line 125
    .local v3, "e":Lcom/mimax/ai/engine/Cpio$Entry;
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Cpio$Entry;->isDir()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "DIR"

    goto :goto_2

    :cond_3
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Cpio$Entry;->isLink()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "LINK"

    goto :goto_2

    :cond_4
    const-string v4, "FILE"

    .line 126
    .local v4, "tag":Ljava/lang/String;
    :goto_2
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Cpio$Entry;->isDir()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "\u0645\u062c\u0644\u062f"

    goto :goto_3

    :cond_5
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Cpio$Entry;->isLink()Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "\u0631\u0627\u0628\u0637"

    goto :goto_3

    :cond_6
    iget-wide v5, v3, Lcom/mimax/ai/engine/Cpio$Entry;->size:J

    invoke-static {v5, v6}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v5

    .line 127
    .local v5, "sub":Ljava/lang/String;
    :goto_3
    iget-object v6, p0, Lcom/mimax/ai/BootScreen;->pending:Ljava/util/Map;

    iget-object v7, v3, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u2022 \u0645\u0639\u062f\u064e\u0651\u0644"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 128
    :cond_7
    iget-object v6, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v7, v3, Lcom/mimax/ai/engine/Cpio$Entry;->name:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/mimax/ai/engine/Cpio$Entry;->isReg()Z

    move-result v8

    if-eqz v8, :cond_8

    new-instance v8, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, v3}, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;)V

    goto :goto_4

    :cond_8
    const/4 v8, 0x0

    :goto_4
    invoke-virtual {v6, v4, v7, v5, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    .end local v3    # "e":Lcom/mimax/ai/engine/Cpio$Entry;
    .end local v4    # "tag":Ljava/lang/String;
    .end local v5    # "sub":Ljava/lang/String;
    goto :goto_1

    .line 130
    :cond_9
    iget-object v2, p0, Lcom/mimax/ai/BootScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v2, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 131
    return-void
.end method
