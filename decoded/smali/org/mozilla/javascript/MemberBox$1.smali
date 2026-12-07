.class Lorg/mozilla/javascript/MemberBox$1;
.super Lorg/mozilla/javascript/BaseFunction;
.source "MemberBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/javascript/MemberBox;->asGetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/javascript/MemberBox;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/MemberBox;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lorg/mozilla/javascript/MemberBox;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "prototype"    # Lorg/mozilla/javascript/Scriptable;

    .line 124
    iput-object p1, p0, Lorg/mozilla/javascript/MemberBox$1;->this$0:Lorg/mozilla/javascript/MemberBox;

    iput-object p4, p0, Lorg/mozilla/javascript/MemberBox$1;->val$name:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lorg/mozilla/javascript/BaseFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    return-void
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "callScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "originalArgs"    # [Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Lorg/mozilla/javascript/MemberBox$1;->this$0:Lorg/mozilla/javascript/MemberBox;

    .line 134
    .local v0, "nativeGetter":Lorg/mozilla/javascript/MemberBox;
    iget-object v1, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    if-nez v1, :cond_0

    .line 135
    move-object v1, p3

    .line 136
    .local v1, "getterThis":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .local v2, "args":[Ljava/lang/Object;
    goto :goto_0

    .line 138
    .end local v1    # "getterThis":Ljava/lang/Object;
    .end local v2    # "args":[Ljava/lang/Object;
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 139
    .restart local v1    # "getterThis":Ljava/lang/Object;
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v2

    .line 141
    .restart local v2    # "args":[Ljava/lang/Object;
    :goto_0
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/mozilla/javascript/MemberBox$1;->val$name:Ljava/lang/String;

    return-object v0
.end method
