.class Lcom/mimax/ai/ImgScreen;
.super Ljava/lang/Object;
.source "ImgScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/ImgScreen$SrcJob;
    }
.end annotation


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field img:Ljava/io/File;

.field info:Lcom/mimax/ai/engine/Detect$Info;

.field meta:Lcom/mimax/ai/engine/Lp$Meta;

.field final sel:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    .line 32
    iput-object p1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    return-void
.end method

.method static base(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .param p0, "f"    # Ljava/io/File;

    .line 37
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 38
    .local v0, "n":Ljava/lang/String;
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 39
    .local v1, "i":I
    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method static copyTo(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 10
    .param p0, "s"    # Ljava/io/File;
    .param p1, "d"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 337
    const/4 v0, 0x0

    .line 338
    .local v0, "ok":Z
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 339
    .local v2, "o":Ljava/io/OutputStream;
    const/high16 v3, 0x100000

    :try_start_2
    new-array v3, v3, [B

    .line 340
    .local v3, "b":[B
    const-wide/16 v4, 0x0

    .line 342
    .local v4, "done":J
    :cond_0
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_2

    .line 343
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 344
    :cond_1
    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 345
    int-to-long v8, v7

    add-long/2addr v4, v8

    .line 346
    if-eqz p2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-interface {p2, v4, v5, v8, v9}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 348
    :cond_2
    const/4 v0, 0x1

    .line 349
    .end local v3    # "b":[B
    .end local v4    # "done":J
    .end local v7    # "n":I
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v2    # "o":Ljava/io/OutputStream;
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .end local v1    # "in":Ljava/io/InputStream;
    if-nez v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 350
    :cond_3
    return-void

    .line 338
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v2    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ok":Z
    .end local v1    # "in":Ljava/io/InputStream;
    .end local p0    # "s":Ljava/io/File;
    .end local p1    # "d":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v2    # "o":Ljava/io/OutputStream;
    .restart local v0    # "ok":Z
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p0    # "s":Ljava/io/File;
    .restart local p1    # "d":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_2
    move-exception v2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v3

    :try_start_8
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "ok":Z
    .end local p0    # "s":Ljava/io/File;
    .end local p1    # "d":Ljava/io/File;
    .end local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_2
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 349
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v0    # "ok":Z
    .restart local p0    # "s":Ljava/io/File;
    .restart local p1    # "d":Ljava/io/File;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_4
    move-exception v1

    if-nez v0, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_4
    throw v1
.end method

.method static synthetic lambda$editText$55(Ljava/lang/String;[[BLcom/mimax/ai/engine/Vsrc;)V
    .locals 6
    .param p0, "full"    # Ljava/lang/String;
    .param p1, "box"    # [[B
    .param p2, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 308
    invoke-static {p2}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0

    .local v0, "e":Lcom/mimax/ai/engine/Ext4;
    invoke-virtual {v0, p0}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v1

    .local v1, "nn":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v0, v1}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v2

    iget-wide v3, v1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    long-to-int v3, v3

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5, v3}, Lcom/mimax/ai/engine/Vsrc$Ext;->read(JI)[B

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, p1, v3

    return-void
.end method

.method static synthetic lambda$extractAllExt$31([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 2
    .param p0, "r"    # [Lcom/mimax/ai/engine/Ext4$Report;
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    invoke-static {p4}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimax/ai/engine/Ext4;->extractAll(Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Report;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    return-void
.end method

.method static synthetic lambda$extractFile$52(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 2
    .param p0, "full"    # Ljava/lang/String;
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    invoke-static {p2}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0

    .local v0, "e":Lcom/mimax/ai/engine/Ext4;
    const/4 v1, 0x0

    invoke-virtual {v0, p0, p1, v1}, Lcom/mimax/ai/engine/Ext4;->extractPath(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Report;

    return-void
.end method

.method static synthetic lambda$extractSelected$19(Lcom/mimax/ai/engine/Io$Progress;JJJJ)V
    .locals 2
    .param p0, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p1, "base"    # J
    .param p3, "fneed"    # J
    .param p5, "d0"    # J
    .param p7, "t0"    # J

    .line 173
    add-long v0, p1, p5

    invoke-interface {p0, v0, v1, p3, p4}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    return-void
.end method

.method static synthetic lambda$extractSelected$20(Ljava/util/List;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 13
    .param p0, "todo"    # Ljava/util/List;
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "fneed"    # J
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p6, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    const-wide/16 v0, 0x0

    .line 171
    .local v0, "done":J
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/mimax/ai/engine/Lp$Part;

    .line 172
    .local v9, "pt":Lcom/mimax/ai/engine/Lp$Part;
    move-wide v5, v0

    .line 173
    .local v5, "base":J
    new-instance v10, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v9, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".img"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v11, p1

    invoke-direct {v10, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda1;

    move-object v3, v12

    move-object v4, p2

    move-wide/from16 v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/engine/Io$Progress;JJ)V

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-static {v4, v9, v10, v12, v3}, Lcom/mimax/ai/engine/Lp;->extract(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    .line 174
    iget-wide v7, v9, Lcom/mimax/ai/engine/Lp$Part;->size:J

    add-long/2addr v0, v7

    .line 175
    .end local v5    # "base":J
    .end local v9    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    goto :goto_0

    .line 176
    :cond_0
    move-object v11, p1

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    return-void
.end method

.method static synthetic lambda$open$0([Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V
    .locals 2
    .param p0, "box"    # [Lcom/mimax/ai/engine/Detect$Info;
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    const/4 v0, 0x0

    invoke-static {p1}, Lcom/mimax/ai/engine/Detect;->detect(Ljava/io/File;)Lcom/mimax/ai/engine/Detect$Info;

    move-result-object v1

    aput-object v1, p0, v0

    return-void
.end method

.method static synthetic lambda$partMenu$15(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 1
    .param p0, "pt"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p1, "out"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    const/4 v0, 0x0

    invoke-static {p3, p0, p1, p2, v0}, Lcom/mimax/ai/engine/Lp;->extract(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    return-void
.end method

.method static synthetic lambda$renderExt$34(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 7
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "es"    # Ljava/util/List;
    .param p2, "nodes"    # Ljava/util/Map;
    .param p3, "links"    # Ljava/util/Map;
    .param p4, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    invoke-static {p4}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0

    .line 243
    .local v0, "e":Lcom/mimax/ai/engine/Ext4;
    invoke-virtual {v0, p0}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v1

    .line 244
    .local v1, "d":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v0, v1}, Lcom/mimax/ai/engine/Ext4;->list(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 245
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Ext4$Entry;

    .line 247
    .local v3, "en":Lcom/mimax/ai/engine/Ext4$Entry;
    :try_start_0
    iget-wide v4, v3, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-virtual {v0, v4, v5}, Lcom/mimax/ai/engine/Ext4;->inode(J)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v4

    .line 248
    .local v4, "n":Lcom/mimax/ai/engine/Ext4$Node;
    iget-wide v5, v3, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Ext4$Node;->isLink()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-wide v5, v3, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v4}, Lcom/mimax/ai/engine/Ext4;->readLink(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 250
    .end local v4    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    :catch_0
    move-exception v4

    :cond_0
    :goto_1
    nop

    .line 251
    .end local v3    # "en":Lcom/mimax/ai/engine/Ext4$Entry;
    goto :goto_0

    .line 252
    :cond_1
    return-void
.end method

.method static synthetic lambda$renderExt$36(Ljava/util/Map;Lcom/mimax/ai/engine/Ext4$Entry;Lcom/mimax/ai/engine/Ext4$Entry;)I
    .locals 6
    .param p0, "nodes"    # Ljava/util/Map;
    .param p1, "x"    # Lcom/mimax/ai/engine/Ext4$Entry;
    .param p2, "y"    # Lcom/mimax/ai/engine/Ext4$Entry;

    .line 254
    iget-wide v0, p1, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Ext4$Node;

    .local v0, "nx":Lcom/mimax/ai/engine/Ext4$Node;
    iget-wide v1, p2, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/engine/Ext4$Node;

    .line 255
    .local v1, "ny":Lcom/mimax/ai/engine/Ext4$Node;
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    .local v4, "dx":Z
    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v5

    if-eqz v5, :cond_1

    move v2, v3

    .line 256
    .local v2, "dy":Z
    :cond_1
    if-eq v4, v2, :cond_3

    if-eqz v4, :cond_2

    const/4 v3, -0x1

    :cond_2
    return v3

    .line 257
    :cond_3
    iget-object v3, p1, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    iget-object v5, p2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    return v3
.end method

.method static synthetic lambda$repack$24(Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Vsrc;)V
    .locals 6
    .param p0, "repl"    # Ljava/util/Map;
    .param p1, "out"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 197
    invoke-static {p4}, Lcom/mimax/ai/engine/Lp;->read(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v1

    move-object v0, p4

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mimax/ai/engine/Lp;->repack(Lcom/mimax/ai/engine/Vsrc;Lcom/mimax/ai/engine/Lp$Meta;Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    return-void
.end method

.method static tag(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "k"    # Ljava/lang/String;

    .line 68
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "super"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "erofs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "ext4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "f2fs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-string v0, "boot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_5
    const-string v0, "sparse"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 75
    const-string v0, "IMG"

    return-object v0

    .line 74
    :pswitch_0
    const-string v0, "SPRS"

    return-object v0

    .line 73
    :pswitch_1
    const-string v0, "BOOT"

    return-object v0

    .line 72
    :pswitch_2
    const-string v0, "F2FS"

    return-object v0

    .line 71
    :pswitch_3
    const-string v0, "EROFS"

    return-object v0

    .line 70
    :pswitch_4
    const-string v0, "EXT4"

    return-object v0

    .line 69
    :pswitch_5
    const-string v0, "SUPER"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x356a95e0 -> :sswitch_5
        0x2e3af2 -> :sswitch_4
        0x2f2659 -> :sswitch_3
        0x2fba33 -> :sswitch_2
        0x5c4c5af -> :sswitch_1
        0x68b6f7b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method editText(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V
    .locals 6
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;

    .line 306
    iget-wide v0, p2, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    const-wide/32 v2, 0x200000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u0644\u0644\u062a\u062d\u0631\u064a\u0631 \u0627\u0644\u0646\u0635\u064a. \u064a\u0645\u0643\u0646\u0643 \u0627\u0633\u062a\u062e\u0631\u0627\u062c\u0647."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void

    .line 307
    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 308
    .local v0, "box":[[B
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;[[B)V

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, p1, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;[[B)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 313
    return-void
.end method

.method editedFile()Ljava/io/File;
    .locals 1

    .line 208
    const-string v0, "_edited.img"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method ensureEdited(Ljava/lang/Runnable;)V
    .locals 6
    .param p1, "next"    # Ljava/lang/Runnable;

    .line 317
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v0, v0, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-eqz v0, :cond_1

    .line 319
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 Sparse. \u062d\u0648\u0651\u0644\u0647\u0627 \u0625\u0644\u0649 Raw \u0623\u0648\u0644\u0627\u064b (\u0632\u0631 \u00ab\u062a\u062d\u0648\u064a\u0644 Sparse \u2192 Raw\u00bb) \u062b\u0645 \u0627\u0641\u062a\u062d \u0627\u0644\u0640 Raw \u0627\u0644\u0645\u062d\u0648\u064e\u0651\u0644 \u0644\u062a\u0639\u062f\u064a\u0644\u0647."

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 320
    return-void

    .line 322
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 323
    .local v0, "size":J
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u062a\u0639\u062f\u064a\u0644 \u064a\u062a\u0645 \u0639\u0644\u0649 \u0646\u0633\u062e\u0629 \u062c\u062f\u064a\u062f\u0629 \u0627\u0633\u0645\u0647\u0627 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v1}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ").\n\u0627\u0644\u0645\u062a\u0627\u062d: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0646\u0633\u062e\u0629\u061f"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3, v4}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 327
    return-void
.end method

.method ensureEditedSync()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 330
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 331
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v0, v0, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-nez v0, :cond_1

    .line 332
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Lcom/mimax/ai/ImgScreen;->copyTo(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V

    .line 333
    return-void

    .line 331
    :cond_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v1, "\u0635\u0648\u0631\u0629 Sparse: \u062d\u0648\u0651\u0644\u0647\u0627 \u0625\u0644\u0649 Raw \u0623\u0648\u0644\u0627\u064b \u062b\u0645 \u0639\u062f\u0651\u0644"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method ext4Section(Landroid/widget/LinearLayout;)V
    .locals 5
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 218
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v1, v1, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v2, v2, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v4, "\u062a\u0635\u0641\u062d \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0648\u062a\u0639\u062f\u064a\u0644\u0647\u0627"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v1, v1, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v2, v2, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v4, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0643\u0644 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u062a\u0639\u062f\u064a\u0644 \u064a\u062a\u0645 \u0641\u064a \u0646\u0633\u062e\u0629 \u062c\u062f\u064a\u062f\u0629 (_edited) \u0648\u0644\u0627 \u064a\u064f\u0644\u0645\u0633 \u0627\u0644\u0623\u0635\u0644. \u0627\u0644\u0645\u062f\u0639\u0648\u0645: \u0627\u0633\u062a\u0628\u062f\u0627\u0644 \u0645\u062d\u062a\u0648\u0649 \u0645\u0644\u0641 \u0628\u062d\u062c\u0645 \u0623\u0642\u0644 \u0623\u0648 \u064a\u0633\u0627\u0648\u064a \u0645\u0633\u0627\u062d\u062a\u0647 \u0627\u0644\u0645\u062e\u0635\u0635\u0629\u060c \u0648\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0623\u0630\u0648\u0646\u0627\u062a \u0648\u0627\u0644\u0645\u0627\u0644\u0643. \u0625\u0636\u0627\u0641\u0629 \u0645\u0644\u0641\u0627\u062a \u0623\u0648 \u062d\u0630\u0641\u0647\u0627 \u0623\u0648 \u062a\u0643\u0628\u064a\u0631\u0647\u0627 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0628\u0639\u062f."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 221
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n\u062a\u0648\u062c\u062f \u0646\u0633\u062e\u0629 \u0645\u0639\u062f\u064e\u0651\u0644\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 220
    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    return-void
.end method

.method extractAllExt()V
    .locals 7

    .line 225
    const-string v0, "_files"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 226
    .local v0, "dest":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 227
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    const/4 v2, 0x1

    new-array v2, v2, [Lcom/mimax/ai/engine/Ext4$Report;

    .line 228
    .local v2, "r":[Lcom/mimax/ai/engine/Ext4$Report;
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda43;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda43;-><init>(Lcom/mimax/ai/ImgScreen;[Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda45;

    invoke-direct {v5, p0, v2, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda45;-><init>(Lcom/mimax/ai/ImgScreen;[Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;)V

    const-string v6, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0645\u0644\u0641\u0627\u062a ext4"

    invoke-virtual {v3, v6, v1, v4, v5}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 234
    return-void
.end method

.method extractFile(Ljava/lang/String;)V
    .locals 6
    .param p1, "full"    # Ljava/lang/String;

    .line 300
    const-string v0, "_files"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 301
    .local v0, "dest":Ljava/io/File;
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/io/File;)V

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda27;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;)V

    const-string v4, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0645\u0644\u0641"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 303
    return-void
.end method

.method extractSelected()V
    .locals 13

    .line 159
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062d\u062f\u0651\u062f \u0642\u0633\u0645\u0627\u064b \u0648\u0627\u062d\u062f\u0627\u064b \u0639\u0644\u0649 \u0627\u0644\u0623\u0642\u0644"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 160
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->partsDir()Ljava/io/File;

    move-result-object v0

    .line 161
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 162
    .local v1, "todo":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Lp$Part;>;"
    const-wide/16 v2, 0x0

    .line 163
    .local v2, "need":J
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-object v4, v4, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v8, v2

    .end local v2    # "need":J
    .local v8, "need":J
    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/engine/Lp$Part;

    .local v2, "pt":Lcom/mimax/ai/engine/Lp$Part;
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v5, v2, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-wide v5, v2, Lcom/mimax/ai/engine/Lp$Part;->size:J

    const-wide/16 v10, 0x0

    cmp-long v3, v5, v10

    if-lez v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-wide v5, v2, Lcom/mimax/ai/engine/Lp$Part;->size:J

    add-long/2addr v8, v5

    goto :goto_0

    .line 164
    .end local v2    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    :cond_2
    move-wide v5, v8

    .line 165
    .local v5, "fneed":J
    iget-object v10, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0633\u064a\u064f\u0633\u062a\u062e\u0631\u062c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0642\u0633\u0645 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v8, v9}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") \u0625\u0644\u0649:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u0627\u0644\u0645\u062a\u0627\u062d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda58;

    move-object v2, v12

    move-object v3, p0

    move-object v4, v0

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda58;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;JLjava/util/List;)V

    invoke-virtual {v10, v11, v12}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 179
    return-void
.end method

.method fileMenu(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V
    .locals 4
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;

    .line 276
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0645\u0639\u0627\u064a\u0646\u0629 / \u062a\u0639\u062f\u064a\u0644 \u0646\u0635\u064a"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0647\u0630\u0627 \u0627\u0644\u0645\u0644\u0641"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0623\u0630\u0648\u0646\u0627\u062a"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0645\u0627\u0644\u0643 (uid:gid)"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "\u062e\u0635\u0627\u0626\u0635"

    aput-object v3, v1, v2

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 287
    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 288
    return-void
.end method

.method files()Lcom/mimax/ai/FileScreen;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    return-object v0
.end method

.method synthetic lambda$editText$56$com-mimax-ai-ImgScreen(Ljava/lang/String;[[B)V
    .locals 1
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "box"    # [[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 308
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda38;

    invoke-direct {v0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda38;-><init>(Ljava/lang/String;[[B)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->withWork(Lcom/mimax/ai/ImgScreen$SrcJob;)V

    return-void
.end method

.method synthetic lambda$editText$57$com-mimax-ai-ImgScreen(Ljava/lang/String;[B)V
    .locals 1
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 310
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->ensureEditedSync()V

    .line 311
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/mimax/ai/engine/Ext4Edit;->replaceContent(Ljava/io/File;Ljava/lang/String;[B)V

    .line 312
    return-void
.end method

.method synthetic lambda$editText$58$com-mimax-ai-ImgScreen(Ljava/lang/String;[[B)V
    .locals 5
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "box"    # [[B

    .line 309
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v2, p2, v2

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v4, v3}, Lcom/mimax/ai/EditorScreen;->open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method synthetic lambda$ensureEdited$59$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 2
    .param p1, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1, p2, p1}, Lcom/mimax/ai/ImgScreen;->copyTo(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V

    return-void
.end method

.method synthetic lambda$ensureEdited$60$com-mimax-ai-ImgScreen(Ljava/lang/Runnable;)V
    .locals 4
    .param p1, "next"    # Ljava/lang/Runnable;

    .line 324
    new-instance v0, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 325
    .local v0, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Io$Cancel;)V

    const-string v3, "\u0646\u0633\u062e \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-virtual {v1, v3, v0, v2, p1}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 326
    return-void
.end method

.method synthetic lambda$ext4Section$28$com-mimax-ai-ImgScreen()V
    .locals 1

    .line 218
    const-string v0, "/"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->renderExt(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$ext4Section$29$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 218
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v2, "/"

    invoke-virtual {v0, v2, v1}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$ext4Section$30$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 219
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->extractAllExt()V

    return-void
.end method

.method synthetic lambda$extractAllExt$32$com-mimax-ai-ImgScreen([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 1
    .param p1, "r"    # [Lcom/mimax/ai/engine/Ext4$Report;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1, p2, p4, p3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda8;-><init>([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->withWork(Lcom/mimax/ai/ImgScreen$SrcJob;)V

    return-void
.end method

.method synthetic lambda$extractAllExt$33$com-mimax-ai-ImgScreen([Lcom/mimax/ai/engine/Ext4$Report;Ljava/io/File;)V
    .locals 9
    .param p1, "r"    # [Lcom/mimax/ai/engine/Ext4$Report;
    .param p2, "dest"    # Ljava/io/File;

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0633\u062a\u064f\u062e\u0631\u062c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u0645\u0644\u0641 \u0648"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->dirs:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u0645\u062c\u0644\u062f ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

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

    .line 230
    .local v0, "sb":Ljava/lang/StringBuilder;
    aget-object v1, p1, v2

    iget-wide v3, v1, Lcom/mimax/ai/engine/Ext4$Report;->links:J

    aget-object v1, p1, v2

    iget-wide v5, v1, Lcom/mimax/ai/engine/Ext4$Report;->symlinkManifest:J

    add-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    const-string v1, "\n\u0627\u0644\u0631\u0648\u0627\u0628\u0637 \u0627\u0644\u0631\u0645\u0632\u064a\u0629: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->links:J

    aget-object v7, p1, v2

    iget-wide v7, v7, Lcom/mimax/ai/engine/Ext4$Report;->symlinkManifest:J

    add-long/2addr v3, v7

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-wide v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->symlinkManifest:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    const-string v3, " (\u0633\u064f\u062c\u0651\u0644\u062a \u0641\u064a _symlinks.txt \u0644\u0623\u0646 \u0627\u0644\u0645\u0633\u0627\u0631 \u0644\u0627 \u064a\u062f\u0639\u0645\u0647\u0627)"

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    :cond_1
    aget-object v1, p1, v2

    iget-object v1, v1, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\n\n\u0623\u062e\u0637\u0627\u0621 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, p1, v2

    iget-object v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "):"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    aget-object v3, p1, v2

    iget-object v3, v3, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x8

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_2

    const-string v3, "\n\u2022 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v2

    iget-object v4, v4, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 232
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 233
    return-void
.end method

.method synthetic lambda$extractFile$53$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 1
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->withWork(Lcom/mimax/ai/ImgScreen$SrcJob;)V

    return-void
.end method

.method synthetic lambda$extractFile$54$com-mimax-ai-ImgScreen(Ljava/io/File;)V
    .locals 3
    .param p1, "dest"    # Ljava/io/File;

    .line 302
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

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

.method synthetic lambda$extractSelected$21$com-mimax-ai-ImgScreen(Ljava/io/File;JLjava/util/List;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 13
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "fneed"    # J
    .param p4, "todo"    # Ljava/util/List;
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p6, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    move-object v0, p0

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    :goto_0
    move-wide v9, p2

    invoke-static {v1, v9, v10}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 169
    iget-object v1, v0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v2, v0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v11, v2, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    new-instance v12, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;

    move-object v2, v12

    move-object/from16 v3, p4

    move-object v4, p1

    move-object/from16 v5, p6

    move-wide v6, p2

    move-object/from16 v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;JLcom/mimax/ai/engine/Io$Cancel;)V

    invoke-virtual {p0, v1, v11, v12}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V

    .line 177
    return-void
.end method

.method synthetic lambda$extractSelected$22$com-mimax-ai-ImgScreen(Ljava/util/List;Ljava/io/File;)V
    .locals 3
    .param p1, "todo"    # Ljava/util/List;
    .param p2, "dir"    # Ljava/io/File;

    .line 177
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0633\u062a\u062e\u0631\u0627\u062c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0642\u0633\u0645 \u0625\u0644\u0649:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$extractSelected$23$com-mimax-ai-ImgScreen(Ljava/io/File;JLjava/util/List;)V
    .locals 10
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "fneed"    # J
    .param p4, "todo"    # Ljava/util/List;

    .line 166
    new-instance v0, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 167
    .local v0, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v8, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v9, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;

    move-object v1, v9

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move-object v7, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;JLjava/util/List;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, p4, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda48;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/util/List;Ljava/io/File;)V

    const-string v2, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0623\u0642\u0633\u0627\u0645"

    invoke-virtual {v8, v2, v0, v9, v1}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 178
    return-void
.end method

.method synthetic lambda$fileMenu$41$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 280
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/mimax/ai/engine/Ext4Edit;->setMode(Ljava/io/File;Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$fileMenu$42$com-mimax-ai-ImgScreen()V
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0623\u0630\u0648\u0646\u0627\u062a"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fileMenu$43$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;

    .line 280
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v3, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0639\u062f\u064a\u0644\u2026"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fileMenu$44$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;

    .line 279
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda55;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->ensureEdited(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fileMenu$45$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "full"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 283
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 284
    .local v0, "t":[Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, p2, v2, v3}, Lcom/mimax/ai/engine/Ext4Edit;->setOwner(Ljava/io/File;Ljava/lang/String;II)V

    .line 285
    return-void
.end method

.method synthetic lambda$fileMenu$46$com-mimax-ai-ImgScreen()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0645\u0627\u0644\u0643"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fileMenu$47$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "full"    # Ljava/lang/String;

    .line 282
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v3, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0639\u062f\u064a\u0644\u2026"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fileMenu$48$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;

    .line 281
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p2, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->ensureEdited(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fileMenu$49$com-mimax-ai-ImgScreen(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 277
    if-nez p4, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/ImgScreen;->editText(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V

    goto :goto_0

    .line 278
    :cond_0
    const/4 v0, 0x1

    if-ne p4, v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/mimax/ai/ImgScreen;->extractFile(Ljava/lang/String;)V

    goto :goto_0

    .line 279
    :cond_1
    const/4 v0, 0x2

    if-ne p4, v0, :cond_2

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v1, p2, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    and-int/lit16 v1, v1, 0xfff

    invoke-static {v1}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda33;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;)V

    const-string v3, "\u0627\u0644\u0623\u0630\u0648\u0646\u0627\u062a \u0628\u0646\u0638\u0627\u0645 \u062b\u0645\u0627\u0646\u064a (\u0645\u062b\u0644 755)"

    invoke-virtual {v0, v3, v1, v2}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    goto :goto_0

    .line 281
    :cond_2
    const/4 v0, 0x3

    if-ne p4, v0, :cond_3

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->uid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->gid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda44;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;)V

    const-string v3, "\u0627\u0644\u0645\u0627\u0644\u0643 uid:gid"

    invoke-virtual {v0, v3, v1, v2}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    goto :goto_0

    .line 286
    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/ImgScreen;->props(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V

    .line 287
    :goto_0
    return-void
.end method

.method synthetic lambda$open$1$com-mimax-ai-ImgScreen([Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V
    .locals 3
    .param p1, "box"    # [Lcom/mimax/ai/engine/Detect$Info;
    .param p2, "f"    # Ljava/io/File;

    .line 62
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    .line 63
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda39;-><init>(Lcom/mimax/ai/ImgScreen;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 64
    return-void
.end method

.method synthetic lambda$partMenu$16$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 3
    .param p1, "pt"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v1, v1, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;

    invoke-direct {v2, p1, p2, p3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V

    return-void
.end method

.method synthetic lambda$partMenu$17$com-mimax-ai-ImgScreen(ZLjava/io/File;)V
    .locals 3
    .param p1, "openAfter"    # Z
    .param p2, "out"    # Ljava/io/File;

    .line 151
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->files()Lcom/mimax/ai/FileScreen;

    move-result-object v0

    iget-object v0, v0, Lcom/mimax/ai/FileScreen;->img:Lcom/mimax/ai/ImgScreen;

    invoke-virtual {v0, p2}, Lcom/mimax/ai/ImgScreen;->open(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 152
    :goto_0
    return-void
.end method

.method synthetic lambda$partMenu$18$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Landroid/content/DialogInterface;I)V
    .locals 7
    .param p1, "pt"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 148
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->partsDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".img"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 149
    .local v0, "out":Ljava/io/File;
    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 150
    .local v1, "openAfter":Z
    :goto_0
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;

    invoke-direct {v4, p0, p1, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;-><init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;)V

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda54;

    invoke-direct {v5, p0, v1, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda54;-><init>(Lcom/mimax/ai/ImgScreen;ZLjava/io/File;)V

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6, v4, v5}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 153
    return-void
.end method

.method synthetic lambda$props$50$com-mimax-ai-ImgScreen([JLjava/lang/String;)V
    .locals 4
    .param p1, "cap"    # [J
    .param p2, "full"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 292
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->work()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v1, v1, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->work()Ljava/io/File;

    move-result-object v1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->tmpRaw()Ljava/io/File;

    move-result-object v1

    :goto_0
    invoke-static {v1, p2}, Lcom/mimax/ai/engine/Ext4Edit;->capacityOf(Ljava/io/File;Ljava/lang/String;)J

    move-result-wide v1

    aput-wide v1, p1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-wide/16 v2, -0x1

    aput-wide v2, p1, v0

    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$props$51$com-mimax-ai-ImgScreen(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;[J)V
    .locals 7
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;
    .param p3, "cap"    # [J

    .line 293
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u0627\u0644\u062d\u062c\u0645: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0627\u064a\u062a\n\u0627\u0644\u0623\u0630\u0648\u0646\u0627\u062a: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    and-int/lit16 v2, v2, 0xfff

    invoke-static {v2}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u0627\u0644\u0645\u0627\u0644\u0643: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->uid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/mimax/ai/engine/Ext4$Node;->gid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 294
    const/4 v2, 0x0

    aget-wide v3, p3, v2

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n\u0623\u0642\u0635\u0649 \u062d\u062c\u0645 \u0644\u0644\u062a\u0639\u062f\u064a\u0644: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-wide v4, p3, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0628\u0627\u064a\u062a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "\n\u0627\u0644\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0645\u062e\u0635\u0635\u0629: \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629 (\u0635\u0648\u0631\u0629 Sparse \u0623\u0648 \u0645\u0644\u0641 \u0645\u062a\u0646\u0627\u062b\u0631)"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$2$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 92
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->toRaw()V

    return-void
.end method

.method synthetic lambda$render$3$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 93
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->toSparse()V

    return-void
.end method

.method synthetic lambda$renderExt$35$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "es"    # Ljava/util/List;
    .param p3, "nodes"    # Ljava/util/Map;
    .param p4, "links"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 241
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->withWork(Lcom/mimax/ai/ImgScreen$SrcJob;)V

    return-void
.end method

.method synthetic lambda$renderExt$37$com-mimax-ai-ImgScreen(Ljava/lang/String;)V
    .locals 0
    .param p1, "full"    # Ljava/lang/String;

    .line 266
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ImgScreen;->renderExt(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderExt$38$com-mimax-ai-ImgScreen(Ljava/lang/String;Landroid/view/View;)V
    .locals 2
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 266
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$renderExt$39$com-mimax-ai-ImgScreen(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;Landroid/view/View;)V
    .locals 0
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;
    .param p3, "v"    # Landroid/view/View;

    .line 268
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/ImgScreen;->fileMenu(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V

    return-void
.end method

.method synthetic lambda$renderExt$40$com-mimax-ai-ImgScreen(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)V
    .locals 11
    .param p1, "es"    # Ljava/util/List;
    .param p2, "nodes"    # Ljava/util/Map;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "links"    # Ljava/util/Map;

    .line 253
    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda59;

    invoke-direct {v0, p2}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda59;-><init>(Ljava/util/Map;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 259
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 260
    .local v0, "p":Landroid/widget/LinearLayout;
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0631\u0636 \u0647\u0630\u0647 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0645\u0639\u062f\u064e\u0651\u0644\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u0627\u0644\u0645\u062c\u0644\u062f \u0641\u0627\u0631\u063a"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/engine/Ext4$Entry;

    .line 263
    .local v2, "en":Lcom/mimax/ai/engine/Ext4$Entry;
    iget-wide v3, v2, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Ext4$Node;

    .line 264
    .local v3, "n":Lcom/mimax/ai/engine/Ext4$Node;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/"

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, ""

    goto :goto_1

    :cond_2
    move-object v6, p3

    :goto_1
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 265
    .local v4, "full":Ljava/lang/String;
    const/4 v5, 0x0

    if-nez v3, :cond_3

    iget-object v6, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v7, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    const-string v8, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u062f\u062e\u0644"

    const-string v9, "ERR"

    invoke-virtual {v6, v9, v7, v8, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 266
    :cond_3
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v6, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0645\u062c\u0644\u062f \u2014 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v3, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    and-int/lit16 v8, v8, 0xfff

    invoke-static {v8}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda60;

    invoke-direct {v8, p0, v4}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda60;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;)V

    const-string v9, "DIR"

    invoke-virtual {v5, v9, v6, v7, v8}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    .line 267
    :cond_4
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Ext4$Node;->isLink()Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v7, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u2192 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v9, v2, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {p4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "LINK"

    invoke-virtual {v6, v9, v7, v8, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 268
    :cond_5
    invoke-virtual {v3}, Lcom/mimax/ai/engine/Ext4$Node;->isReg()Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v6, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    invoke-static {v6}, Lcom/mimax/ai/ZipScreen;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v9, v3, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u2014 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v3, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    and-int/lit16 v10, v10, 0xfff

    invoke-static {v10}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v3, Lcom/mimax/ai/engine/Ext4$Node;->uid:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v3, Lcom/mimax/ai/engine/Ext4$Node;->gid:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;

    invoke-direct {v9, p0, v4, v3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V

    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 269
    :cond_6
    iget-object v6, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v7, v2, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    const-string v8, "\u0645\u0644\u0641 \u062e\u0627\u0635"

    const-string v9, "DEV"

    invoke-virtual {v6, v9, v7, v8, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 270
    .end local v2    # "en":Lcom/mimax/ai/engine/Ext4$Entry;
    .end local v3    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v4    # "full":Ljava/lang/String;
    :goto_2
    goto/16 :goto_0

    .line 271
    :cond_7
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 272
    return-void
.end method

.method synthetic lambda$repack$25$com-mimax-ai-ImgScreen(Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;ZLcom/mimax/ai/engine/Io$Progress;)V
    .locals 3
    .param p1, "repl"    # Ljava/util/Map;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "alsoSparse"    # Z
    .param p5, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v1, v1, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda46;

    invoke-direct {v2, p1, p2, p5, p3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda46;-><init>(Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V

    .line 198
    if-eqz p4, :cond_0

    .line 199
    const-string v0, "_new.sparse.img"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->unique(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 200
    .local v0, "sp":Ljava/io/File;
    const/4 v1, 0x0

    invoke-static {p2, v0, v1, p3}, Lcom/mimax/ai/engine/Sparse;->fromRaw(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    .line 202
    .end local v0    # "sp":Ljava/io/File;
    :cond_0
    return-void
.end method

.method synthetic lambda$repack$26$com-mimax-ai-ImgScreen(Ljava/io/File;Z)V
    .locals 3
    .param p1, "out"    # Ljava/io/File;
    .param p2, "alsoSparse"    # Z

    .line 202
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0628\u0646\u0627\u0621 super \u0627\u0644\u062c\u062f\u064a\u062f:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p2, :cond_0

    const-string v2, "\n\u0648\u062a\u0645\u0651 \u062d\u0641\u0638 \u0646\u0633\u062e\u0629 Sparse \u0628\u062c\u0627\u0646\u0628\u0647."

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n\u062a\u062d\u0642\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0645\u0646 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0646\u0627\u062a\u062c \u0648\u0645\u0637\u0627\u0628\u0642\u0629 \u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u0645\u0633\u062a\u0628\u062f\u0644\u0629 \u0628\u0627\u064a\u062a\u0627\u064b \u0628\u0628\u0627\u064a\u062a.\n\u0627\u0644\u0641\u0644\u0627\u0634 (fastboot) \u0645\u0633\u0624\u0648\u0644\u064a\u062a\u0643\u060c \u0648\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0627 \u064a\u0643\u062a\u0628 \u0639\u0644\u0649 \u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u062c\u0647\u0627\u0632."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$repack$27$com-mimax-ai-ImgScreen(Ljava/util/Map;Ljava/io/File;Z)V
    .locals 9
    .param p1, "repl"    # Ljava/util/Map;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "alsoSparse"    # Z

    .line 195
    new-instance v0, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 196
    .local v0, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v8, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, v0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;Z)V

    new-instance v1, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p2, p3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda29;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;Z)V

    const-string v2, "\u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 super"

    invoke-virtual {v7, v2, v0, v8, v1}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 204
    return-void
.end method

.method synthetic lambda$superSection$10$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Landroid/view/View;)Z
    .locals 1
    .param p1, "pt"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "v"    # Landroid/view/View;

    .line 132
    invoke-virtual {p0, p1}, Lcom/mimax/ai/ImgScreen;->partMenu(Lcom/mimax/ai/engine/Lp$Part;)V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$superSection$11$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .line 136
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-object v0, v0, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/engine/Lp$Part;

    .local v1, "pt":Lcom/mimax/ai/engine/Lp$Part;
    iget-wide v2, v1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v3, v1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 137
    .end local v1    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    :cond_1
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->render()V

    .line 138
    return-void
.end method

.method synthetic lambda$superSection$12$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 139
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->extractSelected()V

    return-void
.end method

.method synthetic lambda$superSection$13$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 140
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->repack(Z)V

    return-void
.end method

.method synthetic lambda$superSection$14$com-mimax-ai-ImgScreen(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 141
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->repack(Z)V

    return-void
.end method

.method synthetic lambda$superSection$8$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 1
    .param p1, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    invoke-static {p1}, Lcom/mimax/ai/engine/Lp;->read(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Lp$Meta;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    return-void
.end method

.method synthetic lambda$superSection$9$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Landroid/view/View;)V
    .locals 3
    .param p1, "pt"    # Lcom/mimax/ai/engine/Lp$Part;
    .param p2, "v"    # Landroid/view/View;

    .line 129
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v1, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v1, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v1, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 130
    :goto_0
    move-object v0, p2

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v2, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u2611"

    goto :goto_1

    :cond_1
    const-string v1, "\u2610"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    return-void
.end method

.method synthetic lambda$toRaw$4$com-mimax-ai-ImgScreen(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 1
    .param p1, "out"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-static {v0, p1, p3, p2}, Lcom/mimax/ai/engine/Sparse;->toRaw(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    return-void
.end method

.method synthetic lambda$toRaw$5$com-mimax-ai-ImgScreen(Ljava/io/File;)V
    .locals 4
    .param p1, "out"    # Ljava/io/File;

    .line 104
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0644\u062a\u062d\u0648\u064a\u0644 \u0625\u0644\u0649:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$toSparse$6$com-mimax-ai-ImgScreen(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 1
    .param p1, "out"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-static {v0, p1, p3, p2}, Lcom/mimax/ai/engine/Sparse;->fromRaw(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J

    return-void
.end method

.method synthetic lambda$toSparse$7$com-mimax-ai-ImgScreen(Ljava/io/File;)V
    .locals 4
    .param p1, "out"    # Ljava/io/File;

    .line 111
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0644\u062a\u062d\u0648\u064a\u0644 \u0625\u0644\u0649:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0645\u0646 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method ok()Z
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v0, v0, Lcom/mimax/ai/engine/Detect$Info;->status:Ljava/lang/String;

    const-string v1, "valid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method open(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 59
    iput-object p1, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    .line 60
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/mimax/ai/engine/Detect$Info;

    .line 61
    .local v1, "box":[Lcom/mimax/ai/engine/Detect$Info;
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;

    invoke-direct {v3, v1, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda19;-><init>([Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v1, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/ImgScreen;[Lcom/mimax/ai/engine/Detect$Info;Ljava/io/File;)V

    const-string v5, "\u062c\u0627\u0631\u064d \u062a\u062d\u0644\u064a\u0644 \u0627\u0644\u0635\u0648\u0631\u0629\u2026"

    invoke-virtual {v2, v5, v0, v3, v4}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 65
    return-void
.end method

.method partMenu(Lcom/mimax/ai/engine/Lp$Part;)V
    .locals 4
    .param p1, "pt"    # Lcom/mimax/ai/engine/Lp$Part;

    .line 146
    iget-wide v0, p1, Lcom/mimax/ai/engine/Lp$Part;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u0627\u0644\u0642\u0633\u0645 \u0641\u0627\u0631\u063a"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    iget-object v1, p1, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0647\u0630\u0627 \u0627\u0644\u0642\u0633\u0645"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0648\u0641\u062a\u062d\u0647"

    aput-object v3, v1, v2

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 154
    return-void
.end method

.method partsDir()Ljava/io/File;
    .locals 1

    .line 115
    const-string v0, "_parts"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method props(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V
    .locals 6
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "n"    # Lcom/mimax/ai/engine/Ext4$Node;

    .line 291
    const/4 v0, 0x1

    new-array v0, v0, [J

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    .line 292
    .local v0, "cap":[J
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, v0, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda40;-><init>(Lcom/mimax/ai/ImgScreen;[JLjava/lang/String;)V

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0, p1, p2, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;[J)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 295
    return-void
.end method

.method render()V
    .locals 10

    .line 82
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 83
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 84
    .local v0, "p":Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    invoke-static {v4}, Lcom/mimax/ai/ImgScreen;->tag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v5, v5, Lcom/mimax/ai/engine/Detect$Info;->label:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v7, v7, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-eqz v7, :cond_0

    const-string v7, "Sparse"

    goto :goto_0

    :cond_0
    const-string v7, "Raw"

    :goto_0
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u2014 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-wide v7, v7, Lcom/mimax/ai/engine/Detect$Info;->size:J

    invoke-static {v7, v8}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 85
    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v7, v7, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " \u2190 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-wide v8, v8, Lcom/mimax/ai/engine/Detect$Info;->rawSize:J

    invoke-static {v8, v9}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u0628\u0639\u062f \u0627\u0644\u0641\u0643"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    const-string v7, ""

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u2014 \u0627\u0644\u062d\u0627\u0644\u0629: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    invoke-virtual {v7}, Lcom/mimax/ai/engine/Detect$Info;->statusAr()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 84
    const/4 v7, 0x0

    invoke-virtual {v1, v4, v5, v6, v7}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v1, v1, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/Detect$Info;->detail:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u0623\u062f\u0644\u0629 \u0627\u0644\u062a\u0642\u0646\u064a\u0629:"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    .local v1, "ev":Ljava/lang/StringBuilder;
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/Detect$Info;->evidence:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "e":Ljava/lang/String;
    const-string v6, "\n\u2022 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 89
    .end local v5    # "e":Ljava/lang/String;
    :cond_3
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v4, v4, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    const-string v5, "sparse"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->ok()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    move v2, v3

    .line 92
    .local v2, "broken":Z
    :goto_3
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v3, v3, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-eqz v3, :cond_5

    if-nez v2, :cond_5

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v5, v5, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v6, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda23;

    invoke-direct {v6, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda23;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v7, "\u062a\u062d\u0648\u064a\u0644 Sparse \u2192 Raw"

    invoke-virtual {v3, v7, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    :cond_5
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v3, v3, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    if-nez v3, :cond_6

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v5, v5, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v6, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda24;

    invoke-direct {v6, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v7, "\u062a\u062d\u0648\u064a\u0644 Raw \u2192 Sparse"

    invoke-virtual {v3, v7, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    :cond_6
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v3, v3, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    const-string v4, "super"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->ok()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->superSection(Landroid/widget/LinearLayout;)V

    .line 95
    :cond_7
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-object v3, v3, Lcom/mimax/ai/engine/Detect$Info;->kind:Ljava/lang/String;

    const-string v4, "ext4"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->ok()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->ext4Section(Landroid/widget/LinearLayout;)V

    .line 96
    :cond_8
    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 97
    return-void
.end method

.method renderExt(Ljava/lang/String;)V
    .locals 16
    .param p1, "path"    # Ljava/lang/String;

    .line 237
    move-object/from16 v12, p0

    iget-object v0, v12, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    move-object/from16 v13, p1

    invoke-virtual {v0, v13, v1, v2}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 238
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 239
    .local v3, "es":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Entry;>;"
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 240
    .local v4, "nodes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Lcom/mimax/ai/engine/Ext4$Node;>;"
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 241
    .local v5, "links":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/String;>;"
    iget-object v14, v12, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v15, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    new-instance v0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda50;

    move-object v6, v0

    move-object/from16 v7, p0

    move-object v8, v3

    move-object v9, v4

    move-object/from16 v10, p1

    move-object v11, v5

    invoke-direct/range {v6 .. v11}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda50;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)V

    const-string v1, "\u062c\u0627\u0631\u064d \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u062c\u0644\u062f\u2026"

    const/4 v2, 0x0

    invoke-virtual {v14, v1, v2, v15, v0}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 273
    return-void
.end method

.method repack(Z)V
    .locals 11
    .param p1, "alsoSparse"    # Z

    .line 182
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->partsDir()Ljava/io/File;

    move-result-object v0

    .line 183
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 184
    .local v1, "repl":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/io/File;>;"
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-object v2, v2, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Lp$Part;

    .local v3, "pt":Lcom/mimax/ai/engine/Lp$Part;
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_edited.img"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v4, "e":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v3, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 185
    .end local v3    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .end local v4    # "e":Ljava/io/File;
    :cond_1
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 186
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0623\u0642\u0633\u0627\u0645 \u0645\u0639\u062f\u064e\u0651\u0644\u0629.\n\u0636\u0639 \u0646\u0633\u062e\u0629 \u0645\u0639\u062f\u0651\u0644\u0629 \u0628\u0627\u0633\u0645 <\u0627\u0644\u0642\u0633\u0645>_edited.img \u062f\u0627\u062e\u0644:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u062b\u0645 \u0623\u0639\u062f \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 187
    return-void

    .line 189
    :cond_2
    const-string v2, "_new.img"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mimax/ai/ImgScreen;->unique(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 190
    .local v2, "out":Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0633\u064a\u064f\u0628\u0646\u0649 super \u062c\u062f\u064a\u062f \u0628\u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u0645\u0633\u062a\u0628\u062f\u0644\u0629:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    .local v3, "sb":Ljava/lang/StringBuilder;
    const-wide/16 v4, 0x0

    .line 192
    .local v4, "add":J
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .local v7, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/io/File;>;"
    const-string v8, "\n\u2022 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u2190 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v4, v8

    .end local v7    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/io/File;>;"
    goto :goto_1

    .line 193
    :cond_3
    const-string v6, "\n\n\u0627\u0644\u0646\u0627\u062a\u062c: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n\u0627\u0644\u0645\u0637\u0644\u0648\u0628 \u0646\u062d\u0648 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-wide v7, v7, Lcom/mimax/ai/engine/Lp$Meta;->deviceSize:J

    invoke-static {v7, v8}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p1, :cond_4

    const-string v7, " + \u0646\u0633\u062e\u0629 Sparse"

    goto :goto_2

    :cond_4
    const-string v7, ""

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    iget-object v6, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;

    invoke-direct {v8, p0, v1, v2, p1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/util/Map;Ljava/io/File;Z)V

    invoke-virtual {v6, v7, v8}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 205
    return-void
.end method

.method sibling(Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .param p1, "suffix"    # Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    invoke-static {v3}, Lcom/mimax/ai/ImgScreen;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method superSection(Landroid/widget/LinearLayout;)V
    .locals 12
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 118
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    if-nez v0, :cond_0

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v1, v1, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    new-instance v2, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda30;-><init>(Lcom/mimax/ai/ImgScreen;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0623\u0642\u0633\u0627\u0645: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 122
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    invoke-virtual {v0}, Lcom/mimax/ai/engine/Lp$Meta;->totalSize()J

    move-result-wide v0

    .line 123
    .local v0, "tot":J
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-object v4, v4, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0642\u0633\u0645 \u2014 \u0627\u0644\u0645\u062c\u0645\u0648\u0639 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v1}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0645\u0646 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-wide v4, v4, Lcom/mimax/ai/engine/Lp$Meta;->deviceSize:J

    invoke-static {v4, v5}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 124
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-boolean v4, v4, Lcom/mimax/ai/engine/Lp$Meta;->usedBackup:Z

    const-string v5, ""

    if-eqz v4, :cond_1

    const-string v4, "\n\u062a\u0646\u0628\u064a\u0647: \u0642\u064f\u0631\u0626\u062a Metadata \u0645\u0646 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629."

    goto :goto_1

    :cond_1
    move-object v4, v5

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0644\u0642\u0633\u0645 \u0644\u062a\u062d\u062f\u064a\u062f\u0647\u060c \u0648\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u0627\u064b \u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c\u0647 \u0648\u0641\u062a\u062d\u0647."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-virtual {v2, v3}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->meta:Lcom/mimax/ai/engine/Lp$Meta;

    iget-object v2, v2, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Lp$Part;

    .line 127
    .local v3, "pt":Lcom/mimax/ai/engine/Lp$Part;
    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v6, p0, Lcom/mimax/ai/ImgScreen;->sel:Ljava/util/Set;

    iget-object v7, v3, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "\u2611"

    goto :goto_3

    :cond_2
    const-string v6, "\u2610"

    :goto_3
    iget-object v7, v3, Lcom/mimax/ai/engine/Lp$Part;->name:Ljava/lang/String;

    iget-wide v8, v3, Lcom/mimax/ai/engine/Lp$Part;->size:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-nez v8, :cond_3

    const-string v8, "\u0641\u0627\u0631\u063a (\u062d\u062c\u0645\u0647 \u0635\u0641\u0631)"

    goto :goto_5

    .line 128
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v9, v3, Lcom/mimax/ai/engine/Lp$Part;->size:J

    .line 127
    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 128
    iget-object v9, v3, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x1

    if-le v9, v10, :cond_4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u2014 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v3, Lcom/mimax/ai/engine/Lp$Part;->segs:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u0627\u0645\u062a\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    :cond_4
    move-object v9, v5

    :goto_4
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_5
    new-instance v9, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda31;

    invoke-direct {v9, p0, v3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda31;-><init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;)V

    .line 127
    invoke-virtual {v4, v6, v7, v8, v9}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v4

    .line 132
    .local v4, "r":Landroid/view/View;
    new-instance v6, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;

    invoke-direct {v6, p0, v3}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;-><init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 133
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    .end local v3    # "pt":Lcom/mimax/ai/engine/Lp$Part;
    .end local v4    # "r":Landroid/view/View;
    goto :goto_2

    .line 135
    :cond_5
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda34;

    invoke-direct {v5, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda34;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v6, "\u062a\u062d\u062f\u064a\u062f \u0643\u0644 \u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u063a\u064a\u0631 \u0627\u0644\u0641\u0627\u0631\u063a\u0629"

    invoke-virtual {v2, v6, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda35;

    invoke-direct {v5, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda35;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v6, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u0645\u062d\u062f\u062f\u0629"

    invoke-virtual {v2, v6, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda36;

    invoke-direct {v5, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda36;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v6, "\u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 super \u0628\u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u0645\u0639\u062f\u064e\u0651\u0644\u0629"

    invoke-virtual {v2, v6, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v5, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda37;

    invoke-direct {v5, p0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda37;-><init>(Lcom/mimax/ai/ImgScreen;)V

    const-string v6, "\u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 + \u062d\u0641\u0638 \u0646\u0633\u062e\u0629 Sparse"

    invoke-virtual {v2, v6, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v3, "\u0637\u0631\u064a\u0642\u0629 \u0627\u0644\u062a\u0639\u062f\u064a\u0644: \u0627\u0633\u062a\u062e\u0631\u062c \u0627\u0644\u0623\u0642\u0633\u0627\u0645 \u2190 \u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0633\u0645 (\u0645\u062b\u0644\u0627\u064b system.img) \u0648\u0639\u062f\u0651\u0644 \u0645\u0644\u0641\u0627\u062a\u0647 \u0641\u062a\u064f\u062d\u0641\u0638 \u0646\u0633\u062e\u0629 \u0628\u0627\u0633\u0645 <\u0627\u0644\u0642\u0633\u0645>_edited.img \u0628\u062c\u0627\u0646\u0628\u0647 \u2190 \u0623\u0639\u062f \u0627\u0644\u062a\u062c\u0645\u064a\u0639\u060c \u0641\u062a\u064f\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u0646\u0633\u062e \u0627\u0644\u0645\u0639\u062f\u064e\u0651\u0644\u0629 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b.\n\u064a\u064f\u0643\u062a\u0628 super \u062c\u062f\u064a\u062f \u0628\u062c\u0627\u0646\u0628 \u0627\u0644\u0623\u0635\u0644 \u0648\u0644\u0627 \u064a\u064f\u0644\u0645\u0633 \u0627\u0644\u0623\u0635\u0644\u060c \u0648\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0627 \u064a\u0641\u0644\u0651\u0634 \u0623\u064a \u0642\u0633\u0645."

    invoke-virtual {v2, v3}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    return-void
.end method

.method tmpRaw()Ljava/io/File;
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    return-object v0
.end method

.method toRaw()V
    .locals 6

    .line 101
    const-string v0, ".raw.img"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->unique(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 102
    .local v0, "out":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 103
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda56;

    invoke-direct {v3, p0, v0, v1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda56;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda57;

    invoke-direct {v4, p0, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda57;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;)V

    const-string v5, "\u062a\u062d\u0648\u064a\u0644 Sparse \u2192 Raw"

    invoke-virtual {v2, v5, v1, v3, v4}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 105
    return-void
.end method

.method toSparse()V
    .locals 6

    .line 108
    const-string v0, ".sparse.img"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->sibling(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/ImgScreen;->unique(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 109
    .local v0, "out":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 110
    .local v1, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda51;

    invoke-direct {v3, p0, v0, v1}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda51;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v4, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda52;

    invoke-direct {v4, p0, v0}, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda52;-><init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;)V

    const-string v5, "\u062a\u062d\u0648\u064a\u0644 Raw \u2192 Sparse"

    invoke-virtual {v2, v5, v1, v3, v4}, Lcom/mimax/ai/MainActivity;->runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V

    .line 112
    return-void
.end method

.method unique(Ljava/io/File;)Ljava/io/File;
    .locals 9
    .param p1, "f"    # Ljava/io/File;

    .line 45
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 46
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 47
    .local v0, "n":Ljava/lang/String;
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 48
    .local v1, "i":I
    if-lez v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v0

    .local v2, "b":Ljava/lang/String;
    :goto_0
    if-lez v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    const-string v3, ""

    .line 49
    .local v3, "e":Ljava/lang/String;
    :goto_1
    const/4 v4, 0x2

    .local v4, "k":I
    :goto_2
    new-instance v5, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v5, "c":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_3

    return-object v5

    .end local v5    # "c":Ljava/io/File;
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2
.end method

.method withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;
    .param p2, "sparse"    # Z
    .param p3, "j"    # Lcom/mimax/ai/ImgScreen$SrcJob;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, p1}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    .local v0, "fv":Lcom/mimax/ai/engine/Vsrc$FileV;
    if-eqz p2, :cond_0

    :try_start_0
    invoke-static {v0}, Lcom/mimax/ai/engine/Sparse;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-interface {p3, v1}, Lcom/mimax/ai/ImgScreen$SrcJob;->run(Lcom/mimax/ai/engine/Vsrc;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 55
    .end local v0    # "fv":Lcom/mimax/ai/engine/Vsrc$FileV;
    return-void

    .line 54
    .restart local v0    # "fv":Lcom/mimax/ai/engine/Vsrc$FileV;
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
.end method

.method withWork(Lcom/mimax/ai/ImgScreen$SrcJob;)V
    .locals 3
    .param p1, "j"    # Lcom/mimax/ai/ImgScreen$SrcJob;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    .line 214
    .local v0, "e":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen;->info:Lcom/mimax/ai/engine/Detect$Info;

    iget-boolean v2, v2, Lcom/mimax/ai/engine/Detect$Info;->sparse:Z

    invoke-virtual {p0, v1, v2, p1}, Lcom/mimax/ai/ImgScreen;->withSrc(Ljava/io/File;ZLcom/mimax/ai/ImgScreen$SrcJob;)V

    .line 215
    :goto_0
    return-void
.end method

.method work()Ljava/io/File;
    .locals 2

    .line 210
    invoke-virtual {p0}, Lcom/mimax/ai/ImgScreen;->editedFile()Ljava/io/File;

    move-result-object v0

    .local v0, "e":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ImgScreen;->img:Ljava/io/File;

    :goto_0
    return-object v1
.end method
