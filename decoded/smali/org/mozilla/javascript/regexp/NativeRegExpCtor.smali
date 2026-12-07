.class Lorg/mozilla/javascript/regexp/NativeRegExpCtor;
.super Lorg/mozilla/javascript/BaseFunction;
.source "NativeRegExpCtor.java"


# static fields
.field private static final DOLLAR_ID_BASE:I = 0xc

.field private static final Id_AMPERSAND:I = 0x6

.field private static final Id_BACK_QUOTE:I = 0xa

.field private static final Id_DOLLAR_1:I = 0xd

.field private static final Id_DOLLAR_2:I = 0xe

.field private static final Id_DOLLAR_3:I = 0xf

.field private static final Id_DOLLAR_4:I = 0x10

.field private static final Id_DOLLAR_5:I = 0x11

.field private static final Id_DOLLAR_6:I = 0x12

.field private static final Id_DOLLAR_7:I = 0x13

.field private static final Id_DOLLAR_8:I = 0x14

.field private static final Id_DOLLAR_9:I = 0x15

.field private static final Id_PLUS:I = 0x8

.field private static final Id_QUOTE:I = 0xc

.field private static final Id_STAR:I = 0x2

.field private static final Id_UNDERSCORE:I = 0x4

.field private static final Id_input:I = 0x3

.field private static final Id_lastMatch:I = 0x5

.field private static final Id_lastParen:I = 0x7

.field private static final Id_leftContext:I = 0x9

.field private static final Id_multiline:I = 0x1

.field private static final Id_rightContext:I = 0xb

.field private static final MAX_INSTANCE_ID:I = 0x15

.field private static final serialVersionUID:J = -0x4f90e148c40815ceL


# instance fields
.field private inputAttr:I

.field private multilineAttr:I

.field private starAttr:I

.field private underscoreAttr:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 355
    const/4 v0, 0x4

    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->multilineAttr:I

    .line 356
    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->starAttr:I

    .line 357
    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->inputAttr:I

    .line 358
    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->underscoreAttr:I

    .line 29
    return-void
.end method

