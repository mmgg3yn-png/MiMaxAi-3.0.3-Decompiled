.class final Lorg/mozilla/javascript/NativeString;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeString.java"


# static fields
.field private static final ConstructorId_charAt:I = -0x5

.field private static final ConstructorId_charCodeAt:I = -0x6

.field private static final ConstructorId_concat:I = -0xe

.field private static final ConstructorId_equalsIgnoreCase:I = -0x1e

.field private static final ConstructorId_fromCharCode:I = -0x1

.field private static final ConstructorId_fromCodePoint:I = -0x2

.field private static final ConstructorId_indexOf:I = -0x7

.field private static final ConstructorId_lastIndexOf:I = -0x8

.field private static final ConstructorId_localeCompare:I = -0x23

.field private static final ConstructorId_match:I = -0x1f

.field private static final ConstructorId_raw:I = -0x3

.field private static final ConstructorId_replace:I = -0x21

.field private static final ConstructorId_replaceAll:I = -0x22

.field private static final ConstructorId_search:I = -0x20

.field private static final ConstructorId_slice:I = -0xf

.field private static final ConstructorId_split:I = -0x9

.field private static final ConstructorId_substr:I = -0xd

.field private static final ConstructorId_substring:I = -0xa

.field private static final ConstructorId_toLocaleLowerCase:I = -0x24

.field private static final ConstructorId_toLowerCase:I = -0xb

.field private static final ConstructorId_toUpperCase:I = -0xc

.field private static final Id_anchor:I = 0x1c

.field private static final Id_at:I = 0x34

.field private static final Id_big:I = 0x15

.field private static final Id_blink:I = 0x16

.field private static final Id_bold:I = 0x10

.field private static final Id_charAt:I = 0x5

.field private static final Id_charCodeAt:I = 0x6

.field private static final Id_codePointAt:I = 0x2e

.field private static final Id_concat:I = 0xe

.field private static final Id_constructor:I = 0x1

.field private static final Id_endsWith:I = 0x2b

.field private static final Id_equals:I = 0x1d

.field private static final Id_equalsIgnoreCase:I = 0x1e

.field private static final Id_fixed:I = 0x12

.field private static final Id_fontcolor:I = 0x1a

.field private static final Id_fontsize:I = 0x19

.field private static final Id_includes:I = 0x29

.field private static final Id_indexOf:I = 0x7

.field private static final Id_italics:I = 0x11

.field private static final Id_lastIndexOf:I = 0x8

.field private static final Id_length:I = 0x1

.field private static final Id_link:I = 0x1b

.field private static final Id_localeCompare:I = 0x23

.field private static final Id_match:I = 0x1f

.field private static final Id_normalize:I = 0x2c

.field private static final Id_padEnd:I = 0x30

.field private static final Id_padStart:I = 0x2f

.field private static final Id_repeat:I = 0x2d

.field private static final Id_replace:I = 0x21

.field private static final Id_replaceAll:I = 0x22

.field private static final Id_search:I = 0x20

.field private static final Id_slice:I = 0xf

.field private static final Id_small:I = 0x14

.field private static final Id_split:I = 0x9

.field private static final Id_startsWith:I = 0x2a

.field private static final Id_strike:I = 0x13

.field private static final Id_sub:I = 0x18

.field private static final Id_substr:I = 0xd

.field private static final Id_substring:I = 0xa

.field private static final Id_sup:I = 0x17

.field private static final Id_toLocaleLowerCase:I = 0x24

.field private static final Id_toLocaleUpperCase:I = 0x25

.field private static final Id_toLowerCase:I = 0xb

.field private static final Id_toSource:I = 0x3

.field private static final Id_toString:I = 0x2

.field private static final Id_toUpperCase:I = 0xc

.field private static final Id_trim:I = 0x26

.field private static final Id_trimEnd:I = 0x33

.field private static final Id_trimLeft:I = 0x27

.field private static final Id_trimRight:I = 0x28

.field private static final Id_trimStart:I = 0x32

.field private static final Id_valueOf:I = 0x4

.field private static final MAX_INSTANCE_ID:I = 0x1

.field private static final MAX_PROTOTYPE_ID:I = 0x34

.field private static final STRING_TAG:Ljava/lang/Object;

.field private static final SymbolId_iterator:I = 0x31

.field private static final serialVersionUID:J = 0xcc57334977d230fL


# instance fields
.field private string:Ljava/lang/CharSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-string v0, "String"

    sput-object v0, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 40
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 42
    return-void
.end method

.method private defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 5
    .param p1, "value"    # Ljava/lang/Object;

    .line 887
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeString;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 888
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 889
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 890
    .local v1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v2, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v1, v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 891
    const-string v2, "value"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 892
    const-string v2, "writable"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 893
    const-string v2, "enumerable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 894
    const-string v2, "configurable"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 895
    return-object v1
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 36
    new-instance v0, Lorg/mozilla/javascript/NativeString;

    const-string v1, ""

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/NativeString;-><init>(Ljava/lang/CharSequence;)V

    .line 37
    .local v0, "obj":Lorg/mozilla/javascript/NativeString;
    const/16 v1, 0x34

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeString;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 38
    return-void
.end method

