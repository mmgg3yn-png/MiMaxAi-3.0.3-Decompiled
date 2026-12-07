.class public Lcom/mimax/ai/ExtensionActivity;
.super Landroid/app/Activity;
.source "ExtensionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;
    }
.end annotation


# static fields
.field private static final PICK_MT1:I = 0x32a

.field private static final SAVE_MT1:I = 0x32b


# instance fields
.field private engine:Lcom/mimax/ai/ExtensionEngine;

.field private list:Landroid/widget/LinearLayout;

.field private pendingExport:Ljava/io/File;

.field private request:Landroid/widget/EditText;

.field private status:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$4psqAmDxbz1_JvxGjX8V0YR1658(Lcom/mimax/ai/ExtensionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$EbNocFEjX0w948F8xH5kYUb6jpg(Lcom/mimax/ai/ExtensionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->createWithAi()V

    return-void
.end method

.method public static synthetic $r8$lambda$Ef70M9Xf7ddZq4eveGtRQqAVma4(Lcom/mimax/ai/ExtensionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->pickPackage()V

    return-void
.end method

.method public static synthetic $r8$lambda$NNIzDuvDI0zaVjOqpq7FbU1S35Y(Lcom/mimax/ai/ExtensionActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->createUiWithAi()V

    return-void
.end method

.method public static synthetic $r8$lambda$mvUShFCE57ozTn-MlJErVHTJXZE(Lcom/mimax/ai/ExtensionActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 267
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    const-string v0, "UTF-8"

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 268
    return-void
.end method

.method private addFile(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .param p1, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "root"    # Ljava/io/File;
    .param p3, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 282
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {p3}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 283
    .local v0, "rel":Ljava/lang/String;
    new-instance v1, Ljava/util/zip/ZipEntry;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 284
    .local v1, "in":Ljava/io/FileInputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .local v2, "b":[B
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    const/4 v5, -0x1

    if-eq v3, v5, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v4}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_0

    .line 285
    :cond_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 286
    return-void
.end method

.method private addFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .param p1, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "root"    # Ljava/io/File;
    .param p3, "folder"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 288
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 289
    :cond_0
    invoke-virtual {p3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "files":[Ljava/io/File;
    if-nez v0, :cond_1

    return-void

    .line 290
    :cond_1
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .local v3, "f":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, p1, p2, v3}, Lcom/mimax/ai/ExtensionActivity;->addFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V

    goto :goto_1

    :cond_2
    invoke-direct {p0, p1, p2, v3}, Lcom/mimax/ai/ExtensionActivity;->addFile(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V

    .end local v3    # "f":Ljava/io/File;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 291
    :cond_3
    return-void
.end method

.method private buildPackage(Lorg/json/JSONObject;)Ljava/io/File;
    .locals 8
    .param p1, "spec"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 248
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 249
    .local v1, "baseId":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x30

    if-le v2, v3, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 250
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/16 v5, 0x24

    invoke-static {v3, v4, v5}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 251
    .local v2, "packageId":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".mt1"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 252
    .local v3, "out":Ljava/io/File;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 253
    .local v4, "manifest":Lorg/json/JSONObject;
    const-string v5, "format"

    const-string v6, "MiMaxExtension"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "formatVersion"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 254
    const-string v5, "apiVersion"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 255
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "name"

    invoke-virtual {p1, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 256
    const-string v0, "version"

    const-string v5, "1.0.0"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "type"

    const-string v5, "theme"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 257
    const-string v0, "AI generated theme"

    const-string v5, "description"

    invoke-virtual {p1, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-string v5, "permissions"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 260
    .local v0, "zip":Ljava/util/zip/ZipOutputStream;
    :try_start_0
    const-string v5, "manifest.json"

    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v0, v5, v7}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string v5, "resources/theme.json"

    const-string v7, "colors"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v0, v5, v6}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    const-string v5, "README.txt"

    const-string v6, "Mi_Max Ai .mt1 theme package\nAPI version: 1\nGenerated by AI Extension Creator."

    invoke-direct {p0, v0, v5, v6}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 264
    .end local v0    # "zip":Ljava/util/zip/ZipOutputStream;
    return-object v3

    .line 259
    .restart local v0    # "zip":Ljava/util/zip/ZipOutputStream;
    :catchall_0
    move-exception v5

    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v6

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v5
.end method

.method private buildUiPackage(Lorg/json/JSONObject;)Ljava/io/File;
    .locals 8
    .param p1, "spec"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/16 v4, 0x24

    invoke-static {v2, v3, v4}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 219
    .local v0, "id":Ljava/lang/String;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .local v2, "manifest":Lorg/json/JSONObject;
    const-string v3, "format"

    const-string v4, "MiMaxExtension"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "formatVersion"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 220
    const-string v3, "apiVersion"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    const-string v3, "version"

    const-string v4, "1.0.0"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "ui"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "\u0648\u0627\u062c\u0647\u0629 \u0625\u0636\u0627\u0641\u064a\u0629"

    const-string v4, "description"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 222
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const-string v4, "permissions"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 223
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .local v3, "screen":Lorg/json/JSONObject;
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "title"

    invoke-virtual {p1, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "components"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".mt1"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 225
    .local v1, "out":Ljava/io/File;
    new-instance v4, Ljava/util/zip/ZipOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 226
    .local v4, "zip":Ljava/util/zip/ZipOutputStream;
    :try_start_0
    const-string v5, "manifest.json"

    const/4 v6, 0x2

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v4, v5, v7}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const-string v5, "app/screen.json"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    const-string v5, "README.txt"

    const-string v6, "Mi_Max Ai declarative UI extension. No executable code included."

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/ExtensionActivity;->addEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 230
    .end local v4    # "zip":Ljava/util/zip/ZipOutputStream;
    return-object v1

    .line 225
    .restart local v4    # "zip":Ljava/util/zip/ZipOutputStream;
    :catchall_0
    move-exception v5

    :try_start_1
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v6

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v5
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 2
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "r"    # Ljava/lang/Runnable;

    .line 44
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 45
    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p2}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private createUiWithAi()V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 170
    .local v0, "task":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u0627\u0643\u062a\u0628 \u0648\u0635\u0641 \u0627\u0644\u0634\u0627\u0634\u0629 \u0623\u0648 \u0627\u0644\u0623\u062f\u0627\u0629 \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 171
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0623\u0636\u0641 \u0645\u0641\u062a\u0627\u062d OpenRouter \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 172
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    const-string v2, "\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a \u064a\u0635\u0645\u0645 \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 193
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 194
    return-void
.end method

.method private createWithAi()V
    .locals 3

    .line 133
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 134
    .local v0, "task":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u0627\u0643\u062a\u0628 \u0648\u0635\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 135
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0623\u0636\u0641 \u0645\u0641\u062a\u0627\u062d OpenRouter \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 136
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    const-string v2, "\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a \u064a\u0635\u0645\u0645 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0648\u064a\u062a\u062d\u0642\u0642 \u0645\u0646 \u0623\u0644\u0648\u0627\u0646\u0647\u0627..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 164
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 165
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 38
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private exportPackage(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 7
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 270
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".mt1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 272
    .local v0, "f":Ljava/io/File;
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 273
    .local v1, "out":Ljava/io/FileOutputStream;
    new-instance v2, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 274
    .local v2, "zip":Ljava/util/zip/ZipOutputStream;
    iget-object v3, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v6, "manifest.json"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3, v4}, Lcom/mimax/ai/ExtensionActivity;->addFile(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V

    .line 275
    iget-object v3, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v6, "resources"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3, v4}, Lcom/mimax/ai/ExtensionActivity;->addFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V

    .line 276
    iget-object v3, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p1, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    const-string v6, "app"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3, v4}, Lcom/mimax/ai/ExtensionActivity;->addFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/io/File;)V

    .line 277
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    iput-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->exportPackageFile(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    .end local v1    # "out":Ljava/io/FileOutputStream;
    .end local v2    # "zip":Ljava/util/zip/ZipOutputStream;
    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u062a\u062c\u0647\u064a\u0632 \u0627\u0644\u062d\u0632\u0645\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 279
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private exportPackageFile(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 293
    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    .line 294
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 295
    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 296
    const/16 v1, 0x32b

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ExtensionActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0646\u0627\u0641\u0630\u0629 \u0627\u0644\u062d\u0641\u0638"

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 297
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "r"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 45
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private message(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 1
    .param p1, "e"    # Ljava/lang/Exception;

    .line 298
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "\u062e\u0637\u0623 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private parseJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10
    .param p1, "raw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 234
    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .local v0, "a":I
    const/16 v1, 0x7d

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 235
    .local v1, "b":I
    if-ltz v0, :cond_4

    if-le v1, v0, :cond_4

    .line 236
    new-instance v2, Lorg/json/JSONObject;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 237
    .local v2, "o":Lorg/json/JSONObject;
    const-string v3, "colors"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 238
    .local v3, "colors":Lorg/json/JSONObject;
    if-eqz v3, :cond_3

    .line 239
    const/16 v4, 0xc

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "base"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "surface"

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const/4 v5, 0x2

    const-string v7, "surface2"

    aput-object v7, v4, v5

    const/4 v5, 0x3

    const-string v7, "line"

    aput-object v7, v4, v5

    const/4 v5, 0x4

    const-string v7, "tx"

    aput-object v7, v4, v5

    const/4 v5, 0x5

    const-string v7, "mut"

    aput-object v7, v4, v5

    const/4 v5, 0x6

    const-string v7, "ac"

    aput-object v7, v4, v5

    const/4 v5, 0x7

    const-string v7, "er"

    aput-object v7, v4, v5

    const/16 v5, 0x8

    const-string v7, "b0"

    aput-object v7, v4, v5

    const/16 v5, 0x9

    const-string v7, "b1"

    aput-object v7, v4, v5

    const/16 v5, 0xa

    const-string v7, "b2"

    aput-object v7, v4, v5

    const/16 v5, 0xb

    const-string v7, "b3"

    aput-object v7, v4, v5

    .line 240
    .local v4, "keys":[Ljava/lang/String;
    array-length v5, v4

    :goto_0
    const-string v7, ""

    if-ge v6, v5, :cond_1

    aget-object v8, v4, v6

    .local v8, "k":Ljava/lang/String;
    invoke-virtual {v3, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "#[0-9a-fA-F]{8}"

    invoke-virtual {v7, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .end local v8    # "k":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 241
    .restart local v8    # "k":Ljava/lang/String;
    :cond_0
    new-instance v5, Ljava/lang/Exception;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0642\u064a\u0645\u0629 \u0627\u0644\u0644\u0648\u0646 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 242
    .end local v8    # "k":Ljava/lang/String;
    :cond_1
    const-string v5, "id"

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 243
    .local v5, "id":Ljava/lang/String;
    const-string v6, "[a-z0-9._-]{3,48}"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 244
    return-object v2

    .line 243
    :cond_2
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "\u0645\u0639\u0631\u0651\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 238
    .end local v4    # "keys":[Ljava/lang/String;
    .end local v5    # "id":Ljava/lang/String;
    :cond_3
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u0645\u0644\u0641 \u0627\u0644\u0623\u0644\u0648\u0627\u0646 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 235
    .end local v2    # "o":Lorg/json/JSONObject;
    .end local v3    # "colors":Lorg/json/JSONObject;
    :cond_4
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0644\u0645 \u064a\u064f\u0631\u062c\u0639 \u0627\u0644\u0646\u0645\u0648\u0630\u062c JSON \u0635\u0627\u0644\u062d\u0627\u064b"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private parseUiJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 17
    .param p1, "raw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 197
    move-object/from16 v0, p1

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .local v1, "a":I
    const/16 v2, 0x7d

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .local v2, "b":I
    if-ltz v1, :cond_c

    if-le v2, v1, :cond_c

    .line 198
    new-instance v3, Lorg/json/JSONObject;

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 199
    .local v3, "o":Lorg/json/JSONObject;
    const-string v4, "id"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 200
    .local v4, "id":Ljava/lang/String;
    const-string v6, "[a-z0-9._-]{3,48}"

    invoke-virtual {v4, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 201
    const-string v6, "components"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 202
    .local v6, "components":Lorg/json/JSONArray;
    if-eqz v6, :cond_a

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x1

    if-lt v7, v8, :cond_a

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v9, 0x28

    if-gt v7, v9, :cond_a

    .line 203
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_9

    .line 204
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .local v9, "c":Lorg/json/JSONObject;
    const-string v10, "type"

    invoke-virtual {v9, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 205
    .local v10, "type":Ljava/lang/String;
    const-string v11, "text"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "button"

    if-nez v12, :cond_1

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    goto :goto_1

    :cond_0
    new-instance v5, Ljava/lang/Exception;

    const-string v8, "\u0646\u0648\u0639 \u0639\u0646\u0635\u0631 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-direct {v5, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 206
    :cond_1
    :goto_1
    invoke-virtual {v9, v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0x1f4

    if-gt v11, v12, :cond_8

    .line 207
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 208
    const-string v11, "action"

    invoke-virtual {v9, v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 209
    .local v11, "action":Ljava/lang/String;
    const-string v12, "toast"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "openUrl"

    const-string v14, "openTool"

    if-nez v12, :cond_3

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_2

    :cond_2
    new-instance v5, Ljava/lang/Exception;

    const-string v8, "\u0641\u0639\u0644 \u0632\u0631 \u063a\u064a\u0631 \u0645\u0633\u0645\u0648\u062d"

    invoke-direct {v5, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 210
    :cond_3
    :goto_2
    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v14, "value"

    if-eqz v12, :cond_5

    const/4 v12, 0x7

    new-array v12, v12, [Ljava/lang/String;

    const/4 v15, 0x0

    const-string v16, "terminal"

    aput-object v16, v12, v15

    const-string v15, "browser"

    aput-object v15, v12, v8

    const/4 v15, 0x2

    const-string v16, "agent"

    aput-object v16, v12, v15

    const/4 v15, 0x3

    const-string v16, "developer_studio"

    aput-object v16, v12, v15

    const/4 v15, 0x4

    const-string v16, "theme_studio"

    aput-object v16, v12, v15

    const/4 v15, 0x5

    const-string v16, "backup"

    aput-object v16, v12, v15

    const/4 v15, 0x6

    const-string v16, "extensions"

    aput-object v16, v12, v15

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v12, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_3

    :cond_4
    new-instance v5, Ljava/lang/Exception;

    const-string v8, "\u0623\u062f\u0627\u0629 \u063a\u064a\u0631 \u0645\u0633\u0645\u0648\u062d\u0629"

    invoke-direct {v5, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 211
    :cond_5
    :goto_3
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-virtual {v9, v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "https://[^\\s]{1,500}"

    invoke-virtual {v12, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_4

    :cond_6
    new-instance v5, Ljava/lang/Exception;

    const-string v8, "\u064a\u0633\u0645\u062d \u0628\u0631\u0648\u0627\u0628\u0637 HTTPS \u0641\u0642\u0637"

    invoke-direct {v5, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 203
    .end local v9    # "c":Lorg/json/JSONObject;
    .end local v10    # "type":Ljava/lang/String;
    .end local v11    # "action":Ljava/lang/String;
    :cond_7
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 206
    .restart local v9    # "c":Lorg/json/JSONObject;
    .restart local v10    # "type":Ljava/lang/String;
    :cond_8
    new-instance v5, Ljava/lang/Exception;

    const-string v8, "\u0646\u0635 \u0627\u0644\u0639\u0646\u0635\u0631 \u0637\u0648\u064a\u0644 \u062c\u062f\u0627\u064b"

    invoke-direct {v5, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 214
    .end local v7    # "i":I
    .end local v9    # "c":Lorg/json/JSONObject;
    .end local v10    # "type":Ljava/lang/String;
    :cond_9
    return-object v3

    .line 202
    :cond_a
    new-instance v5, Ljava/lang/Exception;

    const-string v7, "\u0639\u062f\u062f \u0639\u0646\u0627\u0635\u0631 \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v5, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 200
    .end local v6    # "components":Lorg/json/JSONArray;
    :cond_b
    new-instance v5, Ljava/lang/Exception;

    const-string v6, "\u0645\u0639\u0631\u0651\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v5, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v5

    .line 197
    .end local v3    # "o":Lorg/json/JSONObject;
    .end local v4    # "id":Ljava/lang/String;
    :cond_c
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0644\u0645 \u064a\u0631\u062c\u0639 \u0627\u0644\u0646\u0645\u0648\u0630\u062c JSON \u0635\u0627\u0644\u062d\u0627\u064b"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private pickPackage()V
    .locals 3

    .line 77
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    const/16 v1, 0x32a

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/ExtensionActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 80
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private refresh()V
    .locals 11

    .line 100
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 101
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    invoke-virtual {v0}, Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;

    move-result-object v0

    .line 102
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/ExtensionEngine$Item;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x9b8b75

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0636\u0627\u0641\u0627\u062a \u0645\u062b\u0628\u062a\u0629 \u062d\u0627\u0644\u064a\u0627\u064b."

    const/16 v4, 0xe

    invoke-direct {p0, v3, v4, v2}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/ExtensionEngine$Item;

    .line 104
    .local v3, "item":Lcom/mimax/ai/ExtensionEngine$Item;
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v4, "card":Landroid/widget/LinearLayout;
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x8

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v10

    invoke-virtual {v4, v7, v9, v6, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 106
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v7

    .local v6, "cp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {p0, v8}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "  \u2022  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v3, Lcom/mimax/ai/ExtensionEngine$Item;->version:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    const v9, -0xe8ded3

    invoke-direct {p0, v7, v8, v9}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .local v7, "name":Landroid/widget/TextView;
    const/4 v8, 0x0

    invoke-virtual {v7, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ID: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v8, v3, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " | API: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v8, v3, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v9, "apiVersion"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0xc

    invoke-direct {p0, v5, v8, v2}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    iget-object v5, v3, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v9, "description"

    const-string v10, "\u0625\u0636\u0627\u0641\u0629 Mi_Max"

    invoke-virtual {v5, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v9, -0xb8aa97

    invoke-direct {p0, v5, v8, v9}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    iget-object v5, v3, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v8, "type"

    const-string v9, ""

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "ui"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 111
    new-instance v5, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V

    const-string v8, "\u0641\u062a\u062d \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {p0, v8, v5}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    :cond_1
    iget-boolean v5, v3, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    if-eqz v5, :cond_2

    const-string v5, "\u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    goto :goto_1

    :cond_2
    const-string v5, "\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    :goto_1
    new-instance v8, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, v3}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V

    invoke-direct {p0, v5, v8}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v5, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V

    const-string v8, "\u062a\u0635\u062f\u064a\u0631 \u0646\u0633\u062e\u0629 .mt1"

    invoke-direct {p0, v8, v5}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v5, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V

    const-string v8, "\u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {p0, v8, v5}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    iget-object v5, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    .end local v3    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    .end local v4    # "card":Landroid/widget/LinearLayout;
    .end local v6    # "cp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v7    # "name":Landroid/widget/TextView;
    goto/16 :goto_0

    .line 130
    :cond_3
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "color"    # I

    .line 40
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "v":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 47
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$createUiWithAi$11$com-mimax-ai-ExtensionActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 186
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionActivity;->exportPackageFile(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$createUiWithAi$12$com-mimax-ai-ExtensionActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 188
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/ExtensionEngine;->install(Landroid/net/Uri;)Lcom/mimax/ai/ExtensionEngine$Item;

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    const-string v0, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 189
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062b\u0628\u064a\u062a: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 190
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$createUiWithAi$13$com-mimax-ai-ExtensionActivity(Ljava/io/File;Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "spec"    # Lorg/json/JSONObject;

    .line 183
    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0634\u0627\u0634\u0629 \u0625\u0636\u0627\u0641\u0629 \u0648\u0641\u062d\u0635 \u0645\u0644\u0641 .mt1."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0648\u0627\u062c\u0647\u0629 \u062c\u0627\u0647\u0632\u0629"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 185
    const-string v2, "name"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u0647\u0644 \u062a\u0631\u064a\u062f \u062a\u062b\u0628\u064a\u062a\u0647\u0627 \u0627\u0644\u0622\u0646\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;)V

    .line 186
    const-string v2, "\u0644\u0627\u062d\u0642\u0627\u064b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;)V

    .line 187
    const-string v2, "\u062a\u062b\u0628\u064a\u062a"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 191
    return-void
.end method

.method synthetic lambda$createUiWithAi$14$com-mimax-ai-ExtensionActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "m"    # Ljava/lang/String;

    .line 192
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$createUiWithAi$15$com-mimax-ai-ExtensionActivity(Ljava/lang/String;)V
    .locals 13
    .param p1, "task"    # Ljava/lang/String;

    .line 175
    const-string v0, "content"

    const-string v1, "role"

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 176
    .local v2, "msgs":Lorg/json/JSONArray;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v11, v3

    .local v11, "sys":Lorg/json/JSONObject;
    const-string v3, "system"

    invoke-virtual {v11, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    const-string v3, "\u0623\u0646\u062a \u0645\u0646\u0634\u0626 \u0625\u0636\u0627\u0641\u0627\u062a \u0648\u0627\u062c\u0647\u0629 Mi_Max Ai \u0628\u0635\u064a\u063a\u0629 .mt1. \u0623\u0639\u062f JSON \u0641\u0642\u0637 \u0628\u0627\u0644\u0634\u0643\u0644: {\"id\":\"lowercase_id_3_to_48_chars\",\"name\":\"\u0627\u0633\u0645\",\"description\":\"\u0648\u0635\u0641\",\"title\":\"\u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0634\u0627\u0634\u0629\",\"components\":[{\"type\":\"text\",\"text\":\"\u0646\u0635\",\"style\":\"body\"},{\"type\":\"button\",\"text\":\"\u0632\u0631\",\"action\":\"toast\",\"value\":\"\u0631\u0633\u0627\u0644\u0629\"}]}. \u0627\u0644\u0623\u0646\u0648\u0627\u0639 \u0627\u0644\u0645\u0633\u0645\u0648\u062d\u0629 text \u0648button. \u0623\u0641\u0639\u0627\u0644 \u0627\u0644\u0623\u0632\u0631\u0627\u0631: toast \u0623\u0648 openTool \u0623\u0648 openUrl. \u0623\u062f\u0648\u0627\u062a openTool \u0627\u0644\u0645\u0633\u0645\u0648\u062d\u0629: terminal,browser,agent,developer_studio,theme_studio,backup,extensions. \u0631\u0648\u0627\u0628\u0637 openUrl \u064a\u062c\u0628 \u0623\u0646 \u062a\u0643\u0648\u0646 https. \u0644\u0627 \u062a\u0646\u0634\u0626 \u0643\u0648\u062f Java \u0623\u0648 JavaScript \u0623\u0648 shell. \u062d\u062f \u0623\u0642\u0635\u0649 40 \u0639\u0646\u0635\u0631\u0627\u064b. \u0644\u0627 Markdown."

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v12, v3

    .local v12, "user":Lorg/json/JSONObject;
    const-string v3, "user"

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 179
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v8, 0x0

    move-object v5, v2

    invoke-static/range {v3 .. v10}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v0

    .line 180
    .local v0, "answer":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->parseUiJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 181
    .local v1, "spec":Lorg/json/JSONObject;
    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->buildUiPackage(Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v3

    .line 182
    .local v3, "archive":Ljava/io/File;
    new-instance v4, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, v3, v1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v4}, Lcom/mimax/ai/ExtensionActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    .end local v0    # "answer":Ljava/lang/String;
    .end local v1    # "spec":Lorg/json/JSONObject;
    .end local v2    # "msgs":Lorg/json/JSONArray;
    .end local v3    # "archive":Ljava/io/File;
    .end local v11    # "sys":Lorg/json/JSONObject;
    .end local v12    # "user":Lorg/json/JSONObject;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .local v1, "m":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 193
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "m":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method synthetic lambda$createWithAi$10$com-mimax-ai-ExtensionActivity(Ljava/lang/String;)V
    .locals 13
    .param p1, "task"    # Ljava/lang/String;

    .line 139
    const-string v0, "content"

    const-string v1, "role"

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 140
    .local v2, "msgs":Lorg/json/JSONArray;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v11, v3

    .line 141
    .local v11, "sys":Lorg/json/JSONObject;
    const-string v3, "system"

    invoke-virtual {v11, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    const-string v3, "\u0623\u0646\u062a \u0645\u0635\u0645\u0645 \u0625\u0636\u0627\u0641\u0627\u062a Mi_Max Ai \u0628\u0635\u064a\u063a\u0629 mt1 API v1. \u062d\u0627\u0644\u064a\u0627\u064b \u0627\u0644\u0646\u0648\u0639 \u0627\u0644\u0645\u062f\u0639\u0648\u0645 \u0641\u0639\u0644\u064a\u0627\u064b \u0647\u0648 theme \u0641\u0642\u0637. \u062d\u0648\u0651\u0644 \u0648\u0635\u0641 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 \u0625\u0644\u0649 \u0644\u0648\u062d\u0629 \u0623\u0644\u0648\u0627\u0646 \u0645\u062a\u0646\u0627\u0633\u0642\u0629 \u0642\u0627\u0628\u0644\u0629 \u0644\u0644\u062a\u0637\u0628\u064a\u0642. \u0623\u0639\u062f JSON \u0641\u0642\u0637 \u0628\u0647\u0630\u0627 \u0627\u0644\u0634\u0643\u0644: {\"id\":\"lowercase_id_3_to_48_chars\",\"name\":\"\u0627\u0633\u0645 \u0639\u0631\u0628\u064a\",\"description\":\"\u0648\u0635\u0641\",\"colors\":{\"base\":\"#AARRGGBB\",\"surface\":\"#AARRGGBB\",\"surface2\":\"#AARRGGBB\",\"line\":\"#AARRGGBB\",\"tx\":\"#AARRGGBB\",\"mut\":\"#AARRGGBB\",\"ac\":\"#AARRGGBB\",\"er\":\"#AARRGGBB\",\"b0\":\"#AARRGGBB\",\"b1\":\"#AARRGGBB\",\"b2\":\"#AARRGGBB\",\"b3\":\"#AARRGGBB\"}}. \u0643\u0644 \u0644\u0648\u0646 \u064a\u062c\u0628 \u0623\u0646 \u064a\u0643\u0648\u0646 # \u0645\u062a\u0628\u0648\u0639\u0627\u064b \u0628\u062b\u0645\u0627\u0646\u064a\u0629 \u0623\u0631\u0642\u0627\u0645 hex. \u0644\u0627 \u062a\u062f\u0651\u0639 \u0625\u0646\u0634\u0627\u0621 \u0648\u0638\u0627\u0626\u0641 \u0623\u0648 \u0634\u0627\u0634\u0627\u062a \u0644\u0623\u0646\u0647\u0627 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629 \u0641\u064a API v1. \u0644\u0627 \u062a\u0636\u0641 Markdown."

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 144
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object v12, v3

    .local v12, "user":Lorg/json/JSONObject;
    const-string v3, "user"

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 145
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 146
    .local v4, "model":Ljava/lang/String;
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v8, 0x0

    move-object v5, v2

    invoke-static/range {v3 .. v10}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v0

    .line 147
    .local v0, "answer":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->parseJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 148
    .local v1, "spec":Lorg/json/JSONObject;
    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->buildPackage(Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v3

    .line 149
    .local v3, "archive":Ljava/io/File;
    new-instance v5, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0, v3, v1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v5}, Lcom/mimax/ai/ExtensionActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    .end local v0    # "answer":Ljava/lang/String;
    .end local v1    # "spec":Lorg/json/JSONObject;
    .end local v2    # "msgs":Lorg/json/JSONArray;
    .end local v3    # "archive":Ljava/io/File;
    .end local v4    # "model":Ljava/lang/String;
    .end local v11    # "sys":Lorg/json/JSONObject;
    .end local v12    # "user":Lorg/json/JSONObject;
    goto :goto_0

    .line 160
    :catch_0
    move-exception v0

    .line 161
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0625\u0636\u0627\u0641\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    .local v1, "m":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 164
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "m":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method synthetic lambda$createWithAi$6$com-mimax-ai-ExtensionActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 154
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionActivity;->exportPackageFile(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$createWithAi$7$com-mimax-ai-ExtensionActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/ExtensionEngine;->install(Landroid/net/Uri;)Lcom/mimax/ai/ExtensionEngine$Item;

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    const-string v0, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062b\u0628\u064a\u062a: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 158
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$createWithAi$8$com-mimax-ai-ExtensionActivity(Ljava/io/File;Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "archive"    # Ljava/io/File;
    .param p2, "spec"    # Lorg/json/JSONObject;

    .line 150
    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    .line 151
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 \u0625\u0636\u0627\u0641\u0629 \u062b\u064a\u0645 \u0648\u0641\u062d\u0635 \u0645\u0644\u0641\u0647\u0627. \u062b\u0628\u0651\u062a\u0647\u0627 \u0627\u0644\u0622\u0646 \u0623\u0648 \u0635\u062f\u0651\u0631 \u0645\u0644\u0641 .mt1."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062c\u0627\u0647\u0632\u0629"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0625\u0646\u0634\u0627\u0621 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 153
    const-string v2, "name"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0635\u064a\u063a\u0629 .mt1. \u0647\u0644 \u062a\u0631\u064a\u062f \u062a\u062b\u0628\u064a\u062a\u0647\u0627 \u0627\u0644\u0622\u0646\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;)V

    .line 154
    const-string v2, "\u0644\u0627\u062d\u0642\u0627\u064b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;)V

    .line 155
    const-string v2, "\u062a\u062b\u0628\u064a\u062a"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 159
    return-void
.end method

.method synthetic lambda$createWithAi$9$com-mimax-ai-ExtensionActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "m"    # Ljava/lang/String;

    .line 162
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$refresh$1$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 3
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionScreenActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 113
    .local v0, "open":Landroid/content/Intent;
    const-string v1, "extension_id"

    iget-object v2, p1, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 114
    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->startActivity(Landroid/content/Intent;)V

    .line 115
    return-void
.end method

.method synthetic lambda$refresh$2$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 4
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 118
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    iget-object v1, p1, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    iget-boolean v2, p1, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/ExtensionEngine;->setEnabled(Ljava/lang/String;Z)V

    sput-boolean v3, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    iget-boolean v0, p1, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    if-eqz v0, :cond_1

    const-string v0, "\u062a\u0645 \u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    goto :goto_1

    :cond_1
    const-string v0, "\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629"

    :goto_1
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    goto :goto_2

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0627\u0644\u062a\u0641\u0639\u064a\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 120
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method

.method synthetic lambda$refresh$3$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 0
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 121
    invoke-direct {p0, p1}, Lcom/mimax/ai/ExtensionActivity;->exportPackage(Lcom/mimax/ai/ExtensionEngine$Item;)V

    return-void
.end method

.method synthetic lambda$refresh$4$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    iget-object v1, p1, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/ExtensionEngine;->delete(Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    const-string v0, "\u062a\u0645 \u0627\u0644\u062d\u0630\u0641"

    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    .line 127
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$refresh$5$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 3
    .param p1, "item"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 122
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u0630\u0641 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 \u0645\u0644\u0641\u0627\u062a \u0647\u0630\u0647 \u0627\u0644\u0625\u0636\u0627\u0641\u0629."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 124
    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V

    const-string v2, "\u062d\u0630\u0641"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 122
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4
    .param p1, "rq"    # I
    .param p2, "rs"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 83
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 84
    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 85
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 87
    .local v0, "uri":Landroid/net/Uri;
    const/16 v1, 0x32a

    if-ne p1, v1, :cond_1

    .line 88
    :try_start_0
    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    invoke-virtual {v1, v0}, Lcom/mimax/ai/ExtensionEngine;->install(Landroid/net/Uri;)Lcom/mimax/ai/ExtensionEngine$Item;

    move-result-object v1

    .line 89
    .local v1, "item":Lcom/mimax/ai/ExtensionEngine$Item;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    .end local v1    # "item":Lcom/mimax/ai/ExtensionEngine$Item;
    goto :goto_2

    .line 96
    :catch_0
    move-exception v1

    goto :goto_1

    .line 90
    :cond_1
    const/16 v1, 0x32b

    if-ne p1, v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    if-eqz v1, :cond_2

    .line 91
    new-instance v1, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->pendingExport:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    .local v1, "copy":Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;
    :try_start_1
    invoke-virtual {v1}, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->copy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    :try_start_2
    invoke-virtual {v1}, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->close()V

    .line 94
    .end local v1    # "copy":Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;
    const-string v1, "\u062a\u0645 \u062d\u0641\u0638 \u062d\u0632\u0645\u0629 .mt1"

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 91
    .restart local v1    # "copy":Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "uri":Landroid/net/Uri;
    .end local p1    # "rq":I
    .end local p2    # "rs":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 96
    .restart local v0    # "uri":Landroid/net/Uri;
    .local v1, "e":Ljava/lang/Exception;
    .restart local p1    # "rq":I
    .restart local p2    # "rs":I
    .restart local p3    # "data":Landroid/content/Intent;
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0641\u0634\u0644\u062a \u0627\u0644\u0639\u0645\u0644\u064a\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v1}, Lcom/mimax/ai/ExtensionActivity;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionActivity;->toast(Ljava/lang/String;)V

    goto :goto_4

    .line 90
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2
    :goto_2
    nop

    .line 96
    :goto_3
    nop

    .line 97
    :goto_4
    return-void

    .line 84
    .end local v0    # "uri":Landroid/net/Uri;
    :cond_3
    :goto_5
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "b"    # Landroid/os/Bundle;

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    new-instance v0, Lcom/mimax/ai/ExtensionEngine;

    invoke-direct {v0, p0}, Lcom/mimax/ai/ExtensionEngine;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimax/ai/ExtensionActivity;->engine:Lcom/mimax/ai/ExtensionEngine;

    .line 52
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xe8ded3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 53
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 54
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "root":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 55
    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v3

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v4, v6, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0xd0b09

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 56
    const-string v3, "Mi_Max Extension Control"

    const/16 v4, 0x15

    invoke-direct {p0, v3, v4, v1}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 57
    .local v1, "title":Landroid/widget/TextView;
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    const v3, -0xac9d8d

    const-string v4, "\u0625\u062f\u0627\u0631\u0629 \u062d\u0632\u0645 .mt1 \u0648\u0625\u0646\u0634\u0627\u0621 \u0625\u0636\u0627\u0641\u0627\u062a \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a. \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0623\u0648\u0644 \u064a\u0637\u0628\u0642 \u0625\u0636\u0627\u0641\u0627\u062a \u0627\u0644\u062b\u064a\u0645\u0627\u062a \u0627\u0644\u0645\u0639\u0644\u0646\u0629 \u0641\u0642\u0637\u061b \u062f\u0639\u0645 \u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0634\u0627\u0634\u0627\u062a \u0648\u0627\u0644\u0648\u0638\u0627\u0626\u0641 \u0633\u064a\u0636\u0627\u0641 \u0639\u0628\u0631 \u0648\u0627\u062c\u0647\u0627\u062a API \u0645\u0648\u062b\u0642\u0629."

    const/16 v6, 0xd

    invoke-direct {p0, v4, v6, v3}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v3, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/ExtensionActivity;)V

    const-string v4, "\u062a\u062b\u0628\u064a\u062a \u0625\u0636\u0627\u0641\u0629 .mt1"

    invoke-direct {p0, v4, v3}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v3, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/ExtensionActivity;)V

    const-string v4, "\u0625\u0646\u0634\u0627\u0621 \u0625\u0636\u0627\u0641\u0629 \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-direct {p0, v4, v3}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    new-instance v3, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/ExtensionActivity;)V

    const-string v4, "\u0625\u0646\u0634\u0627\u0621 \u0634\u0627\u0634\u0629 \u0623\u0648 \u0623\u062f\u0627\u0629 \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-direct {p0, v4, v3}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setMinLines(I)V

    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    const v4, 0x800033

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setGravity(I)V

    .line 63
    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    const-string v4, "\u0635\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0645\u0637\u0644\u0648\u0628\u0629: \u0645\u062b\u0644\u0627\u064b \u062b\u064a\u0645 \u0632\u062c\u0627\u062c\u064a \u0623\u0632\u0631\u0642 \u062f\u0627\u0643\u0646 \u0645\u0639 \u062a\u0628\u0627\u064a\u0646 \u0648\u0627\u0636\u062d..."

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    invoke-direct {p0, v7}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v4, v8, v7, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 65
    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->request:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v7, -0x1

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    const-string v3, "\u062c\u0627\u0647\u0632. \u0627\u0643\u062a\u0628 \u0648\u0635\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062b\u0645 \u0623\u0646\u0634\u0626\u0647\u0627."

    const v4, -0xccbeab

    invoke-direct {p0, v3, v6, v4}, Lcom/mimax/ai/ExtensionActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    .line 67
    iget-object v3, p0, Lcom/mimax/ai/ExtensionActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v3, "sc":Landroid/widget/ScrollView;
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 69
    iget-object v2, p0, Lcom/mimax/ai/ExtensionActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/ExtensionActivity;)V

    const-string v4, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0642\u0627\u0626\u0645\u0629"

    invoke-direct {p0, v4, v2}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance v2, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/ExtensionActivity;)V

    const-string v4, "\u0627\u0644\u0639\u0648\u062f\u0629"

    invoke-direct {p0, v4, v2}, Lcom/mimax/ai/ExtensionActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionActivity;->setContentView(Landroid/view/View;)V

    .line 73
    invoke-static {p0, v0}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    invoke-direct {p0}, Lcom/mimax/ai/ExtensionActivity;->refresh()V

    .line 74
    return-void
.end method
