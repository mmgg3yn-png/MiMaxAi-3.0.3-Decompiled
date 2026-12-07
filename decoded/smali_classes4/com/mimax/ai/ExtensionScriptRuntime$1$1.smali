.class Lcom/mimax/ai/ExtensionScriptRuntime$1$1;
.super Ljava/lang/Object;
.source "ExtensionScriptRuntime.java"

# interfaces
.implements Lorg/mozilla/javascript/ClassShutter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/ExtensionScriptRuntime$1;->makeContext()Lorg/mozilla/javascript/Context;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/ExtensionScriptRuntime$1;


# direct methods
.method constructor <init>(Lcom/mimax/ai/ExtensionScriptRuntime$1;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/ExtensionScriptRuntime$1;

    .line 46
    iput-object p1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$1$1;->this$0:Lcom/mimax/ai/ExtensionScriptRuntime$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visibleToScripts(Ljava/lang/String;)Z
    .locals 1
    .param p1, "className"    # Ljava/lang/String;

    .line 49
    const-class v0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