.method private static js_concat(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 6
    .param p0, "target"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1026
    array-length v0, p1

    .line 1027
    .local v0, "N":I
    if-nez v0, :cond_0

    .line 1028
    return-object p0

    .line 1029
    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1030
    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1031
    .local v1, "arg":Ljava/lang/String;
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1036
    .end local v1    # "arg":Ljava/lang/String;
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 1037
    .local v1, "size":I
    new-array v2, v0, [Ljava/lang/String;

    .line 1038
    .local v2, "argsAsStrings":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v0, :cond_2

    .line 1039
    aget-object v4, p1, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1040
    .local v4, "s":Ljava/lang/String;
    aput-object v4, v2, v3

    .line 1041
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v1, v5

    .line 1038
    .end local v4    # "s":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1044
    .end local v3    # "i":I
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1045
    .local v3, "result":Ljava/lang/StringBuilder;
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1046
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-eq v4, v0, :cond_3

    .line 1047
    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1046
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1049
    .end local v4    # "i":I
    :cond_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private static js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I
    .locals 10
    .param p0, "methodId"    # I
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 904
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 905
    .local v1, "searchStr":Ljava/lang/String;
    const/4 v2, 0x1

    invoke-static {p2, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v3

    .line 907
    .local v3, "position":D
    const/16 v5, 0x2b

    const/16 v6, 0x2a

    if-eq p0, v6, :cond_1

    if-eq p0, v5, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    .line 908
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    int-to-double v5, v0

    cmpl-double v0, v3, v5

    if-lez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    double-to-int v0, v3

    :goto_0
    return v0

    .line 911
    :cond_1
    const/4 v7, -0x1

    if-eq p0, v6, :cond_2

    if-eq p0, v5, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_2

    .line 912
    return v7

    .line 915
    :cond_2
    const-wide/16 v8, 0x0

    cmpg-double v8, v3, v8

    if-gez v8, :cond_3

    const-wide/16 v3, 0x0

    goto :goto_1

    .line 916
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v3, v8

    goto :goto_1

    .line 917
    :cond_4
    if-ne p0, v5, :cond_6

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_6

    .line 918
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v3, v8

    .line 920
    :cond_6
    :goto_1
    if-ne v5, p0, :cond_a

    .line 921
    array-length v5, p2

    if-eqz v5, :cond_7

    array-length v5, p2

    if-eq v5, v2, :cond_7

    array-length v5, p2

    const/4 v6, 0x2

    if-ne v5, v6, :cond_8

    aget-object v2, p2, v2

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v2, v5, :cond_8

    .line 924
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v3, v2

    .line 925
    :cond_8
    double-to-int v2, v3

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_2

    :cond_9
    move v0, v7

    :goto_2
    return v0

    .line 927
    :cond_a
    if-ne p0, v6, :cond_c

    double-to-int v2, v3

    .line 928
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_3

    :cond_b
    move v0, v7

    goto :goto_3

    :cond_c
    double-to-int v0, v3

    .line 929
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 927
    :goto_3
    return v0
.end method

.method private static js_lastIndexOf(Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 5
    .param p0, "target"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 938
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    .line 939
    .local v0, "search":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v1

    .line 941
    .local v1, "end":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    int-to-double v3, v3

    cmpl-double v3, v1, v3

    if-lez v3, :cond_0

    goto :goto_0

    .line 942
    :cond_0
    const-wide/16 v3, 0x0

    cmpg-double v3, v1, v3

    if-gez v3, :cond_2

    const-wide/16 v1, 0x0

    goto :goto_1

    .line 941
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    int-to-double v1, v3

    .line 944
    :cond_2
    :goto_1
    double-to-int v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v3

    return v3
.end method

.method private static js_pad(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;Z)Ljava/lang/String;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "atStart"    # Z

    .line 1119
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1120
    .local v0, "pad":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toLength([Ljava/lang/Object;I)J

    move-result-wide v2

    .line 1121
    .local v2, "intMaxLength":J
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    .line 1122
    return-object v0

    .line 1125
    :cond_0
    const-string v4, " "

    .line 1126
    .local v4, "filler":Ljava/lang/String;
    array-length v5, p3

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    const/4 v5, 0x1

    aget-object v6, p3, v5

    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1127
    aget-object v6, p3, v5

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1128
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v6, v5, :cond_1

    .line 1129
    return-object v0

    .line 1134
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    int-to-long v5, v5

    sub-long v5, v2, v5

    long-to-int v5, v5

    .line 1135
    .local v5, "fillLen":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1137
    .local v6, "concat":Ljava/lang/StringBuilder;
    :cond_2
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1138
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lt v7, v5, :cond_2

    .line 1139
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1141
    if-eqz p4, :cond_3

    .line 1142
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1145
    :cond_3
    invoke-virtual {v6, v1, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static js_raw(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 1165
    array-length v0, p2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p2, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1166
    .local v0, "arg0":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1168
    .local v1, "cooked":Lorg/mozilla/javascript/Scriptable;
    const-string v2, "raw"

    invoke-static {v1, v2, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    .line 1169
    .local v2, "rawValue":Ljava/lang/Object;
    invoke-static {p0, p1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1171
    .local v3, "raw":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1172
    .local v4, "rawLength":J
    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-gtz v6, :cond_4

    .line 1175
    long-to-int v6, v4

    .line 1176
    .local v6, "literalSegments":I
    if-gtz v6, :cond_1

    const-string v7, ""

    return-object v7

    .line 1178
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 1179
    .local v7, "elements":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .line 1183
    .local v8, "nextIndex":I
    :goto_1
    invoke-static {v3, v8, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectIndex(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v9

    .line 1184
    .local v9, "next":Ljava/lang/Object;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1185
    .local v10, "nextSeg":Ljava/lang/String;
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1186
    add-int/lit8 v8, v8, 0x1

    .line 1187
    if-ne v8, v6, :cond_2

    .line 1188
    nop

    .line 1197
    .end local v9    # "next":Ljava/lang/Object;
    .end local v10    # "nextSeg":Ljava/lang/String;
    return-object v7

    .line 1191
    .restart local v9    # "next":Ljava/lang/Object;
    .restart local v10    # "nextSeg":Ljava/lang/String;
    :cond_2
    array-length v11, p2

    if-le v11, v8, :cond_3

    .line 1192
    aget-object v9, p2, v8

    .line 1193
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 1194
    .local v11, "nextSub":Ljava/lang/String;
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1196
    .end local v9    # "next":Ljava/lang/Object;
    .end local v10    # "nextSeg":Ljava/lang/String;
    .end local v11    # "nextSub":Ljava/lang/String;
    :cond_3
    goto :goto_1

    .line 1173
    .end local v6    # "literalSegments":I
    .end local v7    # "elements":Ljava/lang/StringBuilder;
    .end local v8    # "nextIndex":I
    :cond_4
    const-string v6, "raw.length > 2147483647"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6
.end method

.method private static js_repeat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1080
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1081
    .local v0, "str":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v2

    .line 1083
    .local v2, "cnt":D
    const-wide/16 v4, 0x0

    cmpg-double v6, v2, v4

    if-ltz v6, :cond_5

    const-wide/high16 v6, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v6, v2, v6

    if-eqz v6, :cond_5

    .line 1087
    cmpl-double v4, v2, v4

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 1091
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    double-to-long v6, v2

    mul-long/2addr v4, v6

    .line 1093
    .local v4, "size":J
    const-wide v6, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v6, v2, v6

    if-gtz v6, :cond_3

    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-gtz v6, :cond_3

    .line 1097
    new-instance v6, Ljava/lang/StringBuilder;

    long-to-int v7, v4

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1098
    .local v6, "retval":Ljava/lang/StringBuilder;
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1100
    const/4 v7, 0x1

    .line 1101
    .local v7, "i":I
    double-to-int v8, v2

    .line 1102
    .local v8, "icnt":I
    :goto_0
    div-int/lit8 v9, v8, 0x2

    if-gt v7, v9, :cond_1

    .line 1103
    invoke-virtual {v6, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1104
    mul-int/lit8 v7, v7, 0x2

    goto :goto_0

    .line 1106
    :cond_1
    if-ge v7, v8, :cond_2

    .line 1107
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    sub-int v10, v8, v7

    mul-int/2addr v9, v10

    invoke-virtual {v6, v1, v9}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1110
    :cond_2
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1094
    .end local v6    # "retval":Ljava/lang/StringBuilder;
    .end local v7    # "i":I
    .end local v8    # "icnt":I
    :cond_3
    const-string v1, "Invalid size or count value"

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 1088
    .end local v4    # "size":J
    :cond_4
    :goto_1
    const-string v1, ""

    return-object v1

    .line 1084
    :cond_5
    const-string v1, "Invalid count value"

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static js_slice(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 10
    .param p0, "target"    # Ljava/lang/CharSequence;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1053
    array-length v0, p1

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    if-ge v0, v3, :cond_0

    move-wide v4, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    .line 1055
    .local v4, "begin":D
    :goto_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1056
    .local v0, "length":I
    cmpg-double v6, v4, v1

    if-gez v6, :cond_1

    .line 1057
    int-to-double v6, v0

    add-double/2addr v4, v6

    .line 1058
    cmpg-double v6, v4, v1

    if-gez v6, :cond_2

    const-wide/16 v4, 0x0

    goto :goto_1

    .line 1059
    :cond_1
    int-to-double v6, v0

    cmpl-double v6, v4, v6

    if-lez v6, :cond_2

    .line 1060
    int-to-double v4, v0

    .line 1063
    :cond_2
    :goto_1
    array-length v6, p1

    const/4 v7, 0x2

    if-lt v6, v7, :cond_6

    aget-object v6, p1, v3

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v6, v7, :cond_3

    goto :goto_3

    .line 1066
    :cond_3
    aget-object v3, p1, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    .line 1067
    .local v6, "end":D
    cmpg-double v3, v6, v1

    if-gez v3, :cond_4

    .line 1068
    int-to-double v8, v0

    add-double/2addr v6, v8

    .line 1069
    cmpg-double v1, v6, v1

    if-gez v1, :cond_5

    const-wide/16 v6, 0x0

    goto :goto_2

    .line 1070
    :cond_4
    int-to-double v1, v0

    cmpl-double v1, v6, v1

    if-lez v1, :cond_5

    .line 1071
    int-to-double v6, v0

    .line 1073
    :cond_5
    :goto_2
    cmpg-double v1, v6, v4

    if-gez v1, :cond_7

    move-wide v6, v4

    goto :goto_4

    .line 1064
    .end local v6    # "end":D
    :cond_6
    :goto_3
    int-to-double v6, v0

    .line 1075
    .restart local v6    # "end":D
    :cond_7
    :goto_4
    double-to-int v1, v4

    double-to-int v2, v6

    invoke-interface {p0, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method

.method private static js_substr(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 9
    .param p0, "target"    # Ljava/lang/CharSequence;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 988
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 989
    return-object p0

    .line 992
    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v2

    .line 994
    .local v2, "begin":D
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 996
    .local v0, "length":I
    const-wide/16 v4, 0x0

    cmpg-double v6, v2, v4

    if-gez v6, :cond_1

    .line 997
    int-to-double v6, v0

    add-double/2addr v2, v6

    .line 998
    cmpg-double v6, v2, v4

    if-gez v6, :cond_2

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 999
    :cond_1
    int-to-double v6, v0

    cmpl-double v6, v2, v6

    if-lez v6, :cond_2

    .line 1000
    int-to-double v2, v0

    .line 1003
    :cond_2
    :goto_0
    int-to-double v6, v0

    .line 1004
    .local v6, "end":D
    array-length v8, p1

    if-le v8, v1, :cond_4

    .line 1005
    aget-object v1, p1, v1

    .line 1007
    .local v1, "lengthArg":Ljava/lang/Object;
    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 1008
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    .line 1009
    cmpg-double v4, v6, v4

    if-gez v4, :cond_3

    .line 1010
    const-wide/16 v6, 0x0

    .line 1012
    :cond_3
    add-double/2addr v6, v2

    .line 1013
    int-to-double v4, v0

    cmpl-double v4, v6, v4

    if-lez v4, :cond_4

    .line 1014
    int-to-double v6, v0

    .line 1019
    .end local v1    # "lengthArg":Ljava/lang/Object;
    :cond_4
    double-to-int v1, v2

    double-to-int v4, v6

    invoke-interface {p0, v1, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method

.method private static js_substring(Lorg/mozilla/javascript/Context;Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Ljava/lang/CharSequence;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 951
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 952
    .local v0, "length":I
    const/4 v1, 0x0

    invoke-static {p2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v1

    .line 955
    .local v1, "start":D
    const-wide/16 v3, 0x0

    cmpg-double v5, v1, v3

    if-gez v5, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    .line 956
    :cond_0
    int-to-double v5, v0

    cmpl-double v5, v1, v5

    if-lez v5, :cond_1

    int-to-double v1, v0

    .line 958
    :cond_1
    :goto_0
    array-length v5, p2

    const/4 v6, 0x1

    if-le v5, v6, :cond_6

    aget-object v5, p2, v6

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v7, :cond_2

    goto :goto_2

    .line 961
    :cond_2
    aget-object v5, p2, v6

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v5

    .line 962
    .local v5, "end":D
    cmpg-double v3, v5, v3

    if-gez v3, :cond_3

    const-wide/16 v5, 0x0

    goto :goto_1

    .line 963
    :cond_3
    int-to-double v3, v0

    cmpl-double v3, v5, v3

    if-lez v3, :cond_4

    int-to-double v5, v0

    .line 966
    :cond_4
    :goto_1
    cmpg-double v3, v5, v1

    if-gez v3, :cond_7

    .line 967
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    const/16 v4, 0x78

    if-eq v3, v4, :cond_5

    .line 968
    move-wide v3, v1

    .line 969
    .local v3, "temp":D
    move-wide v1, v5

    .line 970
    move-wide v5, v3

    .line 971
    .end local v3    # "temp":D
    goto :goto_3

    .line 973
    :cond_5
    move-wide v5, v1

    goto :goto_3

    .line 959
    .end local v5    # "end":D
    :cond_6
    :goto_2
    int-to-double v5, v0

    .line 977
    .restart local v5    # "end":D
    :cond_7
    :goto_3
    double-to-int v3, v1

    double-to-int v4, v5

    invoke-interface {p1, v3, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    return-object v3
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 781
    const-class v0, Lorg/mozilla/javascript/NativeString;

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/NativeString;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/NativeString;

    return-object v0
.end method

.method private static tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "tag"    # Ljava/lang/String;
    .param p4, "attribute"    # Ljava/lang/String;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 794
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 795
    .local v0, "str":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 796
    .local v1, "result":Ljava/lang/StringBuilder;
    const/16 v2, 0x3c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 799
    const/4 v2, 0x0

    invoke-static {p5, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 800
    .local v2, "attributeValue":Ljava/lang/String;
    const-string v3, "\""

    const-string v4, "&quot;"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 801
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "=\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x22

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 803
    .end local v2    # "attributeValue":Ljava/lang/String;
    :cond_0
    const/16 v2, 0x3e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 804
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 331
    sget-object v0, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 332
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 334
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 337
    .local v0, "id":I
    :goto_0
    const/16 v1, 0x16

    const-wide/16 v2, 0x0

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    .line 775
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "String.prototype has no method: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 776
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 758
    :pswitch_1
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 759
    .local v1, "str":Ljava/lang/String;
    array-length v2, p5

    if-lt v2, v5, :cond_1

    aget-object v2, p5, v6

    goto :goto_1

    :cond_1
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 760
    .local v2, "targetArg":Ljava/lang/Object;
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    .line 761
    .local v3, "len":I
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-int v4, v4

    .line 763
    .local v4, "relativeIndex":I
    if-ltz v4, :cond_2

    move v5, v4

    goto :goto_2

    :cond_2
    add-int v5, v3, v4

    .line 765
    .local v5, "k":I
    :goto_2
    if-ltz v5, :cond_4

    if-lt v5, v3, :cond_3

    goto :goto_3

    .line 769
    :cond_3
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 766
    :cond_4
    :goto_3
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v6

    .line 773
    .end local v1    # "str":Ljava/lang/String;
    .end local v2    # "targetArg":Ljava/lang/Object;
    .end local v3    # "len":I
    .end local v4    # "relativeIndex":I
    .end local v5    # "k":I
    :pswitch_2
    new-instance v1, Lorg/mozilla/javascript/NativeStringIterator;

    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, p3, v2}, Lorg/mozilla/javascript/NativeStringIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-object v1

    .line 749
    :pswitch_3
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 750
    .restart local v1    # "str":Ljava/lang/String;
    invoke-static {p5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v4

    .line 752
    .local v4, "cnt":D
    cmpg-double v2, v4, v2

    if-ltz v2, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v2, v2

    cmpl-double v2, v4, v2

    if-ltz v2, :cond_5

    goto :goto_4

    :cond_5
    double-to-int v2, v4

    .line 754
    invoke-virtual {v1, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5

    .line 752
    :cond_6
    :goto_4
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_5
    return-object v2

    .line 745
    .end local v1    # "str":Ljava/lang/String;
    .end local v4    # "cnt":D
    :pswitch_4
    invoke-static {p2, p4, p1, p5}, Lorg/mozilla/javascript/NativeString;->js_repeat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 718
    :pswitch_5
    array-length v1, p5

    if-eqz v1, :cond_c

    aget-object v1, p5, v6

    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_7

    .line 724
    :cond_7
    invoke-static {p5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 727
    .local v1, "formStr":Ljava/lang/String;
    sget-object v2, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-virtual {v2}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    sget-object v2, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    .local v2, "form":Ljava/text/Normalizer$Form;
    goto :goto_6

    .line 728
    .end local v2    # "form":Ljava/text/Normalizer$Form;
    :cond_8
    sget-object v2, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-virtual {v2}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 729
    sget-object v2, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    .restart local v2    # "form":Ljava/text/Normalizer$Form;
    goto :goto_6

    .line 730
    .end local v2    # "form":Ljava/text/Normalizer$Form;
    :cond_9
    sget-object v2, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-virtual {v2}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 731
    sget-object v2, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    .restart local v2    # "form":Ljava/text/Normalizer$Form;
    goto :goto_6

    .line 732
    .end local v2    # "form":Ljava/text/Normalizer$Form;
    :cond_a
    sget-object v2, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-virtual {v2}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 733
    sget-object v2, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    .line 738
    .restart local v2    # "form":Ljava/text/Normalizer$Form;
    :goto_6
    nop

    .line 739
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 738
    invoke-static {v3, v2}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 735
    .end local v2    # "form":Ljava/text/Normalizer$Form;
    :cond_b
    const-string v2, "The normalization form should be one of \'NFC\', \'NFD\', \'NFKC\', \'NFKD\'."

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 719
    .end local v1    # "formStr":Ljava/lang/String;
    :cond_c
    :goto_7
    nop

    .line 720
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    .line 719
    invoke-static {v1, v2}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 469
    :pswitch_6
    nop

    .line 470
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 471
    .local v1, "thisString":Ljava/lang/String;
    array-length v2, p5

    if-lez v2, :cond_e

    aget-object v2, p5, v6

    instance-of v2, v2, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v2, :cond_e

    .line 472
    aget-object v2, p5, v6

    .line 474
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    sget-object v3, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    .line 473
    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v2

    .line 472
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_8

    .line 476
    :cond_d
    const-class v2, Ljava/lang/String;

    .line 478
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 479
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 476
    const-string v3, "msg.first.arg.not.regexp"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 483
    :cond_e
    :goto_8
    invoke-static {v0, v1, p5}, Lorg/mozilla/javascript/NativeString;->js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I

    move-result v2

    .line 485
    .local v2, "idx":I
    const/16 v3, 0x29

    const/4 v4, -0x1

    if-ne v0, v3, :cond_10

    .line 486
    if-eq v2, v4, :cond_f

    goto :goto_9

    :cond_f
    move v5, v6

    :goto_9
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 488
    :cond_10
    const/16 v3, 0x2a

    if-ne v0, v3, :cond_12

    .line 489
    if-nez v2, :cond_11

    goto :goto_a

    :cond_11
    move v5, v6

    :goto_a
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 491
    :cond_12
    const/16 v3, 0x2b

    if-ne v0, v3, :cond_14

    .line 492
    if-eq v2, v4, :cond_13

    goto :goto_b

    :cond_13
    move v5, v6

    :goto_b
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 498
    .end local v1    # "thisString":Ljava/lang/String;
    .end local v2    # "idx":I
    :cond_14
    :pswitch_7
    const/16 v1, 0x2f

    if-ne v0, v1, :cond_15

    goto :goto_c

    :cond_15
    move v5, v6

    :goto_c
    invoke-static {p2, p4, p1, p5, v5}, Lorg/mozilla/javascript/NativeString;->js_pad(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 703
    :pswitch_8
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 704
    .local v1, "str":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 706
    .local v2, "chars":[C
    const/4 v3, 0x0

    .line 708
    .local v3, "start":I
    array-length v4, v2

    .line 709
    .local v4, "end":I
    :goto_d
    if-le v4, v3, :cond_16

    add-int/lit8 v5, v4, -0x1

    aget-char v5, v2, v5

    .line 710
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 711
    add-int/lit8 v4, v4, -0x1

    goto :goto_d

    .line 714
    :cond_16
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 688
    .end local v1    # "str":Ljava/lang/String;
    .end local v2    # "chars":[C
    .end local v3    # "start":I
    .end local v4    # "end":I
    :pswitch_9
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 689
    .restart local v1    # "str":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 691
    .restart local v2    # "chars":[C
    const/4 v3, 0x0

    .line 692
    .restart local v3    # "start":I
    :goto_e
    array-length v4, v2

    if-ge v3, v4, :cond_17

    aget-char v4, v2, v3

    .line 693
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 694
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 696
    :cond_17
    array-length v4, v2

    .line 698
    .restart local v4    # "end":I
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 669
    .end local v1    # "str":Ljava/lang/String;
    .end local v2    # "chars":[C
    .end local v3    # "start":I
    .end local v4    # "end":I
    :pswitch_a
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 670
    .restart local v1    # "str":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 672
    .restart local v2    # "chars":[C
    const/4 v3, 0x0

    .line 673
    .restart local v3    # "start":I
    :goto_f
    array-length v4, v2

    if-ge v3, v4, :cond_18

    aget-char v4, v2, v3

    .line 674
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 675
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 677
    :cond_18
    array-length v4, v2

    .line 678
    .restart local v4    # "end":I
    :goto_10
    if-le v4, v3, :cond_19

    add-int/lit8 v5, v4, -0x1

    aget-char v5, v2, v5

    .line 679
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v5

    if-eqz v5, :cond_19

    .line 680
    add-int/lit8 v4, v4, -0x1

    goto :goto_10

    .line 683
    :cond_19
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 658
    .end local v1    # "str":Ljava/lang/String;
    .end local v2    # "chars":[C
    .end local v3    # "start":I
    .end local v4    # "end":I
    :pswitch_b
    nop

    .line 659
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 660
    .local v2, "thisStr":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v3

    .line 661
    .local v3, "locale":Ljava/util/Locale;
    array-length v4, p5

    if-lez v4, :cond_1a

    invoke-virtual {p2, v1}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 662
    aget-object v1, p5, v6

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 663
    .local v1, "lang":Ljava/lang/String;
    new-instance v4, Ljava/util/Locale;

    invoke-direct {v4, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object v3, v4

    .line 665
    .end local v1    # "lang":Ljava/lang/String;
    :cond_1a
    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 647
    .end local v2    # "thisStr":Ljava/lang/String;
    .end local v3    # "locale":Ljava/util/Locale;
    :pswitch_c
    nop

    .line 648
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 649
    .restart local v2    # "thisStr":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v3

    .line 650
    .restart local v3    # "locale":Ljava/util/Locale;
    array-length v4, p5

    if-lez v4, :cond_1b

    invoke-virtual {p2, v1}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 651
    aget-object v1, p5, v6

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 652
    .restart local v1    # "lang":Ljava/lang/String;
    new-instance v4, Ljava/util/Locale;

    invoke-direct {v4, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object v3, v4

    .line 654
    .end local v1    # "lang":Ljava/lang/String;
    :cond_1b
    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 637
    .end local v2    # "thisStr":Ljava/lang/String;
    .end local v3    # "locale":Ljava/util/Locale;
    :pswitch_d
    nop

    .line 638
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 639
    .local v1, "thisStr":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v2

    .line 640
    .local v2, "collator":Ljava/text/Collator;
    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ljava/text/Collator;->setStrength(I)V

    .line 641
    invoke-virtual {v2, v5}, Ljava/text/Collator;->setDecomposition(I)V

    .line 642
    nop

    .line 643
    invoke-static {p5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    int-to-double v3, v3

    .line 642
    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    return-object v3

    .line 616
    .end local v1    # "thisStr":Ljava/lang/String;
    .end local v2    # "collator":Ljava/text/Collator;
    :pswitch_e
    const/16 v1, 0x1f

    if-ne v0, v1, :cond_1c

    .line 617
    const/4 v1, 0x1

    move v7, v1

    .local v1, "actionType":I
    goto :goto_11

    .line 618
    .end local v1    # "actionType":I
    :cond_1c
    const/16 v1, 0x20

    if-ne v0, v1, :cond_1d

    .line 619
    const/4 v1, 0x4

    move v7, v1

    .restart local v1    # "actionType":I
    goto :goto_11

    .line 620
    .end local v1    # "actionType":I
    :cond_1d
    const/16 v1, 0x21

    if-ne v0, v1, :cond_1e

    .line 621
    const/4 v1, 0x2

    move v7, v1

    .restart local v1    # "actionType":I
    goto :goto_11

    .line 623
    .end local v1    # "actionType":I
    :cond_1e
    const/4 v1, 0x3

    move v7, v1

    .line 626
    .local v7, "actionType":I
    :goto_11
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 627
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v1

    .line 628
    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, v7

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/RegExpProxy;->action(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    .line 627
    return-object v1

    .line 604
    .end local v7    # "actionType":I
    :pswitch_f
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 605
    .local v1, "s1":Ljava/lang/String;
    invoke-static {p5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 606
    .local v2, "s2":Ljava/lang/String;
    const/16 v3, 0x1d

    if-ne v0, v3, :cond_1f

    .line 607
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_12

    :cond_1f
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    .line 606
    :goto_12
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 599
    .end local v1    # "s1":Ljava/lang/String;
    .end local v2    # "s2":Ljava/lang/String;
    :pswitch_10
    const-string v4, "a"

    const-string v5, "name"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 596
    :pswitch_11
    const-string v4, "a"

    const-string v5, "href"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 593
    :pswitch_12
    const-string v4, "font"

    const-string v5, "color"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 590
    :pswitch_13
    const-string v4, "font"

    const-string v5, "size"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 587
    :pswitch_14
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "sub"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 584
    :pswitch_15
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "sup"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 581
    :pswitch_16
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "blink"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 578
    :pswitch_17
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "big"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 575
    :pswitch_18
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "small"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 572
    :pswitch_19
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "strike"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 569
    :pswitch_1a
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "tt"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 566
    :pswitch_1b
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "i"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 563
    :pswitch_1c
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "b"

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 556
    :pswitch_1d
    nop

    .line 558
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    .line 557
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 559
    .local v1, "target":Ljava/lang/CharSequence;
    invoke-static {v1, p5}, Lorg/mozilla/javascript/NativeString;->js_slice(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v2

    return-object v2

    .line 549
    .end local v1    # "target":Ljava/lang/CharSequence;
    :pswitch_1e
    nop

    .line 550
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 551
    .local v1, "thisStr":Ljava/lang/String;
    invoke-static {v1, p5}, Lorg/mozilla/javascript/NativeString;->js_concat(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 541
    .end local v1    # "thisStr":Ljava/lang/String;
    :pswitch_1f
    nop

    .line 543
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    .line 542
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 544
    .local v1, "target":Ljava/lang/CharSequence;
    invoke-static {v1, p5}, Lorg/mozilla/javascript/NativeString;->js_substr(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v2

    return-object v2

    .line 534
    .end local v1    # "target":Ljava/lang/CharSequence;
    :pswitch_20
    nop

    .line 535
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 536
    .local v1, "thisStr":Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 526
    .end local v1    # "thisStr":Ljava/lang/String;
    :pswitch_21
    nop

    .line 527
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 528
    .restart local v1    # "thisStr":Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 517
    .end local v1    # "thisStr":Ljava/lang/String;
    :pswitch_22
    nop

    .line 519
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    .line 518
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 520
    .local v1, "target":Ljava/lang/CharSequence;
    invoke-static {p2, v1, p5}, Lorg/mozilla/javascript/NativeString;->js_substring(Lorg/mozilla/javascript/Context;Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v2

    return-object v2

    .line 509
    .end local v1    # "target":Ljava/lang/CharSequence;
    :pswitch_23
    nop

    .line 510
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 511
    .local v1, "thisStr":Ljava/lang/String;
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v2

    .line 512
    invoke-interface {v2, p2, p3, v1, p5}, Lorg/mozilla/javascript/RegExpProxy;->js_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 511
    return-object v2

    .line 502
    .end local v1    # "thisStr":Ljava/lang/String;
    :pswitch_24
    nop

    .line 503
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 504
    .restart local v1    # "thisStr":Ljava/lang/String;
    invoke-static {v1, p5}, Lorg/mozilla/javascript/NativeString;->js_lastIndexOf(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 461
    .end local v1    # "thisStr":Ljava/lang/String;
    :pswitch_25
    nop

    .line 462
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 463
    .local v1, "thisString":Ljava/lang/String;
    const/4 v2, 0x7

    invoke-static {v2, v1, p5}, Lorg/mozilla/javascript/NativeString;->js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 446
    .end local v1    # "thisString":Ljava/lang/String;
    :pswitch_26
    nop

    .line 448
    invoke-static {p2, p4, p1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    .line 447
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 449
    .local v1, "target":Ljava/lang/CharSequence;
    invoke-static {p5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v5

    .line 450
    .local v5, "pos":D
    cmpg-double v2, v5, v2

    const/4 v3, 0x5

    if-ltz v2, :cond_22

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    int-to-double v7, v2

    cmpl-double v2, v5, v7

    if-ltz v2, :cond_20

    goto :goto_13

    .line 454
    :cond_20
    double-to-int v2, v5

    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 455
    .local v2, "c":C
    if-ne v0, v3, :cond_21

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 456
    :cond_21
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v3

    return-object v3

    .line 451
    .end local v2    # "c":C
    :cond_22
    :goto_13
    if-ne v0, v3, :cond_23

    return-object v4

    .line 452
    :cond_23
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v2

    .line 438
    .end local v1    # "target":Ljava/lang/CharSequence;
    .end local v5    # "pos":D
    :pswitch_27
    invoke-static {p4, p1}, Lorg/mozilla/javascript/NativeString;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 439
    .local v1, "s":Ljava/lang/CharSequence;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(new String(\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\"))"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 433
    .end local v1    # "s":Ljava/lang/CharSequence;
    :pswitch_28
    invoke-static {p4, p1}, Lorg/mozilla/javascript/NativeString;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 434
    .local v1, "cs":Ljava/lang/CharSequence;
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_24

    move-object v2, v1

    goto :goto_14

    :cond_24
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_14
    return-object v2

    .line 413
    .end local v1    # "cs":Ljava/lang/CharSequence;
    :pswitch_29
    array-length v1, p5

    if-nez v1, :cond_25

    .line 414
    const-string v1, ""

    .local v1, "s":Ljava/lang/CharSequence;
    goto :goto_15

    .line 415
    .end local v1    # "s":Ljava/lang/CharSequence;
    :cond_25
    aget-object v1, p5, v6

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    if-eqz p4, :cond_26

    .line 418
    aget-object v1, p5, v6

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "s":Ljava/lang/CharSequence;
    goto :goto_15

    .line 420
    .end local v1    # "s":Ljava/lang/CharSequence;
    :cond_26
    aget-object v1, p5, v6

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 422
    .restart local v1    # "s":Ljava/lang/CharSequence;
    :goto_15
    if-nez p4, :cond_27

    .line 424
    new-instance v2, Lorg/mozilla/javascript/NativeString;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/NativeString;-><init>(Ljava/lang/CharSequence;)V

    return-object v2

    .line 427
    :cond_27
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_28

    move-object v2, v1

    goto :goto_16

    :cond_28
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_16
    return-object v2

    .line 396
    .end local v1    # "s":Ljava/lang/CharSequence;
    :pswitch_2a
    array-length v1, p5

    .line 397
    .local v1, "n":I
    if-ge v1, v5, :cond_29

    .line 398
    return-object v4

    .line 400
    :cond_29
    new-array v2, v1, [C

    .line 401
    .local v2, "chars":[C
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    if-eq v3, v1, :cond_2a

    .line 402
    aget-object v4, p5, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toUint16(Ljava/lang/Object;)C

    move-result v4

    aput-char v4, v2, v3

    .line 401
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 404
    .end local v3    # "i":I
    :cond_2a
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([C)V

    return-object v3

    .line 375
    .end local v1    # "n":I
    .end local v2    # "chars":[C
    :pswitch_2b
    array-length v1, p5

    .line 376
    .restart local v1    # "n":I
    if-ge v1, v5, :cond_2b

    .line 377
    return-object v4

    .line 379
    :cond_2b
    new-array v2, v1, [I

    .line 380
    .local v2, "codePoints":[I
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_18
    if-eq v3, v1, :cond_2d

    .line 381
    aget-object v4, p5, v3

    .line 382
    .local v4, "arg":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v5

    .line 383
    .local v5, "codePoint":I
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v7

    .line 384
    .local v7, "num":D
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2c

    .line 385
    invoke-static {v5}, Ljava/lang/Character;->isValidCodePoint(I)Z

    move-result v9

    if-eqz v9, :cond_2c

    .line 389
    aput v5, v2, v3

    .line 380
    .end local v4    # "arg":Ljava/lang/Object;
    .end local v5    # "codePoint":I
    .end local v7    # "num":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 386
    .restart local v4    # "arg":Ljava/lang/Object;
    .restart local v5    # "codePoint":I
    .restart local v7    # "num":D
    :cond_2c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Invalid code point "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 387
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 386
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 391
    .end local v3    # "i":I
    .end local v4    # "arg":Ljava/lang/Object;
    .end local v5    # "codePoint":I
    .end local v7    # "num":D
    :cond_2d
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2, v6, v1}, Ljava/lang/String;-><init>([III)V

    return-object v3

    .line 408
    .end local v1    # "n":I
    .end local v2    # "codePoints":[I
    :pswitch_2c
    invoke-static {p2, p3, p5}, Lorg/mozilla/javascript/NativeString;->js_raw(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1

    .line 357
    :pswitch_2d
    array-length v1, p5

    if-lez v1, :cond_2e

    .line 358
    aget-object v1, p5, v6

    .line 360
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 359
    invoke-static {p2, p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 361
    array-length v1, p5

    sub-int/2addr v1, v5

    new-array v1, v1, [Ljava/lang/Object;

    .line 362
    .local v1, "newArgs":[Ljava/lang/Object;
    array-length v2, v1

    invoke-static {p5, v5, v1, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 363
    move-object p5, v1

    .line 364
    .end local v1    # "newArgs":[Ljava/lang/Object;
    goto :goto_19

    .line 365
    :cond_2e
    nop

    .line 367
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 366
    invoke-static {p2, p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 369
    :goto_19
    neg-int v0, v0

    .line 370
    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch -0x24
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
        :pswitch_0
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_0
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_28
        :pswitch_26
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_2
        :pswitch_9
        :pswitch_8
        :pswitch_1
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 82
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "fromCharCode"

    const/4 v5, 0x1

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 83
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "fromCodePoint"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 84
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "raw"

    const/4 v3, -0x3

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 85
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "charAt"

    const/4 v11, 0x2

    const/4 v9, -0x5

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 86
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "charCodeAt"

    const/4 v5, 0x2

    const/4 v3, -0x6

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 87
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "indexOf"

    const/4 v9, -0x7

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 88
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "lastIndexOf"

    const/4 v3, -0x8

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 89
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "split"

    const/4 v11, 0x3

    const/16 v9, -0x9

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 90
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "substring"

    const/4 v5, 0x3

    const/16 v3, -0xa

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 91
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "toLowerCase"

    const/4 v11, 0x1

    const/16 v9, -0xb

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 92
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "toUpperCase"

    const/4 v5, 0x1

    const/16 v3, -0xc

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 93
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "substr"

    const/4 v11, 0x3

    const/16 v9, -0xd

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 94
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "concat"

    const/4 v5, 0x2

    const/16 v3, -0xe

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 95
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "slice"

    const/16 v9, -0xf

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 96
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "equalsIgnoreCase"

    const/16 v3, -0x1e

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 98
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "match"

    const/4 v11, 0x2

    const/16 v9, -0x1f

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 99
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "search"

    const/16 v3, -0x20

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 100
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "replace"

    const/16 v9, -0x21

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 101
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "replaceAll"

    const/16 v3, -0x22

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 102
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "localeCompare"

    const/16 v9, -0x23

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 103
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "toLocaleLowerCase"

    const/4 v5, 0x1

    const/16 v3, -0x24

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 105
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 106
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 58
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    const/4 v0, 0x7

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeString;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 61
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1203
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "italics"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "indexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "endsWith"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "trimLeft"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "replace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "localeCompare"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "padStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "substring"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "charCodeAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "fontsize"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "equalsIgnoreCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "normalize"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "split"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "small"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "slice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "match"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "fixed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "blink"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "includes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "trim"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "link"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "bold"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "sup"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "sub"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "big"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x32

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "toUpperCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "lastIndexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "trimStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x30

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "trimRight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "toLocaleUpperCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "substr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "strike"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "search"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "repeat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "padEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2f

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "trimEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x31

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "toLowerCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_27
    const-string v0, "replaceAll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_28
    const-string v0, "equals"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_29
    const-string v0, "codePointAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    goto :goto_1

    :sswitch_2a
    const-string v0, "concat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_2b
    const-string v0, "charAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2c
    const-string v0, "anchor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_2d
    const-string v0, "toLocaleLowerCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto :goto_1

    :sswitch_2e
    const-string v0, "fontcolor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto :goto_1

    :sswitch_2f
    const-string v0, "startsWith"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    goto :goto_1

    :sswitch_30
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_31
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_32
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1358
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 1355
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x34

    .line 1356
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1352
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x33

    .line 1353
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1349
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x32

    .line 1350
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1346
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x30

    .line 1347
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1343
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x2f

    .line 1344
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1340
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x2e

    .line 1341
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1337
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x2d

    .line 1338
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1334
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x2c

    .line 1335
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1331
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x2b

    .line 1332
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1328
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x2a

    .line 1329
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1325
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x29

    .line 1326
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1322
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x28

    .line 1323
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1319
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x27

    .line 1320
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1316
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x26

    .line 1317
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1313
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x25

    .line 1314
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1310
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x24

    .line 1311
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1307
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x23

    .line 1308
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1304
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x22

    .line 1305
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1301
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x21

    .line 1302
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1298
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0x20

    .line 1299
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1295
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0x1f

    .line 1296
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1292
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0x1e

    .line 1293
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1289
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0x1d

    .line 1290
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1286
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0x1c

    .line 1287
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1283
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0x1b

    .line 1284
    .restart local v0    # "id":I
    goto :goto_2

    .line 1280
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0x1a

    .line 1281
    .restart local v0    # "id":I
    goto :goto_2

    .line 1277
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0x19

    .line 1278
    .restart local v0    # "id":I
    goto :goto_2

    .line 1274
    .end local v0    # "id":I
    :pswitch_1b
    const/16 v0, 0x18

    .line 1275
    .restart local v0    # "id":I
    goto :goto_2

    .line 1271
    .end local v0    # "id":I
    :pswitch_1c
    const/16 v0, 0x17

    .line 1272
    .restart local v0    # "id":I
    goto :goto_2

    .line 1268
    .end local v0    # "id":I
    :pswitch_1d
    const/16 v0, 0x16

    .line 1269
    .restart local v0    # "id":I
    goto :goto_2

    .line 1265
    .end local v0    # "id":I
    :pswitch_1e
    const/16 v0, 0x15

    .line 1266
    .restart local v0    # "id":I
    goto :goto_2

    .line 1262
    .end local v0    # "id":I
    :pswitch_1f
    const/16 v0, 0x14

    .line 1263
    .restart local v0    # "id":I
    goto :goto_2

    .line 1259
    .end local v0    # "id":I
    :pswitch_20
    const/16 v0, 0x13

    .line 1260
    .restart local v0    # "id":I
    goto :goto_2

    .line 1256
    .end local v0    # "id":I
    :pswitch_21
    const/16 v0, 0x12

    .line 1257
    .restart local v0    # "id":I
    goto :goto_2

    .line 1253
    .end local v0    # "id":I
    :pswitch_22
    const/16 v0, 0x11

    .line 1254
    .restart local v0    # "id":I
    goto :goto_2

    .line 1250
    .end local v0    # "id":I
    :pswitch_23
    const/16 v0, 0x10

    .line 1251
    .restart local v0    # "id":I
    goto :goto_2

    .line 1247
    .end local v0    # "id":I
    :pswitch_24
    const/16 v0, 0xf

    .line 1248
    .restart local v0    # "id":I
    goto :goto_2

    .line 1244
    .end local v0    # "id":I
    :pswitch_25
    const/16 v0, 0xe

    .line 1245
    .restart local v0    # "id":I
    goto :goto_2

    .line 1241
    .end local v0    # "id":I
    :pswitch_26
    const/16 v0, 0xd

    .line 1242
    .restart local v0    # "id":I
    goto :goto_2

    .line 1238
    .end local v0    # "id":I
    :pswitch_27
    const/16 v0, 0xc

    .line 1239
    .restart local v0    # "id":I
    goto :goto_2

    .line 1235
    .end local v0    # "id":I
    :pswitch_28
    const/16 v0, 0xb

    .line 1236
    .restart local v0    # "id":I
    goto :goto_2

    .line 1232
    .end local v0    # "id":I
    :pswitch_29
    const/16 v0, 0xa

    .line 1233
    .restart local v0    # "id":I
    goto :goto_2

    .line 1229
    .end local v0    # "id":I
    :pswitch_2a
    const/16 v0, 0x9

    .line 1230
    .restart local v0    # "id":I
    goto :goto_2

    .line 1226
    .end local v0    # "id":I
    :pswitch_2b
    const/16 v0, 0x8

    .line 1227
    .restart local v0    # "id":I
    goto :goto_2

    .line 1223
    .end local v0    # "id":I
    :pswitch_2c
    const/4 v0, 0x7

    .line 1224
    .restart local v0    # "id":I
    goto :goto_2

    .line 1220
    .end local v0    # "id":I
    :pswitch_2d
    const/4 v0, 0x6

    .line 1221
    .restart local v0    # "id":I
    goto :goto_2

    .line 1217
    .end local v0    # "id":I
    :pswitch_2e
    const/4 v0, 0x5

    .line 1218
    .restart local v0    # "id":I
    goto :goto_2

    .line 1214
    .end local v0    # "id":I
    :pswitch_2f
    const/4 v0, 0x4

    .line 1215
    .restart local v0    # "id":I
    goto :goto_2

    .line 1211
    .end local v0    # "id":I
    :pswitch_30
    const/4 v0, 0x3

    .line 1212
    .restart local v0    # "id":I
    goto :goto_2

    .line 1208
    .end local v0    # "id":I
    :pswitch_31
    const/4 v0, 0x2

    .line 1209
    .restart local v0    # "id":I
    goto :goto_2

    .line 1205
    .end local v0    # "id":I
    :pswitch_32
    const/4 v0, 0x1

    .line 1206
    .restart local v0    # "id":I
    nop

    .line 1361
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_32
        -0x69e9ad94 -> :sswitch_31
        -0x5ead2806 -> :sswitch_30
        -0x5cb7a349 -> :sswitch_2f
        -0x5b92838c -> :sswitch_2e
        -0x57513364 -> :sswitch_2d
        -0x543d3d4b -> :sswitch_2c
        -0x5128e1d7 -> :sswitch_2b
        -0x50c088ec -> :sswitch_2a
        -0x4dccf0ca -> :sswitch_29
        -0x4d378041 -> :sswitch_28
        -0x497f1db3 -> :sswitch_27
        -0x43ce226a -> :sswitch_26
        -0x3f2a6ea7 -> :sswitch_25
        -0x3b5bccb8 -> :sswitch_24
        -0x37b3d265 -> :sswitch_23
        -0x36059a58 -> :sswitch_22
        -0x352aa04e -> :sswitch_21
        -0x3523a80f -> :sswitch_20
        -0x2b53be43 -> :sswitch_1f
        -0x1d945ce6 -> :sswitch_1e
        -0x1d815aa0 -> :sswitch_1d
        -0x1bdda92d -> :sswitch_1c
        -0x17d0ad49 -> :sswitch_1b
        0xc33 -> :sswitch_1a
        0x17d00 -> :sswitch_19
        0x1be40 -> :sswitch_18
        0x1be4e -> :sswitch_17
        0x2e3a85 -> :sswitch_16
        0x32affa -> :sswitch_15
        0x367422 -> :sswitch_14
        0x56140cb -> :sswitch_13
        0x597af5c -> :sswitch_12
        0x5cee774 -> :sswitch_11
        0x62dd9c5 -> :sswitch_10
        0x6873d92 -> :sswitch_f
        0x6879507 -> :sswitch_e
        0x6891b1a -> :sswitch_d
        0xdce0328 -> :sswitch_c
        0xe1a5f0d -> :sswitch_b
        0xf5dad41 -> :sswitch_a
        0x15d92cd0 -> :sswitch_9
        0x17ac15f6 -> :sswitch_8
        0x1f9f6e51 -> :sswitch_7
        0x2d2c878f -> :sswitch_6
        0x3e27cd2b -> :sswitch_5
        0x413cb2b4 -> :sswitch_4
        0x59dfa749 -> :sswitch_3
        0x67e67bde -> :sswitch_2
        0x73d44649 -> :sswitch_1
        0x7dea0c43 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 1150
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1151
    const/16 v0, 0x31

    return v0

    .line 1153
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 821
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 822
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 824
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getAttributes(I)I
    .locals 3
    .param p1, "index"    # I

    .line 845
    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 846
    const/4 v0, 0x5

    .line 847
    .local v0, "attribs":I
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_0

    .line 848
    or-int/lit8 v0, v0, 0x2

    .line 850
    :cond_0
    return v0

    .line 852
    .end local v0    # "attribs":I
    :cond_1
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 46
    const-string v0, "String"

    return-object v0
.end method

.method protected getIds(ZZ)[Ljava/lang/Object;
    .locals 6
    .param p1, "nonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 858
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 859
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_1

    .line 860
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v1

    .line 861
    .local v1, "sids":[Ljava/lang/Object;
    array-length v2, v1

    iget-object v3, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 863
    .local v2, "a":[Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 864
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 863
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 866
    :cond_0
    const/4 v4, 0x0

    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 867
    return-object v2

    .line 869
    .end local v1    # "sids":[Ljava/lang/Object;
    .end local v2    # "a":[Ljava/lang/Object;
    .end local v3    # "i":I
    :cond_1
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 66
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 67
    const-string v0, "length"

    return-object v0

    .line 69
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 1
    .param p1, "id"    # I

    .line 74
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 75
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 77
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getLength()I
    .locals 1

    .line 981
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 53
    const/4 v0, 0x1

    return v0
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 874
    instance-of v0, p2, Lorg/mozilla/javascript/Symbol;

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 876
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    .line 877
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v0

    .line 878
    .local v0, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v1, :cond_0

    iget v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    if-ltz v1, :cond_0

    iget v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    iget-object v2, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 879
    iget-object v1, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    iget v2, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    .line 880
    .local v1, "value":Ljava/lang/String;
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/NativeString;->defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2

    return-object v2

    .line 883
    .end local v0    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v1    # "value":Ljava/lang/String;
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 837
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 838
    const/4 v0, 0x1

    return v0

    .line 840
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method protected initPrototypeId(I)V
    .locals 13
    .param p1, "id"    # I

    .line 110
    const/16 v0, 0x31

    if-ne p1, v0, :cond_0

    .line 111
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.iterator]"

    const/4 v6, 0x0

    move-object v1, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 112
    return-void

    .line 115
    :cond_0
    const/4 v0, 0x0

    .line 117
    .local v0, "fnName":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 323
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 255
    :pswitch_1
    const/4 v1, 0x1

    .line 256
    .local v1, "arity":I
    const-string v2, "at"

    .line 257
    .local v2, "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 319
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v1, 0x0

    .line 320
    .restart local v1    # "arity":I
    const-string v2, "trimEnd"

    .line 321
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 315
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v1, 0x0

    .line 316
    .restart local v1    # "arity":I
    const-string v2, "trimStart"

    .line 317
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 311
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v1, 0x1

    .line 312
    .restart local v1    # "arity":I
    const-string v2, "padEnd"

    .line 313
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 307
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v1, 0x1

    .line 308
    .restart local v1    # "arity":I
    const-string v2, "padStart"

    .line 309
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 303
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v1, 0x1

    .line 304
    .restart local v1    # "arity":I
    const-string v2, "codePointAt"

    .line 305
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 299
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v1, 0x1

    .line 300
    .restart local v1    # "arity":I
    const-string v2, "repeat"

    .line 301
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 295
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v1, 0x0

    .line 296
    .restart local v1    # "arity":I
    const-string v2, "normalize"

    .line 297
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 291
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v1, 0x1

    .line 292
    .restart local v1    # "arity":I
    const-string v2, "endsWith"

    .line 293
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 287
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v1, 0x1

    .line 288
    .restart local v1    # "arity":I
    const-string v2, "startsWith"

    .line 289
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 283
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v1, 0x1

    .line 284
    .restart local v1    # "arity":I
    const-string v2, "includes"

    .line 285
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 279
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_c
    const/4 v1, 0x0

    .line 280
    .restart local v1    # "arity":I
    const-string v2, "trimRight"

    .line 281
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 275
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_d
    const/4 v1, 0x0

    .line 276
    .restart local v1    # "arity":I
    const-string v2, "trimLeft"

    .line 277
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 271
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_e
    const/4 v1, 0x0

    .line 272
    .restart local v1    # "arity":I
    const-string v2, "trim"

    .line 273
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 267
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_f
    const/4 v1, 0x0

    .line 268
    .restart local v1    # "arity":I
    const-string v2, "toLocaleUpperCase"

    .line 269
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 263
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_10
    const/4 v1, 0x0

    .line 264
    .restart local v1    # "arity":I
    const-string v2, "toLocaleLowerCase"

    .line 265
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 259
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_11
    const/4 v1, 0x1

    .line 260
    .restart local v1    # "arity":I
    const-string v2, "localeCompare"

    .line 261
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 251
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_12
    const/4 v1, 0x2

    .line 252
    .restart local v1    # "arity":I
    const-string v2, "replaceAll"

    .line 253
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 247
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_13
    const/4 v1, 0x2

    .line 248
    .restart local v1    # "arity":I
    const-string v2, "replace"

    .line 249
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 243
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_14
    const/4 v1, 0x1

    .line 244
    .restart local v1    # "arity":I
    const-string v2, "search"

    .line 245
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 239
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_15
    const/4 v1, 0x1

    .line 240
    .restart local v1    # "arity":I
    const-string v2, "match"

    .line 241
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 235
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_16
    const/4 v1, 0x1

    .line 236
    .restart local v1    # "arity":I
    const-string v2, "equalsIgnoreCase"

    .line 237
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 231
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_17
    const/4 v1, 0x1

    .line 232
    .restart local v1    # "arity":I
    const-string v2, "equals"

    .line 233
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 227
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_18
    const/4 v1, 0x0

    .line 228
    .restart local v1    # "arity":I
    const-string v2, "anchor"

    .line 229
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 223
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_19
    const/4 v1, 0x0

    .line 224
    .restart local v1    # "arity":I
    const-string v2, "link"

    .line 225
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 219
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1a
    const/4 v1, 0x0

    .line 220
    .restart local v1    # "arity":I
    const-string v2, "fontcolor"

    .line 221
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 215
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1b
    const/4 v1, 0x0

    .line 216
    .restart local v1    # "arity":I
    const-string v2, "fontsize"

    .line 217
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 211
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1c
    const/4 v1, 0x0

    .line 212
    .restart local v1    # "arity":I
    const-string v2, "sub"

    .line 213
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 207
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1d
    const/4 v1, 0x0

    .line 208
    .restart local v1    # "arity":I
    const-string v2, "sup"

    .line 209
    .restart local v2    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 203
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1e
    const/4 v1, 0x0

    .line 204
    .restart local v1    # "arity":I
    const-string v2, "blink"

    .line 205
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 199
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_1f
    const/4 v1, 0x0

    .line 200
    .restart local v1    # "arity":I
    const-string v2, "big"

    .line 201
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 195
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_20
    const/4 v1, 0x0

    .line 196
    .restart local v1    # "arity":I
    const-string v2, "small"

    .line 197
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 191
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_21
    const/4 v1, 0x0

    .line 192
    .restart local v1    # "arity":I
    const-string v2, "strike"

    .line 193
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 187
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_22
    const/4 v1, 0x0

    .line 188
    .restart local v1    # "arity":I
    const-string v2, "fixed"

    .line 189
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 183
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_23
    const/4 v1, 0x0

    .line 184
    .restart local v1    # "arity":I
    const-string v2, "italics"

    .line 185
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 179
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_24
    const/4 v1, 0x0

    .line 180
    .restart local v1    # "arity":I
    const-string v2, "bold"

    .line 181
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 175
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_25
    const/4 v1, 0x2

    .line 176
    .restart local v1    # "arity":I
    const-string v2, "slice"

    .line 177
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 171
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_26
    const/4 v1, 0x1

    .line 172
    .restart local v1    # "arity":I
    const-string v2, "concat"

    .line 173
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 167
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_27
    const/4 v1, 0x2

    .line 168
    .restart local v1    # "arity":I
    const-string v2, "substr"

    .line 169
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 163
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_28
    const/4 v1, 0x0

    .line 164
    .restart local v1    # "arity":I
    const-string v2, "toUpperCase"

    .line 165
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 159
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_29
    const/4 v1, 0x0

    .line 160
    .restart local v1    # "arity":I
    const-string v2, "toLowerCase"

    .line 161
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 155
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2a
    const/4 v1, 0x2

    .line 156
    .restart local v1    # "arity":I
    const-string v2, "substring"

    .line 157
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 151
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2b
    const/4 v1, 0x2

    .line 152
    .restart local v1    # "arity":I
    const-string v2, "split"

    .line 153
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 147
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2c
    const/4 v1, 0x1

    .line 148
    .restart local v1    # "arity":I
    const-string v2, "lastIndexOf"

    .line 149
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 143
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2d
    const/4 v1, 0x1

    .line 144
    .restart local v1    # "arity":I
    const-string v2, "indexOf"

    .line 145
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 139
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2e
    const/4 v1, 0x1

    .line 140
    .restart local v1    # "arity":I
    const-string v2, "charCodeAt"

    .line 141
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 135
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_2f
    const/4 v1, 0x1

    .line 136
    .restart local v1    # "arity":I
    const-string v2, "charAt"

    .line 137
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 131
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_30
    const/4 v1, 0x0

    .line 132
    .restart local v1    # "arity":I
    const-string v2, "valueOf"

    .line 133
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 127
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_31
    const/4 v1, 0x0

    .line 128
    .restart local v1    # "arity":I
    const-string v2, "toSource"

    .line 129
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 123
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_32
    const/4 v1, 0x0

    .line 124
    .restart local v1    # "arity":I
    const-string v2, "toString"

    .line 125
    .restart local v2    # "s":Ljava/lang/String;
    goto :goto_0

    .line 119
    .end local v1    # "arity":I
    .end local v2    # "s":Ljava/lang/String;
    :pswitch_33
    const/4 v1, 0x1

    .line 120
    .restart local v1    # "arity":I
    const-string v2, "constructor"

    .line 121
    .restart local v2    # "s":Ljava/lang/String;
    nop

    .line 325
    :goto_0
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    move-object v7, p0

    move v9, p1

    move-object v10, v2

    move-object v11, v0

    move v12, v1

    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/javascript/NativeString;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 326
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 829
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 830
    return-void

    .line 832
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 833
    return-void
.end method

.method public toCharSequence()Ljava/lang/CharSequence;
    .locals 1

    .line 808
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 813
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