.method private static getImpl()Lorg/mozilla/javascript/regexp/RegExpImpl;
    .locals 2

    .line 65
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 66
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/regexp/RegExpImpl;

    return-object v1
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 48
    array-length v0, p4

    if-lez v0, :cond_1

    const/4 v0, 0x0

    aget-object v1, p4, v0

    instance-of v1, v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v1, :cond_1

    array-length v1, p4

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    aget-object v1, p4, v2

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    .line 51
    :cond_0
    aget-object v0, p4, v0

    return-object v0

    .line 53
    :cond_1
    invoke-virtual {p0, p1, p2, p4}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 58
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersion(I)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    .line 59
    .local v0, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    .line 60
    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->RegExp:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 61
    return-object v0
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "lastParen"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "lastMatch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "input"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "$`"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "$_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "$9"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "$8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "$7"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "$6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "$5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "$4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "$3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_c
    const-string v0, "$2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_d
    const-string v0, "$1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_e
    const-string v0, "$+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_f
    const-string v0, "$*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_10
    const-string v0, "$\'"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_11
    const-string v0, "$&"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_12
    const-string v0, "leftContext"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_13
    const-string v0, "multiline"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_14
    const-string v0, "rightContext"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 166
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 163
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x15

    .line 164
    .restart local v0    # "id":I
    goto :goto_2

    .line 160
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x14

    .line 161
    .restart local v0    # "id":I
    goto :goto_2

    .line 157
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x13

    .line 158
    .restart local v0    # "id":I
    goto :goto_2

    .line 154
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x12

    .line 155
    .restart local v0    # "id":I
    goto :goto_2

    .line 151
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x11

    .line 152
    .restart local v0    # "id":I
    goto :goto_2

    .line 148
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x10

    .line 149
    .restart local v0    # "id":I
    goto :goto_2

    .line 145
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0xf

    .line 146
    .restart local v0    # "id":I
    goto :goto_2

    .line 142
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0xe

    .line 143
    .restart local v0    # "id":I
    goto :goto_2

    .line 139
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0xd

    .line 140
    .restart local v0    # "id":I
    goto :goto_2

    .line 136
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0xc

    .line 137
    .restart local v0    # "id":I
    goto :goto_2

    .line 133
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0xb

    .line 134
    .restart local v0    # "id":I
    goto :goto_2

    .line 130
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0xa

    .line 131
    .restart local v0    # "id":I
    goto :goto_2

    .line 127
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x9

    .line 128
    .restart local v0    # "id":I
    goto :goto_2

    .line 124
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x8

    .line 125
    .restart local v0    # "id":I
    goto :goto_2

    .line 121
    .end local v0    # "id":I
    :pswitch_e
    const/4 v0, 0x7

    .line 122
    .restart local v0    # "id":I
    goto :goto_2

    .line 118
    .end local v0    # "id":I
    :pswitch_f
    const/4 v0, 0x6

    .line 119
    .restart local v0    # "id":I
    goto :goto_2

    .line 115
    .end local v0    # "id":I
    :pswitch_10
    const/4 v0, 0x5

    .line 116
    .restart local v0    # "id":I
    goto :goto_2

    .line 112
    .end local v0    # "id":I
    :pswitch_11
    const/4 v0, 0x4

    .line 113
    .restart local v0    # "id":I
    goto :goto_2

    .line 109
    .end local v0    # "id":I
    :pswitch_12
    const/4 v0, 0x3

    .line 110
    .restart local v0    # "id":I
    goto :goto_2

    .line 106
    .end local v0    # "id":I
    :pswitch_13
    const/4 v0, 0x2

    .line 107
    .restart local v0    # "id":I
    goto :goto_2

    .line 103
    .end local v0    # "id":I
    :pswitch_14
    const/4 v0, 0x1

    .line 104
    .restart local v0    # "id":I
    nop

    .line 170
    :goto_2
    if-nez v0, :cond_1

    invoke-super {p0, p1}, Lorg/mozilla/javascript/BaseFunction;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 173
    :cond_1
    packed-switch v0, :pswitch_data_1

    .line 187
    const/4 v1, 0x5

    .local v1, "attr":I
    goto :goto_3

    .line 184
    .end local v1    # "attr":I
    :pswitch_15
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->underscoreAttr:I

    .line 185
    .restart local v1    # "attr":I
    goto :goto_3

    .line 181
    .end local v1    # "attr":I
    :pswitch_16
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->inputAttr:I

    .line 182
    .restart local v1    # "attr":I
    goto :goto_3

    .line 178
    .end local v1    # "attr":I
    :pswitch_17
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->starAttr:I

    .line 179
    .restart local v1    # "attr":I
    goto :goto_3

    .line 175
    .end local v1    # "attr":I
    :pswitch_18
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->multilineAttr:I

    .line 176
    .restart local v1    # "attr":I
    nop

    .line 191
    :goto_3
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v2

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->instanceIdInfo(II)I

    move-result v2

    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4dc54c0d -> :sswitch_14
        -0x47e5bf53 -> :sswitch_13
        -0xd4e9858 -> :sswitch_12
        0x482 -> :sswitch_11
        0x483 -> :sswitch_10
        0x486 -> :sswitch_f
        0x487 -> :sswitch_e
        0x48d -> :sswitch_d
        0x48e -> :sswitch_c
        0x48f -> :sswitch_b
        0x490 -> :sswitch_a
        0x491 -> :sswitch_9
        0x492 -> :sswitch_8
        0x493 -> :sswitch_7
        0x494 -> :sswitch_6
        0x495 -> :sswitch_5
        0x4bb -> :sswitch_4
        0x4bc -> :sswitch_3
        0x5fb57ca -> :sswitch_2
        0x76fa84cf -> :sswitch_1
        0x7724c414 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch
.end method

.method public getArity()I
    .locals 1

    .line 43
    const/4 v0, 0x2

    return v0
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 33
    const-string v0, "RegExp"

    return-object v0
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 7
    .param p1, "id"    # I

    .line 196
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v0

    sub-int v0, p1, v0

    .line 197
    .local v0, "shifted":I
    const/4 v1, 0x1

    if-gt v1, v0, :cond_0

    const/16 v2, 0x15

    if-gt v0, v2, :cond_0

    .line 198
    packed-switch v0, :pswitch_data_0

    .line 230
    add-int/lit8 v2, v0, -0xc

    sub-int/2addr v2, v1

    .line 231
    .local v2, "substring_number":I
    add-int/lit8 v3, v2, 0x31

    int-to-char v3, v3

    const/4 v4, 0x2

    new-array v4, v4, [C

    const/16 v5, 0x24

    const/4 v6, 0x0

    aput-char v5, v4, v6

    aput-char v3, v4, v1

    move-object v1, v4

    .line 232
    .local v1, "buf":[C
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    return-object v3

    .line 227
    .end local v1    # "buf":[C
    .end local v2    # "substring_number":I
    :pswitch_0
    const-string v1, "$\'"

    return-object v1

    .line 225
    :pswitch_1
    const-string v1, "rightContext"

    return-object v1

    .line 222
    :pswitch_2
    const-string v1, "$`"

    return-object v1

    .line 220
    :pswitch_3
    const-string v1, "leftContext"

    return-object v1

    .line 217
    :pswitch_4
    const-string v1, "$+"

    return-object v1

    .line 215
    :pswitch_5
    const-string v1, "lastParen"

    return-object v1

    .line 212
    :pswitch_6
    const-string v1, "$&"

    return-object v1

    .line 210
    :pswitch_7
    const-string v1, "lastMatch"

    return-object v1

    .line 207
    :pswitch_8
    const-string v1, "$_"

    return-object v1

    .line 205
    :pswitch_9
    const-string v1, "input"

    return-object v1

    .line 202
    :pswitch_a
    const-string v1, "$*"

    return-object v1

    .line 200
    :pswitch_b
    const-string v1, "multiline"

    return-object v1

    .line 234
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/BaseFunction;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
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

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 4
    .param p1, "id"    # I

    .line 239
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v0

    sub-int v0, p1, v0

    .line 240
    .local v0, "shifted":I
    const/4 v1, 0x1

    if-gt v1, v0, :cond_1

    const/16 v2, 0x15

    if-gt v0, v2, :cond_1

    .line 241
    invoke-static {}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->getImpl()Lorg/mozilla/javascript/regexp/RegExpImpl;

    move-result-object v2

    .line 243
    .local v2, "impl":Lorg/mozilla/javascript/regexp/RegExpImpl;
    packed-switch v0, :pswitch_data_0

    .line 276
    add-int/lit8 v3, v0, -0xc

    sub-int/2addr v3, v1

    .line 277
    .local v3, "substring_number":I
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/regexp/RegExpImpl;->getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v1

    .line 278
    .local v1, "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 270
    .end local v1    # "stringResult":Ljava/lang/Object;
    .end local v3    # "substring_number":I
    :pswitch_0
    iget-object v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 271
    .restart local v1    # "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 265
    .end local v1    # "stringResult":Ljava/lang/Object;
    :pswitch_1
    iget-object v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 266
    .restart local v1    # "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 260
    .end local v1    # "stringResult":Ljava/lang/Object;
    :pswitch_2
    iget-object v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    .line 261
    .restart local v1    # "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 255
    .end local v1    # "stringResult":Ljava/lang/Object;
    :pswitch_3
    iget-object v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 256
    .restart local v1    # "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 250
    .end local v1    # "stringResult":Ljava/lang/Object;
    :pswitch_4
    iget-object v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 251
    .restart local v1    # "stringResult":Ljava/lang/Object;
    goto :goto_0

    .line 246
    .end local v1    # "stringResult":Ljava/lang/Object;
    :pswitch_5
    iget-boolean v1, v2, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    .line 281
    .restart local v1    # "stringResult":Ljava/lang/Object;
    :goto_0
    if-nez v1, :cond_0

    const-string v3, ""

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    return-object v3

    .line 283
    .end local v1    # "stringResult":Ljava/lang/Object;
    .end local v2    # "impl":Lorg/mozilla/javascript/regexp/RegExpImpl;
    :cond_1
    invoke-super {p0, p1}, Lorg/mozilla/javascript/BaseFunction;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public getLength()I
    .locals 1

    .line 38
    const/4 v0, 0x2

    return v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 95
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v0

    add-int/lit8 v0, v0, 0x15

    return v0
