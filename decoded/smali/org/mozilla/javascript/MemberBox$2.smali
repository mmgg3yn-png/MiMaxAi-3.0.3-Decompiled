.class Lorg/mozilla/javascript/MemberBox$2;
.super Lorg/mozilla/javascript/BaseFunction;
.source "MemberBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/javascript/MemberBox;->asSetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;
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

    .line 160
    iput-object p1, p0, Lorg/mozilla/javascript/MemberBox$2;->this$0:Lorg/mozilla/javascript/MemberBox;

    iput-object p4, p0, Lorg/mozilla/javascript/MemberBox$2;->val$name:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lorg/mozilla/javascript/BaseFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    return-void
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "callScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "originalArgs"    # [Ljava/lang/Object;

    .line 167
    iget-object v0, p0, Lorg/mozilla/javascript/MemberBox$2;->this$0:Lorg/mozilla/javascript/MemberBox;

    .line 170
    .local v0, "nativeSetter":Lorg/mozilla/javascript/MemberBox;
    array-length v1, p4

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v2, p4, v1

    iget-object v3, v0, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    aget-object v1, v3, v1

    .line 176
    invoke-static {v1}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v1

    .line 172
    invoke-static {p1, p3, v2, v1}, Lorg/mozilla/javascript/FunctionObject;->convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 179
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    iget-object v2, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    if-nez v2, :cond_1

    .line 180
    move-object v2, p3

    .line 181
    .local v2, "setterThis":Ljava/lang/Object;
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    .local v3, "args":[Ljava/lang/Object;
    goto :goto_1

    .line 183
    .end local v2    # "setterThis":Ljava/lang/Object;
    .end local v3    # "args":[Ljava/lang/Object;
    :cond_1
    iget-object v2, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 184
    .restart local v2    # "setterThis":Ljava/lang/Object;
    filled-new-array {p3, v1}, [Ljava/lang/Object;

    move-result-object v3

    .line 186
    .restart local v3    # "args":[Ljava/lang/Object;
    :goto_1
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    return-object v4
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/javascript/MemberBox$2;->val$name:Ljava/lang/String;

    return-object v0
.end method
