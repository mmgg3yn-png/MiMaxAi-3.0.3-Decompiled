.class Lcom/mimax/ai/ZipScreen;
.super Ljava/lang/Object;
.source "ZipScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/ZipScreen$Act;
    }
.end annotation


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Archives$Item;",
            ">;"
        }
    .end annotation
.end field

.field zip:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/ZipScreen;->items:Ljava/util/List;

    .line 35
    iput-object p1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    return-void
.end method

.method static baseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "n"    # Ljava/lang/String;

    .line 172
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 173
    .local v0, "i":I
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    return-object v1
.end method

.method static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .param p0, "s"    # Ljava/io/File;
    .param p1, "d"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 149
    .local v1, "o":Ljava/io/OutputStream;
    const/high16 v2, 0x10000

    :try_start_1
    new-array v2, v2, [B

    .line 151
    .local v2, "b":[B
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 152
    .end local v2    # "b":[B
    .end local v4    # "n":I
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 153
    .end local v0    # "in":Ljava/io/InputStream;
    return-void

    .line 148
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local v1    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "in":Ljava/io/InputStream;
    .end local p0    # "s":Ljava/io/File;
    .end local p1    # "d":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v1    # "o":Ljava/io/OutputStream;
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local p0    # "s":Ljava/io/File;
    .restart local p1    # "d":Ljava/io/File;
    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
.end method

.method static synthetic lambda$menu$7([Lcom/mimax/ai/ZipScreen$Act;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "acts"    # [Lcom/mimax/ai/ZipScreen$Act;
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 95
    aget-object v0, p0, p2

    invoke-interface {v0}, Lcom/mimax/ai/ZipScreen$Act;->go()V

    return-void
.end method

.method static synthetic lambda$render$3(Lcom/mimax/ai/engine/Archives$Item;Lcom/mimax/ai/engine/Archives$Item;)I
    .locals 2
    .param p0, "x"    # Lcom/mimax/ai/engine/Archives$Item;
    .param p1, "y"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 78
    iget-object v0, p0, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    iget-object v1, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$showImage$31(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0
    .param p0, "d"    # Landroid/app/Dialog;
    .param p1, "v"    # Landroid/view/View;

    .line 217
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static tagOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "n"    # Ljava/lang/String;

    .line 49
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 50
    .local v0, "i":I
    const-string v1, "FILE"

    if-ltz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 51
    :cond_0
    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 52
    .local v2, "e":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    if-le v3, v4, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    return-object v1

    .line 50
    .end local v2    # "e":Ljava/lang/String;
    :cond_2
    :goto_1
    return-object v1
.end method

.method static zipLikeName(Ljava/lang/String;)Z
    .locals 2
    .param p0, "n"    # Ljava/lang/String;

    .line 38
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*\\.(zip|apk|jar|apks|xapk|aar|zipx)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method commit(Ljava/util/Map;Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    .local p1, "rep":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    .local p2, "del":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 140
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v1, "tmp":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    .local v2, "bak":Ljava/io/File;
    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    const/4 v4, 0x0

    invoke-static {v3, p1, p2, v1, v4}, Lcom/mimax/ai/engine/Archives;->rewrite(Ljava/io/File;Ljava/util/Map;Ljava/util/Set;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    .line 142
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-static {v3, v2}, Lcom/mimax/ai/ZipScreen;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 143
    :cond_0
    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-static {v1, v3}, Lcom/mimax/ai/ZipScreen;->copy(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 144
    :cond_1
    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-static {v3}, Lcom/mimax/ai/engine/Archives;->list(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/mimax/ai/ZipScreen;->items:Ljava/util/List;

    .line 145
    return-void
.end method

.method edit(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 6
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 128
    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 129
    .local v0, "box":[[B
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0, v0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda22;-><init>(Lcom/mimax/ai/ZipScreen;[[BLcom/mimax/ai/engine/Archives$Item;)V

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda25;

    invoke-direct {v3, p0, p1, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;[[B)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 135
    return-void
.end method

.method entryMenu(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 5
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 99
    iget-object v0, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    .line 100
    .local v0, "n":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 101
    .local v1, "L":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 102
    .local v2, "A":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/ZipScreen$Act;>;"
    const-string v3, "\u0645\u0639\u0627\u064a\u0646\u0629 \u0628\u062f\u0648\u0646 \u0641\u0643"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    const-string v3, "\u062a\u0639\u062f\u064a\u0644 (\u0646\u0635)"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isAudio(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isVideo(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const-string v3, "\u062a\u0634\u063a\u064a\u0644"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_1
    const-string v3, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0647\u0630\u0627 \u0627\u0644\u0645\u0644\u0641"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    const-string v3, "\u062d\u0630\u0641 \u0645\u0646 \u0627\u0644\u0623\u0631\u0634\u064a\u0641"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    new-array v3, v3, [Lcom/mimax/ai/ZipScreen$Act;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lcom/mimax/ai/ZipScreen$Act;

    invoke-virtual {p0, v0, v4, v3}, Lcom/mimax/ai/ZipScreen;->menu(Ljava/lang/String;[Ljava/lang/String;[Lcom/mimax/ai/ZipScreen$Act;)V

    .line 112
    return-void
.end method

.method extractAll()V
    .locals 7

    .line 177
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mimax/ai/ZipScreen;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 178
    .local v0, "dest":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 179
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    const/4 v2, 0x1

    new-array v2, v2, [Lcom/mimax/ai/engine/Archives$Report;

    .line 180
    .local v2, "r":[Lcom/mimax/ai/engine/Archives$Report;
    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v4, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/ZipScreen;[Lcom/mimax/ai/engine/Archives$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v5, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0, v2, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/ZipScreen;[Lcom/mimax/ai/engine/Archives$Report;Ljava/io/File;)V

    const-string v6, "\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c\u2026"

    invoke-virtual {v3, v6, v1, v4, v5}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 188
    return-void
.end method

.method extractOne(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 6
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 164
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimax/ai/ZipScreen;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_extracted/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 165
    .local v0, "dest":Ljava/io/File;
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/io/File;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method

.method synthetic lambda$edit$20$com-mimax-ai-ZipScreen([[BLcom/mimax/ai/engine/Archives$Item;)V
    .locals 4
    .param p1, "box"    # [[B
    .param p2, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    iget-object v1, p2, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    const-wide/32 v2, 0x200000

    invoke-static {v0, v1, v2, v3}, Lcom/mimax/ai/engine/Archives;->read(Ljava/io/File;Ljava/lang/String;J)[B

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$edit$21$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;[B)V
    .locals 2
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 132
    .local v0, "rep":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;[B>;"
    iget-object v1, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ZipScreen;->commit(Ljava/util/Map;Ljava/util/Set;)V

    .line 134
    return-void
.end method

.method synthetic lambda$edit$22$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;[[B)V
    .locals 5
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .param p2, "box"    # [[B

    .line 130
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v2, p2, v2

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v4, v3}, Lcom/mimax/ai/EditorScreen;->open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method synthetic lambda$entryMenu$10$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 104
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->play(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method synthetic lambda$entryMenu$11$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 105
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->extractOne(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method synthetic lambda$entryMenu$12$com-mimax-ai-ZipScreen(Ljava/util/Set;)V
    .locals 1
    .param p1, "del"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/mimax/ai/ZipScreen;->commit(Ljava/util/Map;Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$entryMenu$13$com-mimax-ai-ZipScreen()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645 \u0627\u0644\u062d\u0630\u0641"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/MainActivity$Scr;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity$Scr;->build:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$entryMenu$14$com-mimax-ai-ZipScreen(Ljava/lang/String;)V
    .locals 6
    .param p1, "n"    # Ljava/lang/String;

    .line 107
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 108
    .local v0, "del":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/util/Set;)V

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/ZipScreen;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0625\u0639\u0627\u062f\u0629 \u0643\u062a\u0627\u0628\u0629 \u0627\u0644\u0623\u0631\u0634\u064a\u0641\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 110
    return-void
.end method

.method synthetic lambda$entryMenu$15$com-mimax-ai-ZipScreen(Ljava/lang/String;)V
    .locals 3
    .param p1, "n"    # Ljava/lang/String;

    .line 106
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u0630\u0641 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00bb \u0645\u0646 \u0627\u0644\u0623\u0631\u0634\u064a\u0641\u061f (\u062a\u064f\u062d\u0641\u0638 \u0646\u0633\u062e\u0629 .bak \u0642\u0628\u0644 \u0623\u0648\u0644 \u062a\u0639\u062f\u064a\u0644)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$entryMenu$8$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 102
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->preview(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method synthetic lambda$entryMenu$9$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 103
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->edit(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method synthetic lambda$extractAll$27$com-mimax-ai-ZipScreen([Lcom/mimax/ai/engine/Archives$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 2
    .param p1, "r"    # [Lcom/mimax/ai/engine/Archives$Report;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    const/4 v1, 0x0

    invoke-static {v0, p2, v1, v1, p3}, Lcom/mimax/ai/engine/Archives;->extract(Ljava/io/File;Ljava/io/File;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Archives$Report;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$extractAll$28$com-mimax-ai-ZipScreen([Lcom/mimax/ai/engine/Archives$Report;Ljava/io/File;)V
    .locals 5
    .param p1, "r"    # [Lcom/mimax/ai/engine/Archives$Report;
    .param p2, "dest"    # Ljava/io/File;

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0633\u062a\u062e\u0631\u0627\u062c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Archives$Report;->files:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u0645\u0644\u0641 ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Archives$Report;->bytes:J

    invoke-static {v3, v4}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ") \u0625\u0644\u0649:\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 182
    .local v0, "sb":Ljava/lang/StringBuilder;
    aget-object v1, p1, v2

    iget-object v1, v1, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 183
    const-string v1, "\n\n\u0623\u062e\u0637\u0627\u0621 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-object v3, v3, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "):"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    aget-object v3, p1, v2

    iget-object v3, v3, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x8

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_0

    const-string v3, "\n\u2022 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v2

    iget-object v4, v4, Lcom/mimax/ai/engine/Archives$Report;->errors:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 186
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 187
    return-void
.end method

.method synthetic lambda$extractOne$25$com-mimax-ai-ZipScreen(Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 5
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 166
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-wide/16 v1, 0x0

    iget-wide v3, p2, Lcom/mimax/ai/engine/Archives$Item;->size:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 167
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    iget-object v1, p2, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mimax/ai/engine/Archives;->extractOne(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    .line 168
    return-void
.end method

.method synthetic lambda$extractOne$26$com-mimax-ai-ZipScreen(Ljava/io/File;)V
    .locals 3
    .param p1, "dest"    # Ljava/io/File;

    .line 168
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0625\u0644\u0649:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$open$0$com-mimax-ai-ZipScreen()V
    .locals 1

    .line 45
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ZipScreen;->render(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$play$23$com-mimax-ai-ZipScreen(Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 2
    .param p1, "out"    # Ljava/io/File;
    .param p2, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 159
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    iget-object v1, p2, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mimax/ai/engine/Archives;->extractOne(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    .line 160
    return-void
.end method

.method synthetic lambda$play$24$com-mimax-ai-ZipScreen(Ljava/io/File;)V
    .locals 1
    .param p1, "out"    # Ljava/io/File;

    .line 160
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isVideo(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MediaUi;->playVideo(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MediaUi;->playAudio(Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$preview$16$com-mimax-ai-ZipScreen([[BLcom/mimax/ai/engine/Archives$Item;)V
    .locals 4
    .param p1, "box"    # [[B
    .param p2, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    iget-object v1, p2, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    const-wide/32 v2, 0x1800000

    invoke-static {v0, v1, v2, v3}, Lcom/mimax/ai/engine/Archives;->read(Ljava/io/File;Ljava/lang/String;J)[B

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$preview$17$com-mimax-ai-ZipScreen([[B)V
    .locals 1
    .param p1, "box"    # [[B

    .line 118
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ZipScreen;->showImage([B)V

    return-void
.end method

.method synthetic lambda$preview$18$com-mimax-ai-ZipScreen([[BLcom/mimax/ai/engine/Archives$Item;)V
    .locals 4
    .param p1, "box"    # [[B
    .param p2, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    iget-object v1, p2, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    const-wide/32 v2, 0x200000

    invoke-static {v0, v1, v2, v3}, Lcom/mimax/ai/engine/Archives;->read(Ljava/io/File;Ljava/lang/String;J)[B

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$preview$19$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;[[B)V
    .locals 5
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .param p2, "box"    # [[B

    .line 124
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v3, p2, v2

    const/4 v4, 0x0

    invoke-static {v0, v1, v3, v2, v4}, Lcom/mimax/ai/EditorScreen;->open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method synthetic lambda$render$1$com-mimax-ai-ZipScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 65
    invoke-virtual {p0}, Lcom/mimax/ai/ZipScreen;->extractAll()V

    return-void
.end method

.method synthetic lambda$render$2$com-mimax-ai-ZipScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 66
    invoke-virtual {p0}, Lcom/mimax/ai/ZipScreen;->testZip()V

    return-void
.end method

.method synthetic lambda$render$4$com-mimax-ai-ZipScreen(Ljava/lang/String;)V
    .locals 0
    .param p1, "np"    # Ljava/lang/String;

    .line 82
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->render(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$5$com-mimax-ai-ZipScreen(Ljava/lang/String;Landroid/view/View;)V
    .locals 2
    .param p1, "np"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 82
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$render$6$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;Landroid/view/View;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;
    .param p2, "v"    # Landroid/view/View;

    .line 87
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->entryMenu(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method synthetic lambda$testZip$29$com-mimax-ai-ZipScreen([Ljava/util/List;)V
    .locals 2
    .param p1, "r"    # [Ljava/util/List;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/engine/Archives;->test(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$testZip$30$com-mimax-ai-ZipScreen([Ljava/util/List;)V
    .locals 5
    .param p1, "r"    # [Ljava/util/List;

    .line 193
    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u0627\u0644\u0623\u0631\u0634\u064a\u0641 \u0633\u0644\u064a\u0645: \u0643\u0644 \u0627\u0644\u0645\u062f\u062e\u0644\u0627\u062a \u0627\u062c\u062a\u0627\u0632\u062a \u0641\u062d\u0635 CRC."

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    goto :goto_1

    .line 195
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0648\u064f\u062c\u062f\u062a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, p1, v0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0645\u0634\u0643\u0644\u0629:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    aget-object v3, p1, v0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_1

    const-string v3, "\n\u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v0

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 197
    .end local v2    # "i":I
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 199
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    :goto_1
    return-void
.end method

.method menu(Ljava/lang/String;[Ljava/lang/String;[Lcom/mimax/ai/ZipScreen$Act;)V
    .locals 2
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "labels"    # [Ljava/lang/String;
    .param p3, "acts"    # [Lcom/mimax/ai/ZipScreen$Act;

    .line 95
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda18;

    invoke-direct {v1, p3}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda18;-><init>([Lcom/mimax/ai/ZipScreen$Act;)V

    invoke-virtual {v0, p2, v1}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 96
    return-void
.end method

.method open(Ljava/io/File;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 42
    iput-object p1, p0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    .line 43
    :try_start_0
    invoke-static {p1}, Lcom/mimax/ai/engine/Archives;->list(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ZipScreen;->items:Ljava/util/List;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    nop

    .line 45
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/ZipScreen;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 46
    return-void

    .line 44
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0623\u0631\u0634\u064a\u0641:\n"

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

.method play(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 6
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 156
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "zipmedia/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    iget-object v4, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    .local v0, "out":Ljava/io/File;
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/io/File;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u062a\u062c\u0647\u064a\u0632 \u0627\u0644\u0645\u0644\u0641\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 161
    return-void
.end method

.method preview(Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 7
    .param p1, "it"    # Lcom/mimax/ai/engine/Archives$Item;

    .line 115
    iget-object v0, p1, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 116
    .local v0, "n":Ljava/lang/String;
    const-string v1, ".*\\.(png|jpg|jpeg|gif|webp|bmp)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    .line 117
    new-array v1, v4, [[B

    .line 118
    .local v1, "box":[[B
    iget-object v4, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v5, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda27;

    invoke-direct {v5, p0, v1, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/ZipScreen;[[BLcom/mimax/ai/engine/Archives$Item;)V

    new-instance v6, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0, v1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda28;-><init>(Lcom/mimax/ai/ZipScreen;[[B)V

    invoke-virtual {v4, v3, v2, v5, v6}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 119
    return-void

    .line 121
    .end local v1    # "box":[[B
    :cond_0
    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isAudio(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isVideo(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    new-array v1, v4, [[B

    .line 123
    .restart local v1    # "box":[[B
    iget-object v4, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v5, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda29;

    invoke-direct {v5, p0, v1, p1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda29;-><init>(Lcom/mimax/ai/ZipScreen;[[BLcom/mimax/ai/engine/Archives$Item;)V

    new-instance v6, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0, p1, v1}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;[[B)V

    invoke-virtual {v4, v3, v2, v5, v6}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 125
    return-void

    .line 121
    .end local v1    # "box":[[B
    :cond_2
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ZipScreen;->play(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method

.method render(Ljava/lang/String;)V
    .locals 16
    .param p1, "prefix"    # Ljava/lang/String;

    .line 56
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 57
    iget-object v2, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v2}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 58
    .local v2, "p":Landroid/widget/LinearLayout;
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v6, ""

    const-wide/16 v7, 0x0

    if-eqz v3, :cond_4

    .line 59
    const-wide/16 v9, 0x0

    .line 60
    .local v9, "total":J
    const/4 v3, 0x0

    .line 61
    .local v3, "n":I
    iget-object v11, v0, Lcom/mimax/ai/ZipScreen;->items:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_1
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mimax/ai/engine/Archives$Item;

    .local v12, "i":Lcom/mimax/ai/engine/Archives$Item;
    iget-boolean v13, v12, Lcom/mimax/ai/engine/Archives$Item;->dir:Z

    if-nez v13, :cond_1

    iget-wide v13, v12, Lcom/mimax/ai/engine/Archives$Item;->size:J

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    add-long/2addr v9, v13

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 62
    .end local v12    # "i":Lcom/mimax/ai/engine/Archives$Item;
    :cond_2
    iget-object v11, v0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    const-string v12, ".apk"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    .line 63
    .local v11, "apk":Z
    iget-object v12, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u0645\u0644\u0641 \u2014 \u0627\u0644\u062d\u062c\u0645 \u0628\u0639\u062f \u0627\u0644\u0641\u0643 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u2014 \u062d\u062c\u0645 \u0627\u0644\u0623\u0631\u0634\u064a\u0641 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v0, Lcom/mimax/ai/ZipScreen;->zip:Ljava/io/File;

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v14

    invoke-static {v14, v15}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 64
    if-eqz v11, :cond_3

    const-string v14, "\n\u062a\u0646\u0628\u064a\u0647: \u0623\u064a \u062a\u0639\u062f\u064a\u0644 \u062f\u0627\u062e\u0644 APK \u064a\u064f\u0628\u0637\u0644 \u062a\u0648\u0642\u064a\u0639\u0647\u060c \u0648\u0644\u0646 \u064a\u064f\u062b\u0628\u064e\u0651\u062a \u0642\u0628\u0644 \u0625\u0639\u0627\u062f\u0629 \u062a\u0648\u0642\u064a\u0639\u0647."

    goto :goto_2

    :cond_3
    move-object v14, v6

    :goto_2
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 63
    invoke-virtual {v12, v13}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    iget-object v12, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v13, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v13, v13, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v14, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v14, v14, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v15, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda31;

    invoke-direct {v15, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda31;-><init>(Lcom/mimax/ai/ZipScreen;)V

    const-string v7, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0643\u0644"

    invoke-virtual {v12, v7, v13, v14, v15}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    iget-object v7, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v8, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v8, v8, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v12, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v12, v12, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v13, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda1;

    invoke-direct {v13, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ZipScreen;)V

    const-string v14, "\u0641\u062d\u0635 \u0633\u0644\u0627\u0645\u0629 \u0627\u0644\u0623\u0631\u0634\u064a\u0641 (CRC)"

    invoke-virtual {v7, v14, v8, v12, v13}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    .end local v3    # "n":I
    .end local v9    # "total":J
    .end local v11    # "apk":Z
    :cond_4
    new-instance v3, Ljava/util/TreeMap;

    sget-object v7, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v3, v7}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 69
    .local v3, "dirs":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .local v7, "fl":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Archives$Item;>;"
    iget-object v8, v0, Lcom/mimax/ai/ZipScreen;->items:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/mimax/ai/engine/Archives$Item;

    .line 71
    .local v9, "i":Lcom/mimax/ai/engine/Archives$Item;
    iget-object v10, v9, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual {v10, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_3

    .line 72
    :cond_5
    iget-object v10, v9, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 73
    .local v10, "rest":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_6

    goto :goto_3

    .line 74
    :cond_6
    const/16 v11, 0x2f

    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    .line 75
    .local v11, "s":I
    if-ltz v11, :cond_8

    invoke-virtual {v10, v5, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .local v12, "d":Ljava/lang/String;
    invoke-virtual {v3, v12}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .local v13, "c":Ljava/lang/Integer;
    if-nez v13, :cond_7

    move v14, v4

    goto :goto_4

    :cond_7
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v14

    add-int/2addr v14, v4

    :goto_4
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3, v12, v14}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 76
    .end local v12    # "d":Ljava/lang/String;
    .end local v13    # "c":Ljava/lang/Integer;
    :cond_8
    iget-boolean v12, v9, Lcom/mimax/ai/engine/Archives$Item;->dir:Z

    if-nez v12, :cond_9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    .end local v9    # "i":Lcom/mimax/ai/engine/Archives$Item;
    .end local v10    # "rest":Ljava/lang/String;
    .end local v11    # "s":I
    :cond_9
    :goto_5
    goto :goto_3

    .line 78
    :cond_a
    new-instance v4, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v7, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 79
    invoke-virtual {v3}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    iget-object v4, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v5, "\u0627\u0644\u0645\u062c\u0644\u062f \u0641\u0627\u0631\u063a"

    invoke-virtual {v4, v5}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    :cond_b
    invoke-virtual {v3}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 81
    .local v5, "d":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 82
    .local v8, "np":Ljava/lang/String;
    iget-object v9, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u0639\u0646\u0635\u0631"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda3;

    invoke-direct {v12, v0, v8}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ZipScreen;Ljava/lang/String;)V

    const-string v13, "DIR"

    invoke-virtual {v9, v13, v10, v11, v12}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    .end local v5    # "d":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v8    # "np":Ljava/lang/String;
    goto :goto_6

    .line 84
    :cond_c
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimax/ai/engine/Archives$Item;

    .line 85
    .local v5, "it":Lcom/mimax/ai/engine/Archives$Item;
    iget-object v8, v5, Lcom/mimax/ai/engine/Archives$Item;->name:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 86
    .local v8, "shortName":Ljava/lang/String;
    iget-object v9, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-static {v8}, Lcom/mimax/ai/ZipScreen;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v12, v5, Lcom/mimax/ai/engine/Archives$Item;->size:J

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v12, v5, Lcom/mimax/ai/engine/Archives$Item;->stored:Z

    if-eqz v12, :cond_d

    const-string v12, " \u2014 \u0645\u062e\u0632\u064e\u0651\u0646"

    goto :goto_8

    :cond_d
    move-object v12, v6

    :goto_8
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 87
    iget-wide v12, v5, Lcom/mimax/ai/engine/Archives$Item;->size:J

    const-wide/16 v14, 0x0

    cmp-long v12, v12, v14

    if-lez v12, :cond_e

    iget-wide v12, v5, Lcom/mimax/ai/engine/Archives$Item;->packed:J

    cmp-long v12, v12, v14

    if-ltz v12, :cond_e

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " \u2014 \u0645\u0636\u063a\u0648\u0637 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-wide v14, v5, Lcom/mimax/ai/engine/Archives$Item;->packed:J

    invoke-static {v14, v15}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_9

    :cond_e
    move-object v12, v6

    :goto_9
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;

    invoke-direct {v12, v0, v5}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V

    .line 86
    invoke-virtual {v9, v10, v8, v11, v12}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    .end local v5    # "it":Lcom/mimax/ai/engine/Archives$Item;
    .end local v8    # "shortName":Ljava/lang/String;
    goto :goto_7

    .line 89
    :cond_f
    iget-object v4, v0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v4, v2}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 90
    return-void
.end method

.method showImage([B)V
    .locals 6
    .param p1, "b"    # [B

    .line 203
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 204
    .local v0, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 205
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 206
    const/4 v1, 0x1

    .line 207
    .local v1, "s":I
    :goto_0
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    div-int/2addr v3, v1

    const/16 v4, 0x800

    if-le v3, v4, :cond_0

    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 208
    :cond_0
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v0, v3

    .line 209
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 210
    array-length v3, p1

    invoke-static {p1, v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 211
    .local v2, "bm":Landroid/graphics/Bitmap;
    if-nez v2, :cond_1

    iget-object v3, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0639\u0631\u0636 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-virtual {v3, v4}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 212
    :cond_1
    new-instance v3, Landroid/app/Dialog;

    iget-object v4, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    const v5, 0x103000a

    invoke-direct {v3, v4, v5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 213
    .local v3, "d":Landroid/app/Dialog;
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 214
    .local v4, "iv":Landroid/widget/ImageView;
    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 215
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 216
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 217
    new-instance v5, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda8;

    invoke-direct {v5, v3}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda8;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 219
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 220
    return-void
.end method

.method testZip()V
    .locals 6

    .line 191
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/util/List;

    .line 192
    .local v0, "r":[Ljava/util/List;, "[Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/mimax/ai/ZipScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ZipScreen;[Ljava/util/List;)V

    new-instance v3, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ZipScreen;[Ljava/util/List;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0641\u062d\u0635 \u0643\u0644 \u0627\u0644\u0645\u062f\u062e\u0644\u0627\u062a\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 200
    return-void
.end method