.end method

.method protected setInstanceIdAttributes(II)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 320
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v0

    sub-int v0, p1, v0

    .line 321
    .local v0, "shifted":I
    packed-switch v0, :pswitch_data_0

    .line 346
    add-int/lit8 v1, v0, -0xc

    add-int/lit8 v1, v1, -0x1

    .line 347
    .local v1, "substring_number":I
    if-ltz v1, :cond_0

    const/16 v2, 0x8

    if-gt v1, v2, :cond_0

    .line 349
    return-void

    .line 344
    .end local v1    # "substring_number":I
    :pswitch_0
    return-void

    .line 332
    :pswitch_1
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->underscoreAttr:I

    .line 333
    return-void

    .line 329
    :pswitch_2
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->inputAttr:I

    .line 330
    return-void

    .line 326
    :pswitch_3
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->starAttr:I

    .line 327
    return-void

    .line 323
    :pswitch_4
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->multilineAttr:I

    .line 324
    return-void

    .line 352
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/BaseFunction;->setInstanceIdAttributes(II)V

    .line 353
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 288
    invoke-super {p0}, Lorg/mozilla/javascript/BaseFunction;->getMaxInstanceId()I

    move-result v0

    sub-int v0, p1, v0

    .line 289
    .local v0, "shifted":I
    packed-switch v0, :pswitch_data_0

    .line 310
    add-int/lit8 v1, v0, -0xc

    add-int/lit8 v1, v1, -0x1

    .line 311
    .local v1, "substring_number":I
    if-ltz v1, :cond_0

    const/16 v2, 0x8

    if-gt v1, v2, :cond_0

    .line 312
    return-void

    .line 308
    .end local v1    # "substring_number":I
    :pswitch_0
    return-void

    .line 297
    :pswitch_1
    invoke-static {}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->getImpl()Lorg/mozilla/javascript/regexp/RegExpImpl;

    move-result-object v1

    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 298
    return-void

    .line 292
    :pswitch_2
    invoke-static {}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->getImpl()Lorg/mozilla/javascript/regexp/RegExpImpl;

    move-result-object v1

    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    .line 293
    return-void

    .line 315
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/BaseFunction;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 316
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
