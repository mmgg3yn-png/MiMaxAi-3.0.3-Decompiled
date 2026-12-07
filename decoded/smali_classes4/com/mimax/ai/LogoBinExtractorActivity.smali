.class public Lcom/mimax/ai/LogoBinExtractorActivity;
.super Landroid/app/Activity;
.source "LogoBinExtractorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/LogoBinExtractorActivity$Part;,
        Lcom/mimax/ai/LogoBinExtractorActivity$Item;
    }
.end annotation


# static fields
.field private static final HEADER_SIZE:I = 0x200

.field private static final PART_MAGIC:I = 0x58881688

.field private static final PICK_INPUT:I = 0x2455

.field private static final PICK_OUTPUT:I = 0x2456


# instance fields
.field private export:Landroid/widget/Button;

.field private progress:Landroid/app/ProgressDialog;

.field private report:Ljava/lang/String;

.field private resultZip:Ljava/io/File;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->report:Ljava/lang/String;

    return-void
.end method

.method private copyZip(Landroid/net/Uri;)V
    .locals 7
    .param p1, "destination"    # Landroid/net/Uri;

    .line 318
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->resultZip:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 319
    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 320
    .local v2, "out":Ljava/io/OutputStream;
    if-eqz v2, :cond_2

    .line 321
    const/16 v3, 0x4000

    :try_start_2
    new-array v3, v3, [B

    .line 322
    .local v3, "b":[B
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    const/4 v6, -0x1

    if-eq v4, v6, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 323
    :cond_0
    const-string v4, "\u062a\u0645 \u062d\u0641\u0638 \u0623\u0631\u0634\u064a\u0641 \u0627\u0644\u0635\u0648\u0631."

    invoke-static {p0, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 324
    .end local v3    # "b":[B
    .end local v5    # "n":I
    if-eqz v2, :cond_1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    :cond_1
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 326
    .end local v1    # "in":Ljava/io/InputStream;
    goto :goto_4

    .line 318
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v2    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v3

    goto :goto_1

    .line 320
    :cond_2
    :try_start_5
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0648\u062c\u0647\u0629 \u0627\u0644\u062d\u0641\u0638."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local p1    # "destination":Landroid/net/Uri;
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 318
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local p1    # "destination":Landroid/net/Uri;
    :goto_1
    if-eqz v2, :cond_3

    :try_start_6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v4

    :try_start_7
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .end local p1    # "destination":Landroid/net/Uri;
    :cond_3
    :goto_2
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "destination":Landroid/net/Uri;
    :catchall_2
    move-exception v2

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v3

    :try_start_9
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "destination":Landroid/net/Uri;
    :goto_3
    throw v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 324
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "destination":Landroid/net/Uri;
    :catch_0
    move-exception v1

    .line 325
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0641\u0634\u0644 \u0627\u0644\u062d\u0641\u0638: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 327
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4
    return-void
.end method

.method private dimensions(I)[I
    .locals 5
    .param p1, "bytes"    # I

    .line 284
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 285
    .local v0, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;[I>;"
    const v1, 0x1194000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc80

    const/16 v3, 0x5a0

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x1123800

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc30

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    const v1, 0x10b3000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xbe0

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x1042800

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xb90

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    const v1, 0xfd2000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xb40

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 v1, 0xe10000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa00

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    const v1, 0xc9f180

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4c4

    const/16 v4, 0xa98

    filled-new-array {v2, v4}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0xa61d00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x9d8

    const/16 v4, 0x438

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    const v1, 0xa22880

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x99c

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x9ebb00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x968

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    const v1, 0x9e3400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x960

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x9a3f80

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x924

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    const v1, 0x979c80

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8fc

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x964b00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8e8

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    const v1, 0x8e6200

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x870

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7e9000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x780

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    const v1, 0x465000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x640

    const/16 v4, 0x2d0

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x448e00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x618

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    const v1, 0x42cc00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x5f0

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x3f4800

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v4, v3}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    const v1, 0x384000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x500

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x3cd70

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xb2

    const/16 v3, 0x15e

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    const v1, 0xc124

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2f

    const/16 v3, 0x107

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x9000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x48

    const/16 v4, 0x80

    filled-new-array {v2, v4}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    const/16 v1, 0x3e70

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x36

    const/16 v4, 0x4a

    filled-new-array {v2, v4}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x3900

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x39

    const/16 v4, 0x40

    filled-new-array {v2, v4}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    const/16 v1, 0x2d00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2d

    filled-new-array {v2, v4}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1b90

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2a

    filled-new-array {v2, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    const/16 v1, 0x838

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    return-object v1
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 111
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private extract(Landroid/net/Uri;)V
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;

    .line 137
    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "Logo.bin"

    const-string v3, "\u062c\u0627\u0631\u064d \u0641\u062d\u0635 \u0627\u0644\u0645\u0644\u0641 \u0648\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0635\u0648\u0631\u2026"

    invoke-static {p0, v2, v3, v0, v1}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->progress:Landroid/app/ProgressDialog;

    .line 138
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 181
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 182
    return-void
.end method

.method private parseAndExtract(Landroid/net/Uri;)Ljava/util/ArrayList;
    .locals 30
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/LogoBinExtractorActivity$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    move-object/from16 v1, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 187
    .local v3, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    move-object v4, v0

    .line 188
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    if-eqz v3, :cond_14

    .line 189
    const/16 v0, 0x4000

    :try_start_1
    new-array v0, v0, [B

    .local v0, "b":[B
    const-wide/16 v5, 0x0

    .line 190
    .local v5, "total":J
    :goto_0
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    move v8, v7

    .local v8, "n":I
    const/4 v9, -0x1

    const/4 v10, 0x0

    if-eq v7, v9, :cond_1

    .line 191
    int-to-long v11, v8

    add-long/2addr v5, v11

    .line 192
    const-wide/32 v11, 0x8000000

    cmp-long v7, v5, v11

    if-gtz v7, :cond_0

    .line 193
    invoke-virtual {v4, v0, v10, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 192
    :cond_0
    new-instance v7, Ljava/lang/Exception;

    const-string v9, "\u0627\u0644\u0645\u0644\u0641 \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u062d\u062f \u0627\u0644\u0622\u0645\u0646 128MB."

    invoke-direct {v7, v9}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "in":Ljava/io/InputStream;
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v7

    .line 195
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_1
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    .line 196
    .end local v0    # "b":[B
    .end local v5    # "total":J
    .end local v8    # "n":I
    .local v7, "image":[B
    :try_start_2
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 197
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_2
    invoke-direct {v1, v7}, Lcom/mimax/ai/LogoBinExtractorActivity;->parseParts([B)Ljava/util/ArrayList;

    move-result-object v3

    .line 198
    .local v3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    const/4 v0, 0x0

    .line 199
    .local v0, "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimax/ai/LogoBinExtractorActivity$Part;

    .local v5, "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    const-string v6, "logo"

    iget-object v8, v5, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    move-object v0, v5

    move-object v4, v0

    goto :goto_2

    .end local v5    # "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    :cond_3
    goto :goto_1

    :cond_4
    move-object v4, v0

    .line 200
    .end local v0    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .local v4, "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    :goto_2
    if-eqz v4, :cond_13

    .line 201
    iget v0, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataOffset:I

    iget v5, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataSize:I

    invoke-static {v7, v0, v5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 202
    .local v5, "payload":Ljava/nio/ByteBuffer;
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v6, 0x8

    if-lt v0, v6, :cond_12

    .line 203
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v11

    .line 204
    .local v11, "countLong":J
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v13

    .line 205
    .local v13, "totalLong":J
    const-wide/16 v15, 0x1

    cmp-long v0, v11, v15

    if-ltz v0, :cond_11

    const-wide/16 v15, 0x200

    cmp-long v0, v11, v15

    if-gtz v0, :cond_11

    .line 206
    const-wide/16 v15, 0x4

    mul-long v17, v11, v15

    const-wide/16 v19, 0x8

    add-long v17, v17, v19

    cmp-long v0, v13, v17

    if-ltz v0, :cond_10

    iget v0, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataSize:I

    int-to-long v9, v0

    cmp-long v0, v13, v9

    if-gtz v0, :cond_10

    .line 208
    long-to-int v9, v11

    .line 209
    .local v9, "count":I
    new-array v10, v9, [I

    .line 210
    .local v10, "offsets":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    if-ge v0, v9, :cond_8

    .line 211
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v17

    move-object/from16 v18, v7

    .end local v7    # "image":[B
    .local v18, "image":[B
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v6

    .line 212
    .local v6, "off":J
    move-object/from16 v17, v3

    .end local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .local v17, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    int-to-long v2, v9

    mul-long/2addr v2, v15

    add-long v2, v2, v19

    cmp-long v2, v6, v2

    if-ltz v2, :cond_7

    cmp-long v2, v6, v13

    if-gez v2, :cond_7

    .line 213
    long-to-int v2, v6

    aput v2, v10, v0

    .line 214
    if-lez v0, :cond_6

    aget v2, v10, v0

    add-int/lit8 v3, v0, -0x1

    aget v3, v10, v3

    if-le v2, v3, :cond_5

    goto :goto_4

    :cond_5
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u062c\u062f\u0648\u0644 \u0625\u0632\u0627\u062d\u0627\u062a \u0627\u0644\u0635\u0648\u0631 \u063a\u064a\u0631 \u0645\u0631\u062a\u0628."

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 210
    .end local v6    # "off":J
    :cond_6
    :goto_4
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, p1

    move-object/from16 v3, v17

    move-object/from16 v7, v18

    goto :goto_3

    .line 212
    .restart local v6    # "off":J
    :cond_7
    new-instance v2, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0625\u0632\u0627\u062d\u0629 \u0627\u0644\u0635\u0648\u0631\u0629 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u062e\u0627\u0631\u062c \u0627\u0644\u062d\u062f\u0648\u062f."

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 210
    .end local v6    # "off":J
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v18    # "image":[B
    .restart local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v7    # "image":[B
    :cond_8
    move-object/from16 v17, v3

    move-object/from16 v18, v7

    .line 216
    .end local v0    # "i":I
    .end local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v7    # "image":[B
    .restart local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v18    # "image":[B
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    .line 217
    .local v2, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    const-wide/16 v6, 0x0

    .line 218
    .local v6, "extractedTotal":J
    const/4 v0, 0x0

    move v3, v0

    .local v3, "i":I
    :goto_5
    if-ge v3, v9, :cond_f

    .line 219
    add-int/lit8 v0, v3, 0x1

    if-ge v0, v9, :cond_9

    add-int/lit8 v0, v3, 0x1

    aget v0, v10, v0

    goto :goto_6

    :cond_9
    long-to-int v0, v13

    :goto_6
    move/from16 v19, v0

    .line 220
    .local v19, "end":I
    aget v0, v10, v3

    move/from16 v8, v19

    .end local v19    # "end":I
    .local v8, "end":I
    if-le v8, v0, :cond_e

    .line 221
    iget v0, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataOffset:I

    aget v19, v10, v3

    add-int v15, v0, v19

    .line 222
    .local v15, "startAbs":I
    aget v0, v10, v3

    move-object/from16 v16, v4

    .end local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .local v16, "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    sub-int v4, v8, v0

    .line 224
    .local v4, "compressedLen":I
    new-instance v0, Ljava/util/zip/InflaterInputStream;

    move-object/from16 v19, v5

    .end local v5    # "payload":Ljava/nio/ByteBuffer;
    .local v19, "payload":Ljava/nio/ByteBuffer;
    new-instance v5, Ljava/io/ByteArrayInputStream;

    move-wide/from16 v23, v6

    move-object/from16 v6, v18

    .end local v18    # "image":[B
    .local v6, "image":[B
    .local v23, "extractedTotal":J
    invoke-direct {v5, v6, v15, v4}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v0, v5}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v5, v0

    .line 226
    .local v5, "inflater":Ljava/util/zip/InflaterInputStream;
    :try_start_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    move-object v7, v0

    .line 227
    .local v7, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v0, 0x2000

    :try_start_4
    new-array v0, v0, [B
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .local v0, "buf":[B
    const-wide/16 v25, 0x0

    .line 228
    .local v25, "size":J
    :goto_7
    move/from16 v18, v4

    .end local v4    # "compressedLen":I
    .local v18, "compressedLen":I
    :try_start_5
    invoke-virtual {v5, v0}, Ljava/util/zip/InflaterInputStream;->read([B)I

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move/from16 v27, v4

    move-object/from16 v28, v6

    const/4 v6, -0x1

    .end local v6    # "image":[B
    .local v27, "n":I
    .local v28, "image":[B
    if-eq v4, v6, :cond_b

    .line 229
    move-object/from16 v21, v7

    move/from16 v4, v27

    .end local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v27    # "n":I
    .local v4, "n":I
    .local v21, "out":Ljava/io/ByteArrayOutputStream;
    int-to-long v6, v4

    add-long v25, v25, v6

    int-to-long v6, v4

    add-long v23, v23, v6

    .line 230
    const-wide/32 v6, 0x4000000

    cmp-long v6, v25, v6

    if-gtz v6, :cond_a

    const-wide/32 v6, 0x10000000

    cmp-long v6, v23, v6

    if-gtz v6, :cond_a

    .line 232
    move-object/from16 v6, v21

    const/4 v7, 0x0

    .end local v21    # "out":Ljava/io/ByteArrayOutputStream;
    .local v6, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_6
    invoke-virtual {v6, v0, v7, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    move-object v7, v6

    move/from16 v4, v18

    move-object/from16 v6, v28

    goto :goto_7

    .line 230
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v21    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_a
    move-object/from16 v6, v21

    .line 231
    .end local v21    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    new-instance v7, Ljava/lang/Exception;

    move-object/from16 v20, v0

    .end local v0    # "buf":[B
    .local v20, "buf":[B
    const-string v0, "\u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0645\u0641\u0643\u0648\u0643\u0629 \u062a\u062c\u0627\u0648\u0632\u062a \u0627\u0644\u062d\u062f \u0627\u0644\u0622\u0645\u0646."

    invoke-direct {v7, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .end local v3    # "i":I
    .end local v5    # "inflater":Ljava/util/zip/InflaterInputStream;
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .end local v11    # "countLong":J
    .end local v13    # "totalLong":J
    .end local v15    # "startAbs":I
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v18    # "compressedLen":I
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .end local v23    # "extractedTotal":J
    .end local v28    # "image":[B
    .end local p1    # "uri":Landroid/net/Uri;
    throw v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 224
    .end local v4    # "n":I
    .end local v20    # "buf":[B
    .end local v25    # "size":J
    .restart local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .restart local v3    # "i":I
    .restart local v5    # "inflater":Ljava/util/zip/InflaterInputStream;
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    .restart local v11    # "countLong":J
    .restart local v13    # "totalLong":J
    .restart local v15    # "startAbs":I
    .restart local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v18    # "compressedLen":I
    .restart local v19    # "payload":Ljava/nio/ByteBuffer;
    .restart local v23    # "extractedTotal":J
    .restart local v28    # "image":[B
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_0
    move-exception v0

    move-object v4, v0

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    goto/16 :goto_9

    .line 234
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v0    # "buf":[B
    .restart local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v25    # "size":J
    .restart local v27    # "n":I
    :cond_b
    move-object/from16 v20, v0

    move-object v6, v7

    move/from16 v4, v27

    .end local v0    # "buf":[B
    .end local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v27    # "n":I
    .restart local v4    # "n":I
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v20    # "buf":[B
    :try_start_7
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 235
    .end local v4    # "n":I
    .end local v20    # "buf":[B
    .end local v25    # "size":J
    .local v0, "decoded":[B
    :try_start_8
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {v5}, Ljava/util/zip/InflaterInputStream;->close()V

    .line 236
    .end local v5    # "inflater":Ljava/util/zip/InflaterInputStream;
    new-instance v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/mimax/ai/LogoBinExtractorActivity$Item;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity$1;)V

    .line 237
    .local v4, "item":Lcom/mimax/ai/LogoBinExtractorActivity$Item;
    array-length v5, v0

    invoke-direct {v1, v5}, Lcom/mimax/ai/LogoBinExtractorActivity;->dimensions(I)[I

    move-result-object v5

    .line 238
    .local v5, "dims":[I
    if-eqz v5, :cond_c

    array-length v6, v0

    move/from16 v20, v8

    .end local v8    # "end":I
    .local v20, "end":I
    int-to-long v7, v6

    move/from16 v21, v9

    const/4 v6, 0x0

    .end local v9    # "count":I
    .local v21, "count":I
    aget v9, v5, v6

    move-wide/from16 v25, v7

    int-to-long v6, v9

    const/4 v9, 0x1

    aget v8, v5, v9

    move-object/from16 v29, v10

    .end local v10    # "offsets":[I
    .local v29, "offsets":[I
    int-to-long v9, v8

    mul-long/2addr v6, v9

    const-wide/16 v8, 0x4

    mul-long/2addr v6, v8

    cmp-long v6, v25, v6

    if-nez v6, :cond_d

    .line 239
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v10, 0x0

    aget v22, v5, v10

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x1

    aget v22, v5, v9

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%02d_%dx%d.png"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->name:Ljava/lang/String;

    .line 240
    aget v6, v5, v10

    const/4 v7, 0x1

    aget v8, v5, v7

    invoke-direct {v1, v0, v6, v8}, Lcom/mimax/ai/LogoBinExtractorActivity;->toPng([BII)[B

    move-result-object v6

    iput-object v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->bytes:[B

    .line 241
    iput-boolean v7, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->png:Z

    aget v6, v5, v10

    iput v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->width:I

    aget v6, v5, v7

    iput v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->height:I

    const/4 v6, 0x0

    goto :goto_8

    .line 238
    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v29    # "offsets":[I
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    :cond_c
    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    .line 243
    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v29    # "offsets":[I
    :cond_d
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    array-length v9, v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v7

    const-string v9, "%02d_%dbytes.rgba"

    invoke-static {v6, v9, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->name:Ljava/lang/String;

    .line 244
    iput-object v0, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->bytes:[B

    const/4 v6, 0x0

    iput-boolean v6, v4, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->png:Z

    .line 246
    :goto_8
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 218
    .end local v0    # "decoded":[B
    .end local v4    # "item":Lcom/mimax/ai/LogoBinExtractorActivity$Item;
    .end local v5    # "dims":[I
    .end local v15    # "startAbs":I
    .end local v18    # "compressedLen":I
    .end local v20    # "end":I
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, v16

    move-object/from16 v5, v19

    move/from16 v9, v21

    move-wide/from16 v6, v23

    move-object/from16 v18, v28

    move-object/from16 v10, v29

    const-wide/16 v15, 0x4

    goto/16 :goto_5

    .line 224
    .end local v21    # "count":I
    .end local v29    # "offsets":[I
    .local v5, "inflater":Ljava/util/zip/InflaterInputStream;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    .restart local v15    # "startAbs":I
    .restart local v18    # "compressedLen":I
    :catchall_1
    move-exception v0

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    move-object v4, v0

    move-wide/from16 v6, v23

    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v29    # "offsets":[I
    goto :goto_b

    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v29    # "offsets":[I
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    :catchall_2
    move-exception v0

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    move-object v4, v0

    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v29    # "offsets":[I
    goto :goto_9

    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v28    # "image":[B
    .end local v29    # "offsets":[I
    .local v6, "image":[B
    .restart local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    :catchall_3
    move-exception v0

    move-object/from16 v28, v6

    move-object v6, v7

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    move-object v4, v0

    .end local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .local v6, "out":Ljava/io/ByteArrayOutputStream;
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v28    # "image":[B
    .restart local v29    # "offsets":[I
    goto :goto_9

    .end local v18    # "compressedLen":I
    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v28    # "image":[B
    .end local v29    # "offsets":[I
    .local v4, "compressedLen":I
    .local v6, "image":[B
    .restart local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    :catchall_4
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v28, v6

    move-object v6, v7

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    move-object v4, v0

    .end local v4    # "compressedLen":I
    .end local v7    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .local v6, "out":Ljava/io/ByteArrayOutputStream;
    .restart local v18    # "compressedLen":I
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v28    # "image":[B
    .restart local v29    # "offsets":[I
    :goto_9
    :try_start_9
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v0

    move-object v7, v0

    :try_start_a
    invoke-virtual {v4, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .end local v3    # "i":I
    .end local v5    # "inflater":Ljava/util/zip/InflaterInputStream;
    .end local v11    # "countLong":J
    .end local v13    # "totalLong":J
    .end local v15    # "startAbs":I
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v18    # "compressedLen":I
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v23    # "extractedTotal":J
    .end local v28    # "image":[B
    .end local v29    # "offsets":[I
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_a
    throw v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .restart local v3    # "i":I
    .restart local v5    # "inflater":Ljava/util/zip/InflaterInputStream;
    .restart local v11    # "countLong":J
    .restart local v13    # "totalLong":J
    .restart local v15    # "startAbs":I
    .restart local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v18    # "compressedLen":I
    .restart local v19    # "payload":Ljava/nio/ByteBuffer;
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v23    # "extractedTotal":J
    .restart local v28    # "image":[B
    .restart local v29    # "offsets":[I
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_6
    move-exception v0

    move-object v4, v0

    move-wide/from16 v6, v23

    goto :goto_b

    .end local v18    # "compressedLen":I
    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v28    # "image":[B
    .end local v29    # "offsets":[I
    .restart local v4    # "compressedLen":I
    .local v6, "image":[B
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    :catchall_7
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v28, v6

    move/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v29, v10

    move-object v4, v0

    move-wide/from16 v6, v23

    .end local v4    # "compressedLen":I
    .end local v8    # "end":I
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .end local v23    # "extractedTotal":J
    .local v6, "extractedTotal":J
    .restart local v18    # "compressedLen":I
    .restart local v20    # "end":I
    .restart local v21    # "count":I
    .restart local v28    # "image":[B
    .restart local v29    # "offsets":[I
    :goto_b
    :try_start_b
    invoke-virtual {v5}, Ljava/util/zip/InflaterInputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    move-object v8, v0

    invoke-virtual {v4, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v4

    .line 220
    .end local v15    # "startAbs":I
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .end local v20    # "end":I
    .end local v21    # "count":I
    .end local v28    # "image":[B
    .end local v29    # "offsets":[I
    .local v4, "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .local v5, "payload":Ljava/nio/ByteBuffer;
    .restart local v8    # "end":I
    .restart local v9    # "count":I
    .restart local v10    # "offsets":[I
    .local v18, "image":[B
    :cond_e
    move-object/from16 v16, v4

    move-object/from16 v19, v5

    .end local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v5    # "payload":Ljava/nio/ByteBuffer;
    .restart local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v19    # "payload":Ljava/nio/ByteBuffer;
    new-instance v0, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062d\u062c\u0645 \u0645\u0636\u063a\u0648\u0637 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0644\u0644\u0635\u0648\u0631\u0629 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 248
    .end local v3    # "i":I
    .end local v8    # "end":I
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .restart local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v5    # "payload":Ljava/nio/ByteBuffer;
    :cond_f
    return-object v2

    .line 206
    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .end local v6    # "extractedTotal":J
    .end local v9    # "count":I
    .end local v10    # "offsets":[I
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v18    # "image":[B
    .local v3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .local v7, "image":[B
    :cond_10
    move-object/from16 v17, v3

    move-object/from16 v16, v4

    move-object/from16 v19, v5

    move-object/from16 v28, v7

    .line 207
    .end local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v5    # "payload":Ljava/nio/ByteBuffer;
    .end local v7    # "image":[B
    .restart local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v19    # "payload":Ljava/nio/ByteBuffer;
    .restart local v28    # "image":[B
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u062d\u062c\u0645 \u062c\u062f\u0648\u0644 \u0627\u0644\u0635\u0648\u0631 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d."

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .end local v28    # "image":[B
    .restart local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v5    # "payload":Ljava/nio/ByteBuffer;
    .restart local v7    # "image":[B
    :cond_11
    move-object/from16 v17, v3

    move-object/from16 v16, v4

    move-object/from16 v19, v5

    move-object/from16 v28, v7

    .end local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v5    # "payload":Ljava/nio/ByteBuffer;
    .end local v7    # "image":[B
    .restart local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v19    # "payload":Ljava/nio/ByteBuffer;
    .restart local v28    # "image":[B
    new-instance v0, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0639\u062f\u062f \u0627\u0644\u0635\u0648\u0631 \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    .end local v11    # "countLong":J
    .end local v13    # "totalLong":J
    .end local v16    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v17    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .end local v19    # "payload":Ljava/nio/ByteBuffer;
    .end local v28    # "image":[B
    .restart local v3    # "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    .restart local v4    # "logo":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v5    # "payload":Ljava/nio/ByteBuffer;
    .restart local v7    # "image":[B
    :cond_12
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0628\u064a\u0627\u0646\u0627\u062a \u0642\u0633\u0645 logo \u0642\u0635\u064a\u0631\u0629 \u0623\u0648 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629."

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 200
    .end local v5    # "payload":Ljava/nio/ByteBuffer;
    :cond_13
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0642\u0633\u0645 logo \u062f\u0627\u062e\u0644 \u0627\u0644\u0645\u0644\u0641."

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 186
    .end local v7    # "image":[B
    .local v3, "in":Ljava/io/InputStream;
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    :catchall_9
    move-exception v0

    move-object v2, v0

    goto :goto_d

    .line 188
    :cond_14
    :try_start_c
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641."

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v3    # "in":Ljava/io/InputStream;
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 186
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :goto_d
    :try_start_d
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_e

    :catchall_a
    move-exception v0

    move-object v5, v0

    :try_start_e
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "in":Ljava/io/InputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_e
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_b
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_15

    :try_start_f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_c

    goto :goto_f

    :catchall_c
    move-exception v0

    move-object v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15
    :goto_f
    throw v2
.end method

.method private parseParts([B)Ljava/util/ArrayList;
    .locals 23
    .param p1, "image"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/LogoBinExtractorActivity$Part;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 252
    move-object/from16 v0, p1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 253
    .local v1, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Part;>;"
    const/4 v2, 0x0

    .line 254
    .local v2, "offset":I
    :goto_0
    add-int/lit16 v3, v2, 0x200

    array-length v4, v0

    if-gt v3, v4, :cond_8

    .line 255
    const/16 v3, 0x200

    invoke-static {v0, v2, v3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 256
    .local v3, "h":Ljava/nio/ByteBuffer;
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    const v6, 0x58881688

    if-eq v5, v6, :cond_1

    .line 257
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u062a\u0648\u0642\u064a\u0639 MTK \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 \u0639\u0646\u062f \u0628\u062f\u0627\u064a\u0629 \u0627\u0644\u0645\u0644\u0641."

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 260
    :cond_1
    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v5

    .line 261
    .local v5, "dataSize":J
    const/16 v7, 0x20

    new-array v8, v7, [B

    .line 262
    .local v8, "nameBytes":[B
    add-int/lit8 v9, v2, 0x8

    invoke-static {v0, v9, v8, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    const/4 v7, 0x0

    .local v7, "nameLen":I
    :goto_1
    array-length v9, v8

    if-ge v7, v9, :cond_2

    aget-byte v9, v8, v7

    if-eqz v9, :cond_2

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 264
    :cond_2
    new-instance v9, Ljava/lang/String;

    const-string v10, "UTF-8"

    invoke-direct {v9, v8, v4, v7, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 265
    .local v4, "name":Ljava/lang/String;
    const/16 v9, 0x44

    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v9

    .line 266
    .local v9, "alignLong":J
    int-to-long v11, v2

    const-wide/16 v13, 0x200

    add-long/2addr v11, v13

    add-long/2addr v11, v5

    .line 267
    .local v11, "endLong":J
    array-length v15, v0

    int-to-long v13, v15

    cmp-long v13, v5, v13

    if-gtz v13, :cond_7

    array-length v13, v0

    int-to-long v13, v13

    cmp-long v13, v11, v13

    if-gtz v13, :cond_7

    .line 268
    const-wide/16 v13, 0x0

    cmp-long v13, v9, v13

    if-eqz v13, :cond_4

    const-wide/32 v13, 0x100000

    cmp-long v13, v9, v13

    if-lez v13, :cond_3

    goto :goto_2

    :cond_3
    long-to-int v13, v9

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v13, 0x1

    .line 269
    .local v13, "align":I
    :goto_3
    new-instance v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;

    const/4 v15, 0x0

    invoke-direct {v14, v15}, Lcom/mimax/ai/LogoBinExtractorActivity$Part;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity$1;)V

    .line 270
    .local v14, "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    iput-object v4, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->name:Ljava/lang/String;

    add-int/lit16 v15, v2, 0x200

    iput v15, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataOffset:I

    long-to-int v15, v5

    iput v15, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->dataSize:I

    .line 271
    iput v13, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->align:I

    const/16 v15, 0x40

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    iput v15, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->listEnd:I

    .line 272
    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    move/from16 v18, v7

    move-object v15, v8

    .end local v7    # "nameLen":I
    .end local v8    # "nameBytes":[B
    .local v15, "nameBytes":[B
    .local v18, "nameLen":I
    int-to-long v7, v13

    add-long/2addr v7, v5

    const-wide/16 v19, 0x1

    sub-long v7, v7, v19

    move-wide/from16 v19, v5

    .end local v5    # "dataSize":J
    .local v19, "dataSize":J
    int-to-long v5, v13

    div-long/2addr v7, v5

    int-to-long v5, v13

    mul-long/2addr v7, v5

    .line 274
    .local v7, "padded":J
    int-to-long v5, v2

    const-wide/16 v16, 0x200

    add-long v5, v5, v16

    add-long/2addr v5, v7

    .line 275
    .local v5, "next":J
    move-object/from16 v16, v3

    .end local v3    # "h":Ljava/nio/ByteBuffer;
    .local v16, "h":Ljava/nio/ByteBuffer;
    iget v3, v14, Lcom/mimax/ai/LogoBinExtractorActivity$Part;->listEnd:I

    if-nez v3, :cond_6

    move-wide/from16 v21, v7

    .end local v7    # "padded":J
    .local v21, "padded":J
    int-to-long v7, v2

    cmp-long v3, v5, v7

    if-lez v3, :cond_8

    array-length v3, v0

    int-to-long v7, v3

    cmp-long v3, v5, v7

    if-lez v3, :cond_5

    goto :goto_4

    .line 276
    :cond_5
    long-to-int v2, v5

    .line 277
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "next":J
    .end local v9    # "alignLong":J
    .end local v11    # "endLong":J
    .end local v13    # "align":I
    .end local v14    # "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v15    # "nameBytes":[B
    .end local v16    # "h":Ljava/nio/ByteBuffer;
    .end local v18    # "nameLen":I
    .end local v19    # "dataSize":J
    .end local v21    # "padded":J
    goto/16 :goto_0

    .line 275
    .restart local v4    # "name":Ljava/lang/String;
    .restart local v5    # "next":J
    .restart local v7    # "padded":J
    .restart local v9    # "alignLong":J
    .restart local v11    # "endLong":J
    .restart local v13    # "align":I
    .restart local v14    # "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .restart local v15    # "nameBytes":[B
    .restart local v16    # "h":Ljava/nio/ByteBuffer;
    .restart local v18    # "nameLen":I
    .restart local v19    # "dataSize":J
    :cond_6
    move-wide/from16 v21, v7

    .end local v7    # "padded":J
    .restart local v21    # "padded":J
    goto :goto_4

    .line 267
    .end local v13    # "align":I
    .end local v14    # "p":Lcom/mimax/ai/LogoBinExtractorActivity$Part;
    .end local v15    # "nameBytes":[B
    .end local v16    # "h":Ljava/nio/ByteBuffer;
    .end local v18    # "nameLen":I
    .end local v19    # "dataSize":J
    .end local v21    # "padded":J
    .restart local v3    # "h":Ljava/nio/ByteBuffer;
    .local v5, "dataSize":J
    .local v7, "nameLen":I
    .restart local v8    # "nameBytes":[B
    :cond_7
    move-object/from16 v16, v3

    move-wide/from16 v19, v5

    move/from16 v18, v7

    move-object v15, v8

    .end local v3    # "h":Ljava/nio/ByteBuffer;
    .end local v5    # "dataSize":J
    .end local v7    # "nameLen":I
    .end local v8    # "nameBytes":[B
    .restart local v15    # "nameBytes":[B
    .restart local v16    # "h":Ljava/nio/ByteBuffer;
    .restart local v18    # "nameLen":I
    .restart local v19    # "dataSize":J
    new-instance v3, Ljava/lang/Exception;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062d\u062c\u0645 \u0642\u0633\u0645 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u064a\u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u0645\u0644\u0641."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 278
    .end local v4    # "name":Ljava/lang/String;
    .end local v9    # "alignLong":J
    .end local v11    # "endLong":J
    .end local v15    # "nameBytes":[B
    .end local v16    # "h":Ljava/nio/ByteBuffer;
    .end local v18    # "nameLen":I
    .end local v19    # "dataSize":J
    :cond_8
    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 279
    return-object v1

    .line 278
    :cond_9
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0623\u0642\u0633\u0627\u0645 MTK."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private pickInput()V
    .locals 2

    .line 114
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 115
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    const/16 v1, 0x2455

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 118
    return-void
.end method

.method private saveZip()V
    .locals 3

    .line 121
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->resultZip:Ljava/io/File;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->resultZip:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "logo_bin_extracted.zip"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    const/16 v1, 0x2456

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 127
    return-void

    .line 121
    .end local v0    # "i":Landroid/content/Intent;
    :cond_1
    :goto_0
    return-void
.end method

.method private toPng([BII)[B
    .locals 10
    .param p1, "bgra"    # [B
    .param p2, "width"    # I
    .param p3, "height"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    mul-int v0, p2, p3

    .line 305
    .local v0, "pixels":I
    new-array v1, v0, [I

    .line 306
    .local v1, "argb":[I
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v3, 0x0

    .local v3, "p":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 307
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    .local v4, "b":I
    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    .local v5, "g":I
    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    .local v6, "r":I
    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    .line 308
    .local v7, "a":I
    shl-int/lit8 v8, v7, 0x18

    shl-int/lit8 v9, v6, 0x10

    or-int/2addr v8, v9

    shl-int/lit8 v9, v5, 0x8

    or-int/2addr v8, v9

    or-int/2addr v8, v4

    aput v8, v1, v2

    .line 306
    .end local v4    # "b":I
    .end local v5    # "g":I
    .end local v6    # "r":I
    .end local v7    # "a":I
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x4

    goto :goto_0

    .line 310
    .end local v2    # "i":I
    .end local v3    # "p":I
    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p2, p3, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 311
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 312
    .local v3, "out":Ljava/io/ByteArrayOutputStream;
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v2, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 313
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 314
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    return-object v4

    .line 312
    :cond_1
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 PNG."

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4
.end method


# virtual methods
.method synthetic lambda$extract$3$com-mimax-ai-LogoBinExtractorActivity(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 3
    .param p1, "finalText"    # Ljava/lang/String;
    .param p2, "items"    # Ljava/util/ArrayList;

    .line 169
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 170
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0645 \u0627\u0633\u062a\u062e\u0631\u0627\u062c "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u062c\u0632\u0621\u0627\u064b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 173
    return-void
.end method

.method synthetic lambda$extract$4$com-mimax-ai-LogoBinExtractorActivity(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Throwable;

    .line 176
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget-object v0, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 179
    return-void
.end method

.method synthetic lambda$extract$5$com-mimax-ai-LogoBinExtractorActivity(Landroid/net/Uri;)V
    .locals 11
    .param p1, "uri"    # Landroid/net/Uri;

    .line 140
    :try_start_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "logo_bin_extractor"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    .local v0, "work":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u0639\u0645\u0644."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "uri":Landroid/net/Uri;
    throw v1

    .line 142
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, "logo_bin_extracted.zip"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    .local v1, "zip":Ljava/io/File;
    invoke-direct {p0, p1}, Lcom/mimax/ai/LogoBinExtractorActivity;->parseAndExtract(Landroid/net/Uri;)Ljava/util/ArrayList;

    move-result-object v2

    .line 144
    .local v2, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    .local v3, "log":Ljava/lang/StringBuilder;
    const/4 v4, 0x0

    .local v4, "pngs":I
    const/4 v5, 0x0

    .line 146
    .local v5, "raw":I
    new-instance v6, Ljava/util/zip/ZipOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v7}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 147
    .local v6, "out":Ljava/util/zip/ZipOutputStream;
    :try_start_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;

    .line 148
    .local v8, "item":Lcom/mimax/ai/LogoBinExtractorActivity$Item;
    new-instance v9, Ljava/util/zip/ZipEntry;

    iget-object v10, v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->name:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 149
    iget-object v9, v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->bytes:[B

    invoke-virtual {v6, v9}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 150
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 151
    iget-boolean v9, v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->png:Z

    if-eqz v9, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 152
    :goto_2
    iget-object v9, v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->name:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "  \u2022  "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v8, Lcom/mimax/ai/LogoBinExtractorActivity$Item;->bytes:[B

    array-length v10, v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " bytes\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    nop

    .end local v8    # "item":Lcom/mimax/ai/LogoBinExtractorActivity$Item;
    goto :goto_1

    .line 154
    :cond_3
    new-instance v7, Ljava/util/zip/ZipEntry;

    const-string v8, "README_AR.txt"

    invoke-direct {v7, v8}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 155
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Mi_Max Ai - Logo.bin Extractor\nPNG files are decoded from BGRA32 where dimensions are known.\nRGBA files contain raw BGRA pixel bytes when dimensions are unknown.\nThis tool only extracts data; it does not flash or modify a device.\n\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "UTF-8"

    .line 159
    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    .line 155
    invoke-virtual {v6, v7}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 160
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    :try_start_2
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 162
    .end local v6    # "out":Ljava/util/zip/ZipOutputStream;
    iput-object v1, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->resultZip:Ljava/io/File;

    .line 163
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c.\n\u0639\u062f\u062f \u0627\u0644\u0623\u062c\u0632\u0627\u0621: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 164
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n\u0635\u0648\u0631 PNG: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n\u0645\u0644\u0641\u0627\u062a RGBA \u063a\u064a\u0631 \u0627\u0644\u0645\u0639\u0631\u0648\u0641\u0629 \u0627\u0644\u0623\u0628\u0639\u0627\u062f: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n\n\u0645\u062d\u062a\u0648\u064a\u0627\u062a \u0627\u0644\u0623\u0631\u0634\u064a\u0641:\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 168
    .local v6, "finalText":Ljava/lang/String;
    new-instance v7, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, v6, v2}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v7}, Lcom/mimax/ai/LogoBinExtractorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 180
    .end local v0    # "work":Ljava/io/File;
    .end local v1    # "zip":Ljava/io/File;
    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .end local v3    # "log":Ljava/lang/StringBuilder;
    .end local v4    # "pngs":I
    .end local v5    # "raw":I
    .end local v6    # "finalText":Ljava/lang/String;
    goto :goto_4

    .line 146
    .restart local v0    # "work":Ljava/io/File;
    .restart local v1    # "zip":Ljava/io/File;
    .restart local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .restart local v3    # "log":Ljava/lang/StringBuilder;
    .restart local v4    # "pngs":I
    .restart local v5    # "raw":I
    .local v6, "out":Ljava/util/zip/ZipOutputStream;
    :catchall_0
    move-exception v7

    :try_start_3
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v8

    :try_start_4
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "uri":Landroid/net/Uri;
    :goto_3
    throw v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 174
    .end local v0    # "work":Ljava/io/File;
    .end local v1    # "zip":Ljava/io/File;
    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/LogoBinExtractorActivity$Item;>;"
    .end local v3    # "log":Ljava/lang/StringBuilder;
    .end local v4    # "pngs":I
    .end local v5    # "raw":I
    .end local v6    # "out":Ljava/util/zip/ZipOutputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_2
    move-exception v0

    .line 175
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v1, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 181
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_4
    return-void
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-LogoBinExtractorActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 80
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->pickInput()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-LogoBinExtractorActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 94
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->saveZip()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-LogoBinExtractorActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 100
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "request"    # I
    .param p2, "result"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 130
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 131
    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 132
    :cond_0
    const/16 v0, 0x2455

    if-ne p1, v0, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/LogoBinExtractorActivity;->extract(Landroid/net/Uri;)V

    goto :goto_0

    .line 133
    :cond_1
    const/16 v0, 0x2456

    if-ne p1, v0, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/LogoBinExtractorActivity;->copyZip(Landroid/net/Uri;)V

    .line 134
    :cond_2
    :goto_0
    return-void

    .line 131
    :cond_3
    :goto_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "state"    # Landroid/os/Bundle;

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 58
    .local v0, "th":Lcom/mimax/ai/Theme;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    .local v1, "page":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 60
    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    iget v2, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 63
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 64
    .local v2, "title":Landroid/widget/TextView;
    const-string v3, "Logo.bin Extractor"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget v3, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 67
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    .local v3, "description":Landroid/widget/TextView;
    const-string v5, "\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0635\u0648\u0631 MediaTek \u0645\u0646 logo.bin \u0648\u062d\u0641\u0638 \u0627\u0644\u0635\u0648\u0631 \u0627\u0644\u0645\u0639\u0631\u0648\u0641\u0629 \u0628\u0635\u064a\u063a\u0629 PNG\u060c \u0648\u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u0630\u0627\u062a \u0627\u0644\u0623\u0628\u0639\u0627\u062f \u063a\u064a\u0631 \u0627\u0644\u0645\u0639\u0631\u0648\u0641\u0629 \u0628\u0635\u064a\u063a\u0629 RGBA. \u0627\u0644\u0623\u062f\u0627\u0629 \u0644\u0644\u0642\u0631\u0627\u0621\u0629 \u0648\u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0641\u0642\u0637 \u0648\u0644\u0627 \u062a\u0641\u0644\u0651\u0634 \u0623\u064a \u0634\u064a\u0621."

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget v5, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v3, v8, v6, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 74
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 77
    .local v6, "choose":Landroid/widget/Button;
    const-string v7, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0645\u0644\u0641 logo.bin"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 78
    invoke-virtual {v6, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 79
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x32

    invoke-direct {p0, v9}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v7, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v7, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    .line 83
    iget-object v7, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    const-string v10, "\u0627\u062e\u062a\u0631 \u0645\u0644\u0641 logo.bin \u0644\u0644\u0628\u062f\u0621."

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v7, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    iget v10, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    iget-object v7, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    iget-object v5, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v4

    invoke-virtual {v5, v8, v7, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    .line 90
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    const-string v5, "\u062d\u0641\u0638 \u0645\u0644\u0641 ZIP \u0627\u0644\u0645\u0633\u062a\u062e\u0631\u062c"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 92
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setEnabled(Z)V

    .line 93
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v7

    invoke-direct {v5, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    iget-object v4, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->export:Landroid/widget/Button;

    new-instance v5, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 97
    .local v4, "back":Landroid/widget/Button;
    const-string v5, "\u0631\u062c\u0648\u0639"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {v4, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 99
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2c

    invoke-direct {p0, v7}, Lcom/mimax/ai/LogoBinExtractorActivity;->dp(I)I

    move-result v7

    invoke-direct {v5, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v5, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/mimax/ai/LogoBinExtractorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/LogoBinExtractorActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-virtual {p0, v1}, Lcom/mimax/ai/LogoBinExtractorActivity;->setContentView(Landroid/view/View;)V

    .line 103
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinExtractorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v7, "input_path"

    invoke-virtual {v5, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 104
    .local v5, "inputPath":Ljava/lang/String;
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    .line 105
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 106
    .local v7, "input":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Ljava/io/File;->canRead()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v7}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mimax/ai/LogoBinExtractorActivity;->extract(Landroid/net/Uri;)V

    goto :goto_0

    .line 107
    :cond_0
    iget-object v8, p0, Lcom/mimax/ai/LogoBinExtractorActivity;->status:Landroid/widget/TextView;

    const-string v9, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u062d\u062f\u062f \u0645\u0646 \u0645\u062f\u064a\u0631 \u0627\u0644\u0645\u0644\u0641\u0627\u062a."

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    .end local v7    # "input":Ljava/io/File;
    :cond_1
    :goto_0
    return-void
.end method
