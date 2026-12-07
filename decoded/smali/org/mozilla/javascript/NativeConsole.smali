.class public Lorg/mozilla/javascript/NativeConsole;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeConsole.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;,
        Lorg/mozilla/javascript/NativeConsole$Level;
    }
.end annotation


# static fields
.field private static final CONSOLE_TAG:Ljava/lang/Object;

.field private static final DEFAULT_LABEL:Ljava/lang/String; = "default"

.field private static final FMT_REG:Ljava/util/regex/Pattern;

.field private static final Id_assert:I = 0x8

.field private static final Id_count:I = 0x9

.field private static final Id_countReset:I = 0xa

.field private static final Id_debug:I = 0x3

.field private static final Id_error:I = 0x7

.field private static final Id_info:I = 0x5

.field private static final Id_log:I = 0x4

.field private static final Id_time:I = 0xb

.field private static final Id_timeEnd:I = 0xc

.field private static final Id_timeLog:I = 0xd

.field private static final Id_toSource:I = 0x1

.field private static final Id_trace:I = 0x2

.field private static final Id_warn:I = 0x6

.field private static final LAST_METHOD_ID:I = 0xd

.field private static final MAX_ID:I = 0xd

.field private static final serialVersionUID:J = 0x4f07548b9dd24921L


# instance fields
.field private final counters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            ">;"
        }
    .end annotation
.end field

.field private final printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

.field private final timers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-string v0, "Console"

    sput-object v0, Lorg/mozilla/javascript/NativeConsole;->CONSOLE_TAG:Ljava/lang/Object;

    .line 24
    const-string v0, "%[sfdioOc%]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeConsole;->FMT_REG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;)V
    .locals 1
    .param p1, "printer"    # Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    .line 60
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 26
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativeConsole;->timers:Ljava/util/Map;

    .line 28
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativeConsole;->counters:Ljava/util/Map;

    .line 61
    iput-object p1, p0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    .line 62
    return-void
.end method

