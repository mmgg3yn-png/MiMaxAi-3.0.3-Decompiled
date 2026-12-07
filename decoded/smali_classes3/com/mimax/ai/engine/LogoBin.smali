.class public final Lcom/mimax/ai/engine/LogoBin;
.super Ljava/lang/Object;
.source "LogoBin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/LogoBin$Parsed;,
        Lcom/mimax/ai/engine/LogoBin$Info;
    }
.end annotation


# static fields
.field public static final HEADER_SIZE:I = 0x200

.field public static final MAGIC:I = -0x77e977a8

.field private static final MAX_INFLATED:J = 0x2000000L

.field private static final NAME:Ljava/util/regex/Pattern;

.field private static final RAW:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    const-string v0, "^logo_(\\d{3,})_(bgrale|bgrabe|rgbale|rgbabe|rgb565le|rgb565be)\\.png$"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/engine/LogoBin;->NAME:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "^logo_(\\d{3,})\\.raw\\.z$"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/engine/LogoBin;->RAW:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deflate([B)[B
    .locals 4
    .param p0, "input"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 300
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .local v1, "d":Ljava/util/zip/DeflaterOutputStream;
    :try_start_0
    invoke-virtual {v1, p0}, Ljava/util/zip/DeflaterOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/util/zip/DeflaterOutputStream;->close()V

    .line 301
    .end local v1    # "d":Ljava/util/zip/DeflaterOutputStream;
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    return-object v1

    .line 300
    .restart local v1    # "d":Ljava/util/zip/DeflaterOutputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
.end method

.method public static extract(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)Ljava/io/File;
    .locals 25
    .param p0, "source"    # Ljava/io/File;
    .param p1, "outDir"    # Ljava/io/File;
    .param p2, "mode"    # Ljava/lang/String;
    .param p3, "cancel"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p4, "progress"    # Lcom/mimax/ai/engine/Io$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    move-object/from16 v1, p1

    move-object/from16 v2, p4

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/LogoBin;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Parsed;

    move-result-object v3

    .line 105
    .local v3, "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_1
    :goto_0
    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget-wide v4, v0, Lcom/mimax/ai/engine/LogoBin$Info;->blockSize:J

    invoke-static {v1, v4, v5}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 107
    invoke-static/range {p2 .. p2}, Lcom/mimax/ai/engine/LogoBin;->normalizeMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 108
    .local v4, "color":Ljava/lang/String;
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v5, "r"

    move-object/from16 v6, p0

    invoke-direct {v0, v6, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 109
    .local v5, "r":Ljava/io/RandomAccessFile;
    :try_start_0
    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget v0, v0, Lcom/mimax/ai/engine/LogoBin$Info;->count:I

    int-to-long v7, v0

    .local v7, "total":J
    const-wide/16 v9, 0x0

    .line 110
    .local v9, "done":J
    const/4 v0, 0x0

    move-wide v10, v9

    move v9, v0

    .local v9, "i":I
    .local v10, "done":J
    :goto_1
    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget v0, v0, Lcom/mimax/ai/engine/LogoBin$Info;->count:I

    if-ge v9, v0, :cond_8

    .line 111
    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 112
    :cond_2
    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const-wide/16 v14, 0x200

    add-long/2addr v12, v14

    .local v12, "start":J
    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->ends:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    iget-object v0, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    sub-long v14, v14, v16

    .line 113
    .local v14, "len":J
    const-wide/16 v16, 0x0

    cmp-long v0, v14, v16

    if-lez v0, :cond_7

    const-wide/32 v16, 0x7fffffff

    cmp-long v0, v14, v16

    if-gtz v0, :cond_7

    .line 114
    long-to-int v0, v14

    new-array v0, v0, [B

    move-object/from16 v16, v0

    .line 115
    .local v16, "blob":[B
    invoke-virtual {v5, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    move-object/from16 v6, v16

    .end local v16    # "blob":[B
    .local v6, "blob":[B
    invoke-virtual {v5, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 116
    new-instance v0, Ljava/io/File;

    move-wide/from16 v16, v12

    .end local v12    # "start":J
    .local v16, "start":J
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "logo_%03d.raw.z"

    add-int/lit8 v18, v9, 0x1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-wide/from16 v19, v14

    .end local v14    # "len":J
    .local v19, "len":J
    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v14

    invoke-static {v12, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v12, v0

    .line 117
    .local v12, "raw":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    move-object v13, v0

    .local v13, "o":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v13, v6}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .line 119
    .end local v13    # "o":Ljava/io/FileOutputStream;
    :try_start_3
    invoke-static {v6}, Lcom/mimax/ai/engine/LogoBin;->inflate([B)[B

    move-result-object v0

    move-object v13, v0

    .line 120
    .local v13, "pixels":[B
    const-string v0, "rgb565"

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_2

    :cond_3
    const/4 v0, 0x4

    :goto_2
    move v14, v0

    .line 121
    .local v14, "bpp":I
    array-length v0, v13

    invoke-static {v0, v14}, Lcom/mimax/ai/engine/LogoBin;->guessDimensions(II)[I

    move-result-object v0

    move-object v15, v0

    .line 122
    .local v15, "wh":[I
    if-eqz v15, :cond_5

    .line 123
    const/4 v0, 0x0

    aget v0, v15, v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const/16 v18, 0x1

    move-object/from16 v21, v6

    .end local v6    # "blob":[B
    .local v21, "blob":[B
    :try_start_4
    aget v6, v15, v18

    invoke-static {v13, v0, v6, v4}, Lcom/mimax/ai/engine/LogoBin;->toBitmap([BIILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v6, v0

    .line 124
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    new-instance v0, Ljava/io/File;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    move-object/from16 v18, v12

    .end local v12    # "raw":Ljava/io/File;
    .local v18, "raw":Ljava/io/File;
    :try_start_5
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v22, v13

    .end local v13    # "pixels":[B
    .local v22, "pixels":[B
    const-string v13, "logo_%03d_%s.png"

    add-int/lit8 v23, v9, 0x1

    move/from16 v24, v14

    .end local v14    # "bpp":I
    .local v24, "bpp":I
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14, v4}, [Ljava/lang/Object;

    move-result-object v14

    invoke-static {v12, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    move-object v12, v0

    .line 125
    .local v12, "png":Ljava/io/File;
    :try_start_6
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object v13, v0

    .line 126
    .local v13, "o":Ljava/io/FileOutputStream;
    :try_start_7
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v14, 0x64

    invoke-virtual {v6, v0, v14, v13}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v0, :cond_4

    .line 127
    :try_start_8
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .end local v13    # "o":Ljava/io/FileOutputStream;
    :try_start_9
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object/from16 v23, v12

    goto :goto_4

    .line 126
    .restart local v13    # "o":Ljava/io/FileOutputStream;
    :cond_4
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v14, "\u0641\u0634\u0644 \u062d\u0641\u0638 PNG"

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v4    # "color":Ljava/lang/String;
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v7    # "total":J
    .end local v9    # "i":I
    .end local v10    # "done":J
    .end local v12    # "png":Ljava/io/File;
    .end local v13    # "o":Ljava/io/FileOutputStream;
    .end local v15    # "wh":[I
    .end local v16    # "start":J
    .end local v18    # "raw":Ljava/io/File;
    .end local v19    # "len":J
    .end local v21    # "blob":[B
    .end local v22    # "pixels":[B
    .end local v24    # "bpp":I
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "outDir":Ljava/io/File;
    .end local p2    # "mode":Ljava/lang/String;
    .end local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 125
    .restart local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .restart local v4    # "color":Ljava/lang/String;
    .restart local v5    # "r":Ljava/io/RandomAccessFile;
    .restart local v6    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v7    # "total":J
    .restart local v9    # "i":I
    .restart local v10    # "done":J
    .restart local v12    # "png":Ljava/io/File;
    .restart local v13    # "o":Ljava/io/FileOutputStream;
    .restart local v15    # "wh":[I
    .restart local v16    # "start":J
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v19    # "len":J
    .restart local v21    # "blob":[B
    .restart local v22    # "pixels":[B
    .restart local v24    # "bpp":I
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "outDir":Ljava/io/File;
    .restart local p2    # "mode":Ljava/lang/String;
    .restart local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :catchall_1
    move-exception v0

    move-object v14, v0

    :try_start_b
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    move-object/from16 v23, v12

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v23, v12

    move-object v12, v0

    .end local v12    # "png":Ljava/io/File;
    .local v23, "png":Ljava/io/File;
    :try_start_c
    invoke-virtual {v14, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v4    # "color":Ljava/lang/String;
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v7    # "total":J
    .end local v9    # "i":I
    .end local v10    # "done":J
    .end local v15    # "wh":[I
    .end local v16    # "start":J
    .end local v18    # "raw":Ljava/io/File;
    .end local v19    # "len":J
    .end local v21    # "blob":[B
    .end local v22    # "pixels":[B
    .end local v23    # "png":Ljava/io/File;
    .end local v24    # "bpp":I
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "outDir":Ljava/io/File;
    .end local p2    # "mode":Ljava/lang/String;
    .end local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :goto_3
    throw v14
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 127
    .end local v13    # "o":Ljava/io/FileOutputStream;
    .restart local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .restart local v4    # "color":Ljava/lang/String;
    .restart local v5    # "r":Ljava/io/RandomAccessFile;
    .restart local v6    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v7    # "total":J
    .restart local v9    # "i":I
    .restart local v10    # "done":J
    .restart local v15    # "wh":[I
    .restart local v16    # "start":J
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v19    # "len":J
    .restart local v21    # "blob":[B
    .restart local v22    # "pixels":[B
    .restart local v23    # "png":Ljava/io/File;
    .restart local v24    # "bpp":I
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "outDir":Ljava/io/File;
    .restart local p2    # "mode":Ljava/lang/String;
    .restart local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :catchall_3
    move-exception v0

    goto :goto_4

    .end local v23    # "png":Ljava/io/File;
    .restart local v12    # "png":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object/from16 v23, v12

    .end local v12    # "png":Ljava/io/File;
    .restart local v23    # "png":Ljava/io/File;
    :goto_4
    :try_start_d
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .end local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v4    # "color":Ljava/lang/String;
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    .end local v7    # "total":J
    .end local v9    # "i":I
    .end local v10    # "done":J
    .end local v16    # "start":J
    .end local v18    # "raw":Ljava/io/File;
    .end local v19    # "len":J
    .end local v21    # "blob":[B
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "outDir":Ljava/io/File;
    .end local p2    # "mode":Ljava/lang/String;
    .end local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    .line 129
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v15    # "wh":[I
    .end local v22    # "pixels":[B
    .end local v23    # "png":Ljava/io/File;
    .end local v24    # "bpp":I
    .restart local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .restart local v4    # "color":Ljava/lang/String;
    .restart local v5    # "r":Ljava/io/RandomAccessFile;
    .restart local v7    # "total":J
    .restart local v9    # "i":I
    .restart local v10    # "done":J
    .restart local v16    # "start":J
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v19    # "len":J
    .restart local v21    # "blob":[B
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "outDir":Ljava/io/File;
    .restart local p2    # "mode":Ljava/lang/String;
    .restart local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :catch_0
    move-exception v0

    goto :goto_6

    .end local v18    # "raw":Ljava/io/File;
    .local v12, "raw":Ljava/io/File;
    :catch_1
    move-exception v0

    move-object/from16 v18, v12

    .end local v12    # "raw":Ljava/io/File;
    .restart local v18    # "raw":Ljava/io/File;
    goto :goto_6

    .line 122
    .end local v18    # "raw":Ljava/io/File;
    .end local v21    # "blob":[B
    .local v6, "blob":[B
    .restart local v12    # "raw":Ljava/io/File;
    .local v13, "pixels":[B
    .restart local v14    # "bpp":I
    .restart local v15    # "wh":[I
    :cond_5
    move-object/from16 v21, v6

    move-object/from16 v18, v12

    move-object/from16 v22, v13

    move/from16 v24, v14

    .line 131
    .end local v6    # "blob":[B
    .end local v12    # "raw":Ljava/io/File;
    .end local v13    # "pixels":[B
    .end local v14    # "bpp":I
    .end local v15    # "wh":[I
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v21    # "blob":[B
    :goto_5
    goto :goto_6

    .line 129
    .end local v18    # "raw":Ljava/io/File;
    .end local v21    # "blob":[B
    .restart local v6    # "blob":[B
    .restart local v12    # "raw":Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v18, v12

    .line 132
    .end local v6    # "blob":[B
    .end local v12    # "raw":Ljava/io/File;
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v21    # "blob":[B
    :goto_6
    const-wide/16 v12, 0x1

    add-long/2addr v10, v12

    .line 133
    if-eqz v2, :cond_6

    :try_start_e
    invoke-interface {v2, v10, v11, v7, v8}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 110
    .end local v16    # "start":J
    .end local v18    # "raw":Ljava/io/File;
    .end local v19    # "len":J
    .end local v21    # "blob":[B
    :cond_6
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, p0

    goto/16 :goto_1

    .line 117
    .restart local v6    # "blob":[B
    .restart local v12    # "raw":Ljava/io/File;
    .local v13, "o":Ljava/io/FileOutputStream;
    .restart local v16    # "start":J
    .restart local v19    # "len":J
    :catchall_5
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v18, v12

    move-object v6, v0

    .end local v6    # "blob":[B
    .end local v12    # "raw":Ljava/io/File;
    .restart local v18    # "raw":Ljava/io/File;
    .restart local v21    # "blob":[B
    :try_start_f
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    move-object v12, v0

    :try_start_10
    invoke-virtual {v6, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v4    # "color":Ljava/lang/String;
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "outDir":Ljava/io/File;
    .end local p2    # "mode":Ljava/lang/String;
    .end local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :goto_7
    throw v6

    .line 113
    .end local v13    # "o":Ljava/io/FileOutputStream;
    .end local v16    # "start":J
    .end local v18    # "raw":Ljava/io/File;
    .end local v19    # "len":J
    .end local v21    # "blob":[B
    .restart local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .restart local v4    # "color":Ljava/lang/String;
    .restart local v5    # "r":Ljava/io/RandomAccessFile;
    .local v12, "start":J
    .local v14, "len":J
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "outDir":Ljava/io/File;
    .restart local p2    # "mode":Ljava/lang/String;
    .restart local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :cond_7
    move-wide/from16 v16, v12

    move-wide/from16 v19, v14

    .end local v12    # "start":J
    .end local v14    # "len":J
    .restart local v16    # "start":J
    .restart local v19    # "len":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u062d\u062c\u0645 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0635\u0648\u0631\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v12, v9, 0x1

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v4    # "color":Ljava/lang/String;
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "outDir":Ljava/io/File;
    .end local p2    # "mode":Ljava/lang/String;
    .end local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    throw v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 135
    .end local v7    # "total":J
    .end local v9    # "i":I
    .end local v10    # "done":J
    .end local v16    # "start":J
    .end local v19    # "len":J
    .restart local v3    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .restart local v4    # "color":Ljava/lang/String;
    .restart local v5    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "outDir":Ljava/io/File;
    .restart local p2    # "mode":Ljava/lang/String;
    .restart local p3    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p4    # "progress":Lcom/mimax/ai/engine/Io$Progress;
    :cond_8
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    .line 136
    .end local v5    # "r":Ljava/io/RandomAccessFile;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Mi_Max Ai logo.bin project\nsource="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\ncount="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget v5, v5, Lcom/mimax/ai/engine/LogoBin$Info;->count:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\nmode="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\nblockSize="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v3, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget-wide v5, v5, Lcom/mimax/ai/engine/LogoBin$Info;->blockSize:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 138
    .local v5, "manifest":Ljava/lang/String;
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v6, Ljava/io/File;

    const-string v7, "logo_project.txt"

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v6, v0

    .line 139
    .local v6, "o":Ljava/io/FileOutputStream;
    :try_start_11
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 140
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 141
    .end local v6    # "o":Ljava/io/FileOutputStream;
    return-object v1

    .line 138
    .restart local v6    # "o":Ljava/io/FileOutputStream;
    :catchall_7
    move-exception v0

    move-object v7, v0

    :try_start_12
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v0

    move-object v8, v0

    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v7

    .line 108
    .end local v6    # "o":Ljava/io/FileOutputStream;
    .local v5, "r":Ljava/io/RandomAccessFile;
    :catchall_9
    move-exception v0

    move-object v6, v0

    :try_start_13
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    goto :goto_9

    :catchall_a
    move-exception v0

    move-object v7, v0

    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v6
.end method

.method private static fromBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)[B
    .locals 14
    .param p0, "src"    # Landroid/graphics/Bitmap;
    .param p1, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 203
    .local v0, "bm":Landroid/graphics/Bitmap;
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .local v1, "w":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 204
    .local v11, "h":I
    int-to-long v3, v1

    int-to-long v5, v11

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x1000000

    cmp-long v3, v3, v5

    if-gtz v3, :cond_6

    .line 205
    mul-int v3, v1, v11

    new-array v12, v3, [I

    .line 206
    .local v12, "colors":[I
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v3, v0

    move-object v4, v12

    move v6, v1

    move v9, v1

    move v10, v11

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 207
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 208
    .local v3, "out":Ljava/io/ByteArrayOutputStream;
    array-length v4, v12

    :goto_1
    if-ge v2, v4, :cond_4

    aget v5, v12, v2

    .line 209
    .local v5, "c":I
    ushr-int/lit8 v6, v5, 0x18

    and-int/lit16 v6, v6, 0xff

    .local v6, "a":I
    ushr-int/lit8 v7, v5, 0x10

    and-int/lit16 v7, v7, 0xff

    .local v7, "r":I
    ushr-int/lit8 v8, v5, 0x8

    and-int/lit16 v8, v8, 0xff

    .local v8, "g":I
    and-int/lit16 v9, v5, 0xff

    .line 210
    .local v9, "b":I
    const-string v10, "rgb565"

    invoke-virtual {p1, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 211
    mul-int/lit8 v10, v7, 0x1f

    div-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0xb

    mul-int/lit8 v13, v8, 0x3f

    div-int/lit16 v13, v13, 0xff

    shl-int/lit8 v13, v13, 0x5

    or-int/2addr v10, v13

    mul-int/lit8 v13, v9, 0x1f

    div-int/lit16 v13, v13, 0xff

    or-int/2addr v10, v13

    .line 212
    .local v10, "v":I
    const-string v13, "le"

    invoke-virtual {p1, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    and-int/lit16 v13, v10, 0xff

    invoke-virtual {v3, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v13, v10, 0x8

    and-int/lit16 v13, v13, 0xff

    invoke-virtual {v3, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_2

    .line 213
    :cond_1
    ushr-int/lit8 v13, v10, 0x8

    and-int/lit16 v13, v13, 0xff

    invoke-virtual {v3, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v13, v10, 0xff

    invoke-virtual {v3, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 214
    .end local v10    # "v":I
    :goto_2
    goto :goto_4

    .line 215
    :cond_2
    const-string v10, "bgr"

    invoke-virtual {p1, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v3, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v3, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v3, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_3

    .line 216
    :cond_3
    invoke-virtual {v3, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v3, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v3, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 217
    :goto_3
    invoke-virtual {v3, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 208
    .end local v5    # "c":I
    .end local v6    # "a":I
    .end local v7    # "r":I
    .end local v8    # "g":I
    .end local v9    # "b":I
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 220
    :cond_4
    if-eq v0, p0, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 221
    :cond_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 204
    .end local v3    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v12    # "colors":[I
    :cond_6
    new-instance v2, Ljava/io/IOException;

    const-string v3, "\u0627\u0644\u0635\u0648\u0631\u0629 \u0643\u0628\u064a\u0631\u0629 \u062c\u062f\u0627\u064b \u0644\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static guessDimensions(II)[I
    .locals 37
    .param p0, "bytes"    # I
    .param p1, "bpp"    # I

    .line 157
    move/from16 v0, p0

    move/from16 v1, p1

    if-lez v0, :cond_9

    rem-int v3, v0, v1

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 158
    :cond_0
    const/16 v3, 0x640

    const/16 v4, 0x2d0

    filled-new-array {v4, v3}, [I

    move-result-object v5

    const/16 v3, 0x618

    filled-new-array {v4, v3}, [I

    move-result-object v6

    const/16 v3, 0x5f0

    filled-new-array {v4, v3}, [I

    move-result-object v7

    const/16 v3, 0x5a0

    filled-new-array {v4, v3}, [I

    move-result-object v8

    const/16 v9, 0x500

    filled-new-array {v4, v9}, [I

    move-result-object v9

    const/16 v4, 0x960

    const/16 v14, 0x438

    filled-new-array {v14, v4}, [I

    move-result-object v10

    const/16 v4, 0x924

    filled-new-array {v14, v4}, [I

    move-result-object v11

    const/16 v4, 0x8e8

    filled-new-array {v14, v4}, [I

    move-result-object v12

    const/16 v4, 0x870

    filled-new-array {v14, v4}, [I

    move-result-object v13

    const/16 v4, 0x780

    filled-new-array {v14, v4}, [I

    move-result-object v14

    const/16 v4, 0xc80

    filled-new-array {v3, v4}, [I

    move-result-object v15

    const/16 v4, 0xbe0

    filled-new-array {v3, v4}, [I

    move-result-object v16

    const/16 v4, 0xb90

    filled-new-array {v3, v4}, [I

    move-result-object v17

    const/16 v4, 0xb40

    filled-new-array {v3, v4}, [I

    move-result-object v18

    const/16 v4, 0xa00

    filled-new-array {v3, v4}, [I

    move-result-object v19

    const/16 v3, 0x356

    const/16 v4, 0x1e0

    filled-new-array {v4, v3}, [I

    move-result-object v20

    const/16 v3, 0x320

    filled-new-array {v4, v3}, [I

    move-result-object v21

    const/16 v3, 0x21c

    const/16 v4, 0x3c0

    filled-new-array {v3, v4}, [I

    move-result-object v22

    const/16 v3, 0x258

    const/16 v4, 0x400

    filled-new-array {v3, v4}, [I

    move-result-object v23

    const/16 v3, 0x280

    const/16 v4, 0x470

    filled-new-array {v3, v4}, [I

    move-result-object v24

    const/16 v3, 0x2ee

    const/16 v4, 0x536

    filled-new-array {v3, v4}, [I

    move-result-object v25

    const/16 v3, 0x1c

    filled-new-array {v3, v3}, [I

    move-result-object v26

    const/16 v3, 0x24

    const/16 v4, 0x32

    filled-new-array {v3, v4}, [I

    move-result-object v27

    filled-new-array {v4, v3}, [I

    move-result-object v28

    const/16 v3, 0x1e

    const/16 v4, 0x3c

    filled-new-array {v3, v4}, [I

    move-result-object v29

    filled-new-array {v4, v3}, [I

    move-result-object v30

    const/16 v3, 0x28

    const/16 v4, 0x2d

    filled-new-array {v3, v4}, [I

    move-result-object v31

    filled-new-array {v4, v3}, [I

    move-result-object v32

    const/16 v3, 0x38

    const/16 v4, 0xe

    filled-new-array {v3, v4}, [I

    move-result-object v33

    filled-new-array {v4, v3}, [I

    move-result-object v34

    const/4 v3, 0x7

    const/16 v4, 0x70

    filled-new-array {v3, v4}, [I

    move-result-object v35

    filled-new-array {v4, v3}, [I

    move-result-object v36

    filled-new-array/range {v5 .. v36}, [[I

    move-result-object v3

    .line 162
    .local v3, "known":[[I
    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v4, :cond_2

    aget-object v8, v3, v6

    .local v8, "d":[I
    aget v9, v8, v5

    int-to-long v9, v9

    aget v7, v8, v7

    int-to-long v11, v7

    mul-long/2addr v9, v11

    int-to-long v11, v1

    mul-long/2addr v9, v11

    int-to-long v11, v0

    cmp-long v7, v9, v11

    if-nez v7, :cond_1

    return-object v8

    .end local v8    # "d":[I
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 163
    :cond_2
    div-int v4, v0, v1

    int-to-long v8, v4

    .line 164
    .local v8, "pixels":J
    const/4 v4, 0x0

    .local v4, "bestW":I
    const/4 v6, 0x0

    .line 165
    .local v6, "bestH":I
    const/4 v10, 0x1

    .local v10, "w":I
    :goto_1
    int-to-long v11, v10

    int-to-long v13, v10

    mul-long/2addr v11, v13

    cmp-long v11, v11, v8

    if-gtz v11, :cond_7

    const/16 v11, 0x2000

    if-gt v10, v11, :cond_7

    .line 166
    int-to-long v11, v10

    rem-long v11, v8, v11

    const-wide/16 v13, 0x0

    cmp-long v11, v11, v13

    if-eqz v11, :cond_3

    move-object/from16 v16, v3

    move-wide/from16 v18, v8

    goto :goto_2

    .line 167
    :cond_3
    int-to-long v11, v10

    div-long v11, v8, v11

    .line 168
    .local v11, "h":J
    const-wide/32 v13, 0x8000

    cmp-long v13, v11, v13

    if-lez v13, :cond_4

    move-object/from16 v16, v3

    move-wide/from16 v18, v8

    goto :goto_2

    .line 169
    :cond_4
    move v13, v10

    .local v13, "ww":I
    long-to-int v14, v11

    .line 170
    .local v14, "hh":I
    if-le v14, v13, :cond_5

    .line 171
    move-object/from16 v16, v3

    .end local v3    # "known":[[I
    .local v16, "known":[[I
    int-to-double v2, v14

    move-wide/from16 v18, v8

    .end local v8    # "pixels":J
    .local v18, "pixels":J
    int-to-double v7, v13

    div-double/2addr v2, v7

    .line 172
    .local v2, "ratio":D
    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    cmpl-double v7, v2, v7

    if-ltz v7, :cond_6

    const-wide/high16 v7, 0x4004000000000000L    # 2.5

    cmpg-double v7, v2, v7

    if-gtz v7, :cond_6

    move v4, v13

    move v6, v14

    goto :goto_2

    .line 170
    .end local v2    # "ratio":D
    .end local v16    # "known":[[I
    .end local v18    # "pixels":J
    .restart local v3    # "known":[[I
    .restart local v8    # "pixels":J
    :cond_5
    move-object/from16 v16, v3

    move-wide/from16 v18, v8

    .line 165
    .end local v3    # "known":[[I
    .end local v8    # "pixels":J
    .end local v11    # "h":J
    .end local v13    # "ww":I
    .end local v14    # "hh":I
    .restart local v16    # "known":[[I
    .restart local v18    # "pixels":J
    :cond_6
    :goto_2
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, v16

    move-wide/from16 v8, v18

    const/4 v7, 0x1

    goto :goto_1

    .end local v16    # "known":[[I
    .end local v18    # "pixels":J
    .restart local v3    # "known":[[I
    .restart local v8    # "pixels":J
    :cond_7
    move-object/from16 v16, v3

    move-wide/from16 v18, v8

    .line 175
    .end local v3    # "known":[[I
    .end local v8    # "pixels":J
    .end local v10    # "w":I
    .restart local v16    # "known":[[I
    .restart local v18    # "pixels":J
    if-nez v4, :cond_8

    const/4 v2, 0x0

    goto :goto_3

    :cond_8
    const/4 v2, 0x2

    new-array v2, v2, [I

    aput v4, v2, v5

    const/4 v3, 0x1

    aput v6, v2, v3

    :goto_3
    return-object v2

    .line 157
    .end local v4    # "bestW":I
    .end local v6    # "bestH":I
    .end local v16    # "known":[[I
    .end local v18    # "pixels":J
    :cond_9
    :goto_4
    const/4 v2, 0x0

    return-object v2
.end method

.method private static inflate([B)[B
    .locals 9
    .param p0, "blob"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 146
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/util/zip/InflaterInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 147
    .local v1, "in":Ljava/util/zip/InflaterInputStream;
    const v2, 0x8000

    :try_start_0
    new-array v2, v2, [B

    .line 148
    .local v2, "b":[B
    :goto_0
    invoke-virtual {v1, v2}, Ljava/util/zip/InflaterInputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_1

    .line 149
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    int-to-long v5, v3

    int-to-long v7, v4

    add-long/2addr v5, v7

    const-wide/32 v7, 0x2000000

    cmp-long v3, v5, v7

    if-gtz v3, :cond_0

    .line 150
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 149
    :cond_0
    new-instance v3, Ljava/io/IOException;

    const-string v5, "\u062d\u062c\u0645 \u0627\u0644\u0635\u0648\u0631\u0629 \u0628\u0639\u062f \u0641\u0643 \u0627\u0644\u0636\u063a\u0637 \u064a\u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0622\u0645\u0646"

    invoke-direct {v3, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "in":Ljava/util/zip/InflaterInputStream;
    .end local p0    # "blob":[B
    throw v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    .end local v2    # "b":[B
    .end local v4    # "n":I
    .restart local v0    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "in":Ljava/util/zip/InflaterInputStream;
    .restart local p0    # "blob":[B
    :cond_1
    invoke-virtual {v1}, Ljava/util/zip/InflaterInputStream;->close()V

    .line 153
    .end local v1    # "in":Ljava/util/zip/InflaterInputStream;
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    return-object v1

    .line 146
    .restart local v1    # "in":Ljava/util/zip/InflaterInputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/InflaterInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method public static inspect(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Info;
    .locals 1
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-static {p0}, Lcom/mimax/ai/engine/LogoBin;->parse(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Parsed;

    move-result-object v0

    iget-object v0, v0, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    return-object v0
.end method

.method public static isProject(Ljava/io/File;)Z
    .locals 7
    .param p0, "dir"    # Ljava/io/File;

    .line 231
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 232
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 233
    .local v1, "files":[Ljava/io/File;
    if-nez v1, :cond_1

    return v0

    .line 234
    :cond_1
    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "logo_project.txt"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/mimax/ai/engine/LogoBin;->RAW:Ljava/util/regex/Pattern;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .end local v4    # "f":Ljava/io/File;
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .restart local v4    # "f":Ljava/io/File;
    :cond_3
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 235
    .end local v4    # "f":Ljava/io/File;
    :cond_4
    return v0

    .line 231
    .end local v1    # "files":[Ljava/io/File;
    :cond_5
    :goto_2
    return v0
.end method

.method public static looksLike(Ljava/io/File;)Z
    .locals 6
    .param p0, "f"    # Ljava/io/File;

    .line 52
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    .local v1, "r":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x208

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const v3, -0x77e977a8

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 54
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 53
    return v2

    .line 52
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "f":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 54
    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private static normalizeMode(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "mode"    # Ljava/lang/String;

    .line 225
    const-string v0, "bgrale"

    if-nez p0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 226
    .local v1, "m":Ljava/lang/String;
    :goto_0
    const-string v2, "bgrale|bgrabe|rgbale|rgbabe|rgb565le|rgb565be"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    .line 227
    :cond_1
    return-object v1
.end method

.method private static parse(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Parsed;
    .locals 28
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v0

    .line 61
    .local v1, "r":Ljava/io/RandomAccessFile;
    :try_start_0
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    .line 62
    .local v3, "length":J
    const-wide/16 v5, 0x208

    cmp-long v0, v3, v5

    if-ltz v0, :cond_a

    .line 63
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    const v6, -0x77e977a8

    if-ne v0, v6, :cond_9

    .line 64
    invoke-static {v1}, Lcom/mimax/ai/engine/LogoBin;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v6

    .line 65
    .local v6, "headerSize":J
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 66
    .local v0, "type":[B
    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 67
    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v8, v0, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v9, "\u0000"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 68
    .local v8, "t":Ljava/lang/String;
    const-string v9, "LOGO"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 69
    const-wide/16 v9, 0x200

    invoke-virtual {v1, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 70
    invoke-static {v1}, Lcom/mimax/ai/engine/LogoBin;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v11

    .local v11, "countL":J
    invoke-static {v1}, Lcom/mimax/ai/engine/LogoBin;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v13

    .line 71
    .local v13, "blockSize":J
    const-wide/16 v15, 0x1

    cmp-long v15, v11, v15

    if-ltz v15, :cond_7

    const-wide/16 v15, 0x1000

    cmp-long v15, v11, v15

    if-gtz v15, :cond_7

    .line 72
    cmp-long v15, v6, v13

    if-nez v15, :cond_6

    .line 73
    const-wide/16 v15, 0x4

    mul-long/2addr v15, v11

    const-wide/16 v17, 0x8

    add-long v15, v15, v17

    .line 74
    .local v15, "tableBytes":J
    cmp-long v17, v15, v13

    if-gtz v17, :cond_5

    add-long v17, v15, v9

    cmp-long v17, v17, v3

    if-gtz v17, :cond_5

    .line 76
    new-instance v5, Lcom/mimax/ai/engine/LogoBin$Parsed;

    const/4 v9, 0x0

    invoke-direct {v5, v9}, Lcom/mimax/ai/engine/LogoBin$Parsed;-><init>(Lcom/mimax/ai/engine/LogoBin$1;)V

    .line 77
    .local v5, "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    new-instance v9, Lcom/mimax/ai/engine/LogoBin$Info;

    invoke-direct {v9}, Lcom/mimax/ai/engine/LogoBin$Info;-><init>()V

    iput-object v9, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iget-object v9, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    long-to-int v10, v11

    iput v10, v9, Lcom/mimax/ai/engine/LogoBin$Info;->count:I

    iget-object v9, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iput-wide v13, v9, Lcom/mimax/ai/engine/LogoBin$Info;->blockSize:J

    iget-object v9, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iput-wide v3, v9, Lcom/mimax/ai/engine/LogoBin$Info;->fileSize:J

    iget-object v9, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->info:Lcom/mimax/ai/engine/LogoBin$Info;

    iput-object v8, v9, Lcom/mimax/ai/engine/LogoBin$Info;->type:Ljava/lang/String;

    .line 78
    move-wide v9, v15

    .line 79
    .local v9, "previous":J
    const/16 v20, 0x0

    move/from16 v27, v20

    move-object/from16 v20, v0

    move/from16 v0, v27

    .local v0, "i":I
    .local v20, "type":[B
    :goto_0
    move-wide/from16 v21, v6

    .end local v6    # "headerSize":J
    .local v21, "headerSize":J
    int-to-long v6, v0

    cmp-long v6, v6, v11

    if-gez v6, :cond_1

    .line 80
    invoke-static {v1}, Lcom/mimax/ai/engine/LogoBin;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v6

    .line 81
    .local v6, "off":J
    cmp-long v23, v6, v15

    if-ltz v23, :cond_0

    cmp-long v23, v6, v9

    if-ltz v23, :cond_0

    cmp-long v23, v6, v13

    if-gtz v23, :cond_0

    .line 83
    iget-object v2, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    move-wide/from16 v23, v9

    .end local v9    # "previous":J
    .local v23, "previous":J
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    move-wide v9, v6

    .line 79
    .end local v6    # "off":J
    .end local v23    # "previous":J
    .restart local v9    # "previous":J
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, p0

    move-wide/from16 v6, v21

    goto :goto_0

    .line 81
    .restart local v6    # "off":J
    :cond_0
    move-wide/from16 v23, v9

    .line 82
    .end local v9    # "previous":J
    .restart local v23    # "previous":J
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0625\u0632\u0627\u062d\u0629 \u0635\u0648\u0631\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629 \u0639\u0646\u062f \u0627\u0644\u0639\u0646\u0635\u0631 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    add-int/lit8 v10, v0, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v9}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v2

    .line 79
    .end local v6    # "off":J
    .end local v23    # "previous":J
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v9    # "previous":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_1
    move-wide/from16 v23, v9

    .line 86
    .end local v0    # "i":I
    .end local v9    # "previous":J
    .restart local v23    # "previous":J
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v2, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 87
    add-int/lit8 v2, v0, 0x1

    iget-object v6, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_2

    iget-object v2, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    add-int/lit8 v6, v0, 0x1

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_2

    :cond_2
    move-wide v6, v13

    .line 88
    .local v6, "end":J
    :goto_2
    iget-object v2, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->offsets:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 89
    .local v9, "start":J
    cmp-long v2, v6, v9

    if-ltz v2, :cond_3

    const-wide/16 v18, 0x200

    add-long v25, v6, v18

    cmp-long v2, v25, v3

    if-gtz v2, :cond_3

    .line 91
    iget-object v2, v5, Lcom/mimax/ai/engine/LogoBin$Parsed;->ends:Ljava/util/List;

    move-wide/from16 v25, v3

    .end local v3    # "length":J
    .local v25, "length":J
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    nop

    .end local v6    # "end":J
    .end local v9    # "start":J
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v3, v25

    goto :goto_1

    .line 89
    .end local v25    # "length":J
    .restart local v3    # "length":J
    .restart local v6    # "end":J
    .restart local v9    # "start":J
    :cond_3
    move-wide/from16 v25, v3

    .line 90
    .end local v3    # "length":J
    .restart local v25    # "length":J
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0635\u0648\u0631\u0629 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u062a\u062a\u062c\u0627\u0648\u0632 \u0646\u0647\u0627\u064a\u0629 \u0627\u0644\u0645\u0644\u0641"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    .end local v0    # "i":I
    .end local v6    # "end":J
    .end local v9    # "start":J
    .end local v25    # "length":J
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_4
    nop

    .line 94
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 93
    return-object v5

    .line 74
    .end local v5    # "p":Lcom/mimax/ai/engine/LogoBin$Parsed;
    .end local v20    # "type":[B
    .end local v21    # "headerSize":J
    .end local v23    # "previous":J
    .local v0, "type":[B
    .local v6, "headerSize":J
    :cond_5
    move-object/from16 v20, v0

    move-wide/from16 v25, v3

    move-wide/from16 v21, v6

    .line 75
    .end local v0    # "type":[B
    .end local v3    # "length":J
    .end local v6    # "headerSize":J
    .restart local v20    # "type":[B
    .restart local v21    # "headerSize":J
    .restart local v25    # "length":J
    :try_start_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062c\u062f\u0648\u0644 \u0625\u0632\u0627\u062d\u0627\u062a \u0627\u0644\u0635\u0648\u0631 \u0645\u0628\u062a\u0648\u0631"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 72
    .end local v15    # "tableBytes":J
    .end local v20    # "type":[B
    .end local v21    # "headerSize":J
    .end local v25    # "length":J
    .restart local v0    # "type":[B
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local v6    # "headerSize":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_6
    move-object/from16 v20, v0

    move-wide/from16 v25, v3

    move-wide/from16 v21, v6

    .end local v0    # "type":[B
    .end local v3    # "length":J
    .end local v6    # "headerSize":J
    .restart local v20    # "type":[B
    .restart local v21    # "headerSize":J
    .restart local v25    # "length":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062d\u062c\u0645 \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629 \u0644\u0627 \u064a\u0637\u0627\u0628\u0642 \u062d\u062c\u0645 \u062c\u062f\u0648\u0644 \u0627\u0644\u0635\u0648\u0631"

    invoke-direct {v0, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 71
    .end local v20    # "type":[B
    .end local v21    # "headerSize":J
    .end local v25    # "length":J
    .restart local v0    # "type":[B
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local v6    # "headerSize":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_7
    move-object/from16 v20, v0

    move-wide/from16 v25, v3

    move-wide/from16 v21, v6

    .end local v0    # "type":[B
    .end local v3    # "length":J
    .end local v6    # "headerSize":J
    .restart local v20    # "type":[B
    .restart local v21    # "headerSize":J
    .restart local v25    # "length":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0639\u062f\u062f \u0635\u0648\u0631 logo.bin \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 68
    .end local v11    # "countL":J
    .end local v13    # "blockSize":J
    .end local v20    # "type":[B
    .end local v21    # "headerSize":J
    .end local v25    # "length":J
    .restart local v0    # "type":[B
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local v6    # "headerSize":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_8
    move-object/from16 v20, v0

    move-wide/from16 v25, v3

    move-wide/from16 v21, v6

    .end local v0    # "type":[B
    .end local v3    # "length":J
    .end local v6    # "headerSize":J
    .restart local v20    # "type":[B
    .restart local v21    # "headerSize":J
    .restart local v25    # "length":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0645\u0644\u0641 MTK \u0644\u064a\u0633 \u0645\u0646 \u0646\u0648\u0639 LOGO: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 63
    .end local v8    # "t":Ljava/lang/String;
    .end local v20    # "type":[B
    .end local v21    # "headerSize":J
    .end local v25    # "length":J
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_9
    move-wide/from16 v25, v3

    .end local v3    # "length":J
    .restart local v25    # "length":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v2, "\u062a\u0648\u0642\u064a\u0639 MediaTek logo.bin \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v2}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0

    .line 62
    .end local v25    # "length":J
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local v3    # "length":J
    .restart local p0    # "f":Ljava/io/File;
    :cond_a
    move-wide/from16 v25, v3

    .end local v3    # "length":J
    .restart local v25    # "length":J
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u0645\u0644\u0641 logo.bin \u0623\u0642\u0635\u0631 \u0645\u0646 \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    .end local v1    # "r":Ljava/io/RandomAccessFile;
    .end local p0    # "f":Ljava/io/File;
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    .end local v25    # "length":J
    .restart local v1    # "r":Ljava/io/RandomAccessFile;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v0, v0, v2

    if-gtz v0, :cond_2

    .line 306
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 307
    .local v0, "b":[B
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 308
    .local v1, "in":Ljava/io/FileInputStream;
    const/4 v2, 0x0

    .line 309
    .local v2, "o":I
    :goto_0
    :try_start_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 310
    .end local v4    # "n":I
    :cond_0
    array-length v3, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v3, :cond_1

    .line 311
    .end local v2    # "o":I
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 312
    .end local v1    # "in":Ljava/io/FileInputStream;
    return-object v0

    .line 310
    .restart local v1    # "in":Ljava/io/FileInputStream;
    .restart local v2    # "o":I
    :cond_1
    :try_start_1
    new-instance v3, Ljava/io/IOException;

    const-string v4, "\u0645\u0644\u0641 \u0635\u0648\u0631\u0629 \u062e\u0627\u0645 \u0645\u0628\u062a\u0648\u0631"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "b":[B
    .end local v1    # "in":Ljava/io/FileInputStream;
    .end local p0    # "f":Ljava/io/File;
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 307
    .end local v2    # "o":I
    .restart local v0    # "b":[B
    .restart local v1    # "in":Ljava/io/FileInputStream;
    .restart local p0    # "f":Ljava/io/File;
    :catchall_0
    move-exception v2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2

    .line 305
    .end local v0    # "b":[B
    .end local v1    # "in":Ljava/io/FileInputStream;
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0645\u0644\u0641 \u0635\u0648\u0631\u0629 \u062e\u0627\u0645 \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readU32LE(Ljava/io/RandomAccessFile;)J
    .locals 11
    .param p0, "r"    # Ljava/io/RandomAccessFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    .local v0, "a":I
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v1

    .local v1, "b":I
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v2

    .local v2, "c":I
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v3

    .line 99
    .local v3, "d":I
    or-int v4, v0, v1

    or-int/2addr v4, v2

    or-int/2addr v4, v3

    if-ltz v4, :cond_0

    .line 100
    int-to-long v4, v0

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    int-to-long v8, v1

    and-long/2addr v8, v6

    const/16 v10, 0x8

    shl-long/2addr v8, v10

    or-long/2addr v4, v8

    int-to-long v8, v2

    and-long/2addr v8, v6

    const/16 v10, 0x10

    shl-long/2addr v8, v10

    or-long/2addr v4, v8

    int-to-long v8, v3

    and-long/2addr v6, v8

    const/16 v8, 0x18

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    return-wide v4

    .line 99
    :cond_0
    new-instance v4, Ljava/io/IOException;

    const-string v5, "\u062a\u0631\u0648\u064a\u0633\u0629 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public static repack(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 19
    .param p0, "projectDir"    # Ljava/io/File;
    .param p1, "output"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    move-object/from16 v1, p1

    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/engine/LogoBin;->isProject(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 240
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 241
    .local v2, "files":[Ljava/io/File;
    if-eqz v2, :cond_16

    .line 242
    const/4 v0, 0x0

    .line 243
    .local v0, "max":I
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v0

    move v0, v4

    .end local v0    # "max":I
    .local v5, "max":I
    :goto_0
    const/4 v6, 0x1

    if-ge v0, v3, :cond_2

    aget-object v7, v2, v0

    .line 244
    .local v7, "f":Ljava/io/File;
    sget-object v8, Lcom/mimax/ai/engine/LogoBin;->RAW:Ljava/util/regex/Pattern;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 245
    .local v8, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-virtual {v8, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 246
    :cond_0
    sget-object v9, Lcom/mimax/ai/engine/LogoBin;->NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 247
    .local v9, "p":Ljava/util/regex/Matcher;
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-virtual {v9, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 243
    .end local v7    # "f":Ljava/io/File;
    .end local v8    # "m":Ljava/util/regex/Matcher;
    .end local v9    # "p":Ljava/util/regex/Matcher;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 249
    :cond_2
    if-lt v5, v6, :cond_15

    const/16 v0, 0x1000

    if-gt v5, v0, :cond_15

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 251
    .local v3, "blobs":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v0, 0x1

    move v6, v0

    .local v6, "id":I
    :goto_1
    if-gt v6, v5, :cond_a

    .line 252
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "logo_%03d"

    invoke-static {v0, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 253
    .local v7, "prefix":Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "png":Ljava/io/File;
    const/4 v8, 0x0

    .line 254
    .local v8, "raw":Ljava/io/File;
    array-length v9, v2

    move-object v10, v8

    move-object v8, v0

    move v0, v4

    .end local v0    # "png":Ljava/io/File;
    .local v8, "png":Ljava/io/File;
    .local v10, "raw":Ljava/io/File;
    :goto_2
    if-ge v0, v9, :cond_5

    aget-object v11, v2, v0

    .line 255
    .local v11, "f":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "_"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string v13, ".png"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    move-object v8, v11

    .line 256
    :cond_3
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".raw.z"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    move-object v10, v11

    .line 254
    .end local v11    # "f":Ljava/io/File;
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 258
    :cond_5
    if-eqz v8, :cond_8

    .line 259
    sget-object v0, Lcom/mimax/ai/engine/LogoBin;->NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 260
    .local v9, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 261
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 262
    .local v11, "bm":Landroid/graphics/Bitmap;
    if-eqz v11, :cond_6

    .line 263
    const/4 v0, 0x2

    invoke-virtual {v9, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/engine/LogoBin;->normalizeMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 265
    .local v12, "mode":Ljava/lang/String;
    :try_start_0
    invoke-static {v11, v12}, Lcom/mimax/ai/engine/LogoBin;->fromBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v0, "pixels":[B
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 266
    invoke-static {v0}, Lcom/mimax/ai/engine/LogoBin;->deflate([B)[B

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 267
    .end local v0    # "pixels":[B
    .end local v9    # "m":Ljava/util/regex/Matcher;
    .end local v11    # "bm":Landroid/graphics/Bitmap;
    .end local v12    # "mode":Ljava/lang/String;
    goto :goto_3

    .line 265
    .restart local v9    # "m":Ljava/util/regex/Matcher;
    .restart local v11    # "bm":Landroid/graphics/Bitmap;
    .restart local v12    # "mode":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v4, v0

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    throw v4

    .line 262
    .end local v12    # "mode":Ljava/lang/String;
    :cond_6
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0635\u0648\u0631\u0629: "

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 260
    .end local v11    # "bm":Landroid/graphics/Bitmap;
    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0627\u0633\u0645 \u0635\u0648\u0631\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 267
    .end local v9    # "m":Ljava/util/regex/Matcher;
    :cond_8
    if-eqz v10, :cond_9

    .line 268
    invoke-static {v10}, Lcom/mimax/ai/engine/LogoBin;->readAll(Ljava/io/File;)[B

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    .end local v7    # "prefix":Ljava/lang/String;
    .end local v8    # "png":Ljava/io/File;
    .end local v10    # "raw":Ljava/io/File;
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 270
    .restart local v7    # "prefix":Ljava/lang/String;
    .restart local v8    # "png":Ljava/io/File;
    .restart local v10    # "raw":Ljava/io/File;
    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0627\u0644\u0635\u0648\u0631\u0629 \u0631\u0642\u0645 "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " \u0645\u0641\u0642\u0648\u062f\u0629\u061b \u0623\u0639\u062f \u0645\u0644\u0641 PNG \u0623\u0648 raw.z \u0627\u0644\u062e\u0627\u0635 \u0628\u0647\u0627"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 273
    .end local v6    # "id":I
    .end local v7    # "prefix":Ljava/lang/String;
    .end local v8    # "png":Ljava/io/File;
    .end local v10    # "raw":Ljava/io/File;
    :cond_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v6, v0

    const-wide/16 v8, 0x4

    mul-long/2addr v6, v8

    const-wide/16 v10, 0x8

    add-long/2addr v6, v10

    .line 274
    .local v6, "blockSize":J
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    .local v12, "b":[B
    array-length v13, v12

    int-to-long v13, v13

    add-long/2addr v6, v13

    .end local v12    # "b":[B
    goto :goto_4

    .line 275
    :cond_b
    const-wide v12, 0xffffffffL

    cmp-long v0, v6, v12

    if-gtz v0, :cond_14

    .line 276
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-wide/16 v12, 0x200

    add-long/2addr v12, v6

    invoke-static {v0, v12, v13}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 277
    new-instance v0, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".tmp"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v12, v0

    .line 278
    .local v12, "tmp":Ljava/io/File;
    const/4 v13, 0x0

    .line 279
    .local v13, "ok":Z
    :try_start_1
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v14, Ljava/io/FileOutputStream;

    invoke-direct {v14, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v14}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    move-object v14, v0

    .line 280
    .local v14, "out":Ljava/io/BufferedOutputStream;
    const-wide/32 v10, -0x77e977a8

    :try_start_2
    invoke-static {v14, v10, v11}, Lcom/mimax/ai/engine/LogoBin;->writeU32BE(Ljava/io/OutputStream;J)V

    .line 281
    invoke-static {v14, v6, v7}, Lcom/mimax/ai/engine/LogoBin;->writeU32LE(Ljava/io/OutputStream;J)V

    .line 282
    const/16 v0, 0x20

    new-array v0, v0, [B

    .local v0, "type":[B
    const-string v10, "LOGO"

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    .line 283
    .local v10, "logo":[B
    array-length v11, v10

    invoke-static {v10, v4, v0, v4, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v14, v0}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 284
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_5
    const/16 v11, 0x1d8

    if-ge v4, v11, :cond_c

    const/16 v11, 0xff

    :try_start_3
    invoke-virtual {v14, v11}, Ljava/io/BufferedOutputStream;->write(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 279
    .end local v0    # "type":[B
    .end local v4    # "i":I
    .end local v10    # "logo":[B
    :catchall_1
    move-exception v0

    move-object v4, v0

    move/from16 v16, v5

    goto/16 :goto_9

    .line 285
    .restart local v0    # "type":[B
    .restart local v10    # "logo":[B
    :cond_c
    :try_start_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    int-to-long v8, v4

    invoke-static {v14, v8, v9}, Lcom/mimax/ai/engine/LogoBin;->writeU32LE(Ljava/io/OutputStream;J)V

    .line 286
    invoke-static {v14, v6, v7}, Lcom/mimax/ai/engine/LogoBin;->writeU32LE(Ljava/io/OutputStream;J)V

    .line 287
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    int-to-long v8, v4

    const-wide/16 v17, 0x4

    mul-long v8, v8, v17

    const-wide/16 v15, 0x8

    add-long/2addr v8, v15

    .line 288
    .local v8, "offset":J
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .local v11, "b":[B
    invoke-static {v14, v8, v9}, Lcom/mimax/ai/engine/LogoBin;->writeU32LE(Ljava/io/OutputStream;J)V

    array-length v15, v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v17, v4

    move/from16 v16, v5

    .end local v5    # "max":I
    .local v16, "max":I
    int-to-long v4, v15

    add-long/2addr v8, v4

    move/from16 v5, v16

    move-object/from16 v4, v17

    .end local v11    # "b":[B
    goto :goto_6

    .line 289
    .end local v16    # "max":I
    .restart local v5    # "max":I
    :cond_d
    move/from16 v16, v5

    .end local v5    # "max":I
    .restart local v16    # "max":I
    :try_start_5
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .local v5, "b":[B
    invoke-virtual {v14, v5}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .end local v5    # "b":[B
    goto :goto_7

    .line 290
    :cond_e
    const/4 v13, 0x1

    .line 291
    .end local v0    # "type":[B
    .end local v8    # "offset":J
    .end local v10    # "logo":[B
    :try_start_6
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .end local v14    # "out":Ljava/io/BufferedOutputStream;
    if-nez v13, :cond_f

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 292
    :cond_f
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_8

    :cond_10
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0627\u0633\u062a\u0628\u062f\u0627\u0644 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0646\u0627\u062a\u062c"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 293
    :cond_11
    :goto_8
    invoke-virtual {v12, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 294
    invoke-static/range {p1 .. p1}, Lcom/mimax/ai/engine/LogoBin;->inspect(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Info;

    .line 295
    return-object v1

    .line 293
    :cond_12
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v4, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 logo.bin \u0627\u0644\u0646\u0627\u062a\u062c"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 279
    .restart local v14    # "out":Ljava/io/BufferedOutputStream;
    :catchall_2
    move-exception v0

    move-object v4, v0

    goto :goto_9

    .end local v16    # "max":I
    .local v5, "max":I
    :catchall_3
    move-exception v0

    move/from16 v16, v5

    move-object v4, v0

    .end local v5    # "max":I
    .restart local v16    # "max":I
    :goto_9
    :try_start_7
    invoke-virtual {v14}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object v5, v0

    :try_start_8
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "files":[Ljava/io/File;
    .end local v3    # "blobs":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v6    # "blockSize":J
    .end local v12    # "tmp":Ljava/io/File;
    .end local v13    # "ok":Z
    .end local v16    # "max":I
    .end local p0    # "projectDir":Ljava/io/File;
    .end local p1    # "output":Ljava/io/File;
    :goto_a
    throw v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 291
    .end local v14    # "out":Ljava/io/BufferedOutputStream;
    .restart local v2    # "files":[Ljava/io/File;
    .restart local v3    # "blobs":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v6    # "blockSize":J
    .restart local v12    # "tmp":Ljava/io/File;
    .restart local v13    # "ok":Z
    .restart local v16    # "max":I
    .restart local p0    # "projectDir":Ljava/io/File;
    .restart local p1    # "output":Ljava/io/File;
    :catchall_5
    move-exception v0

    goto :goto_b

    .end local v16    # "max":I
    .restart local v5    # "max":I
    :catchall_6
    move-exception v0

    move/from16 v16, v5

    .end local v5    # "max":I
    .restart local v16    # "max":I
    :goto_b
    if-nez v13, :cond_13

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_13
    throw v0

    .line 275
    .end local v12    # "tmp":Ljava/io/File;
    .end local v13    # "ok":Z
    .end local v16    # "max":I
    .restart local v5    # "max":I
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v4, "\u062d\u062c\u0645 logo.bin \u0627\u0644\u0646\u0627\u062a\u062c \u064a\u062a\u062c\u0627\u0648\u0632 \u062d\u062f \u0627\u0644\u0635\u064a\u063a\u0629"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    .end local v3    # "blobs":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v6    # "blockSize":J
    :cond_15
    move/from16 v16, v5

    .end local v5    # "max":I
    .restart local v16    # "max":I
    new-instance v0, Ljava/io/IOException;

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0635\u0648\u0631 \u0642\u0627\u0628\u0644\u0629 \u0644\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 241
    .end local v16    # "max":I
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 239
    .end local v2    # "files":[Ljava/io/File;
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0627\u0644\u0645\u062c\u0644\u062f \u0644\u064a\u0633 \u0645\u0634\u0631\u0648\u0639 logo.bin \u0645\u0641\u0643\u0648\u0643\u0627\u064b \u0628\u0648\u0627\u0633\u0637\u0629 Mi_Max Ai"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static toBitmap([BIILjava/lang/String;)Landroid/graphics/Bitmap;
    .locals 12
    .param p0, "data"    # [B
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "mode"    # Ljava/lang/String;

    .line 179
    mul-int v0, p1, p2

    .line 180
    .local v0, "n":I
    new-array v9, v0, [I

    .line 181
    .local v9, "colors":[I
    const-string v1, "rgb565"

    invoke-virtual {p3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 182
    const/4 v1, 0x0

    .local v1, "i":I
    const/4 v2, 0x0

    .local v2, "p":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 183
    const-string v3, "le"

    invoke-virtual {p3, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    goto :goto_1

    .line 184
    :cond_0
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    :goto_1
    nop

    .line 185
    .local v3, "v":I
    shr-int/lit8 v4, v3, 0xb

    and-int/lit8 v4, v4, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    .local v4, "rr":I
    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x3f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x3f

    .local v5, "gg":I
    and-int/lit8 v6, v3, 0x1f

    mul-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x1f

    .line 186
    .local v6, "bb":I
    shl-int/lit8 v7, v4, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v7, v8

    shl-int/lit8 v8, v5, 0x8

    or-int/2addr v7, v8

    or-int/2addr v7, v6

    aput v7, v9, v1

    .line 182
    .end local v3    # "v":I
    .end local v4    # "rr":I
    .end local v5    # "gg":I
    .end local v6    # "bb":I
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .end local v1    # "i":I
    .end local v2    # "p":I
    :cond_1
    goto :goto_5

    .line 189
    :cond_2
    const/4 v1, 0x0

    .restart local v1    # "i":I
    const/4 v2, 0x0

    .restart local v2    # "p":I
    :goto_2
    if-ge v1, v0, :cond_5

    .line 190
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    .local v3, "c0":I
    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .local v4, "c1":I
    add-int/lit8 v5, v2, 0x2

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    .local v5, "c2":I
    add-int/lit8 v6, v2, 0x3

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    .line 191
    .local v6, "c3":I
    const-string v7, "bgr"

    invoke-virtual {p3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    move v8, v5

    goto :goto_3

    :cond_3
    move v8, v3

    .line 192
    .local v8, "rr":I
    :goto_3
    invoke-virtual {p3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    move v7, v3

    goto :goto_4

    :cond_4
    move v7, v5

    .line 193
    .local v7, "bb":I
    :goto_4
    shl-int/lit8 v10, v6, 0x18

    shl-int/lit8 v11, v8, 0x10

    or-int/2addr v10, v11

    shl-int/lit8 v11, v4, 0x8

    or-int/2addr v10, v11

    or-int/2addr v10, v7

    aput v10, v9, v1

    .line 189
    .end local v3    # "c0":I
    .end local v4    # "c1":I
    .end local v5    # "c2":I
    .end local v6    # "c3":I
    .end local v7    # "bb":I
    .end local v8    # "rr":I
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x4

    goto :goto_2

    .line 196
    .end local v1    # "i":I
    .end local v2    # "p":I
    :cond_5
    :goto_5
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 197
    .local v10, "bm":Landroid/graphics/Bitmap;
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, v10

    move-object v2, v9

    move v4, p1

    move v7, p1

    move v8, p2

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 198
    return-object v10
.end method

.method private static writeU32BE(Ljava/io/OutputStream;J)V
    .locals 2
    .param p0, "out"    # Ljava/io/OutputStream;
    .param p1, "v"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    const/16 v0, 0x18

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0x10

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0x8

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    long-to-int v0, p1

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    .line 320
    return-void
.end method

.method private static writeU32LE(Ljava/io/OutputStream;J)V
    .locals 2
    .param p0, "out"    # Ljava/io/OutputStream;
    .param p1, "v"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    long-to-int v0, p1

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0x8

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0x10

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0x18

    ushr-long v0, p1, v0

    long-to-int v0, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    .line 317
    return-void
.end method
