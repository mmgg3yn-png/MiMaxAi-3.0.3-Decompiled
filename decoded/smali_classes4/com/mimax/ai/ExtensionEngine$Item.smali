.class public final Lcom/mimax/ai/ExtensionEngine$Item;
.super Ljava/lang/Object;
.source "ExtensionEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/ExtensionEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field public final dir:Ljava/io/File;

.field public final enabled:Z

.field public final id:Ljava/lang/String;

.field public final manifest:Lorg/json/JSONObject;

.field public final name:Ljava/lang/String;

.field public final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/io/File;Lorg/json/JSONObject;Z)V
    .locals 2
    .param p1, "d"    # Ljava/io/File;
    .param p2, "m"    # Lorg/json/JSONObject;
    .param p3, "e"    # Z

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mimax/ai/ExtensionEngine$Item;->dir:Ljava/io/File;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionEngine$Item;->manifest:Lorg/json/JSONObject;

    const-string v0, "id"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    .line 38
    const-string v0, "name"

    iget-object v1, p0, Lcom/mimax/ai/ExtensionEngine$Item;->id:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    const-string v0, "version"

    const-string v1, "1.0"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/ExtensionEngine$Item;->version:Ljava/lang/String;

    .line 39
    iput-boolean p3, p0, Lcom/mimax/ai/ExtensionEngine$Item;->enabled:Z

    .line 40
    return-void
.end method
