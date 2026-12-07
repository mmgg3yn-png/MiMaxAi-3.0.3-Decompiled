.class final Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;
.super Ljava/lang/Object;
.source "ExtensionActivity.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/ExtensionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InputStreamCopy"
.end annotation


# instance fields
.field final in:Ljava/io/InputStream;

.field final out:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 2
    .param p1, "i"    # Ljava/io/InputStream;
    .param p2, "o"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->in:Ljava/io/InputStream;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->out:Ljava/io/OutputStream;

    return-void

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0645\u0644\u0641 \u0627\u0644\u0646\u0633\u062e"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    return-void
.end method

.method copy()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .local v0, "b":[B
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->in:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    move v2, v1

    .local v2, "n":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$InputStreamCopy;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    return-void
.end method
