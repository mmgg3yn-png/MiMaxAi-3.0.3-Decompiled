.class Lcom/mimax/ai/FileScreen;
.super Ljava/lang/Object;
.source "FileScreen.java"


# static fields
.field static final REQ:I = 0x4

.field static final SORTS:[Ljava/lang/String;


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field final boot:Lcom/mimax/ai/BootScreen;

.field clip:Ljava/io/File;

.field clipCut:Z

.field cur:Ljava/io/File;

.field final df:Ljava/text/SimpleDateFormat;

.field final img:Lcom/mimax/ai/ImgScreen;

.field pendingPermission:Z

.field final zip:Lcom/mimax/ai/ZipScreen;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 102
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0627\u0644\u0627\u0633\u0645"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0627\u0644\u062d\u062c\u0645"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u0627\u0644\u0646\u0648\u0639"

    aput-object v2, v0, v1

    sput-object v0, Lcom/mimax/ai/FileScreen;->SORTS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 3
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy/MM/dd HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimax/ai/FileScreen;->df:Ljava/text/SimpleDateFormat;

    .line 59
    iput-object p1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    .line 60
    new-instance v0, Lcom/mimax/ai/ZipScreen;

    invoke-direct {v0, p1}, Lcom/mimax/ai/ZipScreen;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/FileScreen;->zip:Lcom/mimax/ai/ZipScreen;

    .line 61
    new-instance v0, Lcom/mimax/ai/BootScreen;

    invoke-direct {v0, p1}, Lcom/mimax/ai/BootScreen;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/FileScreen;->boot:Lcom/mimax/ai/BootScreen;

    .line 62
    new-instance v0, Lcom/mimax/ai/ImgScreen;

    invoke-direct {v0, p1}, Lcom/mimax/ai/ImgScreen;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/FileScreen;->img:Lcom/mimax/ai/ImgScreen;

    .line 63
    return-void
.end method

.method static ext(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .param p0, "f"    # Ljava/io/File;

    .line 105
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 106
    .local v0, "n":Ljava/lang/String;
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 107
    .local v1, "i":I
    if-gez v1, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :goto_0
    return-object v2
.end method

.method static synthetic lambda$comparator$2(ILjava/io/File;Ljava/io/File;)I
    .locals 6
    .param p0, "s"    # I
    .param p1, "x"    # Ljava/io/File;
    .param p2, "y"    # Ljava/io/File;

    .line 112
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    .local v0, "dx":Z
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    .line 113
    .local v1, "dy":Z
    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    const/4 v2, -0x1

    :cond_0
    return v2

    .line 114
    :cond_1
    if-nez v0, :cond_6

    if-nez p0, :cond_2

    goto :goto_1

    .line 115
    :cond_2
    if-ne p0, v2, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result v2

    return v2

    .line 116
    :cond_3
    const/4 v2, 0x2

    if-ne p0, v2, :cond_4

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result v2

    return v2

    .line 117
    :cond_4
    invoke-static {p1}, Lcom/mimax/ai/FileScreen;->ext(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Lcom/mimax/ai/FileScreen;->ext(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    .line 118
    .local v2, "c":I
    if-eqz v2, :cond_5

    move v3, v2

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    :goto_0
    return v3

    .line 114
    .end local v2    # "c":I
    :cond_6
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    return v2
.end method

.method static synthetic lambda$menu$32(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "A"    # Ljava/util/List;
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 309
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/ZipScreen$Act;

    invoke-interface {v0}, Lcom/mimax/ai/ZipScreen$Act;->go()V

    return-void
.end method

.method static synthetic lambda$openText$12(Ljava/io/File;[[B)V
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .param p1, "box"    # [[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 244
    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 245
    .local v1, "b":[B
    const/4 v2, 0x0

    .line 246
    .local v2, "o":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 247
    .end local v4    # "n":I
    :cond_0
    const/4 v3, 0x0

    aput-object v1, p1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    .end local v1    # "b":[B
    .end local v2    # "o":I
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 249
    .end local v0    # "in":Ljava/io/InputStream;
    return-void

    .line 243
    .restart local v0    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method static synthetic lambda$openText$13(Ljava/io/File;[B)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 251
    .local v0, "bak":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0, v0}, Lcom/mimax/ai/ZipScreen;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 252
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .local v1, "o":Ljava/io/OutputStream;
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 253
    .end local v1    # "o":Ljava/io/OutputStream;
    return-void

    .line 252
    .restart local v1    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
.end method

.method static synthetic lambda$showImage$15(Ljava/io/File;[Landroid/graphics/Bitmap;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .param p1, "bm"    # [Landroid/graphics/Bitmap;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 260
    .local v0, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 261
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 262
    const/4 v1, 0x1

    .line 263
    .local v1, "s":I
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v2, v1

    const/16 v3, 0x800

    if-le v2, v3, :cond_0

    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 264
    :cond_0
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v0, v2

    .line 265
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 266
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, p1, v3

    .line 267
    return-void
.end method

.method static synthetic lambda$showImage$16(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0
    .param p0, "d"    # Landroid/app/Dialog;
    .param p1, "v"    # Landroid/view/View;

    .line 274
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method


# virtual methods
.method comparator(I)Ljava/util/Comparator;
    .locals 1
    .param p1, "s"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 111
    new-instance v0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda37;

    invoke-direct {v0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda37;-><init>(I)V

    return-object v0
.end method

.method copyRec(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 6
    .param p1, "s"    # Ljava/io/File;
    .param p2, "d"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0
    :try_end_0
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 366
    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v2

    new-array v1, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v2, v1}, Ljava/nio/file/Files;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 367
    :goto_0
    return-void

    .line 369
    :cond_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 370
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 371
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 372
    .local v0, "l":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_1

    aget-object v3, v0, v1

    .local v3, "x":Ljava/io/File;
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v3, v4, p3}, Lcom/mimax/ai/FileScreen;->copyRec(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    .end local v3    # "x":Ljava/io/File;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 373
    :cond_1
    return-void

    .line 375
    .end local v0    # "l":[Ljava/io/File;
    :cond_2
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_2 .. :try_end_2} :catch_0

    .local v0, "in":Ljava/io/InputStream;
    :try_start_3
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 376
    .local v2, "o":Ljava/io/OutputStream;
    const/high16 v3, 0x20000

    :try_start_4
    new-array v3, v3, [B

    .line 378
    .local v3, "b":[B
    :goto_2
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_3

    invoke-virtual {p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    invoke-virtual {v2, v3, v1, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    .line 379
    .end local v3    # "b":[B
    .end local v5    # "n":I
    :cond_3
    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .end local v2    # "o":Ljava/io/OutputStream;
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_6 .. :try_end_6} :catch_0

    .line 383
    .end local v0    # "in":Ljava/io/InputStream;
    nop

    .line 384
    return-void

    .line 375
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local v2    # "o":Ljava/io/OutputStream;
    :catchall_1
    move-exception v1

    :try_start_7
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v3

    :try_start_8
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "in":Ljava/io/InputStream;
    .end local p1    # "s":Ljava/io/File;
    .end local p2    # "d":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_3
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .end local v2    # "o":Ljava/io/OutputStream;
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local p1    # "s":Ljava/io/File;
    .restart local p2    # "d":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_3
    move-exception v1

    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v2

    :try_start_a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "s":Ljava/io/File;
    .end local p2    # "d":Ljava/io/File;
    .end local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_4
    throw v1
    :try_end_a
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_a .. :try_end_a} :catch_0

    .line 380
    .end local v0    # "in":Ljava/io/InputStream;
    .restart local p1    # "s":Ljava/io/File;
    .restart local p2    # "d":Ljava/io/File;
    .restart local p3    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catch_0
    move-exception v0

    .line 381
    .local v0, "e":Lcom/mimax/ai/engine/Io$CancelledException;
    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1}, Lcom/mimax/ai/FileScreen;->deleteRec(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Z

    .line 382
    throw v0
.end method

.method deleteRec(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Z
    .locals 4
    .param p1, "f"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 388
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 389
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 390
    .local v0, "l":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .local v3, "x":Ljava/io/File;
    invoke-virtual {p0, v3, p2}, Lcom/mimax/ai/FileScreen;->deleteRec(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Z

    .end local v3    # "x":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 392
    .end local v0    # "l":[Ljava/io/File;
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    return v0
.end method

.method gap()Landroid/view/View;
    .locals 2

    .line 202
    new-instance v0, Lcom/mimax/ai/FileScreen$2;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, p0, v1}, Lcom/mimax/ai/FileScreen$2;-><init>(Lcom/mimax/ai/FileScreen;Landroid/content/Context;)V

    return-object v0
.end method

.method hasAccess()Z
    .locals 2

    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    .line 69
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 68
    :goto_0
    return v0
.end method

.method synthetic lambda$menu$18$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 284
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->open(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$19$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 285
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->openText(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$20$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 1
    .param p1, "f"    # Ljava/io/File;

    .line 285
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->img:Lcom/mimax/ai/ImgScreen;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/ImgScreen;->open(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$21$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 1
    .param p1, "f"    # Ljava/io/File;

    .line 286
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/ApkInstaller;->install(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$22$com-mimax-ai-FileScreen(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 1
    .param p1, "extension"    # Lorg/json/JSONObject;
    .param p2, "f"    # Ljava/io/File;

    .line 291
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/mimax/ai/ExtensionRuntime;->run(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$23$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;

    .line 294
    iput-object p1, p0, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/FileScreen;->clipCut:Z

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e \u2014 \u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062c\u0644\u062f \u0627\u0644\u0648\u062c\u0647\u0629 \u0648\u0627\u0636\u063a\u0637 \u00ab\u0644\u0635\u0642\u00bb"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->cur:Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$24$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;

    .line 295
    iput-object p1, p0, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/FileScreen;->clipCut:Z

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645 \u0627\u0644\u0642\u0635 \u2014 \u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062c\u0644\u062f \u0627\u0644\u0648\u062c\u0647\u0629 \u0648\u0627\u0636\u063a\u0637 \u00ab\u0644\u0635\u0642\u00bb"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->cur:Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$25$com-mimax-ai-FileScreen(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;
    .param p2, "s"    # Ljava/lang/String;

    .line 297
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 298
    .local v0, "t":Ljava/io/File;
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0633\u0645\u064a\u0629"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 298
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u0627\u0633\u0645 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0623\u0648 \u0645\u0648\u062c\u0648\u062f"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 300
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->cur:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    .line 301
    return-void
.end method

.method synthetic lambda$menu$26$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 296
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda34;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    const-string v3, "\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u062c\u062f\u064a\u062f"

    invoke-virtual {v0, v3, v1, v2}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    return-void
.end method

.method synthetic lambda$menu$27$com-mimax-ai-FileScreen(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/FileScreen;->deleteRec(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u062a\u0639\u0630\u0631 \u062d\u0630\u0641 \u0628\u0639\u0636 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$menu$28$com-mimax-ai-FileScreen()V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->cur:Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$29$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 5
    .param p1, "f"    # Ljava/io/File;

    .line 303
    new-instance v0, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 304
    .local v0, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/FileScreen;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u062d\u0630\u0641\u2026"

    invoke-virtual {v1, v4, v0, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 306
    return-void
.end method

.method synthetic lambda$menu$30$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 302
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u0630\u0641 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00bb \u0646\u0647\u0627\u0626\u064a\u0627\u064b\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda36;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$menu$31$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 307
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->props(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$open$10$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 217
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$open$11$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "f"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 220
    if-nez p3, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/ApkInstaller;->install(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->zip:Lcom/mimax/ai/ZipScreen;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/ZipScreen;->open(Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$openRoot$0$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "s"    # Ljava/io/File;

    .line 90
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$openText$14$com-mimax-ai-FileScreen(Ljava/io/File;[[B)V
    .locals 5
    .param p1, "f"    # Ljava/io/File;
    .param p2, "box"    # [[B

    .line 249
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v2, p2, v2

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda33;

    invoke-direct {v3, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda33;-><init>(Ljava/io/File;)V

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v4, v3}, Lcom/mimax/ai/EditorScreen;->open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method synthetic lambda$paste$35$com-mimax-ai-FileScreen(Ljava/io/File;Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 3
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dst"    # Ljava/io/File;
    .param p3, "cut"    # Z
    .param p4, "dir"    # Ljava/io/File;
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 340
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 341
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0646\u0633\u062e \u0645\u062c\u0644\u062f \u0625\u0644\u0649 \u062f\u0627\u062e\u0644 \u0646\u0641\u0633\u0647"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 342
    :cond_1
    :goto_0
    if-eqz p3, :cond_2

    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 343
    :cond_2
    invoke-virtual {p0, p1, p5}, Lcom/mimax/ai/FileScreen;->sizeOf(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)J

    move-result-wide v0

    invoke-static {p4, v0, v1}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 344
    invoke-virtual {p0, p1, p2, p5}, Lcom/mimax/ai/FileScreen;->copyRec(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    .line 345
    if-eqz p3, :cond_3

    invoke-virtual {p0, p1, p5}, Lcom/mimax/ai/FileScreen;->deleteRec(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Z

    .line 346
    :cond_3
    return-void
.end method

.method synthetic lambda$paste$36$com-mimax-ai-FileScreen(ZLjava/io/File;)V
    .locals 2
    .param p1, "cut"    # Z
    .param p2, "dir"    # Ljava/io/File;

    .line 347
    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    .line 348
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0645"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 349
    invoke-virtual {p0, p2}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    .line 350
    return-void
.end method

.method synthetic lambda$placeRow$37$com-mimax-ai-FileScreen(Ljava/io/File;)V
    .locals 0
    .param p1, "dir"    # Ljava/io/File;

    .line 425
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$placeRow$38$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 3
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 425
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda32;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$props$33$com-mimax-ai-FileScreen(Ljava/io/File;[J)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;
    .param p2, "size"    # [J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 314
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mimax/ai/FileScreen;->sizeOf(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)J

    move-result-wide v0

    const/4 v2, 0x0

    aput-wide v0, p2, v2

    :cond_0
    return-void
.end method

.method synthetic lambda$props$34$com-mimax-ai-FileScreen(Ljava/io/File;[J)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;
    .param p2, "size"    # [J

    .line 314
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0645\u0633\u0627\u0631:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 315
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n\u0627\u0644\u0646\u0648\u0639: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u0645\u062c\u0644\u062f"

    goto :goto_0

    :cond_0
    const-string v2, "\u0645\u0644\u0641"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u0627\u0644\u062d\u062c\u0645: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-wide v3, p2, v2

    .line 316
    invoke-static {v3, v4}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-wide v2, p2, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0627\u064a\u062a)\n\u0622\u062e\u0631 \u062a\u0639\u062f\u064a\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/FileScreen;->df:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    .line 317
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u0642\u0631\u0627\u0621\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 318
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v2

    const-string v3, "\u0646\u0639\u0645"

    const-string v4, "\u0644\u0627"

    if-eqz v2, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    move-object v2, v4

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 \u0643\u062a\u0627\u0628\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->canWrite()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move-object v3, v4

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u0627\u0644\u0645\u062a\u0627\u062d \u0641\u064a \u0627\u0644\u0642\u0631\u0635: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 319
    invoke-virtual {p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 314
    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderDir$3$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 149
    const-string v0, "fsort"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    .line 151
    return-void
.end method

.method synthetic lambda$renderDir$4$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 3
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 148
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    const-string v1, "\u0641\u0631\u0632 \u062d\u0633\u0628"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    sget-object v1, Lcom/mimax/ai/FileScreen;->SORTS:[Ljava/lang/String;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 148
    return-void
.end method

.method synthetic lambda$renderDir$5$com-mimax-ai-FileScreen(ZLjava/io/File;Landroid/view/View;)V
    .locals 2
    .param p1, "hidden"    # Z
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "v"    # Landroid/view/View;

    .line 153
    xor-int/lit8 v0, p1, 0x1

    const-string v1, "showHidden"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    invoke-virtual {p0, p2}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$renderDir$6$com-mimax-ai-FileScreen(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "s"    # Ljava/lang/String;

    .line 156
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    .local v0, "nd":Ljava/io/File;
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0645\u062c\u0644\u062f"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 158
    :cond_1
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    .line 159
    return-void
.end method

.method synthetic lambda$renderDir$7$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 4
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 155
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda39;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    const-string v2, "\u0627\u0633\u0645 \u0627\u0644\u0645\u062c\u0644\u062f"

    const-string v3, ""

    invoke-virtual {v0, v2, v3, v1}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    return-void
.end method

.method synthetic lambda$renderDir$8$com-mimax-ai-FileScreen(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 161
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda35;-><init>(Lcom/mimax/ai/FileScreen;)V

    const-string v2, "\u0623\u0645\u0627\u0643\u0646"

    invoke-virtual {v0, v2, v1}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$renderDir$9$com-mimax-ai-FileScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 0
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 164
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->paste(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$renderPermission$1$com-mimax-ai-FileScreen(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 97
    invoke-virtual {p0}, Lcom/mimax/ai/FileScreen;->requestAccess()V

    return-void
.end method

.method synthetic lambda$showImage$17$com-mimax-ai-FileScreen([Landroid/graphics/Bitmap;)V
    .locals 4
    .param p1, "bm"    # [Landroid/graphics/Bitmap;

    .line 268
    const/4 v0, 0x0

    aget-object v1, p1, v0

    if-nez v1, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0639\u0631\u0636 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 269
    :cond_0
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const v3, 0x103000a

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 270
    .local v1, "d":Landroid/app/Dialog;
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 271
    .local v2, "iv":Landroid/widget/ImageView;
    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 272
    aget-object v0, p1, v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 273
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 274
    new-instance v0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 276
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 277
    return-void
.end method

.method menu(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 282
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 283
    .local v0, "L":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 284
    .local v1, "A":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/ZipScreen$Act;>;"
    const-string v2, "\u0641\u062a\u062d"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u0641\u062a\u062d \u0643\u0646\u0635"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u0641\u062a\u062d \u0643\u0635\u0648\u0631\u0629 ROM"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mimax/ai/ApkInstaller;->isInstallable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 288
    iget-object v2, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-static {v2, p1}, Lcom/mimax/ai/ExtensionRuntime;->fileActions(Landroid/content/Context;Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 289
    .local v3, "extension":Lorg/json/JSONObject;
    const-string v4, "_file_action_label"

    const-string v5, "\u062a\u0634\u063a\u064a\u0644 \u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 290
    .local v4, "label":Ljava/lang/String;
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    new-instance v5, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0, v3, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/FileScreen;Lorg/json/JSONObject;Ljava/io/File;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    .end local v3    # "extension":Lorg/json/JSONObject;
    .end local v4    # "label":Ljava/lang/String;
    goto :goto_0

    .line 294
    :cond_2
    const-string v2, "\u0646\u0633\u062e"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    const-string v2, "\u0642\u0635"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    const-string v2, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0633\u0645\u064a\u0629"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    const-string v2, "\u062d\u0630\u0641"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    const-string v2, "\u062e\u0635\u0627\u0626\u0635"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 309
    .local v2, "labels":[Ljava/lang/String;
    iget-object v3, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v3

    new-instance v4, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda6;

    invoke-direct {v4, v1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda6;-><init>(Ljava/util/List;)V

    invoke-virtual {v3, v2, v4}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 310
    return-void
.end method

.method open(Ljava/io/File;)V
    .locals 5
    .param p1, "f"    # Ljava/io/File;

    .line 211
    invoke-static {p1}, Lcom/mimax/ai/engine/LogoBin;->looksLike(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-class v2, Lcom/mimax/ai/LogoBinActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 213
    .local v0, "logo":Landroid/content/Intent;
    const-string v1, "file_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 215
    return-void

    .line 217
    .end local v0    # "logo":Landroid/content/Intent;
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda40;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 218
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 219
    .local v0, "n":Ljava/lang/String;
    invoke-static {v0}, Lcom/mimax/ai/ApkInstaller;->isInstallable(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 220
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "\u062a\u0635\u0641\u062d \u0643\u0623\u0631\u0634\u064a\u0641"

    aput-object v4, v2, v3

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v1, v2, v3}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 221
    return-void

    .line 223
    :cond_2
    invoke-static {v0}, Lcom/mimax/ai/ZipScreen;->zipLikeName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->zip:Lcom/mimax/ai/ZipScreen;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/ZipScreen;->open(Ljava/io/File;)V

    return-void

    .line 224
    :cond_3
    const-string v1, ".*\\.(png|jpg|jpeg|gif|webp|bmp)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->showImage(Ljava/io/File;)V

    return-void

    .line 225
    :cond_4
    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isVideo(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, v1, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/MediaUi;->playVideo(Ljava/io/File;)V

    return-void

    .line 226
    :cond_5
    invoke-static {v0}, Lcom/mimax/ai/MediaUi;->isAudio(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v1, v1, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/MediaUi;->playAudio(Ljava/io/File;)V

    return-void

    .line 227
    :cond_6
    const-string v1, ".img"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, ".bin"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "boot"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "recovery"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_7
    invoke-static {p1}, Lcom/mimax/ai/engine/BootImg;->looksLikeBoot(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 228
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->boot:Lcom/mimax/ai/BootScreen;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/BootScreen;->open(Ljava/io/File;)V

    .line 229
    return-void

    .line 231
    :cond_8
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, ".simg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, ".raw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, ".sparse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_0

    .line 232
    :cond_9
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_a

    invoke-static {p1}, Lcom/mimax/ai/engine/Archives;->isZip(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->zip:Lcom/mimax/ai/ZipScreen;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/ZipScreen;->open(Ljava/io/File;)V

    return-void

    .line 233
    :cond_a
    invoke-virtual {p0, p1}, Lcom/mimax/ai/FileScreen;->openText(Ljava/io/File;)V

    .line 234
    return-void

    .line 231
    :cond_b
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->img:Lcom/mimax/ai/ImgScreen;

    invoke-virtual {v1, p1}, Lcom/mimax/ai/ImgScreen;->open(Ljava/io/File;)V

    return-void
.end method

.method openRoot()V
    .locals 5

    .line 86
    invoke-virtual {p0}, Lcom/mimax/ai/FileScreen;->hasAccess()Z

    move-result v0

    const-string v1, "\u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/FileScreen;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 87
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "lastDir"

    invoke-static {v3, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 88
    .local v0, "start":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 89
    :cond_2
    move-object v2, v0

    .line 90
    .local v2, "s":Ljava/io/File;
    iget-object v3, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v4, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v2}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v3, v1, v4}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 91
    return-void
.end method

.method openText(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 237
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x200000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u0644\u0644\u062a\u062d\u0631\u064a\u0631 \u0627\u0644\u0646\u0635\u064a\u060c \u0648\u0627\u0644\u062d\u062f 2MB.\n\u064a\u0645\u0643\u0646\u0643 \u0646\u0633\u062e\u0647 \u0623\u0648 \u0646\u0642\u0644\u0647 \u0623\u0648 \u062d\u0630\u0641\u0647 \u0645\u0646 \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0636\u063a\u0637 \u0627\u0644\u0645\u0637\u0648\u0651\u0644."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 239
    return-void

    .line 241
    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 242
    .local v0, "box":[[B
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda3;

    invoke-direct {v2, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda3;-><init>(Ljava/io/File;[[B)V

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;[[B)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0642\u0631\u0627\u0621\u0629\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 254
    return-void
.end method

.method paste(Ljava/io/File;)V
    .locals 14
    .param p1, "dir"    # Ljava/io/File;

    .line 334
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 335
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    .line 336
    .local v0, "src":Ljava/io/File;
    iget-boolean v8, p0, Lcom/mimax/ai/FileScreen;->clipCut:Z

    .line 337
    .local v8, "cut":Z
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/FileScreen;->unique(Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 338
    .local v9, "dst":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    move-object v10, v1

    .line 339
    .local v10, "c":Lcom/mimax/ai/engine/Io$Cancel;
    iget-object v11, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    if-eqz v8, :cond_1

    const-string v1, "\u062c\u0627\u0631\u064d \u0627\u0644\u0646\u0642\u0644\u2026"

    goto :goto_0

    :cond_1
    const-string v1, "\u062c\u0627\u0631\u064d \u0627\u0644\u0646\u0633\u062e\u2026"

    :goto_0
    move-object v12, v1

    new-instance v13, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;

    move-object v1, v13

    move-object v2, p0

    move-object v3, v0

    move-object v4, v9

    move v5, v8

    move-object v6, p1

    move-object v7, v10

    invoke-direct/range {v1 .. v7}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    new-instance v1, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, v8, p1}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda22;-><init>(Lcom/mimax/ai/FileScreen;ZLjava/io/File;)V

    invoke-virtual {v11, v12, v10, v13, v1}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 351
    return-void
.end method

.method placeRow(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Landroid/view/View;
    .locals 3
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "sub"    # Ljava/lang/String;

    .line 425
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p2}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    const-string v2, "DIR"

    invoke-virtual {v0, v2, p1, p3, v1}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method props(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 313
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide v0, v2, v3

    move-object v0, v2

    .line 314
    .local v0, "size":[J
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;[J)V

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;[J)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u062d\u0633\u0627\u0628\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 320
    return-void
.end method

.method renderDir(Ljava/io/File;)V
    .locals 22
    .param p1, "dir"    # Ljava/io/File;

    .line 123
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iput-object v8, v7, Lcom/mimax/ai/FileScreen;->cur:Ljava/io/File;

    .line 124
    const-string v0, "lastDir"

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object v0, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "/"

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iget-object v2, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, v2, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-le v2, v3, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    invoke-virtual {v0, v1, v2, v5}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 126
    const-string v0, "showHidden"

    invoke-static {v0, v5}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v9

    .line 127
    .local v9, "hidden":Z
    const/4 v1, 0x0

    .line 128
    .local v1, "sortTmp":I
    :try_start_0
    const-string v0, "fsort"

    const-string v2, "0"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v0

    goto :goto_2

    :catch_0
    move-exception v0

    move v0, v1

    .line 129
    .end local v1    # "sortTmp":I
    .local v0, "sortTmp":I
    :goto_2
    move v10, v0

    .line 130
    .local v10, "sort":I
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    .line 131
    .local v11, "arr":[Ljava/io/File;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v1

    .line 132
    .local v12, "list":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    if-eqz v11, :cond_4

    array-length v1, v11

    move v2, v5

    :goto_3
    if-ge v2, v1, :cond_4

    aget-object v4, v11, v2

    .local v4, "f":Ljava/io/File;
    if-nez v9, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v13, "."

    invoke-virtual {v6, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    :cond_2
    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v4    # "f":Ljava/io/File;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 133
    :cond_4
    invoke-virtual {v7, v10}, Lcom/mimax/ai/FileScreen;->comparator(I)Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v12, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 134
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    .line 135
    .local v13, "parent":Ljava/io/File;
    if-eqz v13, :cond_5

    invoke-virtual {v13}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v3

    goto :goto_4

    :cond_5
    move v1, v5

    :goto_4
    move v14, v1

    .line 137
    .local v14, "up":Z
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v15, v1

    .line 138
    .local v15, "hv":Landroid/widget/LinearLayout;
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    iget-object v4, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v4, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iget-object v6, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v6, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    iget-object v3, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v15, v1, v4, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 140
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v1, v3, v4, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v6

    .line 141
    .local v6, "crumb":Landroid/widget/TextView;
    const/4 v1, 0x3

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 142
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 143
    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    if-nez v11, :cond_6

    const-string v3, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0642\u0631\u0627\u0621\u0629 \u0647\u0630\u0627 \u0627\u0644\u0645\u062c\u0644\u062f (\u0635\u0644\u0627\u062d\u064a\u0629 \u0623\u0648 \u0645\u0633\u0627\u0631 \u0645\u062d\u0645\u064a)."

    goto :goto_5

    .line 145
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0639\u0646\u0635\u0631 \u2014 \u0627\u0644\u0645\u062a\u0627\u062d \u0641\u064a \u0627\u0644\u0642\u0631\u0635 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 144
    :goto_5
    invoke-virtual {v1, v3}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v3, v1

    .line 147
    .local v3, "row":Landroid/widget/LinearLayout;
    const/16 v1, 0x10

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 148
    iget-object v4, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0631\u0632: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/mimax/ai/FileScreen;->SORTS:[Ljava/lang/String;

    aget-object v2, v2, v10

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda27;

    invoke-direct {v2, v7, v8}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v4, v1, v2}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/FileScreen;->gap()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    if-eqz v9, :cond_7

    const-string v2, "\u0625\u062e\u0641\u0627\u0621 \u0627\u0644\u0645\u062e\u0641\u064a\u0629"

    goto :goto_6

    :cond_7
    const-string v2, "\u0625\u0638\u0647\u0627\u0631 \u0627\u0644\u0645\u062e\u0641\u064a\u0629"

    :goto_6
    new-instance v4, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda28;

    invoke-direct {v4, v7, v9, v8}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda28;-><init>(Lcom/mimax/ai/FileScreen;ZLjava/io/File;)V

    invoke-virtual {v1, v2, v4}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/FileScreen;->gap()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda29;

    invoke-direct {v2, v7, v8}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda29;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    const-string v4, "\u0645\u062c\u0644\u062f \u062c\u062f\u064a\u062f"

    invoke-virtual {v1, v4, v2}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/FileScreen;->gap()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda30;

    invoke-direct {v2, v7}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda30;-><init>(Lcom/mimax/ai/FileScreen;)V

    const-string v4, "\u0623\u0645\u0627\u0643\u0646"

    invoke-virtual {v1, v4, v2}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    if-eqz v1, :cond_9

    .line 163
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/FileScreen;->gap()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0644\u0635\u0642 ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v4, v7, Lcom/mimax/ai/FileScreen;->clipCut:Z

    if-eqz v4, :cond_8

    const-string v4, "\u0646\u0642\u0644"

    goto :goto_7

    :cond_8
    const-string v4, "\u0646\u0633\u062e"

    :goto_7
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v7, Lcom/mimax/ai/FileScreen;->clip:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda31;

    invoke-direct {v4, v7, v8}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda31;-><init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;)V

    invoke-virtual {v1, v2, v4}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    :cond_9
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    move-object v2, v1

    .line 167
    .local v2, "hs":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v2, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 168
    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 169
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    if-eqz v14, :cond_a

    const/4 v4, 0x1

    goto :goto_8

    :cond_a
    move v4, v5

    .line 172
    .local v4, "off":I
    :goto_8
    new-instance v1, Landroid/widget/ListView;

    iget-object v5, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v5}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    move-object v5, v1

    .line 173
    .local v5, "lv":Landroid/widget/ListView;
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 174
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 175
    move/from16 v19, v0

    .end local v0    # "sortTmp":I
    .local v19, "sortTmp":I
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v5, v0}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 176
    invoke-virtual {v5, v1}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 177
    iget-object v0, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v0

    iget-object v1, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    move-object/from16 v21, v2

    const/4 v2, 0x4

    .end local v2    # "hs":Landroid/widget/HorizontalScrollView;
    .local v21, "hs":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    iget-object v2, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    move-object/from16 v18, v3

    const/16 v3, 0x8

    .end local v3    # "row":Landroid/widget/LinearLayout;
    .local v18, "row":Landroid/widget/LinearLayout;
    invoke-virtual {v2, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iget-object v3, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    move-object/from16 v20, v6

    const/16 v6, 0x10

    .end local v6    # "crumb":Landroid/widget/TextView;
    .local v20, "crumb":Landroid/widget/TextView;
    invoke-virtual {v3, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v5, v0, v1, v2, v3}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 178
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {v5, v15, v0, v1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 179
    new-instance v0, Lcom/mimax/ai/FileScreen$1;

    move-object v1, v0

    move-object/from16 v16, v21

    .end local v21    # "hs":Landroid/widget/HorizontalScrollView;
    .local v16, "hs":Landroid/widget/HorizontalScrollView;
    move-object/from16 v2, p0

    move-object/from16 v17, v18

    .end local v18    # "row":Landroid/widget/LinearLayout;
    .local v17, "row":Landroid/widget/LinearLayout;
    move-object v3, v12

    move-object v6, v5

    .end local v5    # "lv":Landroid/widget/ListView;
    .local v6, "lv":Landroid/widget/ListView;
    move v5, v14

    move-object v8, v6

    move-object/from16 v18, v20

    .end local v6    # "lv":Landroid/widget/ListView;
    .end local v20    # "crumb":Landroid/widget/TextView;
    .local v8, "lv":Landroid/widget/ListView;
    .local v18, "crumb":Landroid/widget/TextView;
    move-object v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/FileScreen$1;-><init>(Lcom/mimax/ai/FileScreen;Ljava/util/List;IZLjava/io/File;)V

    invoke-virtual {v8, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 198
    iget-object v0, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 199
    iget-object v0, v7, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    return-void
.end method

.method renderPermission()V
    .locals 6

    .line 94
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 95
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 96
    .local v0, "p":Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u0644\u0639\u0631\u0636 \u0643\u0644 \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0647\u0627\u062a\u0641 \u0648\u062a\u0639\u062f\u064a\u0644\u0647\u0627 \u064a\u062d\u062a\u0627\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0625\u0630\u0646 \u00ab\u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0643\u0644 \u0627\u0644\u0645\u0644\u0641\u0627\u062a\u00bb. \u064a\u064f\u0633\u062a\u062e\u062f\u0645 \u0645\u062d\u0644\u064a\u0627\u064b \u0641\u0642\u0637\u060c \u0648\u0644\u0627 \u064a\u064f\u0631\u0633\u0644 \u0623\u064a \u0645\u0644\u0641 \u0625\u0644\u0649 \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a."

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v2, v2, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v3, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v4, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda38;

    invoke-direct {v4, p0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda38;-><init>(Lcom/mimax/ai/FileScreen;)V

    const-string v5, "\u0645\u0646\u062d \u0627\u0644\u0625\u0630\u0646"

    invoke-virtual {v1, v5, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 99
    return-void
.end method

.method renderPlaces()V
    .locals 12

    .line 397
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u0623\u0645\u0627\u0643\u0646"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 398
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 399
    .local v0, "p":Landroid/widget/LinearLayout;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 400
    .local v1, "vols":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 401
    iget-object v4, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/mimax/ai/MainActivity;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v4

    .line 402
    .local v4, "fs":[Ljava/io/File;
    if-eqz v4, :cond_2

    array-length v5, v4

    move v6, v3

    :goto_0
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    .line 403
    .local v7, "f":Ljava/io/File;
    if-nez v7, :cond_0

    goto :goto_1

    .line 404
    :cond_0
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    .line 405
    .local v8, "path":Ljava/lang/String;
    const-string v9, "/Android/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 406
    .local v9, "i":I
    if-lez v9, :cond_1

    new-instance v10, Ljava/io/File;

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .local v10, "r":Ljava/io/File;
    invoke-interface {v1, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 402
    .end local v7    # "f":Ljava/io/File;
    .end local v8    # "path":Ljava/lang/String;
    .end local v9    # "i":I
    .end local v10    # "r":Ljava/io/File;
    :cond_1
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 408
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 409
    .local v6, "v":Ljava/io/File;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "\u0627\u0644\u062a\u062e\u0632\u064a\u0646 \u0627\u0644\u062f\u0627\u062e\u0644\u064a"

    goto :goto_3

    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0628\u0637\u0627\u0642\u0629 / \u062a\u062e\u0632\u064a\u0646 \u062e\u0627\u0631\u062c\u064a: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 410
    invoke-virtual {v6}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u0645\u062a\u0627\u062d \u0645\u0646 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v6}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 409
    invoke-virtual {p0, v7, v6, v8}, Lcom/mimax/ai/FileScreen;->placeRow(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .end local v6    # "v":Ljava/io/File;
    goto :goto_2

    .line 411
    :cond_4
    iget-object v5, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const-string v6, "\u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a"

    invoke-virtual {v5, v6}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    const/4 v5, 0x6

    new-array v5, v5, [[Ljava/lang/String;

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/String;

    const-string v8, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    aput-object v8, v7, v3

    sget-object v8, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    aput-object v8, v7, v2

    aput-object v7, v5, v3

    new-array v7, v6, [Ljava/lang/String;

    const-string v8, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0648\u0627\u0644\u0635\u0648\u0631"

    aput-object v8, v7, v3

    sget-object v8, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    aput-object v8, v7, v2

    aput-object v7, v5, v2

    new-array v7, v6, [Ljava/lang/String;

    const-string v8, "\u0627\u0644\u0635\u0648\u0631"

    aput-object v8, v7, v3

    sget-object v8, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    aput-object v8, v7, v2

    aput-object v7, v5, v6

    new-array v7, v6, [Ljava/lang/String;

    const-string v8, "\u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v8, v7, v3

    sget-object v8, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    aput-object v8, v7, v2

    const/4 v8, 0x3

    aput-object v7, v5, v8

    new-array v7, v6, [Ljava/lang/String;

    const-string v8, "\u0627\u0644\u0645\u0648\u0633\u064a\u0642\u0649"

    aput-object v8, v7, v3

    sget-object v8, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    aput-object v8, v7, v2

    const/4 v8, 0x4

    aput-object v7, v5, v8

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "\u0627\u0644\u0645\u0633\u062a\u0646\u062f\u0627\u062a"

    aput-object v7, v6, v3

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    aput-object v7, v6, v2

    const/4 v7, 0x5

    aput-object v6, v5, v7

    .line 415
    .local v5, "sc":[[Ljava/lang/String;
    array-length v6, v5

    move v7, v3

    :goto_4
    if-ge v7, v6, :cond_6

    aget-object v8, v5, v7

    .line 416
    .local v8, "s":[Ljava/lang/String;
    aget-object v9, v8, v2

    invoke-static {v9}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 417
    .local v9, "d":Ljava/io/File;
    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_5

    aget-object v10, v8, v3

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v10, v9, v11}, Lcom/mimax/ai/FileScreen;->placeRow(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 415
    .end local v8    # "s":[Ljava/lang/String;
    .end local v9    # "d":Ljava/io/File;
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 419
    :cond_6
    new-instance v2, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v6, "Telegram"

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 420
    .local v2, "tg":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "\u062a\u0646\u0632\u064a\u0644\u0627\u062a \u062a\u064a\u0644\u064a\u062c\u0631\u0627\u0645"

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v3, v2, v6}, Lcom/mimax/ai/FileScreen;->placeRow(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    :cond_7
    iget-object v3, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 422
    return-void
.end method

.method requestAccess()V
    .locals 5

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/FileScreen;->pendingPermission:Z

    .line 74
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v4}, Lcom/mimax/ai/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 77
    :catch_0
    move-exception v0

    .line 78
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 79
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 81
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v4, v2, v3

    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v3, v2, v0

    const/4 v0, 0x4

    invoke-virtual {v1, v2, v0}, Lcom/mimax/ai/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 83
    :goto_1
    return-void
.end method

.method showImage(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 257
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/graphics/Bitmap;

    .line 258
    .local v0, "bm":[Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    new-instance v2, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda23;

    invoke-direct {v2, p1, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda23;-><init>(Ljava/io/File;[Landroid/graphics/Bitmap;)V

    new-instance v3, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/FileScreen;[Landroid/graphics/Bitmap;)V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0645\u064a\u0644\u2026"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 278
    return-void
.end method

.method sizeOf(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 8
    .param p1, "f"    # Ljava/io/File;
    .param p2, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 355
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    return-wide v0

    .line 356
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 357
    :cond_2
    const-wide/16 v0, 0x0

    .line 358
    .local v0, "t":J
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 359
    .local v2, "l":[Ljava/io/File;
    if-eqz v2, :cond_3

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .local v5, "x":Ljava/io/File;
    invoke-virtual {p0, v5, p2}, Lcom/mimax/ai/FileScreen;->sizeOf(Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)J

    move-result-wide v6

    add-long/2addr v0, v6

    .end local v5    # "x":Ljava/io/File;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 360
    :cond_3
    return-wide v0
.end method

.method subOf(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 205
    iget-object v0, p0, Lcom/mimax/ai/FileScreen;->df:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 206
    .local v0, "d":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method unique(Ljava/io/File;)Ljava/io/File;
    .locals 9
    .param p1, "f"    # Ljava/io/File;

    .line 323
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 324
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 325
    .local v0, "n":Ljava/lang/String;
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 326
    .local v1, "i":I
    if-lez v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v0

    .local v2, "base":Ljava/lang/String;
    :goto_0
    if-lez v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    const-string v3, ""

    .line 327
    .local v3, "e":Ljava/lang/String;
    :goto_1
    const/4 v4, 0x2

    .line 328
    .local v4, "k":I
    :goto_2
    new-instance v5, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 329
    .local v5, "c":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_3

    return-object v5

    .line 327
    .end local v5    # "c":Ljava/io/File;
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2
.end method