.method private count(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 410
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "default"

    .line 411
    .local v0, "label":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole;->counters:Ljava/util/Map;

    new-instance v2, Lorg/mozilla/javascript/NativeConsole$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/javascript/NativeConsole$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .line 412
    .local v1, "count":I
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->INFO:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 413
    return-void
.end method

.method private countReset(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 416
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "default"

    .line 417
    .local v0, "label":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole;->counters:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 418
    .local v1, "counter":Ljava/util/concurrent/atomic/AtomicInteger;
    if-nez v1, :cond_1

    .line 419
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->WARN:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Count for \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' does not exist."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 421
    :cond_1
    return-void
.end method

.method public static format(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 209
    if-eqz p2, :cond_a

    array-length v0, p2

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 213
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 214
    .local v0, "buffer":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .line 216
    .local v1, "argIndex":I
    const/4 v2, 0x0

    aget-object v3, p2, v2

    .line 217
    .local v3, "first":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/String;

    if-nez v4, :cond_1

    instance-of v4, v3, Lorg/mozilla/javascript/ConsString;

    if-eqz v4, :cond_6

    .line 218
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 219
    .local v4, "msg":Ljava/lang/String;
    sget-object v5, Lorg/mozilla/javascript/NativeConsole;->FMT_REG:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 221
    .local v5, "matcher":Ljava/util/regex/Matcher;
    const/4 v1, 0x1

    .line 222
    :goto_0
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 223
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    .line 226
    .local v6, "placeHolder":Ljava/lang/String;
    const-string v7, "%%"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 227
    const-string v7, "%"

    .local v7, "replaceArg":Ljava/lang/String;
    goto/16 :goto_4

    .line 228
    .end local v7    # "replaceArg":Ljava/lang/String;
    :cond_2
    array-length v7, p2

    if-lt v1, v7, :cond_3

    .line 229
    move-object v7, v6

    .line 230
    .restart local v7    # "replaceArg":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_4

    .line 232
    .end local v7    # "replaceArg":Ljava/lang/String;
    :cond_3
    aget-object v7, p2, v1

    .line 233
    .local v7, "val":Ljava/lang/Object;
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    :cond_4
    goto :goto_1

    :sswitch_0
    const-string v8, "%s"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v2

    goto :goto_2

    :sswitch_1
    const-string v8, "%o"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x4

    goto :goto_2

    :sswitch_2
    const-string v8, "%i"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x2

    goto :goto_2

    :sswitch_3
    const-string v8, "%f"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x3

    goto :goto_2

    :sswitch_4
    const-string v8, "%d"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x1

    goto :goto_2

    :sswitch_5
    const-string v8, "%O"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x5

    goto :goto_2

    :goto_1
    const/4 v8, -0x1

    :goto_2
    packed-switch v8, :pswitch_data_0

    .line 256
    const-string v8, ""

    .local v8, "replaceArg":Ljava/lang/String;
    goto :goto_3

    .line 249
    .end local v8    # "replaceArg":Ljava/lang/String;
    :pswitch_0
    invoke-static {p0, p1, v7}, Lorg/mozilla/javascript/NativeConsole;->formatObj(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 250
    .restart local v8    # "replaceArg":Ljava/lang/String;
    goto :goto_3

    .line 244
    .end local v8    # "replaceArg":Ljava/lang/String;
    :pswitch_1
    invoke-static {v7}, Lorg/mozilla/javascript/NativeConsole;->formatFloat(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 245
    .restart local v8    # "replaceArg":Ljava/lang/String;
    goto :goto_3

    .line 240
    .end local v8    # "replaceArg":Ljava/lang/String;
    :pswitch_2
    invoke-static {v7}, Lorg/mozilla/javascript/NativeConsole;->formatInt(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 241
    .restart local v8    # "replaceArg":Ljava/lang/String;
    goto :goto_3

    .line 235
    .end local v8    # "replaceArg":Ljava/lang/String;
    :pswitch_3
    invoke-static {v7}, Lorg/mozilla/javascript/NativeConsole;->formatString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 236
    .restart local v8    # "replaceArg":Ljava/lang/String;
    nop

    .line 259
    :goto_3
    add-int/lit8 v1, v1, 0x1

    move-object v7, v8

    .line 262
    .end local v8    # "replaceArg":Ljava/lang/String;
    .local v7, "replaceArg":Ljava/lang/String;
    :goto_4
    invoke-static {v7}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v0, v8}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 263
    .end local v6    # "placeHolder":Ljava/lang/String;
    .end local v7    # "replaceArg":Ljava/lang/String;
    goto/16 :goto_0

    .line 264
    :cond_5
    invoke-virtual {v5, v0}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 267
    .end local v4    # "msg":Ljava/lang/String;
    .end local v5    # "matcher":Ljava/util/regex/Matcher;
    :cond_6
    move v2, v1

    .local v2, "i":I
    :goto_5
    array-length v4, p2

    if-ge v2, v4, :cond_9

    .line 268
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 269
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 272
    :cond_7
    aget-object v4, p2, v2

    .line 273
    .local v4, "val":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_8

    .line 274
    invoke-static {v4}, Lorg/mozilla/javascript/NativeConsole;->formatString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_6

    .line 276
    :cond_8
    invoke-static {p0, p1, v4}, Lorg/mozilla/javascript/NativeConsole;->formatObj(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 267
    .end local v4    # "val":Ljava/lang/Object;
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 280
    .end local v2    # "i":I
    :cond_9
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 210
    .end local v0    # "buffer":Ljava/lang/StringBuffer;
    .end local v1    # "argIndex":I
    .end local v3    # "first":Ljava/lang/Object;
    :cond_a
    :goto_7
    const-string v0, ""

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x4ca -> :sswitch_5
        0x4df -> :sswitch_4
        0x4e1 -> :sswitch_3
        0x4e4 -> :sswitch_2
        0x4ea -> :sswitch_1
        0x4ee -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static formatFloat(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .param p0, "val"    # Ljava/lang/Object;

    .line 314
    instance-of v0, p0, Ljava/math/BigInteger;

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 315
    :cond_1
    :goto_0
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static formatInt(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .param p0, "val"    # Ljava/lang/Object;

    .line 296
    instance-of v0, p0, Ljava/math/BigInteger;

    if-eqz v0, :cond_0

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p0

    check-cast v1, Ljava/math/BigInteger;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->bigIntToString(Ljava/math/BigInteger;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 300
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 301
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 304
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 306
    .local v0, "number":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 310
    :cond_2
    double-to-long v2, v0

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 307
    :cond_3
    :goto_0
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(D)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static formatObj(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Ljava/lang/Object;

    .line 322
    if-nez p2, :cond_0

    .line 323
    const-string v0, "null"

    return-object v0

    .line 326
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 327
    sget-object v0, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 330
    :cond_1
    instance-of v0, p2, Lorg/mozilla/javascript/NativeError;

    if-eqz v0, :cond_2

    .line 331
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/NativeError;

    .line 332
    .local v0, "err":Lorg/mozilla/javascript/NativeError;
    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeError;->toString()Ljava/lang/String;

    move-result-object v1

    .line 333
    .local v1, "msg":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 334
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "stack"

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/NativeError;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 335
    return-object v1

    .line 341
    .end local v0    # "err":Lorg/mozilla/javascript/NativeError;
    .end local v1    # "msg":Ljava/lang/String;
    :cond_2
    :try_start_0
    new-instance v0, Lorg/mozilla/javascript/NativeConsole$1;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeConsole$1;-><init>(Ljava/lang/Object;)V

    .line 369
    .local v0, "replacer":Lorg/mozilla/javascript/Callable;
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/NativeJSON;->stringify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 370
    .local v1, "stringify":Ljava/lang/Object;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Lorg/mozilla/javascript/EcmaError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 371
    .end local v0    # "replacer":Lorg/mozilla/javascript/Callable;
    .end local v1    # "stringify":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 372
    .local v0, "e":Lorg/mozilla/javascript/EcmaError;
    const-string v1, "TypeError"

    invoke-virtual {v0}, Lorg/mozilla/javascript/EcmaError;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 375
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 377
    :cond_3
    throw v0
.end method

.method private static formatString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .param p0, "val"    # Ljava/lang/Object;

    .line 284
    instance-of v0, p0, Ljava/math/BigInteger;

    if-eqz v0, :cond_0

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 288
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 289
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 292
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init(Lorg/mozilla/javascript/Scriptable;ZLorg/mozilla/javascript/NativeConsole$ConsolePrinter;)V
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z
    .param p2, "printer"    # Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    .line 50
    new-instance v0, Lorg/mozilla/javascript/NativeConsole;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeConsole;-><init>(Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;)V

    .line 51
    .local v0, "obj":Lorg/mozilla/javascript/NativeConsole;
    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeConsole;->activatePrototypeMap(I)V

    .line 52
    invoke-static {p0}, Lorg/mozilla/javascript/NativeConsole;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeConsole;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 53
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/NativeConsole;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 54
    if-eqz p1, :cond_0

    .line 55
    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeConsole;->sealObject()V

    .line 57
    :cond_0
    const-string v1, "console"

    const/4 v2, 0x2

    invoke-static {p0, v1, v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 58
    return-void
.end method

.method private jsAssert(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 17
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 382
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    array-length v3, v1

    if-lez v3, :cond_0

    aget-object v3, v1, v2

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 383
    return-void

    .line 386
    :cond_0
    const/4 v3, 0x1

    if-eqz v1, :cond_3

    array-length v4, v1

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    goto :goto_1

    .line 396
    :cond_1
    aget-object v4, v1, v3

    .line 397
    .local v4, "first":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 398
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Assertion failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    .line 399
    array-length v5, v1

    sub-int/2addr v5, v3

    new-array v5, v5, [Ljava/lang/Object;

    .line 400
    .local v5, "newArgs":[Ljava/lang/Object;
    array-length v6, v5

    invoke-static {v1, v3, v5, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 401
    move-object v1, v5

    .line 402
    .end local v5    # "newArgs":[Ljava/lang/Object;
    .end local p3    # "args":[Ljava/lang/Object;
    .local v1, "args":[Ljava/lang/Object;
    goto :goto_0

    .line 403
    .end local v1    # "args":[Ljava/lang/Object;
    .restart local p3    # "args":[Ljava/lang/Object;
    :cond_2
    const-string v3, "Assertion failed:"

    aput-object v3, v1, v2

    .line 406
    .end local p3    # "args":[Ljava/lang/Object;
    .restart local v1    # "args":[Ljava/lang/Object;
    :goto_0
    iget-object v5, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v8, Lorg/mozilla/javascript/NativeConsole$Level;->ERROR:Lorg/mozilla/javascript/NativeConsole$Level;

    const/4 v10, 0x0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v9, v1

    invoke-interface/range {v5 .. v10}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 407
    return-void

    .line 387
    .end local v1    # "args":[Ljava/lang/Object;
    .end local v4    # "first":Ljava/lang/Object;
    .restart local p3    # "args":[Ljava/lang/Object;
    :cond_3
    :goto_1
    iget-object v11, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v14, Lorg/mozilla/javascript/NativeConsole$Level;->ERROR:Lorg/mozilla/javascript/NativeConsole$Level;

    new-array v15, v3, [Ljava/lang/String;

    const-string v3, "Assertion failed: console.assert"

    aput-object v3, v15, v2

    const/16 v16, 0x0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    invoke-interface/range {v11 .. v16}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 393
    return-void
.end method

.method static synthetic lambda$count$0(Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 2
    .param p0, "l"    # Ljava/lang/String;

    .line 411
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    return-object v0
.end method

.method private nano2Milli(Ljava/lang/Long;)D
    .locals 4
    .param p1, "nano"    # Ljava/lang/Long;

    .line 462
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "level"    # Lorg/mozilla/javascript/NativeConsole$Level;
    .param p4, "msg"    # Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p4, v4, v1

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 206
    return-void
.end method

.method private time(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 424
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "default"

    .line 425
    .local v0, "label":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole;->timers:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 426
    .local v1, "start":Ljava/lang/Long;
    if-eqz v1, :cond_1

    .line 427
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->WARN:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Timer \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' already exists."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 428
    return-void

    .line 430
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/NativeConsole;->timers:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    return-void
.end method

.method private timeEnd(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 434
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "default"

    .line 435
    .local v0, "label":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole;->timers:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 436
    .local v1, "start":Ljava/lang/Long;
    if-nez v1, :cond_1

    .line 437
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->WARN:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Timer \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' does not exist."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 438
    return-void

    .line 440
    :cond_1
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->INFO:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/NativeConsole;->nano2Milli(Ljava/lang/Long;)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 441
    return-void
.end method

.method private timeLog(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 444
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "default"

    .line 445
    .local v0, "label":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole;->timers:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 446
    .local v1, "start":Ljava/lang/Long;
    if-nez v1, :cond_1

    .line 447
    sget-object v2, Lorg/mozilla/javascript/NativeConsole$Level;->WARN:Lorg/mozilla/javascript/NativeConsole$Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Timer \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' does not exist."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 448
    return-void

    .line 450
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 451
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/NativeConsole;->nano2Milli(Ljava/lang/Long;)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 453
    .local v2, "msg":Ljava/lang/StringBuilder;
    array-length v3, p3

    const/4 v4, 0x1

    if-le v3, v4, :cond_2

    .line 454
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_1
    array-length v4, p3

    if-ge v3, v4, :cond_2

    .line 455
    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p3, v3

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 458
    .end local v3    # "i":I
    :cond_2
    sget-object v3, Lorg/mozilla/javascript/NativeConsole$Level;->INFO:Lorg/mozilla/javascript/NativeConsole$Level;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1, p2, v3, v4}, Lorg/mozilla/javascript/NativeConsole;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;Ljava/lang/String;)V

    .line 459
    return-void
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 139
    move-object v0, p0

    move-object v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p5

    sget-object v1, Lorg/mozilla/javascript/NativeConsole;->CONSOLE_TAG:Ljava/lang/Object;

    move-object v10, p1

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 140
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 143
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v11

    .line 144
    .local v11, "methodId":I
    packed-switch v11, :pswitch_data_0

    .line 198
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 194
    :pswitch_0
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->timeLog(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 195
    goto/16 :goto_0

    .line 190
    :pswitch_1
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->timeEnd(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 191
    goto/16 :goto_0

    .line 186
    :pswitch_2
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->time(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 187
    goto/16 :goto_0

    .line 182
    :pswitch_3
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->countReset(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 183
    goto :goto_0

    .line 178
    :pswitch_4
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->count(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 179
    goto :goto_0

    .line 174
    :pswitch_5
    invoke-direct {p0, p2, v8, v9}, Lorg/mozilla/javascript/NativeConsole;->jsAssert(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .line 175
    goto :goto_0

    .line 170
    :pswitch_6
    iget-object v1, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v4, Lorg/mozilla/javascript/NativeConsole$Level;->ERROR:Lorg/mozilla/javascript/NativeConsole$Level;

    const/4 v6, 0x0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 171
    goto :goto_0

    .line 166
    :pswitch_7
    iget-object v1, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v4, Lorg/mozilla/javascript/NativeConsole$Level;->WARN:Lorg/mozilla/javascript/NativeConsole$Level;

    const/4 v6, 0x0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 167
    goto :goto_0

    .line 162
    :pswitch_8
    iget-object v1, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v4, Lorg/mozilla/javascript/NativeConsole$Level;->INFO:Lorg/mozilla/javascript/NativeConsole$Level;

    const/4 v6, 0x0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 163
    goto :goto_0

    .line 157
    :pswitch_9
    iget-object v1, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v4, Lorg/mozilla/javascript/NativeConsole$Level;->DEBUG:Lorg/mozilla/javascript/NativeConsole$Level;

    const/4 v6, 0x0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 158
    goto :goto_0

    .line 150
    :pswitch_a
    new-instance v1, Lorg/mozilla/javascript/EvaluatorException;

    const-string v2, "[object Object]"

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/EvaluatorException;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v1}, Lorg/mozilla/javascript/EvaluatorException;->getScriptStack()[Lorg/mozilla/javascript/ScriptStackElement;

    move-result-object v12

    .line 152
    .local v12, "stack":[Lorg/mozilla/javascript/ScriptStackElement;
    iget-object v1, v0, Lorg/mozilla/javascript/NativeConsole;->printer:Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;

    sget-object v4, Lorg/mozilla/javascript/NativeConsole$Level;->TRACE:Lorg/mozilla/javascript/NativeConsole$Level;

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    move-object v6, v12

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/NativeConsole$ConsolePrinter;->print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeConsole$Level;[Ljava/lang/Object;[Lorg/mozilla/javascript/ScriptStackElement;)V

    .line 153
    nop

    .line 201
    .end local v12    # "stack":[Lorg/mozilla/javascript/ScriptStackElement;
    :goto_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 146
    :pswitch_b
    const-string v1, "Console"

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 468
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "trace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "debug"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "count"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v0, "warn"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_5
    const-string v0, "time"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_6
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_7
    const-string v0, "log"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_8
    const-string v0, "countReset"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_9
    const-string v0, "timeLog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_a
    const-string v0, "timeEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_b
    const-string v0, "assert"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_c
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 509
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 506
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0xa

    .line 507
    .restart local v0    # "id":I
    goto :goto_2

    .line 503
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x1

    .line 504
    .restart local v0    # "id":I
    goto :goto_2

    .line 500
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0xd

    .line 501
    .restart local v0    # "id":I
    goto :goto_2

    .line 497
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0xc

    .line 498
    .restart local v0    # "id":I
    goto :goto_2

    .line 494
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x8

    .line 495
    .restart local v0    # "id":I
    goto :goto_2

    .line 491
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x2

    .line 492
    .restart local v0    # "id":I
    goto :goto_2

    .line 488
    .end local v0    # "id":I
    :pswitch_6
    const/4 v0, 0x7

    .line 489
    .restart local v0    # "id":I
    goto :goto_2

    .line 485
    .end local v0    # "id":I
    :pswitch_7
    const/4 v0, 0x3

    .line 486
    .restart local v0    # "id":I
    goto :goto_2

    .line 482
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x9

    .line 483
    .restart local v0    # "id":I
    goto :goto_2

    .line 479
    .end local v0    # "id":I
    :pswitch_9
    const/4 v0, 0x6

    .line 480
    .restart local v0    # "id":I
    goto :goto_2

    .line 476
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0xb

    .line 477
    .restart local v0    # "id":I
    goto :goto_2

    .line 473
    .end local v0    # "id":I
    :pswitch_b
    const/4 v0, 0x5

    .line 474
    .restart local v0    # "id":I
    goto :goto_2

    .line 470
    .end local v0    # "id":I
    :pswitch_c
    const/4 v0, 0x4

    .line 471
    .restart local v0    # "id":I
    nop

    .line 512
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_c
        -0x53ef8cba -> :sswitch_b
        -0x4e515132 -> :sswitch_a
        -0x4e5136c9 -> :sswitch_9
        -0x3e70d280 -> :sswitch_8
        0x1a344 -> :sswitch_7
        0x3164ae -> :sswitch_6
        0x3652cd -> :sswitch_5
        0x379286 -> :sswitch_4
        0x5a7510f -> :sswitch_3
        0x5b09653 -> :sswitch_2
        0x5c4d208 -> :sswitch_1
        0x697f145 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 66
    const-string v0, "Console"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 71
    const/16 v0, 0xd

    if-gt p1, v0, :cond_0

    .line 77
    packed-switch p1, :pswitch_data_0

    .line 131
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :pswitch_0
    const/4 v0, 0x2

    .line 128
    .local v0, "arity":I
    const-string v1, "timeLog"

    .line 129
    .local v1, "name":Ljava/lang/String;
    goto :goto_0

    .line 123
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 124
    .restart local v0    # "arity":I
    const-string v1, "timeEnd"

    .line 125
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 119
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 120
    .restart local v0    # "arity":I
    const-string v1, "time"

    .line 121
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 115
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x1

    .line 116
    .restart local v0    # "arity":I
    const-string v1, "countReset"

    .line 117
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 111
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x1

    .line 112
    .restart local v0    # "arity":I
    const-string v1, "count"

    .line 113
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 107
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x2

    .line 108
    .restart local v0    # "arity":I
    const-string v1, "assert"

    .line 109
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 103
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x1

    .line 104
    .restart local v0    # "arity":I
    const-string v1, "error"

    .line 105
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 99
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x1

    .line 100
    .restart local v0    # "arity":I
    const-string v1, "warn"

    .line 101
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 95
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x1

    .line 96
    .restart local v0    # "arity":I
    const-string v1, "info"

    .line 97
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 91
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x1

    .line 92
    .restart local v0    # "arity":I
    const-string v1, "log"

    .line 93
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 87
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x1

    .line 88
    .restart local v0    # "arity":I
    const-string v1, "debug"

    .line 89
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 83
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x1

    .line 84
    .restart local v0    # "arity":I
    const-string v1, "trace"

    .line 85
    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_0

    .line 79
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :pswitch_c
    const/4 v0, 0x0

    .line 80
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 81
    .restart local v1    # "name":Ljava/lang/String;
    nop

    .line 133
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/NativeConsole;->CONSOLE_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/NativeConsole;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 134
    return-void

    .line 72
    .end local v0    # "arity":I
    .end local v1    # "name":Ljava/lang/String;
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
