.class public final Lcom/mimax/ai/engine/Tools;
.super Ljava/lang/Object;
.source "Tools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Tools$Item;
    }
.end annotation


# instance fields
.field public final root:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "root"    # Ljava/io/File;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    .line 23
    new-instance v0, Ljava/io/File;

    const-string v1, "bin"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 24
    new-instance v0, Ljava/io/File;

    const-string v1, "pkg"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 25
    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "n"    # Ljava/lang/String;

    .line 53
    const-string v0, "[^A-Za-z0-9._+-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    .local v0, "s":Ljava/lang/String;
    :goto_0
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 56
    return-object v0

    .line 55
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u0627\u0633\u0645 \u0627\u0644\u0623\u062f\u0627\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static deleteRec(Ljava/io/File;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;

    .line 205
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 206
    .local v0, "l":[Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v1

    if-nez v1, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .local v3, "x":Ljava/io/File;
    invoke-static {v3}, Lcom/mimax/ai/engine/Tools;->deleteRec(Ljava/io/File;)V

    .end local v3    # "x":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 208
    return-void
.end method

.method public static elfArch(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    const/16 v0, 0x14

    invoke-static {p0, v0}, Lcom/mimax/ai/engine/Tools;->head(Ljava/io/File;I)[B

    move-result-object v1

    .line 90
    .local v1, "h":[B
    array-length v2, v1

    const/4 v3, 0x0

    if-ge v2, v0, :cond_0

    return-object v3

    .line 91
    :cond_0
    const/16 v0, 0x12

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0x13

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    .line 92
    .local v0, "m":I
    sparse-switch v0, :sswitch_data_0

    .line 97
    return-object v3

    .line 94
    :sswitch_0
    const-string v2, "arm64-v8a"

    return-object v2

    .line 95
    :sswitch_1
    const-string v2, "x86_64"

    return-object v2

    .line 93
    :sswitch_2
    const-string v2, "armeabi-v7a"

    return-object v2

    .line 96
    :sswitch_3
    const-string v2, "x86"

    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_3
        0x28 -> :sswitch_2
        0x3e -> :sswitch_1
        0xb7 -> :sswitch_0
    .end sparse-switch
.end method

.method static head(Ljava/io/File;I)[B
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .param p1, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 61
    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    new-array v1, p1, [B

    .line 62
    .local v1, "b":[B
    const/4 v2, 0x0

    .line 63
    .local v2, "o":I
    :goto_0
    if-ge v2, p1, :cond_0

    sub-int v3, p1, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    move v4, v3

    .local v4, "r":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .line 64
    .end local v4    # "r":I
    :cond_0
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 64
    return-object v3

    .line 60
    .end local v1    # "b":[B
    .end local v2    # "o":I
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

.method public static kindOf(Ljava/io/File;)Ljava/lang/String;
    .locals 12
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    const-string v0, "gz"

    const/16 v1, 0x200

    invoke-static {p0, v1}, Lcom/mimax/ai/engine/Tools;->head(Ljava/io/File;I)[B

    move-result-object v2

    .line 71
    .local v2, "h":[B
    array-length v3, v2

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x4

    if-lt v3, v8, :cond_0

    aget-byte v3, v2, v6

    const/16 v9, 0x7f

    if-ne v3, v9, :cond_0

    aget-byte v3, v2, v5

    const/16 v9, 0x45

    if-ne v3, v9, :cond_0

    aget-byte v3, v2, v7

    const/16 v9, 0x4c

    if-ne v3, v9, :cond_0

    aget-byte v3, v2, v4

    const/16 v9, 0x46

    if-ne v3, v9, :cond_0

    const-string v0, "elf"

    return-object v0

    .line 72
    :cond_0
    array-length v3, v2

    if-lt v3, v7, :cond_1

    aget-byte v3, v2, v6

    const/16 v9, 0x23

    if-ne v3, v9, :cond_1

    aget-byte v3, v2, v5

    const/16 v9, 0x21

    if-ne v3, v9, :cond_1

    const-string v0, "script"

    return-object v0

    .line 73
    :cond_1
    array-length v3, v2

    const/4 v9, 0x5

    if-lt v3, v8, :cond_3

    aget-byte v3, v2, v6

    const/16 v8, 0x50

    if-ne v3, v8, :cond_3

    aget-byte v3, v2, v5

    const/16 v8, 0x4b

    if-ne v3, v8, :cond_3

    aget-byte v3, v2, v7

    if-eq v3, v4, :cond_2

    aget-byte v3, v2, v7

    if-ne v3, v9, :cond_3

    :cond_2
    const-string v0, "zip"

    return-object v0

    .line 74
    :cond_3
    array-length v3, v2

    const-string v4, "ustar"

    const/16 v8, 0x101

    const/16 v10, 0x106

    if-lt v3, v10, :cond_4

    new-instance v3, Ljava/lang/String;

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v8, v9, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v0, "tar"

    return-object v0

    .line 75
    :cond_4
    array-length v3, v2

    if-lt v3, v7, :cond_7

    aget-byte v3, v2, v6

    and-int/lit16 v3, v3, 0xff

    const/16 v6, 0x1f

    if-ne v3, v6, :cond_7

    aget-byte v3, v2, v5

    and-int/lit16 v3, v3, 0xff

    const/16 v5, 0x8b

    if-ne v3, v5, :cond_7

    .line 76
    :try_start_0
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v5}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    .local v3, "g":Ljava/io/InputStream;
    :try_start_1
    new-array v5, v1, [B

    .line 78
    .local v5, "t":[B
    const/4 v6, 0x0

    .line 79
    .local v6, "o":I
    :goto_0
    if-ge v6, v1, :cond_5

    rsub-int v7, v6, 0x200

    invoke-virtual {v3, v5, v6, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    move v11, v7

    .local v11, "r":I
    if-lez v7, :cond_5

    add-int/2addr v6, v11

    goto :goto_0

    .line 80
    .end local v11    # "r":I
    :cond_5
    if-lt v6, v10, :cond_6

    new-instance v1, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v5, v8, v9, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "targz"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 80
    return-object v1

    .line 81
    .end local v5    # "t":[B
    .end local v6    # "o":I
    :cond_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 82
    .end local v3    # "g":Ljava/io/InputStream;
    return-object v0

    .line 76
    .restart local v3    # "g":Ljava/io/InputStream;
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "h":[B
    .end local p0    # "f":Ljava/io/File;
    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 81
    .end local v3    # "g":Ljava/io/InputStream;
    .restart local v2    # "h":[B
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    return-object v0

    .line 84
    .end local v1    # "e":Ljava/io/IOException;
    :cond_7
    const-string v0, "unknown"

    return-object v0
.end method

.method static synthetic lambda$installFile$0(Ljava/lang/String;Lcom/mimax/ai/engine/Tools$Item;)Z
    .locals 1
    .param p0, "nm"    # Ljava/lang/String;
    .param p1, "i"    # Lcom/mimax/ai/engine/Tools$Item;

    .line 150
    iget-object v0, p1, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static sanitizeFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "n"    # Ljava/lang/String;

    .line 103
    const-string v0, "[^A-Za-z0-9._+-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static shPath()Ljava/lang/String;
    .locals 2

    .line 101
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/bin/sh"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "/bin/sh"

    :goto_0
    return-object v1
.end method


# virtual methods
.method public bin()Ljava/io/File;
    .locals 3

    .line 27
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    const-string v2, "bin"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public installFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/lang/String;
    .locals 16
    .param p1, "f"    # Ljava/io/File;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "source"    # Ljava/lang/String;
    .param p4, "abis"    # [Ljava/lang/String;
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    invoke-static/range {p2 .. p2}, Lcom/mimax/ai/engine/Tools;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 108
    .local v11, "nm":Ljava/lang/String;
    invoke-static/range {p1 .. p1}, Lcom/mimax/ai/engine/Tools;->kindOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    .line 109
    .local v12, "kind":Ljava/lang/String;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v0

    .line 111
    .local v13, "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "targz"

    const-string v2, "zip"

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_1
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_2
    const-string v0, "tar"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_3
    const-string v0, "elf"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_4
    const-string v0, "gz"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_5
    const-string v0, "script"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    const-string v5, ", "

    const-string v6, "\u00bb"

    packed-switch v0, :pswitch_data_0

    .line 147
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0646\u0648\u0639 \u0627\u0644\u0645\u0644\u0641 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645: \u0644\u064a\u0633 ELF \u0648\u0644\u0627 \u0633\u0643\u0631\u0628\u062a \u0648\u0644\u0627 zip/tar.gz"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :pswitch_0
    new-instance v0, Ljava/io/File;

    iget-object v3, v7, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "pkg/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 137
    .local v0, "dst":Ljava/io/File;
    invoke-static {v0}, Lcom/mimax/ai/engine/Tools;->deleteRec(Ljava/io/File;)V

    .line 138
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 139
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    invoke-static {v8, v0, v1, v1, v10}, Lcom/mimax/ai/engine/Archives;->extract(Ljava/io/File;Ljava/io/File;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Archives$Report;

    goto :goto_2

    .line 140
    :cond_1
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v8, v1, v0, v10}, Lcom/mimax/ai/engine/Archives;->extractTar(Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)I

    .line 141
    :goto_2
    invoke-virtual {v7, v0, v13, v9}, Lcom/mimax/ai/engine/Tools;->link(Ljava/io/File;Ljava/util/List;[Ljava/lang/String;)V

    .line 142
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u064f\u0643\u0651\u062a \u0627\u0644\u062d\u0632\u0645\u0629 \u0641\u064a pkg/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0644\u0643\u0646 \u0644\u0645 \u0623\u062c\u062f \u0645\u0644\u0641\u0627\u062a \u062a\u0646\u0641\u064a\u0630\u064a\u0629 \u0641\u064a bin/ \u0623\u0648 ELF"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 143
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062d\u0632\u0645\u0629 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00bb \u0648\u0623\u0636\u064a\u0641\u062a \u0627\u0644\u0623\u0648\u0627\u0645\u0631: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v5, v13}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    nop

    .line 144
    .local v1, "summary":Ljava/lang/String;
    goto/16 :goto_6

    .line 132
    .end local v0    # "dst":Ljava/io/File;
    .end local v1    # "summary":Ljava/lang/String;
    :pswitch_1
    new-instance v0, Ljava/io/File;

    iget-object v1, v7, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tmp_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v14, v0

    .line 133
    .local v14, "tmp":Ljava/io/File;
    :try_start_0
    invoke-static {v8, v14, v10}, Lcom/mimax/ai/engine/Archives;->gunzip(Ljava/io/File;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    move-object/from16 v1, p0

    move-object v2, v14

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/mimax/ai/engine/Tools;->installFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    throw v0

    .line 124
    .end local v14    # "tmp":Ljava/io/File;
    :pswitch_2
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Tools;->bin()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 125
    .restart local v0    # "dst":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v5, v4, [Ljava/nio/file/CopyOption;

    sget-object v14, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v14, v5, v3

    invoke-static {v1, v2, v5}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 126
    invoke-virtual {v0, v4, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 127
    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0633\u0643\u0631\u0628\u062a \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 129
    .restart local v1    # "summary":Ljava/lang/String;
    goto/16 :goto_6

    .line 113
    .end local v0    # "dst":Ljava/io/File;
    .end local v1    # "summary":Ljava/lang/String;
    :pswitch_3
    invoke-static/range {p1 .. p1}, Lcom/mimax/ai/engine/Tools;->elfArch(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 114
    .local v0, "arch":Ljava/lang/String;
    if-eqz v0, :cond_4

    if-eqz v9, :cond_4

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_4

    .line 115
    :cond_3
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0644\u0645\u0644\u0641 \u0645\u0628\u0646\u064a \u0644\u0645\u0639\u0645\u0627\u0631\u064a\u0629 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0648\u0627\u0644\u062c\u0647\u0627\u0632 \u064a\u062f\u0639\u0645: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v5, v9}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 116
    :cond_4
    :goto_4
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Tools;->bin()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 117
    .local v1, "dst":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    new-array v14, v4, [Ljava/nio/file/CopyOption;

    sget-object v15, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v15, v14, v3

    invoke-static {v2, v5, v14}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 118
    invoke-virtual {v1, v4, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 119
    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u062a\u0646\u0641\u064a\u0630\u064a \u00ab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v0, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_5
    const-string v3, ""

    :goto_5
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 121
    .local v2, "summary":Ljava/lang/String;
    move-object v1, v2

    .line 149
    .end local v0    # "arch":Ljava/lang/String;
    .end local v2    # "summary":Ljava/lang/String;
    .local v1, "summary":Ljava/lang/String;
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Tools;->list()Ljava/util/List;

    move-result-object v0

    .line 150
    .local v0, "all":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Tools$Item;>;"
    new-instance v2, Lcom/mimax/ai/engine/Tools$$ExternalSyntheticLambda0;

    invoke-direct {v2, v11}, Lcom/mimax/ai/engine/Tools$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 151
    new-instance v2, Lcom/mimax/ai/engine/Tools$Item;

    invoke-direct {v2}, Lcom/mimax/ai/engine/Tools$Item;-><init>()V

    .line 152
    .local v2, "it":Lcom/mimax/ai/engine/Tools$Item;
    iput-object v11, v2, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    if-nez p3, :cond_6

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_6
    move-object/from16 v3, p3

    :goto_7
    iput-object v3, v2, Lcom/mimax/ai/engine/Tools$Item;->source:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/mimax/ai/engine/Tools$Item;->time:J

    const-string v3, ","

    invoke-static {v3, v13}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/mimax/ai/engine/Tools$Item;->files:Ljava/lang/String;

    .line 153
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    invoke-virtual {v7, v0}, Lcom/mimax/ai/engine/Tools;->save(Ljava/util/List;)V

    .line 155
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x361a2f35 -> :sswitch_5
        0xcf3 -> :sswitch_4
        0x1889f -> :sswitch_3
        0x1bfa5 -> :sswitch_2
        0x1d721 -> :sswitch_1
        0x6907758 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public installUrl(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/lang/String;
    .locals 8
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "abis"    # [Ljava/lang/String;
    .param p4, "o"    # Lcom/mimax/ai/engine/Fetch$Opts;
    .param p5, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p6, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-static {p1, p4}, Lcom/mimax/ai/engine/Fetch;->probe(Ljava/lang/String;Lcom/mimax/ai/engine/Fetch$Opts;)Lcom/mimax/ai/engine/Fetch$Info;

    move-result-object v0

    .line 182
    .local v0, "info":Lcom/mimax/ai/engine/Fetch$Info;
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/mimax/ai/engine/Fetch$Info;->name:Ljava/lang/String;

    const-string v2, "(?i)\\.(tar\\.gz|tgz|zip|gz|tar|bin|exe)$"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v4, v1

    .line 183
    .local v4, "nm":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dl_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 185
    .local v1, "tmp":Ljava/io/File;
    :try_start_0
    invoke-static {p1, v1, p4, p5, p6}, Lcom/mimax/ai/engine/Fetch;->download(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Fetch$Opts;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/io/File;

    .line 186
    move-object v2, p0

    move-object v3, v1

    move-object v5, p1

    move-object v6, p3

    move-object v7, p6

    invoke-virtual/range {v2 .. v7}, Lcom/mimax/ai/engine/Tools;->installFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    invoke-static {v1}, Lcom/mimax/ai/engine/Fetch;->discard(Ljava/io/File;)V

    .line 189
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 186
    return-object v2

    .line 188
    :catchall_0
    move-exception v2

    invoke-static {v1}, Lcom/mimax/ai/engine/Fetch;->discard(Ljava/io/File;)V

    .line 189
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 190
    throw v2
.end method

.method link(Ljava/io/File;Ljava/util/List;[Ljava/lang/String;)V
    .locals 16
    .param p1, "dir"    # Ljava/io/File;
    .param p3, "abis"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    .local p2, "files":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 160
    .local v2, "l":[Ljava/io/File;
    if-nez v2, :cond_0

    return-void

    .line 161
    :cond_0
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_8

    aget-object v6, v2, v5

    .line 162
    .local v6, "x":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    invoke-static {v7}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object/from16 v7, p0

    goto/16 :goto_3

    .line 163
    :cond_1
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    move-object/from16 v7, p0

    invoke-virtual {v7, v6, v0, v1}, Lcom/mimax/ai/engine/Tools;->link(Ljava/io/File;Ljava/util/List;[Ljava/lang/String;)V

    goto/16 :goto_3

    .line 164
    :cond_2
    move-object/from16 v7, p0

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 165
    .local v8, "pn":Ljava/lang/String;
    const-string v9, "bin"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_4

    const-string v9, "sbin"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    move v9, v4

    goto :goto_2

    :cond_4
    :goto_1
    move v9, v10

    .line 166
    .local v9, "inBin":Z
    :goto_2
    const-string v11, "elf"

    invoke-static {v6}, Lcom/mimax/ai/engine/Tools;->kindOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    .line 167
    .local v11, "elf":Z
    if-nez v9, :cond_5

    if-nez v11, :cond_5

    goto/16 :goto_3

    .line 168
    :cond_5
    if-eqz v11, :cond_6

    invoke-static {v6}, Lcom/mimax/ai/engine/Tools;->elfArch(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    .local v12, "a":Ljava/lang/String;
    if-eqz v12, :cond_6

    if-eqz v1, :cond_6

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    goto :goto_3

    .line 169
    .end local v12    # "a":Ljava/lang/String;
    :cond_6
    invoke-virtual {v6, v10, v4}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 170
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mimax/ai/engine/Tools;->sanitizeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 171
    .local v12, "nm":Ljava/lang/String;
    new-instance v13, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Tools;->bin()Ljava/io/File;

    move-result-object v14

    invoke-direct {v13, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 172
    .local v13, "lk":Ljava/io/File;
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 174
    invoke-virtual {v13}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "#!"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {}, Lcom/mimax/ai/engine/Tools;->shPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v15, "\nexec \""

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    const-string v4, "\""

    const-string v1, "\\\""

    invoke-virtual {v15, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\" \"$@\"\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const/4 v4, 0x0

    new-array v10, v4, [Ljava/nio/file/OpenOption;

    invoke-static {v14, v1, v10}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 175
    const/4 v1, 0x1

    invoke-virtual {v13, v1, v4}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 176
    invoke-interface {v0, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    .end local v6    # "x":Ljava/io/File;
    .end local v8    # "pn":Ljava/lang/String;
    .end local v9    # "inBin":Z
    .end local v11    # "elf":Z
    .end local v12    # "nm":Ljava/lang/String;
    .end local v13    # "lk":Ljava/io/File;
    :cond_7
    :goto_3
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p3

    goto/16 :goto_0

    .line 178
    :cond_8
    move-object/from16 v7, p0

    return-void
.end method

.method public list()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Tools$Item;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Tools$Item;>;"
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Tools;->reg()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 34
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Tools;->reg()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 35
    .local v2, "l":Ljava/lang/String;
    const-string v3, "\t"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 36
    .local v3, "p":[Ljava/lang/String;
    array-length v4, v3

    const/4 v5, 0x4

    if-ge v4, v5, :cond_1

    goto :goto_0

    .line 37
    :cond_1
    new-instance v4, Lcom/mimax/ai/engine/Tools$Item;

    invoke-direct {v4}, Lcom/mimax/ai/engine/Tools$Item;-><init>()V

    .line 38
    .local v4, "i":Lcom/mimax/ai/engine/Tools$Item;
    const/4 v5, 0x0

    aget-object v5, v3, v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    const/4 v5, 0x1

    aget-object v5, v3, v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Tools$Item;->source:Ljava/lang/String;

    const/4 v5, 0x3

    aget-object v5, v3, v5

    iput-object v5, v4, Lcom/mimax/ai/engine/Tools$Item;->files:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 39
    const/4 v5, 0x2

    :try_start_1
    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/mimax/ai/engine/Tools$Item;->time:J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception v5

    .local v5, "e":Ljava/lang/NumberFormatException;
    const-wide/16 v6, 0x0

    :try_start_2
    iput-wide v6, v4, Lcom/mimax/ai/engine/Tools$Item;->time:J

    .line 40
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :goto_1
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 41
    nop

    .end local v2    # "l":Ljava/lang/String;
    .end local v3    # "p":[Ljava/lang/String;
    .end local v4    # "i":Lcom/mimax/ai/engine/Tools$Item;
    goto :goto_0

    .line 42
    :catch_1
    move-exception v1

    :cond_2
    nop

    .line 43
    return-object v0
.end method

.method reg()Ljava/io/File;
    .locals 3

    .line 28
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    const-string v2, "registry.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 8
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Tools;->list()Ljava/util/List;

    move-result-object v0

    .line 195
    .local v0, "all":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Tools$Item;>;"
    const/4 v1, 0x0

    .line 196
    .local v1, "found":Lcom/mimax/ai/engine/Tools$Item;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Tools$Item;

    .local v3, "i":Lcom/mimax/ai/engine/Tools$Item;
    iget-object v4, v3, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v1, v3

    goto :goto_0

    .line 197
    .end local v3    # "i":Lcom/mimax/ai/engine/Tools$Item;
    :cond_1
    if-eqz v1, :cond_4

    .line 198
    iget-object v2, v1, Lcom/mimax/ai/engine/Tools$Item;->files:Ljava/lang/String;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .local v5, "f":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/engine/Tools;->bin()Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .end local v5    # "f":Ljava/lang/String;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 199
    :cond_3
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/engine/Tools;->root:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pkg/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/mimax/ai/engine/Tools;->deleteRec(Ljava/io/File;)V

    .line 200
    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 201
    invoke-virtual {p0, v0}, Lcom/mimax/ai/engine/Tools;->save(Ljava/util/List;)V

    .line 202
    return-void

    .line 197
    :cond_4
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u0623\u062f\u0627\u0629 \u063a\u064a\u0631 \u0645\u062b\u0628\u062a\u0629: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method save(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Tools$Item;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    .local p1, "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Tools$Item;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/engine/Tools$Item;

    .local v2, "i":Lcom/mimax/ai/engine/Tools$Item;
    iget-object v3, v2, Lcom/mimax/ai/engine/Tools$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lcom/mimax/ai/engine/Tools$Item;->source:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, v2, Lcom/mimax/ai/engine/Tools$Item;->time:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/mimax/ai/engine/Tools$Item;->files:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 49
    .end local v2    # "i":Lcom/mimax/ai/engine/Tools$Item;
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Tools;->reg()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v2, v3}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 50
    return-void
.end method
