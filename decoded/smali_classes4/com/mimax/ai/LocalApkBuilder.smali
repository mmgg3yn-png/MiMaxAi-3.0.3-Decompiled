.class public final Lcom/mimax/ai/LocalApkBuilder;
.super Ljava/lang/Object;
.source "LocalApkBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    }
.end annotation


# static fields
.field private static final KEY_ALIAS:Ljava/lang/String; = "mimax-local-project-signing-v1"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBytes(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    .locals 1
    .param p0, "zip"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 227
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 228
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 229
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 230
    return-void
.end method

.method private static addFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    .locals 3
    .param p0, "zip"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 222
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-static {v0, p0}, Lcom/mimax/ai/LocalApkBuilder;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 223
    .end local v0    # "in":Ljava/io/InputStream;
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 224
    return-void

    .line 222
    .restart local v0    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method private static alignmentExtra(JLjava/lang/String;)[B
    .locals 9
    .param p0, "localHeaderOffset"    # J
    .param p2, "entryName"    # Ljava/lang/String;

    .line 200
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    .line 201
    .local v0, "nameLength":I
    const-wide/16 v1, 0x1e

    add-long/2addr v1, p0

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 202
    .local v1, "dataStartWithoutExtra":J
    const-wide/16 v3, 0x3

    and-long v5, v1, v3

    const-wide/16 v7, 0x4

    sub-long/2addr v7, v5

    and-long/2addr v3, v7

    long-to-int v3, v3

    .line 203
    .local v3, "padding":I
    if-nez v3, :cond_0

    const/4 v4, 0x0

    return-object v4

    .line 204
    :cond_0
    add-int/lit8 v4, v3, 0x4

    new-array v4, v4, [B

    .line 205
    .local v4, "extra":[B
    const/16 v5, 0x35

    const/4 v6, 0x0

    aput-byte v5, v4, v6

    const/4 v5, 0x1

    const/16 v7, -0x27

    aput-byte v7, v4, v5

    .line 206
    const/4 v5, 0x2

    int-to-byte v7, v3

    aput-byte v7, v4, v5

    const/4 v5, 0x3

    aput-byte v6, v4, v5

    .line 207
    return-object v4
.end method

.method public static build(Landroid/content/Context;Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 23
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "project"    # Ljava/io/File;
    .param p2, "html"    # Z
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "packageName"    # Ljava/lang/String;
    .param p5, "iconFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    if-eqz v1, :cond_25

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 48
    if-eqz v2, :cond_24

    const-string v0, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 50
    new-instance v0, Ljava/io/File;

    if-eqz p2, :cond_0

    const-string v4, "main.html"

    goto :goto_0

    :cond_0
    const-string v4, "main.py"

    :goto_0
    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 51
    .local v4, "main":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/Exception;

    if-eqz p2, :cond_1

    const-string v5, "\u0645\u0644\u0641 main.html \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    goto :goto_1

    :cond_1
    const-string v5, "\u0645\u0644\u0641 main.py \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    :goto_1
    invoke-direct {v0, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 53
    :cond_2
    if-eqz p2, :cond_3

    const-string v0, "local_runner_html.apk"

    goto :goto_2

    :cond_3
    const-string v0, "local_runner_python.apk"

    :goto_2
    move-object v5, v0

    .line 54
    .local v5, "runnerAsset":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v0, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .line 55
    .local v6, "template":Ljava/io/File;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    .line 56
    .local v7, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_16

    move-object v8, v0

    .line 57
    .local v8, "out":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-static {v7, v8}, Lcom/mimax/ai/LocalApkBuilder;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_13

    .line 58
    :try_start_2
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_16

    .end local v8    # "out":Ljava/io/FileOutputStream;
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 60
    .end local v7    # "in":Ljava/io/InputStream;
    :cond_4
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "mimax-local-unsigned.apk"

    invoke-direct {v0, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v7, v0

    .line 61
    .local v7, "unsigned":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/mimax/ai/LocalApkBuilder;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz p2, :cond_5

    const-string v10, "-html.apk"

    goto :goto_3

    :cond_5
    const-string v10, "-python.apk"

    :goto_3
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 62
    .local v8, "signed":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 63
    :cond_6
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 65
    :cond_7
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, v6}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    move-object v9, v0

    .line 66
    .local v9, "source":Ljava/util/zip/ZipFile;
    :try_start_3
    new-instance v0, Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v10}, Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_11

    move-object v10, v0

    .line 67
    .local v10, "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    :try_start_4
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v0, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_e

    move-object v11, v0

    .line 68
    .local v11, "output":Ljava/util/zip/ZipOutputStream;
    :try_start_5
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    move-object v12, v0

    .line 69
    .local v12, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    const/16 v0, 0x4000

    new-array v0, v0, [B

    move-object v13, v0

    .line 70
    .local v13, "buffer":[B
    :goto_4
    invoke-interface {v12}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    const-string v14, "assets/app-icon.png"

    const-string v15, "assets/python-source.js"

    move-object/from16 v16, v5

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .local v16, "runnerAsset":Ljava/lang/String;
    const-string v5, "assets/site/"

    move-object/from16 v17, v6

    .end local v6    # "template":Ljava/io/File;
    .local v17, "template":Ljava/io/File;
    const-string v6, "assets/app-config.json"

    move-object/from16 v18, v7

    .end local v7    # "unsigned":Ljava/io/File;
    .local v18, "unsigned":Ljava/io/File;
    if-eqz v0, :cond_16

    .line 71
    :try_start_6
    invoke-interface {v12}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    move-object/from16 v19, v0

    .line 72
    .local v19, "entry":Ljava/util/zip/ZipEntry;
    invoke-virtual/range {v19 .. v19}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    .line 73
    .local v20, "name":Ljava/lang/String;
    const-string v0, "META-INF/"

    move-object/from16 v7, v20

    .end local v20    # "name":Ljava/lang/String;
    .local v7, "name":Ljava/lang/String;
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 74
    invoke-virtual {v7, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 75
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    goto :goto_4

    .line 77
    :cond_8
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    .line 78
    .local v5, "copy":Ljava/util/zip/ZipEntry;
    const-string v0, "AndroidManifest.xml"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 80
    move-object/from16 v6, v19

    .end local v19    # "entry":Ljava/util/zip/ZipEntry;
    .local v6, "entry":Ljava/util/zip/ZipEntry;
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    move-object v14, v0

    .local v14, "in":Ljava/io/InputStream;
    :try_start_7
    invoke-static {v14}, Lcom/mimax/ai/LocalApkBuilder;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .local v0, "raw":[B
    if-eqz v14, :cond_9

    :try_start_8
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 81
    .end local v14    # "in":Ljava/io/InputStream;
    :cond_9
    nop

    .line 82
    if-eqz p3, :cond_b

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_b
    :goto_5
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    .line 81
    :goto_6
    invoke-static {v0, v2, v14}, Lcom/mimax/ai/BinaryManifestPatcher;->patch([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object v14

    .line 83
    .local v14, "patched":[B
    invoke-static {v11, v7, v14}, Lcom/mimax/ai/LocalApkBuilder;->addBytes(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 84
    .end local v0    # "raw":[B
    .end local v14    # "patched":[B
    move-object/from16 v19, v12

    goto/16 :goto_a

    .line 80
    .local v14, "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object v15, v0

    if-eqz v14, :cond_c

    :try_start_9
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-object/from16 v19, v12

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object/from16 v19, v12

    move-object v12, v0

    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .local v19, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :try_start_a
    invoke-virtual {v15, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    .end local v19    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_c
    move-object/from16 v19, v12

    .end local v4    # "main":Ljava/io/File;
    .end local v8    # "signed":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .end local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local v18    # "unsigned":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    .restart local v19    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_7
    throw v15

    .line 84
    .end local v6    # "entry":Ljava/util/zip/ZipEntry;
    .end local v14    # "in":Ljava/io/InputStream;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v8    # "signed":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .restart local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local v18    # "unsigned":Ljava/io/File;
    .local v19, "entry":Ljava/util/zip/ZipEntry;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :cond_d
    move-object/from16 v6, v19

    move-object/from16 v19, v12

    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v6    # "entry":Ljava/util/zip/ZipEntry;
    .local v19, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    const-string v0, "resources.arsc"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 86
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    move-object v12, v0

    .local v12, "in":Ljava/io/InputStream;
    :try_start_b
    invoke-static {v12}, Lcom/mimax/ai/LocalApkBuilder;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .restart local v0    # "raw":[B
    if-eqz v12, :cond_e

    :try_start_c
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 87
    .end local v12    # "in":Ljava/io/InputStream;
    :cond_e
    new-instance v12, Ljava/util/zip/CRC32;

    invoke-direct {v12}, Ljava/util/zip/CRC32;-><init>()V

    .line 88
    .local v12, "crc":Ljava/util/zip/CRC32;
    invoke-virtual {v12, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 89
    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 90
    array-length v14, v0

    int-to-long v14, v14

    invoke-virtual {v5, v14, v15}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 91
    array-length v14, v0

    int-to-long v14, v14

    invoke-virtual {v5, v14, v15}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 92
    invoke-virtual {v12}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v14

    invoke-virtual {v5, v14, v15}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 93
    invoke-virtual {v10}, Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;->getCount()J

    move-result-wide v14

    invoke-static {v14, v15, v7}, Lcom/mimax/ai/LocalApkBuilder;->alignmentExtra(JLjava/lang/String;)[B

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/util/zip/ZipEntry;->setExtra([B)V

    .line 94
    invoke-virtual {v11, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 95
    invoke-virtual {v11, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 96
    .end local v0    # "raw":[B
    .end local v12    # "crc":Ljava/util/zip/CRC32;
    goto :goto_a

    .line 86
    .local v12, "in":Ljava/io/InputStream;
    :catchall_2
    move-exception v0

    move-object v14, v0

    if-eqz v12, :cond_f

    :try_start_d
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object v15, v0

    :try_start_e
    invoke-virtual {v14, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "main":Ljava/io/File;
    .end local v8    # "signed":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .end local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local v18    # "unsigned":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    :cond_f
    :goto_8
    throw v14

    .line 97
    .end local v12    # "in":Ljava/io/InputStream;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v8    # "signed":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local v18    # "unsigned":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :cond_10
    invoke-virtual {v11, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 98
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    move-object v12, v0

    .line 100
    .restart local v12    # "in":Ljava/io/InputStream;
    :goto_9
    :try_start_f
    invoke-virtual {v12, v13}, Ljava/io/InputStream;->read([B)I

    move-result v0

    move v14, v0

    .local v14, "n":I
    const/4 v15, -0x1

    if-eq v0, v15, :cond_11

    const/4 v0, 0x0

    invoke-virtual {v11, v13, v0, v14}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_9

    .line 101
    .end local v14    # "n":I
    :cond_11
    if-eqz v12, :cond_12

    :try_start_10
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 103
    .end local v12    # "in":Ljava/io/InputStream;
    :cond_12
    :goto_a
    invoke-virtual {v11}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 104
    .end local v5    # "copy":Ljava/util/zip/ZipEntry;
    .end local v6    # "entry":Ljava/util/zip/ZipEntry;
    .end local v7    # "name":Ljava/lang/String;
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    move-object/from16 v12, v19

    goto/16 :goto_4

    .line 98
    .restart local v5    # "copy":Ljava/util/zip/ZipEntry;
    .restart local v6    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v7    # "name":Ljava/lang/String;
    .restart local v12    # "in":Ljava/io/InputStream;
    :catchall_4
    move-exception v0

    move-object v14, v0

    if-eqz v12, :cond_13

    :try_start_11
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object v15, v0

    :try_start_12
    invoke-virtual {v14, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "main":Ljava/io/File;
    .end local v8    # "signed":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .end local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local v18    # "unsigned":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    :cond_13
    :goto_b
    throw v14
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    .line 74
    .end local v5    # "copy":Ljava/util/zip/ZipEntry;
    .end local v6    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v8    # "signed":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .local v12, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local v18    # "unsigned":Ljava/io/File;
    .local v19, "entry":Ljava/util/zip/ZipEntry;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :cond_14
    move-object/from16 v6, v19

    move-object/from16 v19, v12

    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v6    # "entry":Ljava/util/zip/ZipEntry;
    .local v19, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    goto/16 :goto_4

    .line 73
    .end local v6    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .local v19, "entry":Ljava/util/zip/ZipEntry;
    :cond_15
    move-object/from16 v6, v19

    move-object/from16 v19, v12

    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v6    # "entry":Ljava/util/zip/ZipEntry;
    .local v19, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    goto/16 :goto_4

    .line 65
    .end local v6    # "entry":Ljava/util/zip/ZipEntry;
    .end local v7    # "name":Ljava/lang/String;
    .end local v13    # "buffer":[B
    .end local v19    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :catchall_6
    move-exception v0

    move-object/from16 v1, p0

    move-object v3, v0

    move-object/from16 v2, v18

    goto/16 :goto_12

    .line 106
    .restart local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v13    # "buffer":[B
    :cond_16
    move-object/from16 v19, v12

    const/4 v0, 0x0

    .end local v12    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v19    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :try_start_13
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 107
    .local v7, "config":Lorg/json/JSONObject;
    const-string v12, "type"
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    if-eqz p2, :cond_17

    :try_start_14
    const-string v20, "html"
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    goto :goto_c

    :cond_17
    :try_start_15
    const-string v20, "python"

    :goto_c
    move-object/from16 v0, v20

    invoke-virtual {v7, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 108
    const-string v0, "title"
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    if-nez p3, :cond_18

    :try_start_16
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    goto :goto_d

    :cond_18
    move-object/from16 v12, p3

    :goto_d
    :try_start_17
    invoke-virtual {v7, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    const-string v0, "package"

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 110
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v11, v6, v0}, Lcom/mimax/ai/LocalApkBuilder;->addBytes(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    .line 112
    if-eqz v3, :cond_19

    :try_start_18
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {v11, v14, v3}, Lcom/mimax/ai/LocalApkBuilder;->addFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V

    .line 114
    :cond_19
    if-eqz p2, :cond_1d

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 116
    .local v0, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-static {v1, v0}, Lcom/mimax/ai/LocalApkBuilder;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 117
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1a
    :goto_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/io/File;

    .line 118
    .local v12, "file":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v14

    invoke-virtual {v12}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v14

    invoke-virtual {v14}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v14

    .line 119
    .local v14, "relative":Ljava/lang/String;
    if-eqz v14, :cond_1a

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1a

    const-string v15, "../"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1b

    goto :goto_e

    .line 120
    :cond_1b
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v11, v15, v12}, Lcom/mimax/ai/LocalApkBuilder;->addFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_6

    .line 121
    .end local v12    # "file":Ljava/io/File;
    .end local v14    # "relative":Ljava/lang/String;
    goto :goto_e

    .line 122
    .end local v0    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    :cond_1c
    goto/16 :goto_11

    .line 123
    :cond_1d
    const/high16 v0, 0x200000

    :try_start_19
    invoke-static {v4, v0}, Lcom/mimax/ai/LocalApkBuilder;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 124
    .local v0, "sourceCode":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    const-string v6, "requirements.txt"

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 125
    .local v5, "requirements":Ljava/io/File;
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 126
    .local v6, "reqs":Lorg/json/JSONArray;
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v12
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    if-eqz v12, :cond_21

    .line 127
    const/high16 v12, 0x10000

    :try_start_1a
    invoke-static {v5, v12}, Lcom/mimax/ai/LocalApkBuilder;->readText(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v12

    const-string v14, "\\r?\\n"

    invoke-virtual {v12, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 128
    .local v12, "lines":[Ljava/lang/String;
    array-length v14, v12

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v14, :cond_21

    aget-object v20, v12, v1

    .line 129
    .local v20, "raw":Ljava/lang/String;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v22, v21

    .line 130
    .local v22, "line":Ljava/lang/String;
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-nez v21, :cond_1f

    const-string v2, "#"

    move-object/from16 v3, v22

    .end local v22    # "line":Ljava/lang/String;
    .local v3, "line":Ljava/lang/String;
    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "-"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_10

    .line 131
    :cond_1e
    const-string v2, "[A-Za-z0-9_.-]+([<>=!~].*)?"

    invoke-virtual {v3, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_6

    goto :goto_10

    .line 130
    .end local v3    # "line":Ljava/lang/String;
    .restart local v22    # "line":Ljava/lang/String;
    :cond_1f
    move-object/from16 v3, v22

    .line 128
    .end local v20    # "raw":Ljava/lang/String;
    .end local v22    # "line":Ljava/lang/String;
    :cond_20
    :goto_10
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    goto :goto_f

    .line 134
    .end local v12    # "lines":[Ljava/lang/String;
    :cond_21
    :try_start_1b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.MIMAX_PYTHON_SOURCE="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";window.MIMAX_PYTHON_REQUIREMENTS="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 135
    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 136
    .local v1, "js":Ljava/lang/String;
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v11, v15, v2}, Lcom/mimax/ai/LocalApkBuilder;->addBytes(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_a

    .line 138
    .end local v0    # "sourceCode":Ljava/lang/String;
    .end local v1    # "js":Ljava/lang/String;
    .end local v5    # "requirements":Ljava/io/File;
    .end local v6    # "reqs":Lorg/json/JSONArray;
    .end local v7    # "config":Lorg/json/JSONObject;
    .end local v13    # "buffer":[B
    .end local v19    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_11
    :try_start_1c
    invoke-virtual {v11}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_9

    .end local v11    # "output":Ljava/util/zip/ZipOutputStream;
    :try_start_1d
    invoke-virtual {v10}, Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_8

    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V

    .line 141
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    move-object/from16 v1, p0

    move-object/from16 v2, v18

    .end local v18    # "unsigned":Ljava/io/File;
    .local v2, "unsigned":Ljava/io/File;
    :try_start_1e
    invoke-static {v1, v2, v8}, Lcom/mimax/ai/LocalApkBuilder;->sign(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_7

    .line 143
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 144
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 145
    nop

    .line 146
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v9, 0x1000

    cmp-long v0, v5, v9

    if-ltz v0, :cond_22

    .line 147
    return-object v8

    .line 146
    :cond_22
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u0645\u0644\u0641 APK \u0627\u0644\u0646\u0627\u062a\u062c \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :catchall_7
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 144
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 145
    throw v3

    .line 65
    .end local v2    # "unsigned":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v18    # "unsigned":Ljava/io/File;
    :catchall_8
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    move-object v3, v0

    .end local v18    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    goto :goto_16

    .end local v2    # "unsigned":Ljava/io/File;
    .restart local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v18    # "unsigned":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    move-object v3, v0

    .end local v18    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    goto :goto_14

    .end local v2    # "unsigned":Ljava/io/File;
    .restart local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .restart local v18    # "unsigned":Ljava/io/File;
    :catchall_a
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    move-object v3, v0

    .end local v18    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    goto :goto_12

    .end local v2    # "unsigned":Ljava/io/File;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .local v5, "runnerAsset":Ljava/lang/String;
    .local v6, "template":Ljava/io/File;
    .local v7, "unsigned":Ljava/io/File;
    :catchall_b
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v2, v7

    move-object v3, v0

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .end local v6    # "template":Ljava/io/File;
    .end local v7    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    :goto_12
    :try_start_1f
    invoke-virtual {v11}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_c

    goto :goto_13

    :catchall_c
    move-exception v0

    move-object v5, v0

    :try_start_20
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "unsigned":Ljava/io/File;
    .end local v4    # "main":Ljava/io/File;
    .end local v8    # "signed":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    :goto_13
    throw v3
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_d

    .end local v11    # "output":Ljava/util/zip/ZipOutputStream;
    .restart local v2    # "unsigned":Ljava/io/File;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v8    # "signed":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :catchall_d
    move-exception v0

    move-object v3, v0

    goto :goto_14

    .end local v2    # "unsigned":Ljava/io/File;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .restart local v5    # "runnerAsset":Ljava/lang/String;
    .restart local v6    # "template":Ljava/io/File;
    .restart local v7    # "unsigned":Ljava/io/File;
    :catchall_e
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v2, v7

    move-object v3, v0

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .end local v6    # "template":Ljava/io/File;
    .end local v7    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    :goto_14
    :try_start_21
    invoke-virtual {v10}, Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_f

    goto :goto_15

    :catchall_f
    move-exception v0

    move-object v5, v0

    :try_start_22
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "unsigned":Ljava/io/File;
    .end local v4    # "main":Ljava/io/File;
    .end local v8    # "signed":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    :goto_15
    throw v3
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_10

    .end local v10    # "counted":Lcom/mimax/ai/LocalApkBuilder$CountingOutputStream;
    .restart local v2    # "unsigned":Ljava/io/File;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v8    # "signed":Ljava/io/File;
    .restart local v9    # "source":Ljava/util/zip/ZipFile;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :catchall_10
    move-exception v0

    move-object v3, v0

    goto :goto_16

    .end local v2    # "unsigned":Ljava/io/File;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .restart local v5    # "runnerAsset":Ljava/lang/String;
    .restart local v6    # "template":Ljava/io/File;
    .restart local v7    # "unsigned":Ljava/io/File;
    :catchall_11
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v2, v7

    move-object v3, v0

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .end local v6    # "template":Ljava/io/File;
    .end local v7    # "unsigned":Ljava/io/File;
    .restart local v2    # "unsigned":Ljava/io/File;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    :goto_16
    :try_start_23
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_12

    goto :goto_17

    :catchall_12
    move-exception v0

    move-object v5, v0

    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v3

    .line 55
    .end local v2    # "unsigned":Ljava/io/File;
    .end local v9    # "source":Ljava/util/zip/ZipFile;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .restart local v5    # "runnerAsset":Ljava/lang/String;
    .restart local v6    # "template":Ljava/io/File;
    .local v7, "in":Ljava/io/InputStream;
    .local v8, "out":Ljava/io/FileOutputStream;
    :catchall_13
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v2, v0

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .end local v6    # "template":Ljava/io/File;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    :try_start_24
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception v0

    move-object v3, v0

    :try_start_25
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "main":Ljava/io/File;
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "html":Z
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "iconFile":Ljava/io/File;
    :goto_18
    throw v2
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_15

    .end local v8    # "out":Ljava/io/FileOutputStream;
    .restart local v4    # "main":Ljava/io/File;
    .restart local v7    # "in":Ljava/io/InputStream;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "html":Z
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "iconFile":Ljava/io/File;
    :catchall_15
    move-exception v0

    move-object v2, v0

    goto :goto_19

    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    .restart local v5    # "runnerAsset":Ljava/lang/String;
    .restart local v6    # "template":Ljava/io/File;
    :catchall_16
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v2, v0

    .end local v5    # "runnerAsset":Ljava/lang/String;
    .end local v6    # "template":Ljava/io/File;
    .restart local v16    # "runnerAsset":Ljava/lang/String;
    .restart local v17    # "template":Ljava/io/File;
    :goto_19
    if-eqz v7, :cond_23

    :try_start_26
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_17

    goto :goto_1a

    :catchall_17
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    :goto_1a
    throw v2

    .line 48
    .end local v4    # "main":Ljava/io/File;
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v16    # "runnerAsset":Ljava/lang/String;
    .end local v17    # "template":Ljava/io/File;
    :cond_24
    move-object/from16 v1, p0

    .line 49
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :cond_25
    move-object/from16 v1, p0

    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static collect(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 5
    .param p0, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 233
    .local p1, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 234
    .local v0, "children":[Ljava/io/File;
    if-nez v0, :cond_0

    return-void

    .line 235
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 236
    .local v3, "child":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v3, p1}, Lcom/mimax/ai/LocalApkBuilder;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    goto :goto_1

    .line 237
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    .end local v3    # "child":Ljava/io/File;
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 239
    :cond_3
    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 251
    .local v0, "buffer":[B
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    move v2, v1

    .local v2, "n":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 252
    :cond_0
    return-void
.end method

.method private static ensureSigningKey()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 171
    .local v1, "store":Ljava/security/KeyStore;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 172
    const-string v2, "mimax-local-project-signing-v1"

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 173
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 174
    .local v3, "now":J
    const-string v5, "RSA"

    invoke-static {v5, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v0

    .line 175
    .local v0, "generator":Ljava/security/KeyPairGenerator;
    new-instance v5, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/16 v6, 0xc

    invoke-direct {v5, v2, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 177
    const/16 v2, 0x800

    invoke-virtual {v5, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "SHA-256"

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-string v6, "SHA-512"

    const/4 v8, 0x1

    aput-object v6, v5, v8

    .line 178
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    new-array v5, v8, [Ljava/lang/String;

    const-string v6, "PKCS1"

    aput-object v6, v5, v7

    .line 179
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setSignaturePaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    new-instance v5, Ljavax/security/auth/x500/X500Principal;

    const-string v6, "CN=MiMax Local Project"

    invoke-direct {v5, v6}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateSubject(Ljavax/security/auth/x500/X500Principal;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    sget-object v5, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    .line 181
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateSerialNumber(Ljava/math/BigInteger;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    new-instance v5, Ljava/util/Date;

    const-wide/32 v6, 0x5265c00

    sub-long v6, v3, v6

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 182
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateNotBefore(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    new-instance v5, Ljava/util/Date;

    const-wide v6, 0x496cebb800L

    add-long/2addr v6, v3

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 183
    invoke-virtual {v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateNotAfter(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 184
    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    .line 185
    .local v2, "spec":Landroid/security/keystore/KeyGenParameterSpec;
    invoke-virtual {v0, v2}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 186
    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 187
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 2
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 191
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    invoke-static {p0, v0}, Lcom/mimax/ai/LocalApkBuilder;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 192
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    return-object v1
.end method

.method private static readText(Ljava/io/File;I)Ljava/lang/String;
    .locals 4
    .param p0, "file"    # Ljava/io/File;
    .param p1, "maxBytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 243
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 244
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v1, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-static {v1, v0}, Lcom/mimax/ai/LocalApkBuilder;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 245
    .end local v1    # "in":Ljava/io/InputStream;
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 244
    .restart local v1    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2

    .line 242
    .end local v0    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "in":Ljava/io/InputStream;
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static safeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "value"    # Ljava/lang/String;

    .line 255
    const-string v0, "project"

    if-nez p0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^a-z0-9_-]"

    const-string v3, "_"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 256
    .local v1, "safe":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    return-object v0
.end method

.method private static sign(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "input"    # Ljava/io/File;
    .param p2, "output"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    invoke-static {}, Lcom/mimax/ai/LocalApkBuilder;->ensureSigningKey()V

    .line 152
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    .line 153
    .local v0, "store":Ljava/security/KeyStore;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 154
    const-string v2, "mimax-local-project-signing-v1"

    invoke-virtual {v0, v2, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    check-cast v1, Ljava/security/PrivateKey;

    .line 155
    .local v1, "key":Ljava/security/PrivateKey;
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v2

    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 156
    .local v2, "cert":Ljava/security/cert/X509Certificate;
    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    .line 157
    new-instance v3, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;

    .line 158
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v5, "mimax-local"

    invoke-direct {v3, v5, v1, v4}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;-><init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;)V

    invoke-virtual {v3}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->build()Lcom/android/apksig/ApkSigner$SignerConfig;

    move-result-object v3

    .line 159
    .local v3, "signer":Lcom/android/apksig/ApkSigner$SignerConfig;
    new-instance v4, Lcom/android/apksig/ApkSigner$Builder;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/android/apksig/ApkSigner$Builder;-><init>(Ljava/util/List;)V

    .line 160
    invoke-virtual {v4, p1}, Lcom/android/apksig/ApkSigner$Builder;->setInputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object v4

    .line 161
    invoke-virtual {v4, p2}, Lcom/android/apksig/ApkSigner$Builder;->setOutputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object v4

    .line 162
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/android/apksig/ApkSigner$Builder;->setV1SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object v4

    .line 163
    invoke-virtual {v4, v5}, Lcom/android/apksig/ApkSigner$Builder;->setV2SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object v4

    .line 164
    invoke-virtual {v4, v5}, Lcom/android/apksig/ApkSigner$Builder;->setV3SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object v4

    .line 165
    invoke-virtual {v4}, Lcom/android/apksig/ApkSigner$Builder;->build()Lcom/android/apksig/ApkSigner;

    move-result-object v4

    .line 166
    invoke-virtual {v4}, Lcom/android/apksig/ApkSigner;->sign()V

    .line 167
    return-void

    .line 156
    .end local v3    # "signer":Lcom/android/apksig/ApkSigner$SignerConfig;
    :cond_0
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u062a\u0639\u0630\u0631 \u062a\u062c\u0647\u064a\u0632 \u0645\u0641\u062a\u0627\u062d \u062a\u0648\u0642\u064a\u0639 APK \u0627\u0644\u0645\u062d\u0644\u064a"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method
