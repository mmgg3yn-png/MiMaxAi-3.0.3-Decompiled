.class public Lorg/mozilla/javascript/NativeArray;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeArray.java"

# interfaces
.implements Ljava/util/List;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativeArray$ElementComparator;,
        Lorg/mozilla/javascript/NativeArray$StringLikeComparator;
    }
.end annotation


# static fields
.field private static final ARRAY_TAG:Ljava/lang/Object;

.field private static final ConstructorId_concat:I = -0xd

.field private static final ConstructorId_every:I = -0x11

.field private static final ConstructorId_filter:I = -0x12

.field private static final ConstructorId_find:I = -0x16

.field private static final ConstructorId_findIndex:I = -0x17

.field private static final ConstructorId_forEach:I = -0x13

.field private static final ConstructorId_from:I = -0x1c

.field private static final ConstructorId_indexOf:I = -0xf

.field private static final ConstructorId_isArray:I = -0x1a

.field private static final ConstructorId_join:I = -0x5

.field private static final ConstructorId_lastIndexOf:I = -0x10

.field private static final ConstructorId_map:I = -0x14

.field private static final ConstructorId_of:I = -0x1b

.field private static final ConstructorId_pop:I = -0x9

.field private static final ConstructorId_push:I = -0x8

.field private static final ConstructorId_reduce:I = -0x18

.field private static final ConstructorId_reduceRight:I = -0x19

.field private static final ConstructorId_reverse:I = -0x6

.field private static final ConstructorId_shift:I = -0xa

.field private static final ConstructorId_slice:I = -0xe

.field private static final ConstructorId_some:I = -0x15

.field private static final ConstructorId_sort:I = -0x7

.field private static final ConstructorId_splice:I = -0xc

.field private static final ConstructorId_unshift:I = -0xb

.field private static final DEFAULT_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_INITIAL_CAPACITY:I = 0xa

.field private static final GROW_FACTOR:D = 1.5

.field private static final Id_at:I = 0x20

.field private static final Id_concat:I = 0xd

.field private static final Id_constructor:I = 0x1

.field private static final Id_copyWithin:I = 0x1f

.field private static final Id_entries:I = 0x1d

.field private static final Id_every:I = 0x11

.field private static final Id_fill:I = 0x1a

.field private static final Id_filter:I = 0x12

.field private static final Id_find:I = 0x16

.field private static final Id_findIndex:I = 0x17

.field private static final Id_flat:I = 0x21

.field private static final Id_flatMap:I = 0x22

.field private static final Id_forEach:I = 0x13

.field private static final Id_includes:I = 0x1e

.field private static final Id_indexOf:I = 0xf

.field private static final Id_join:I = 0x5

.field private static final Id_keys:I = 0x1b

.field private static final Id_lastIndexOf:I = 0x10

.field private static final Id_length:I = 0x1

.field private static final Id_map:I = 0x14

.field private static final Id_pop:I = 0x9

.field private static final Id_push:I = 0x8

.field private static final Id_reduce:I = 0x18

.field private static final Id_reduceRight:I = 0x19

.field private static final Id_reverse:I = 0x6

.field private static final Id_shift:I = 0xa

.field private static final Id_slice:I = 0xe

.field private static final Id_some:I = 0x15

.field private static final Id_sort:I = 0x7

.field private static final Id_splice:I = 0xc

.field private static final Id_toLocaleString:I = 0x3

.field private static final Id_toSource:I = 0x4

.field private static final Id_toString:I = 0x2

.field private static final Id_unshift:I = 0xb

.field private static final Id_values:I = 0x1c

.field private static final MAX_INSTANCE_ID:I = 0x1

.field private static final MAX_PRE_GROW_SIZE:I = 0x55555554

.field private static final MAX_PROTOTYPE_ID:I = 0x22

.field private static final NEGATIVE_ONE:Ljava/lang/Long;

.field private static final STRING_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static maximumInitialCapacity:I = 0x0

.field private static final serialVersionUID:J = 0x65be3f5055db7c6aL


# instance fields
.field private dense:[Ljava/lang/Object;

.field private denseOnly:Z

.field private length:J

.field private lengthAttr:I

.field private transient modCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 46
    const-string v0, "Array"

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    .line 47
    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    .line 2571
    new-instance v0, Lorg/mozilla/javascript/NativeArray$StringLikeComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeArray$StringLikeComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->STRING_COMPARATOR:Ljava/util/Comparator;

    .line 2572
    new-instance v0, Lorg/mozilla/javascript/NativeArray$ElementComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeArray$ElementComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    .line 2819
    const/16 v0, 0x2710

    sput v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    return-void
.end method

.method public constructor <init>(J)V
    .locals 3
    .param p1, "lengthArg"    # J

    .line 63
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2804
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 64
    sget v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 65
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v0, :cond_2

    .line 66
    long-to-int v0, p1

    .line 67
    .local v0, "intLength":I
    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    const/16 v0, 0xa

    .line 68
    :cond_1
    new-array v1, v0, [Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 69
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .end local v0    # "intLength":I
    :cond_2
    iput-wide p1, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 72
    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 2
    .param p1, "array"    # [Ljava/lang/Object;

    .line 74
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2804
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 75
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 76
    iput-object p1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 77
    array-length v0, p1

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 78
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/javascript/NativeArray;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/NativeArray;

    .line 31
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    return v0
.end method

.method static synthetic access$100(Lorg/mozilla/javascript/NativeArray;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/NativeArray;
    .param p1, "x1"    # I

    .line 31
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/NativeArray;->checkModCount(I)V

    return-void
.end method

.method static synthetic access$200()Ljava/util/Comparator;
    .locals 1

    .line 31
    sget-object v0, Lorg/mozilla/javascript/NativeArray;->STRING_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method private static callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "length"    # J
    .param p5, "lengthAlways"    # Z

    .line 800
    const/4 v0, 0x0

    .line 802
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, p2, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_3

    .line 804
    if-nez p5, :cond_1

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_0

    goto :goto_0

    .line 806
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 808
    .local v1, "args":[Ljava/lang/Object;
    :goto_1
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/Function;

    invoke-interface {v2, p0, p1, v1}, Lorg/mozilla/javascript/Function;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2
    :try_end_0
    .catch Lorg/mozilla/javascript/EcmaError; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 815
    .end local v1    # "args":[Ljava/lang/Object;
    goto :goto_2

    .line 809
    :catch_0
    move-exception v1

    .line 810
    .local v1, "ee":Lorg/mozilla/javascript/EcmaError;
    const-string v2, "TypeError"

    invoke-virtual {v1}, Lorg/mozilla/javascript/EcmaError;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 811
    :cond_2
    throw v1

    .line 818
    .end local v1    # "ee":Lorg/mozilla/javascript/EcmaError;
    :cond_3
    :goto_2
    if-nez v0, :cond_5

    .line 820
    const-wide/32 v1, 0x7fffffff

    cmp-long v1, p3, v1

    if-lez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    long-to-int v1, p3

    :goto_3
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 823
    :cond_5
    return-object v0
.end method

.method private checkModCount(I)V
    .locals 1
    .param p1, "modCount"    # I

    .line 2553
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    if-ne v0, p1, :cond_0

    .line 2556
    return-void

    .line 2554
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method private static concatSpreadArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;J)J
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "result"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "offset"    # J

    .line 1682
    invoke-static {p0, p2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v0

    .line 1683
    .local v0, "srclen":J
    add-long v2, v0, p3

    .line 1685
    .local v2, "newlen":J
    long-to-double v4, v2

    const-wide v6, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v4, v4, v6

    if-gtz v4, :cond_3

    .line 1690
    const-wide/32 v4, 0x7fffffff

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    instance-of v4, p1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v4, :cond_0

    .line 1691
    move-object v4, p1

    check-cast v4, Lorg/mozilla/javascript/NativeArray;

    .line 1692
    .local v4, "denseResult":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v5, v4, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v5, :cond_0

    instance-of v5, p2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_0

    .line 1693
    move-object v5, p2

    check-cast v5, Lorg/mozilla/javascript/NativeArray;

    .line 1694
    .local v5, "denseArg":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v5, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_0

    .line 1696
    long-to-int v6, v2

    invoke-direct {v4, v6}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    .line 1697
    iget-object v6, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v7, v4, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v8, p3

    long-to-int v9, v0

    const/4 v10, 0x0

    invoke-static {v6, v10, v7, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1699
    return-wide v2

    .line 1708
    .end local v4    # "denseResult":Lorg/mozilla/javascript/NativeArray;
    .end local v5    # "denseArg":Lorg/mozilla/javascript/NativeArray;
    :cond_0
    move-wide v4, p3

    .line 1709
    .local v4, "dstpos":J
    const-wide/16 v6, 0x0

    .local v6, "srcpos":J
    :goto_0
    cmp-long v8, v6, v0

    if-gez v8, :cond_2

    .line 1710
    invoke-static {p2, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1711
    .local v8, "temp":Ljava/lang/Object;
    sget-object v9, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_1

    .line 1712
    invoke-static {p0, p1, v4, v5, v8}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1709
    .end local v8    # "temp":Ljava/lang/Object;
    :cond_1
    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    add-long/2addr v4, v8

    goto :goto_0

    .line 1715
    .end local v6    # "srcpos":J
    :cond_2
    return-wide v2

    .line 1686
    .end local v4    # "dstpos":J
    :cond_3
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.arraylength.too.big"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4
.end method

.method private defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 5
    .param p1, "value"    # Ljava/lang/Object;

    .line 711
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 712
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 713
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 714
    .local v1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v2, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v1, v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 715
    const-string v2, "value"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 716
    const-string v2, "writable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 717
    const-string v2, "enumerable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 718
    const-string v2, "configurable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 719
    return-object v1
.end method

.method private static defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1063
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 1064
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 1065
    .local v0, "id":Ljava/lang/String;
    invoke-interface {p1, v0, p1, p4}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1066
    .end local v0    # "id":Ljava/lang/String;
    goto :goto_0

    .line 1067
    :cond_0
    long-to-int v0, p2

    invoke-interface {p1, v0, p1, p4}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1069
    :goto_0
    return-void
.end method

.method private static defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1072
    long-to-double v0, p2

    const-wide v2, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 1075
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1077
    return-void

    .line 1073
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arraylength.too.big"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static deleteElem(Lorg/mozilla/javascript/Scriptable;J)V
    .locals 3
    .param p0, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # J

    .line 1041
    long-to-int v0, p1

    .line 1042
    .local v0, "i":I
    int-to-long v1, v0

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 1043
    invoke-interface {p0, v0}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    goto :goto_0

    .line 1045
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    .line 1047
    :goto_0
    return-void
.end method

.method private static doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "result"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "arg"    # Ljava/lang/Object;
    .param p4, "offset"    # J

    .line 1720
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/NativeArray;->isConcatSpreadable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1721
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    invoke-static {p0, p2, v0, p4, p5}, Lorg/mozilla/javascript/NativeArray;->concatSpreadArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;J)J

    move-result-wide v0

    return-wide v0

    .line 1723
    :cond_0
    invoke-static {p0, p2, p4, p5, p3}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1724
    const-wide/16 v0, 0x1

    add-long/2addr v0, p4

    return-wide v0
.end method

.method private ensureCapacity(I)Z
    .locals 6
    .param p1, "capacity"    # I

    .line 588
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-le p1, v0, :cond_1

    .line 589
    const v0, 0x55555554

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    .line 590
    iput-boolean v1, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 591
    return v1

    .line 593
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    int-to-double v2, v0

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v2, v4

    double-to-int v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 594
    new-array v0, p1, [Ljava/lang/Object;

    .line 595
    .local v0, "newDense":[Ljava/lang/Object;
    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v3, v3

    invoke-static {v2, v1, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 596
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    array-length v2, v0

    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 597
    iput-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 599
    .end local v0    # "newDense":[Ljava/lang/Object;
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private static flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;
    .locals 20
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "source"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "depth"    # D

    .line 2091
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 2094
    .local v3, "length":J
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 2095
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v6, 0x0

    .line 2096
    .local v6, "j":J
    const-wide/16 v8, 0x0

    .local v8, "i":J
    :goto_0
    cmp-long v10, v8, v3

    if-gez v10, :cond_3

    .line 2097
    invoke-static {v2, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v10

    .line 2098
    .local v10, "elem":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v10, v11, :cond_0

    .line 2099
    const-wide/16 v16, 0x1

    goto :goto_2

    .line 2101
    :cond_0
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    cmpl-double v11, p3, v14

    if-ltz v11, :cond_2

    invoke-static {v10}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 2102
    move-object v11, v10

    check-cast v11, Lorg/mozilla/javascript/Scriptable;

    sub-double v14, p3, v14

    invoke-static {v0, v1, v11, v14, v15}, Lorg/mozilla/javascript/NativeArray;->flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    .line 2103
    .local v11, "arr":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v11}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v14

    .line 2104
    .local v14, "arrLength":J
    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    .local v12, "k":J
    :goto_1
    cmp-long v18, v12, v14

    if-gez v18, :cond_1

    .line 2105
    invoke-static {v11, v12, v13}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 2106
    .local v1, "temp":Ljava/lang/Object;
    const-wide/16 v16, 0x1

    add-long v18, v6, v16

    .end local v6    # "j":J
    .local v18, "j":J
    invoke-static {v0, v5, v6, v7, v1}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2104
    .end local v1    # "temp":Ljava/lang/Object;
    add-long v12, v12, v16

    move-object/from16 v1, p1

    move-wide/from16 v6, v18

    goto :goto_1

    .end local v18    # "j":J
    .restart local v6    # "j":J
    :cond_1
    const-wide/16 v16, 0x1

    .line 2108
    .end local v11    # "arr":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "k":J
    .end local v14    # "arrLength":J
    goto :goto_2

    .line 2101
    :cond_2
    const-wide/16 v16, 0x1

    .line 2109
    add-long v12, v6, v16

    .end local v6    # "j":J
    .local v12, "j":J
    invoke-static {v0, v5, v6, v7, v10}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v6, v12

    .line 2096
    .end local v10    # "elem":Ljava/lang/Object;
    .end local v12    # "j":J
    .restart local v6    # "j":J
    :goto_2
    add-long v8, v8, v16

    move-object/from16 v1, p1

    goto :goto_0

    .line 2112
    .end local v8    # "i":J
    :cond_3
    invoke-static {v0, v5, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 2113
    return-object v5
.end method

.method private static getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "callbackArg"    # Ljava/lang/Object;

    .line 1191
    instance-of v0, p1, Lorg/mozilla/javascript/Function;

    if-eqz v0, :cond_2

    .line 1194
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_1

    instance-of v0, p1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1204
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 1207
    :cond_1
    :goto_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/Function;

    .line 1208
    .local v0, "f":Lorg/mozilla/javascript/Function;
    return-object v0

    .line 1192
    .end local v0    # "f":Lorg/mozilla/javascript/Function;
    :cond_2
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J

    .line 1050
    invoke-static {p1, p2, p3}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v0

    .line 1051
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_0
    return-object v1
.end method

.method static getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 1000
    instance-of v0, p1, Lorg/mozilla/javascript/NativeString;

    if-eqz v0, :cond_0

    .line 1001
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/NativeString;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeString;->getLength()I

    move-result v0

    int-to-long v0, v0

    return-wide v0

    .line 1003
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v0, :cond_1

    .line 1004
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v0

    return-wide v0

    .line 1006
    :cond_1
    instance-of v0, p1, Lorg/mozilla/javascript/xml/XMLObject;

    const-string v1, "length"

    if-eqz v0, :cond_2

    .line 1007
    invoke-interface {p1, v1, p1}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Callable;

    .line 1008
    .local v0, "lengthFunc":Lorg/mozilla/javascript/Callable;
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v0, p0, p1, p1, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    return-wide v1

    .line 1011
    .end local v0    # "lengthFunc":Lorg/mozilla/javascript/Callable;
    :cond_2
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1012
    .local v0, "len":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 1014
    return-wide v2

    .line 1017
    :cond_3
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 1020
    .local v4, "doubleLen":D
    const-wide v6, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v1, v4, v6

    if-lez v1, :cond_4

    .line 1021
    const-wide v1, 0x1fffffffffffffL

    return-wide v1

    .line 1023
    :cond_4
    const-wide/16 v6, 0x0

    cmpg-double v1, v4, v6

    if-gez v1, :cond_5

    .line 1024
    return-wide v2

    .line 1026
    :cond_5
    double-to-long v1, v4

    return-wide v1
.end method

.method static getMaximumInitialCapacity()I
    .locals 1

    .line 56
    sget v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    return v0
.end method

.method private static getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # J

    .line 1056
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 1057
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1059
    :cond_0
    long-to-int v0, p1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 50
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    .line 51
    .local v0, "obj":Lorg/mozilla/javascript/NativeArray;
    const/16 v1, 0x22

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/javascript/NativeArray;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    move-result-object v1

    .line 52
    .local v1, "constructor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {p0, p1, v1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 53
    return-void
.end method

.method private static isConcatSpreadable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "val"    # Ljava/lang/Object;

    .line 1653
    instance-of v0, p2, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_0

    .line 1654
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    sget-object v1, Lorg/mozilla/javascript/SymbolKey;->IS_CONCAT_SPREADABLE:Lorg/mozilla/javascript/SymbolKey;

    .line 1655
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v0

    .line 1656
    .local v0, "spreadable":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1660
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1664
    .end local v0    # "spreadable":Ljava/lang/Object;
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_1

    .line 1668
    const-string v0, "Array"

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getExistingCtor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;

    move-result-object v0

    .line 1669
    .local v0, "ctor":Lorg/mozilla/javascript/Function;
    invoke-static {p2, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->instanceOf(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1670
    const/4 v1, 0x1

    return v1

    .line 1675
    .end local v0    # "ctor":Lorg/mozilla/javascript/Function;
    :cond_1
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "idFunctionObject"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 2164
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p3

    invoke-static {v0, v1, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 2170
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 2171
    .local v5, "id":I
    const/16 v6, 0x17

    const/16 v7, 0x16

    if-eq v7, v5, :cond_1

    if-ne v6, v5, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v8, p1

    goto :goto_1

    .line 2172
    :cond_1
    :goto_0
    move-object/from16 v8, p1

    invoke-static {v0, v4, v8}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 2175
    :goto_1
    invoke-static {v0, v4}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v9

    .line 2176
    .local v9, "length":J
    const/16 v11, 0x14

    const/4 v12, 0x0

    if-ne v5, v11, :cond_3

    const-wide/32 v13, 0x7fffffff

    cmp-long v13, v9, v13

    if-gtz v13, :cond_2

    goto :goto_2

    .line 2177
    :cond_2
    const-string v6, "msg.arraylength.bad"

    new-array v7, v12, [Ljava/lang/Object;

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 2178
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 2181
    .end local v6    # "msg":Ljava/lang/String;
    :cond_3
    :goto_2
    array-length v13, v2

    if-lez v13, :cond_4

    aget-object v13, v2, v12

    goto :goto_3

    :cond_4
    sget-object v13, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2183
    .local v13, "callbackArg":Ljava/lang/Object;
    :goto_3
    invoke-static {v0, v13}, Lorg/mozilla/javascript/NativeArray;->getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;

    move-result-object v14

    .line 2184
    .local v14, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v14}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v15

    .line 2186
    .local v15, "parent":Lorg/mozilla/javascript/Scriptable;
    array-length v12, v2

    const/4 v6, 0x2

    const/16 v18, 0x1

    if-lt v12, v6, :cond_6

    aget-object v12, v2, v18

    if-eqz v12, :cond_6

    aget-object v12, v2, v18

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v12, v6, :cond_5

    goto :goto_4

    .line 2189
    :cond_5
    aget-object v6, v2, v18

    invoke-static {v0, v1, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .local v6, "thisArg":Lorg/mozilla/javascript/Scriptable;
    goto :goto_5

    .line 2187
    .end local v6    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :cond_6
    :goto_4
    move-object v6, v15

    .line 2192
    .restart local v6    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :goto_5
    const/4 v12, 0x0

    .line 2193
    .local v12, "array":Lorg/mozilla/javascript/Scriptable;
    const/16 v7, 0x12

    if-eq v5, v7, :cond_7

    if-ne v5, v11, :cond_9

    .line 2194
    :cond_7
    if-ne v5, v11, :cond_8

    long-to-int v7, v9

    goto :goto_6

    :cond_8
    const/4 v7, 0x0

    .line 2195
    .local v7, "resultLength":I
    :goto_6
    invoke-virtual {v0, v1, v7}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 2197
    .end local v7    # "resultLength":I
    :cond_9
    const-wide/16 v20, 0x0

    .line 2198
    .local v20, "j":J
    const-wide/16 v22, 0x0

    move-wide/from16 v1, v20

    move-wide/from16 v7, v22

    .end local v20    # "j":J
    .local v1, "j":J
    .local v7, "i":J
    :goto_7
    cmp-long v11, v7, v9

    if-gez v11, :cond_12

    .line 2199
    const/4 v11, 0x3

    new-array v11, v11, [Ljava/lang/Object;

    .line 2200
    .local v11, "innerArgs":[Ljava/lang/Object;
    invoke-static {v4, v7, v8}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v3

    .line 2201
    .local v3, "elem":Ljava/lang/Object;
    move-wide/from16 v20, v9

    .end local v9    # "length":J
    .local v20, "length":J
    sget-object v9, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    const-wide/16 v22, 0x1

    if-ne v3, v9, :cond_c

    .line 2202
    const/16 v9, 0x16

    if-eq v5, v9, :cond_b

    const/16 v10, 0x17

    if-ne v5, v10, :cond_a

    goto :goto_8

    :cond_a
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    const/16 v16, 0x0

    const/16 v17, 0x2

    goto/16 :goto_a

    :cond_b
    const/16 v10, 0x17

    .line 2203
    :goto_8
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_9

    .line 2201
    :cond_c
    const/16 v9, 0x16

    const/16 v10, 0x17

    .line 2208
    :goto_9
    const/16 v16, 0x0

    aput-object v3, v11, v16

    .line 2209
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    aput-object v17, v11, v18

    .line 2210
    const/16 v17, 0x2

    aput-object v4, v11, v17

    .line 2211
    invoke-interface {v14, v0, v15, v6, v11}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 2212
    .local v9, "result":Ljava/lang/Object;
    packed-switch v5, :pswitch_data_0

    move-object/from16 v19, v13

    move-object/from16 v24, v14

    const/16 v16, 0x0

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .local v19, "callbackArg":Ljava/lang/Object;
    .local v24, "f":Lorg/mozilla/javascript/Function;
    goto/16 :goto_a

    .line 2231
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_0
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_d

    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    long-to-double v13, v7

    invoke-static {v13, v14}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v10

    return-object v10

    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :cond_d
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    const/16 v16, 0x0

    goto :goto_a

    .line 2228
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_1
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_e

    return-object v3

    :cond_e
    const/16 v16, 0x0

    goto :goto_a

    .line 2225
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_2
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_f

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v10

    :cond_f
    const/16 v16, 0x0

    goto :goto_a

    .line 2222
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_3
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    invoke-static {v0, v12, v7, v8, v9}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2223
    const/16 v16, 0x0

    goto :goto_a

    .line 2220
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_4
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    const/16 v16, 0x0

    goto :goto_a

    .line 2217
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_5
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_10

    add-long v13, v1, v22

    const/16 v16, 0x0

    .end local v1    # "j":J
    .local v13, "j":J
    aget-object v10, v11, v16

    invoke-static {v0, v12, v1, v2, v10}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v1, v13

    goto :goto_a

    .end local v13    # "j":J
    .restart local v1    # "j":J
    :cond_10
    const/16 v16, 0x0

    goto :goto_a

    .line 2214
    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .local v13, "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :pswitch_6
    move-object/from16 v19, v13

    move-object/from16 v24, v14

    const/16 v16, 0x0

    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_11

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v10

    .line 2198
    .end local v3    # "elem":Ljava/lang/Object;
    .end local v9    # "result":Ljava/lang/Object;
    .end local v11    # "innerArgs":[Ljava/lang/Object;
    :cond_11
    :goto_a
    add-long v7, v7, v22

    move-object/from16 v3, p3

    move-object/from16 v13, v19

    move-wide/from16 v9, v20

    move-object/from16 v14, v24

    goto/16 :goto_7

    .end local v19    # "callbackArg":Ljava/lang/Object;
    .end local v20    # "length":J
    .end local v24    # "f":Lorg/mozilla/javascript/Function;
    .local v9, "length":J
    .restart local v13    # "callbackArg":Ljava/lang/Object;
    .restart local v14    # "f":Lorg/mozilla/javascript/Function;
    :cond_12
    move-wide/from16 v20, v9

    move-object/from16 v19, v13

    move-object/from16 v24, v14

    .line 2235
    .end local v7    # "i":J
    .end local v9    # "length":J
    .end local v13    # "callbackArg":Ljava/lang/Object;
    .end local v14    # "f":Lorg/mozilla/javascript/Function;
    .restart local v19    # "callbackArg":Ljava/lang/Object;
    .restart local v20    # "length":J
    .restart local v24    # "f":Lorg/mozilla/javascript/Function;
    packed-switch v5, :pswitch_data_1

    .line 2247
    :pswitch_7
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v3

    .line 2244
    :pswitch_8
    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    return-object v3

    .line 2242
    :pswitch_9
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v3

    .line 2240
    :pswitch_a
    return-object v12

    .line 2237
    :pswitch_b
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x11
        :pswitch_b
        :pswitch_a
        :pswitch_7
        :pswitch_a
        :pswitch_9
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method private static jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 778
    array-length v0, p2

    if-nez v0, :cond_0

    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    return-object v0

    .line 783
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_1

    .line 784
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeArray;-><init>([Ljava/lang/Object;)V

    return-object v0

    .line 786
    :cond_1
    const/4 v0, 0x0

    aget-object v1, p2, v0

    .line 787
    .local v1, "arg0":Ljava/lang/Object;
    array-length v2, p2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_4

    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_2

    goto :goto_0

    .line 790
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(Ljava/lang/Object;)J

    move-result-wide v2

    .line 791
    .local v2, "len":J
    long-to-double v4, v2

    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    cmpl-double v4, v4, v6

    if-nez v4, :cond_3

    .line 795
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, v2, v3}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    return-object v0

    .line 792
    :cond_3
    const-string v4, "msg.arraylength.bad"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 793
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 788
    .end local v0    # "msg":Ljava/lang/String;
    .end local v2    # "len":J
    :cond_4
    :goto_0
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeArray;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method private static js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2064
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2065
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 2067
    .local v1, "len":J
    const-wide/16 v3, 0x0

    .line 2068
    .local v3, "relativeIndex":J
    array-length v5, p3

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    .line 2069
    const/4 v5, 0x0

    aget-object v5, p3, v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v5

    double-to-long v3, v5

    .line 2071
    :cond_0
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_1

    move-wide v7, v3

    goto :goto_0

    :cond_1
    add-long v7, v1, v3

    .line 2072
    .local v7, "k":J
    :goto_0
    cmp-long v5, v7, v5

    if-ltz v5, :cond_3

    cmp-long v5, v7, v1

    if-ltz v5, :cond_2

    goto :goto_1

    .line 2075
    :cond_2
    invoke-static {p0, p2, v7, v8}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 2073
    :cond_3
    :goto_1
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v5
.end method

.method private static js_concat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1732
    move-object/from16 v6, p0

    move-object/from16 v7, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 1735
    .local v8, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/NativeArray;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    .line 1736
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v9, "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 v10, 0x0

    invoke-virtual {v6, v9, v10}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    .line 1738
    .local v11, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    move-object v1, v9

    move-object v2, v11

    move-object v3, v8

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J

    move-result-wide v0

    .line 1739
    .local v0, "length":J
    array-length v12, v7

    move-wide v13, v0

    .end local v0    # "length":J
    .local v13, "length":J
    :goto_0
    if-ge v10, v12, :cond_0

    aget-object v15, v7, v10

    .line 1740
    .local v15, "arg":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object v1, v9

    move-object v2, v11

    move-object v3, v15

    move-wide v4, v13

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J

    move-result-wide v13

    .line 1739
    .end local v15    # "arg":Ljava/lang/Object;
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 1743
    :cond_0
    invoke-static {v6, v11, v13, v14}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1744
    return-object v11
.end method

.method private static js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1993
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1994
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 1996
    .local v3, "len":J
    array-length v5, v1

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    const/4 v5, 0x0

    aget-object v5, v1, v5

    goto :goto_0

    :cond_0
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1997
    .local v5, "targetArg":Ljava/lang/Object;
    :goto_0
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v7

    double-to-long v7, v7

    .line 1999
    .local v7, "relativeTarget":J
    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gez v11, :cond_1

    .line 2000
    add-long v11, v3, v7

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .local v11, "to":J
    goto :goto_1

    .line 2002
    .end local v11    # "to":J
    :cond_1
    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    .line 2005
    .restart local v11    # "to":J
    :goto_1
    array-length v13, v1

    const/4 v14, 0x2

    if-lt v13, v14, :cond_2

    aget-object v6, v1, v6

    goto :goto_2

    :cond_2
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2006
    .local v6, "startArg":Ljava/lang/Object;
    :goto_2
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v14

    double-to-long v14, v14

    .line 2008
    .local v14, "relativeStart":J
    cmp-long v16, v14, v9

    if-gez v16, :cond_3

    .line 2009
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    .end local v5    # "targetArg":Ljava/lang/Object;
    .end local v6    # "startArg":Ljava/lang/Object;
    .local v16, "targetArg":Ljava/lang/Object;
    .local v17, "startArg":Ljava/lang/Object;
    add-long v5, v3, v14

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .local v5, "from":J
    goto :goto_3

    .line 2011
    .end local v16    # "targetArg":Ljava/lang/Object;
    .end local v17    # "startArg":Ljava/lang/Object;
    .local v5, "targetArg":Ljava/lang/Object;
    .restart local v6    # "startArg":Ljava/lang/Object;
    :cond_3
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    .end local v5    # "targetArg":Ljava/lang/Object;
    .end local v6    # "startArg":Ljava/lang/Object;
    .restart local v16    # "targetArg":Ljava/lang/Object;
    .restart local v17    # "startArg":Ljava/lang/Object;
    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 2014
    .local v5, "from":J
    :goto_3
    move-wide/from16 v18, v3

    .line 2015
    .local v18, "relativeEnd":J
    array-length v13, v1

    const/4 v9, 0x3

    if-lt v13, v9, :cond_4

    const/4 v9, 0x2

    aget-object v10, v1, v9

    invoke-static {v10}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 2016
    aget-object v9, v1, v9

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    double-to-long v9, v9

    .end local v18    # "relativeEnd":J
    .local v9, "relativeEnd":J
    goto :goto_4

    .line 2019
    .end local v9    # "relativeEnd":J
    .restart local v18    # "relativeEnd":J
    :cond_4
    move-wide/from16 v9, v18

    .end local v18    # "relativeEnd":J
    .restart local v9    # "relativeEnd":J
    :goto_4
    move-wide/from16 v18, v7

    const-wide/16 v7, 0x0

    .end local v7    # "relativeTarget":J
    .local v18, "relativeTarget":J
    cmp-long v13, v9, v7

    if-gez v13, :cond_5

    .line 2020
    move-wide/from16 v22, v14

    .end local v14    # "relativeStart":J
    .local v22, "relativeStart":J
    add-long v13, v3, v9

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    .local v13, "fin":J
    goto :goto_5

    .line 2022
    .end local v13    # "fin":J
    .end local v22    # "relativeStart":J
    .restart local v14    # "relativeStart":J
    :cond_5
    move-wide/from16 v22, v14

    .end local v14    # "relativeStart":J
    .restart local v22    # "relativeStart":J
    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    .line 2025
    .restart local v13    # "fin":J
    :goto_5
    sub-long v7, v13, v5

    move-wide/from16 v24, v9

    .end local v9    # "relativeEnd":J
    .local v24, "relativeEnd":J
    sub-long v9, v3, v11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    .line 2026
    .local v7, "count":J
    const/4 v9, 0x1

    .line 2027
    .local v9, "direction":I
    cmp-long v10, v5, v11

    const-wide/16 v26, 0x1

    if-gez v10, :cond_6

    add-long v28, v5, v7

    cmp-long v10, v11, v28

    if-gez v10, :cond_6

    .line 2028
    const/4 v9, -0x1

    .line 2029
    add-long v28, v5, v7

    sub-long v5, v28, v26

    .line 2030
    add-long v28, v11, v7

    sub-long v11, v28, v26

    .line 2035
    :cond_6
    instance-of v10, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v10, :cond_9

    const-wide/32 v28, 0x7fffffff

    cmp-long v10, v7, v28

    if-gtz v10, :cond_9

    .line 2036
    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/NativeArray;

    .line 2037
    .local v10, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v15, v10, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v15, :cond_8

    .line 2038
    :goto_6
    const-wide/16 v20, 0x0

    cmp-long v15, v7, v20

    if-lez v15, :cond_7

    .line 2039
    iget-object v15, v10, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v1, v11

    move-wide/from16 v28, v3

    .end local v3    # "len":J
    .local v28, "len":J
    iget-object v3, v10, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v4, v5

    aget-object v3, v3, v4

    aput-object v3, v15, v1

    .line 2040
    int-to-long v3, v9

    add-long/2addr v5, v3

    .line 2041
    int-to-long v3, v9

    add-long/2addr v11, v3

    .line 2038
    sub-long v7, v7, v26

    move-object/from16 v1, p3

    move-wide/from16 v3, v28

    goto :goto_6

    .line 2044
    .end local v28    # "len":J
    .restart local v3    # "len":J
    :cond_7
    return-object p2

    .line 2037
    :cond_8
    move-wide/from16 v28, v3

    .end local v3    # "len":J
    .restart local v28    # "len":J
    goto :goto_7

    .line 2035
    .end local v10    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v28    # "len":J
    .restart local v3    # "len":J
    :cond_9
    move-wide/from16 v28, v3

    .line 2048
    .end local v3    # "len":J
    .restart local v28    # "len":J
    :goto_7
    const-wide/16 v3, 0x0

    cmp-long v1, v7, v3

    if-lez v1, :cond_c

    .line 2049
    invoke-static {v2, v5, v6}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 2050
    .local v1, "temp":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v10, :cond_b

    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    goto :goto_8

    .line 2053
    :cond_a
    invoke-static {v0, v2, v11, v12, v1}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    goto :goto_9

    .line 2051
    :cond_b
    :goto_8
    invoke-static {v2, v11, v12}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 2056
    :goto_9
    int-to-long v3, v9

    add-long/2addr v5, v3

    .line 2057
    int-to-long v3, v9

    add-long/2addr v11, v3

    .line 2048
    .end local v1    # "temp":Ljava/lang/Object;
    sub-long v7, v7, v26

    goto :goto_7

    .line 2060
    :cond_c
    return-object p2
.end method

.method private static js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1958
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1959
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1961
    .local v4, "len":J
    const-wide/16 v6, 0x0

    .line 1962
    .local v6, "relativeStart":J
    array-length v8, v2

    const/4 v9, 0x2

    if-lt v8, v9, :cond_0

    .line 1963
    const/4 v8, 0x1

    aget-object v8, v2, v8

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    double-to-long v6, v10

    .line 1966
    :cond_0
    const-wide/16 v10, 0x0

    cmp-long v8, v6, v10

    if-gez v8, :cond_1

    .line 1967
    add-long v12, v4, v6

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .local v12, "k":J
    goto :goto_0

    .line 1969
    .end local v12    # "k":J
    :cond_1
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 1972
    .restart local v12    # "k":J
    :goto_0
    move-wide v14, v4

    .line 1973
    .local v14, "relativeEnd":J
    array-length v8, v2

    const/4 v10, 0x3

    if-lt v8, v10, :cond_2

    aget-object v8, v2, v9

    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 1974
    aget-object v8, v2, v9

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v8

    double-to-long v14, v8

    .line 1977
    :cond_2
    const-wide/16 v8, 0x0

    cmp-long v10, v14, v8

    if-gez v10, :cond_3

    .line 1978
    add-long v10, v4, v14

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .local v8, "fin":J
    goto :goto_1

    .line 1980
    .end local v8    # "fin":J
    :cond_3
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 1983
    .restart local v8    # "fin":J
    :goto_1
    array-length v10, v2

    if-lez v10, :cond_4

    const/4 v10, 0x0

    aget-object v10, v2, v10

    goto :goto_2

    :cond_4
    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1984
    .local v10, "value":Ljava/lang/Object;
    :goto_2
    move-wide/from16 v16, v12

    move-object v11, v3

    move-wide/from16 v2, v16

    .end local v3    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v2, "i":J
    .local v11, "o":Lorg/mozilla/javascript/Scriptable;
    :goto_3
    cmp-long v16, v2, v8

    if-gez v16, :cond_5

    .line 1985
    invoke-static {v0, v1, v2, v3, v10}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1984
    const-wide/16 v16, 0x1

    add-long v2, v2, v16

    goto :goto_3

    .line 1988
    .end local v2    # "i":J
    :cond_5
    return-object v1
.end method

.method private static js_flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2079
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2081
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p3

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    aget-object v2, p3, v1

    invoke-static {v2}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2084
    :cond_0
    aget-object v1, p3, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v1

    .local v1, "depth":D
    goto :goto_1

    .line 2082
    .end local v1    # "depth":D
    :cond_1
    :goto_0
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 2087
    .restart local v1    # "depth":D
    :goto_1
    invoke-static {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3
.end method

.method private static js_flatMap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2118
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 2119
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v4, v2

    const/4 v5, 0x0

    if-lez v4, :cond_0

    aget-object v4, v2, v5

    goto :goto_0

    :cond_0
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2121
    .local v4, "callbackArg":Ljava/lang/Object;
    :goto_0
    invoke-static {v0, v4}, Lorg/mozilla/javascript/NativeArray;->getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;

    move-result-object v6

    .line 2122
    .local v6, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2124
    .local v7, "parent":Lorg/mozilla/javascript/Scriptable;
    array-length v8, v2

    const/4 v9, 0x2

    if-lt v8, v9, :cond_2

    const/4 v8, 0x1

    aget-object v9, v2, v8

    if-eqz v9, :cond_2

    aget-object v9, v2, v8

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v9, v10, :cond_1

    goto :goto_1

    .line 2127
    :cond_1
    aget-object v8, v2, v8

    invoke-static {v0, v1, v8}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .local v8, "thisArg":Lorg/mozilla/javascript/Scriptable;
    goto :goto_2

    .line 2125
    .end local v8    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :cond_2
    :goto_1
    move-object v8, v7

    .line 2130
    .restart local v8    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :goto_2
    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v9

    .line 2133
    .local v9, "length":J
    invoke-virtual {v0, v1, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 2134
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v11, 0x0

    .line 2135
    .local v11, "j":J
    const-wide/16 v13, 0x0

    .local v13, "i":J
    :goto_3
    cmp-long v15, v13, v9

    if-gez v15, :cond_6

    .line 2136
    invoke-static {v3, v13, v14}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v15

    .line 2137
    .local v15, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    const-wide/16 v16, 0x1

    if-ne v15, v1, :cond_3

    .line 2138
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v6

    goto :goto_5

    .line 2140
    :cond_3
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v15, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 2141
    .local v1, "innerArgs":[Ljava/lang/Object;
    invoke-interface {v6, v0, v7, v8, v1}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2142
    .local v2, "mapCall":Ljava/lang/Object;
    invoke-static {v2}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_5

    .line 2143
    move-object/from16 v18, v1

    .end local v1    # "innerArgs":[Ljava/lang/Object;
    .local v18, "innerArgs":[Ljava/lang/Object;
    move-object v1, v2

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 2144
    .local v1, "arr":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v19

    .line 2145
    .local v19, "arrLength":J
    const-wide/16 v21, 0x0

    move-wide/from16 v26, v21

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-wide/from16 v3, v26

    .end local v4    # "callbackArg":Ljava/lang/Object;
    .local v3, "k":J
    .local v21, "o":Lorg/mozilla/javascript/Scriptable;
    .local v22, "callbackArg":Ljava/lang/Object;
    :goto_4
    cmp-long v23, v3, v19

    if-gez v23, :cond_4

    .line 2146
    move-object/from16 v23, v6

    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .local v23, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v1, v3, v4}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 2147
    .local v6, "temp":Ljava/lang/Object;
    add-long v24, v11, v16

    .end local v11    # "j":J
    .local v24, "j":J
    invoke-static {v0, v5, v11, v12, v6}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2145
    .end local v6    # "temp":Ljava/lang/Object;
    add-long v3, v3, v16

    move-object/from16 v6, v23

    move-wide/from16 v11, v24

    goto :goto_4

    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .end local v24    # "j":J
    .local v6, "f":Lorg/mozilla/javascript/Function;
    .restart local v11    # "j":J
    :cond_4
    move-object/from16 v23, v6

    .line 2149
    .end local v1    # "arr":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "k":J
    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .end local v19    # "arrLength":J
    .restart local v23    # "f":Lorg/mozilla/javascript/Function;
    goto :goto_5

    .line 2150
    .end local v18    # "innerArgs":[Ljava/lang/Object;
    .end local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "callbackArg":Ljava/lang/Object;
    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .local v1, "innerArgs":[Ljava/lang/Object;
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "callbackArg":Ljava/lang/Object;
    .restart local v6    # "f":Lorg/mozilla/javascript/Function;
    :cond_5
    move-object/from16 v18, v1

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v6

    .end local v1    # "innerArgs":[Ljava/lang/Object;
    .end local v3    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "callbackArg":Ljava/lang/Object;
    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .restart local v18    # "innerArgs":[Ljava/lang/Object;
    .restart local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v22    # "callbackArg":Ljava/lang/Object;
    .restart local v23    # "f":Lorg/mozilla/javascript/Function;
    add-long v3, v11, v16

    .end local v11    # "j":J
    .local v3, "j":J
    invoke-static {v0, v5, v11, v12, v2}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v11, v3

    .line 2135
    .end local v2    # "mapCall":Ljava/lang/Object;
    .end local v3    # "j":J
    .end local v15    # "elem":Ljava/lang/Object;
    .end local v18    # "innerArgs":[Ljava/lang/Object;
    .restart local v11    # "j":J
    :goto_5
    add-long v13, v13, v16

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-object/from16 v6, v23

    goto :goto_3

    .line 2153
    .end local v13    # "i":J
    .end local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "callbackArg":Ljava/lang/Object;
    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "callbackArg":Ljava/lang/Object;
    .restart local v6    # "f":Lorg/mozilla/javascript/Function;
    :cond_6
    invoke-static {v0, v5, v11, v12}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 2154
    return-object v5
.end method

.method private static js_from(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 827
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    array-length v0, v9

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lt v0, v2, :cond_0

    aget-object v0, v9, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 828
    :goto_0
    invoke-static {v8, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 829
    .local v10, "items":Lorg/mozilla/javascript/Scriptable;
    array-length v0, v9

    const/4 v3, 0x2

    if-lt v0, v3, :cond_1

    aget-object v0, v9, v2

    goto :goto_1

    :cond_1
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_1
    move-object v11, v0

    .line 830
    .local v11, "mapArg":Ljava/lang/Object;
    sget-object v0, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 831
    .local v0, "thisArg":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v11}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v2, v4

    move v12, v2

    .line 832
    .local v12, "mapping":Z
    const/4 v2, 0x0

    .line 834
    .local v2, "mapFn":Lorg/mozilla/javascript/Function;
    if-eqz v12, :cond_4

    .line 835
    instance-of v4, v11, Lorg/mozilla/javascript/Function;

    if-eqz v4, :cond_3

    .line 838
    move-object v2, v11

    check-cast v2, Lorg/mozilla/javascript/Function;

    .line 839
    array-length v1, v9

    const/4 v4, 0x3

    if-lt v1, v4, :cond_2

    .line 840
    aget-object v1, v9, v3

    invoke-static {v1}, Lorg/mozilla/javascript/NativeArray;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    move-object v13, v0

    move-object v14, v2

    goto :goto_2

    .line 839
    :cond_2
    move-object v13, v0

    move-object v14, v2

    goto :goto_2

    .line 836
    :cond_3
    const-string v3, "msg.map.function.not"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 834
    :cond_4
    move-object v13, v0

    move-object v14, v2

    .line 844
    .end local v0    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "mapFn":Lorg/mozilla/javascript/Function;
    .local v13, "thisArg":Lorg/mozilla/javascript/Scriptable;
    .local v14, "mapFn":Lorg/mozilla/javascript/Function;
    :goto_2
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-static {v10, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v15

    .line 845
    .local v15, "iteratorProp":Ljava/lang/Object;
    instance-of v0, v10, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v16, 0x1

    if-nez v0, :cond_8

    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v15, v0, :cond_8

    .line 847
    invoke-static {v15}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 848
    invoke-static {v10, v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    .line 849
    .local v6, "iterator":Ljava/lang/Object;
    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 850
    nop

    .line 851
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v9, v6

    .end local v6    # "iterator":Ljava/lang/Object;
    .local v9, "iterator":Ljava/lang/Object;
    move v6, v0

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 852
    .local v1, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v2, 0x0

    .line 853
    .local v2, "k":J
    new-instance v0, Lorg/mozilla/javascript/IteratorLikeIterable;

    invoke-direct {v0, v7, v8, v9}, Lorg/mozilla/javascript/IteratorLikeIterable;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    move-object v4, v0

    .line 854
    .local v4, "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :try_start_0
    invoke-virtual {v4}, Lorg/mozilla/javascript/IteratorLikeIterable;->iterator()Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 855
    .local v5, "temp":Ljava/lang/Object;
    if-eqz v12, :cond_5

    .line 856
    nop

    .line 861
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 857
    invoke-interface {v14, v7, v8, v13, v6}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    .line 863
    :cond_5
    invoke-static {v7, v1, v2, v3, v5}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 864
    add-long v2, v2, v16

    .line 865
    .end local v5    # "temp":Ljava/lang/Object;
    goto :goto_3

    .line 866
    :cond_6
    invoke-virtual {v4}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 867
    .end local v4    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    invoke-static {v7, v1, v2, v3}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 868
    return-object v1

    .line 853
    .restart local v4    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "k":J
    .end local v4    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v9    # "iterator":Ljava/lang/Object;
    .end local v10    # "items":Lorg/mozilla/javascript/Scriptable;
    .end local v11    # "mapArg":Ljava/lang/Object;
    .end local v12    # "mapping":Z
    .end local v13    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    .end local v14    # "mapFn":Lorg/mozilla/javascript/Function;
    .end local v15    # "iteratorProp":Ljava/lang/Object;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 866
    .restart local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "k":J
    .restart local v4    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .restart local v9    # "iterator":Ljava/lang/Object;
    .restart local v10    # "items":Lorg/mozilla/javascript/Scriptable;
    .restart local v11    # "mapArg":Ljava/lang/Object;
    .restart local v12    # "mapping":Z
    .restart local v13    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    .restart local v14    # "mapFn":Lorg/mozilla/javascript/Function;
    .restart local v15    # "iteratorProp":Ljava/lang/Object;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "args":[Ljava/lang/Object;
    :catchall_1
    move-exception v0

    move-object v6, v0

    :try_start_2
    invoke-virtual {v4}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v18, v1

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object/from16 v18, v1

    move-object v1, v0

    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .local v18, "result":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v5, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v6

    .line 849
    .end local v2    # "k":J
    .end local v4    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v9    # "iterator":Ljava/lang/Object;
    .end local v18    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "iterator":Ljava/lang/Object;
    :cond_7
    move-object v9, v6

    .line 872
    .end local v6    # "iterator":Ljava/lang/Object;
    :cond_8
    invoke-static {v7, v10}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 873
    .local v4, "length":J
    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v18, v4

    .end local v4    # "length":J
    .local v18, "length":J
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 874
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v1, 0x0

    .local v1, "k":J
    :goto_5
    move-wide/from16 v3, v18

    .end local v18    # "length":J
    .local v3, "length":J
    cmp-long v5, v1, v3

    if-gez v5, :cond_a

    .line 875
    invoke-static {v7, v10, v1, v2}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    .line 876
    .restart local v5    # "temp":Ljava/lang/Object;
    if-eqz v12, :cond_9

    .line 877
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v14, v7, v8, v13, v6}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 879
    :cond_9
    invoke-static {v7, v0, v1, v2, v5}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 874
    .end local v5    # "temp":Ljava/lang/Object;
    add-long v1, v1, v16

    move-wide/from16 v18, v3

    goto :goto_5

    .line 882
    .end local v1    # "k":J
    :cond_a
    invoke-static {v7, v0, v3, v4}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 883
    return-object v0
.end method

.method private static js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1909
    array-length v0, p3

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget-object v0, p3, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1911
    .local v0, "compareTo":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1912
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    const-string v3, "length"

    invoke-static {p2, v3}, Lorg/mozilla/javascript/NativeArray;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toLength([Ljava/lang/Object;I)J

    move-result-wide v3

    .line 1913
    .local v3, "len":J
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 1916
    :cond_1
    array-length v1, p3

    const/4 v7, 0x2

    const-wide/16 v8, 0x1

    if-ge v1, v7, :cond_2

    .line 1917
    const-wide/16 v5, 0x0

    .local v5, "k":J
    goto :goto_2

    .line 1919
    .end local v5    # "k":J
    :cond_2
    const/4 v1, 0x1

    aget-object v1, p3, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    double-to-long v10, v10

    .line 1920
    .local v10, "k":J
    cmp-long v1, v10, v5

    if-gez v1, :cond_4

    .line 1921
    add-long/2addr v10, v3

    .line 1922
    cmp-long v1, v10, v5

    if-gez v1, :cond_3

    const-wide/16 v5, 0x0

    .end local v10    # "k":J
    .restart local v5    # "k":J
    goto :goto_1

    .end local v5    # "k":J
    .restart local v10    # "k":J
    :cond_3
    move-wide v5, v10

    goto :goto_1

    .line 1920
    :cond_4
    move-wide v5, v10

    .line 1924
    .end local v10    # "k":J
    .restart local v5    # "k":J
    :goto_1
    sub-long v10, v3, v8

    cmp-long v1, v5, v10

    if-lez v1, :cond_5

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 1926
    :cond_5
    :goto_2
    instance-of v1, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v1, :cond_a

    .line 1927
    move-object v1, v2

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1928
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v7, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v7, :cond_a

    .line 1929
    invoke-virtual {v1}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 1930
    .local v7, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v8, v5

    .local v8, "i":I
    :goto_3
    int-to-long v9, v8

    cmp-long v9, v9, v3

    if-gez v9, :cond_9

    .line 1931
    iget-object v9, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v9, v9, v8

    .line 1932
    .local v9, "elementK":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_6

    if-eqz v7, :cond_6

    .line 1933
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    .line 1935
    :cond_6
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_7

    .line 1936
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1938
    :cond_7
    invoke-static {v9, v0}, Lorg/mozilla/javascript/ScriptRuntime;->sameZero(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1939
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v10

    .line 1930
    .end local v9    # "elementK":Ljava/lang/Object;
    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1942
    .end local v8    # "i":I
    :cond_9
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v8

    .line 1945
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v7    # "proto":Lorg/mozilla/javascript/Scriptable;
    :cond_a
    :goto_4
    cmp-long v1, v5, v3

    if-gez v1, :cond_d

    .line 1946
    invoke-static {v2, v5, v6}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 1947
    .local v1, "elementK":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v1, v7, :cond_b

    .line 1948
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1950
    :cond_b
    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->sameZero(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 1951
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v7

    .line 1945
    .end local v1    # "elementK":Ljava/lang/Object;
    :cond_c
    add-long/2addr v5, v8

    goto :goto_4

    .line 1954
    :cond_d
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1
.end method

.method private static js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1801
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1803
    .local v0, "compareTo":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1804
    .local v1, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 1816
    .local v2, "length":J
    array-length v4, p3

    const/4 v5, 0x2

    const-wide/16 v6, 0x1

    if-ge v4, v5, :cond_1

    .line 1818
    const-wide/16 v4, 0x0

    .local v4, "start":J
    goto :goto_1

    .line 1820
    .end local v4    # "start":J
    :cond_1
    const/4 v4, 0x1

    aget-object v4, p3, v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-long v4, v4

    .line 1821
    .restart local v4    # "start":J
    const-wide/16 v8, 0x0

    cmp-long v10, v4, v8

    if-gez v10, :cond_2

    .line 1822
    add-long/2addr v4, v2

    .line 1823
    cmp-long v8, v4, v8

    if-gez v8, :cond_2

    const-wide/16 v4, 0x0

    .line 1825
    :cond_2
    sub-long v8, v2, v6

    cmp-long v8, v4, v8

    if-lez v8, :cond_3

    sget-object v6, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v6

    .line 1827
    :cond_3
    :goto_1
    instance-of v8, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v8, :cond_7

    .line 1828
    move-object v8, v1

    check-cast v8, Lorg/mozilla/javascript/NativeArray;

    .line 1829
    .local v8, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v9, v8, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v9, :cond_7

    .line 1830
    invoke-virtual {v8}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 1831
    .local v6, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v7, v4

    .local v7, "i":I
    :goto_2
    int-to-long v9, v7

    cmp-long v9, v9, v2

    if-gez v9, :cond_6

    .line 1832
    iget-object v9, v8, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v9, v9, v7

    .line 1833
    .local v9, "val":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_4

    if-eqz v6, :cond_4

    .line 1834
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    .line 1836
    :cond_4
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v9, v10, :cond_5

    invoke-static {v9, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 1837
    int-to-long v10, v7

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    return-object v10

    .line 1831
    .end local v9    # "val":Ljava/lang/Object;
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1840
    .end local v7    # "i":I
    :cond_6
    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v7

    .line 1843
    .end local v6    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_7
    move-wide v8, v4

    .local v8, "i":J
    :goto_3
    cmp-long v10, v8, v2

    if-gez v10, :cond_9

    .line 1844
    invoke-static {v1, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v10

    .line 1845
    .local v10, "val":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v10, v11, :cond_8

    invoke-static {v10, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 1846
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    return-object v6

    .line 1843
    .end local v10    # "val":Ljava/lang/Object;
    :cond_8
    add-long/2addr v8, v6

    goto :goto_3

    .line 1849
    .end local v8    # "i":J
    :cond_9
    sget-object v6, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v6
.end method

.method private static js_isArray(Ljava/lang/Object;)Z
    .locals 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 2288
    instance-of v0, p0, Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_0

    .line 2289
    const/4 v0, 0x0

    return v0

    .line 2291
    :cond_0
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Array"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1213
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1215
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1216
    .local v1, "llength":J
    long-to-int v3, v1

    .line 1217
    .local v3, "length":I
    int-to-long v4, v3

    cmp-long v4, v1, v4

    if-nez v4, :cond_c

    .line 1222
    array-length v4, p3

    const/4 v5, 0x1

    if-lt v4, v5, :cond_1

    const/4 v4, 0x0

    aget-object v5, p3, v4

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v6, :cond_0

    goto :goto_0

    :cond_0
    aget-object v4, p3, v4

    .line 1225
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 1222
    :cond_1
    :goto_0
    const-string v4, ","

    .line 1225
    :goto_1
    nop

    .line 1226
    .local v4, "separator":Ljava/lang/String;
    instance-of v5, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_5

    .line 1227
    move-object v5, v0

    check-cast v5, Lorg/mozilla/javascript/NativeArray;

    .line 1228
    .local v5, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v5, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_5

    .line 1229
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1230
    .local v6, "sb":Ljava/lang/StringBuilder;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-ge v7, v3, :cond_4

    .line 1231
    if-eqz v7, :cond_2

    .line 1232
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1234
    :cond_2
    iget-object v8, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v8, v8

    if-ge v7, v8, :cond_3

    .line 1235
    iget-object v8, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v8, v8, v7

    .line 1236
    .local v8, "temp":Ljava/lang/Object;
    if-eqz v8, :cond_3

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    sget-object v9, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    .line 1239
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1230
    .end local v8    # "temp":Ljava/lang/Object;
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1243
    .end local v7    # "i":I
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 1246
    .end local v5    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v6    # "sb":Ljava/lang/StringBuilder;
    :cond_5
    if-nez v3, :cond_6

    .line 1247
    const-string v5, ""

    return-object v5

    .line 1249
    :cond_6
    new-array v5, v3, [Ljava/lang/String;

    .line 1250
    .local v5, "buf":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 1251
    .local v6, "total_size":I
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_3
    if-eq v7, v3, :cond_8

    .line 1252
    int-to-long v8, v7

    invoke-static {p0, v0, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1253
    .restart local v8    # "temp":Ljava/lang/Object;
    if-eqz v8, :cond_7

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v8, v9, :cond_7

    .line 1254
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 1255
    .local v9, "str":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v6, v10

    .line 1256
    aput-object v9, v5, v7

    .line 1251
    .end local v8    # "temp":Ljava/lang/Object;
    .end local v9    # "str":Ljava/lang/String;
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1259
    .end local v7    # "i":I
    :cond_8
    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    mul-int/2addr v7, v8

    add-int/2addr v6, v7

    .line 1260
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1261
    .local v7, "sb":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    if-eq v8, v3, :cond_b

    .line 1262
    if-eqz v8, :cond_9

    .line 1263
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1265
    :cond_9
    aget-object v9, v5, v8

    .line 1266
    .restart local v9    # "str":Ljava/lang/String;
    if-eqz v9, :cond_a

    .line 1268
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1261
    .end local v9    # "str":Ljava/lang/String;
    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 1271
    .end local v8    # "i":I
    :cond_b
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8

    .line 1218
    .end local v4    # "separator":Ljava/lang/String;
    .end local v5    # "buf":[Ljava/lang/String;
    .end local v6    # "total_size":I
    .end local v7    # "sb":Ljava/lang/StringBuilder;
    :cond_c
    nop

    .line 1219
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1218
    const-string v5, "msg.arraylength.too.big"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4
.end method

.method private static js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1854
    move-object/from16 v0, p3

    array-length v1, v0

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1856
    .local v1, "compareTo":Ljava/lang/Object;
    :goto_0
    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1857
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v3, p0

    invoke-static {v3, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1870
    .local v4, "length":J
    array-length v6, v0

    const/4 v7, 0x2

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x1

    if-ge v6, v7, :cond_1

    .line 1872
    sub-long v6, v4, v10

    .local v6, "start":J
    goto :goto_2

    .line 1874
    .end local v6    # "start":J
    :cond_1
    const/4 v6, 0x1

    aget-object v6, v0, v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    double-to-long v6, v6

    .line 1875
    .restart local v6    # "start":J
    cmp-long v12, v6, v4

    if-ltz v12, :cond_2

    sub-long v6, v4, v10

    goto :goto_1

    .line 1876
    :cond_2
    cmp-long v12, v6, v8

    if-gez v12, :cond_3

    add-long/2addr v6, v4

    .line 1877
    :cond_3
    :goto_1
    cmp-long v12, v6, v8

    if-gez v12, :cond_4

    sget-object v8, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v8

    .line 1879
    :cond_4
    :goto_2
    instance-of v12, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v12, :cond_8

    .line 1880
    move-object v12, v2

    check-cast v12, Lorg/mozilla/javascript/NativeArray;

    .line 1881
    .local v12, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v13, v12, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v13, :cond_8

    .line 1882
    invoke-virtual {v12}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 1883
    .local v8, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v9, v6

    .local v9, "i":I
    :goto_3
    if-ltz v9, :cond_7

    .line 1884
    iget-object v10, v12, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v10, v10, v9

    .line 1885
    .local v10, "val":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v10, v11, :cond_5

    if-eqz v8, :cond_5

    .line 1886
    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v10

    .line 1888
    :cond_5
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v10, v11, :cond_6

    invoke-static {v10, v1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 1889
    int-to-long v13, v9

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    return-object v11

    .line 1883
    .end local v10    # "val":Ljava/lang/Object;
    :cond_6
    add-int/lit8 v9, v9, -0x1

    goto :goto_3

    .line 1892
    .end local v9    # "i":I
    :cond_7
    sget-object v9, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v9

    .line 1895
    .end local v8    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_8
    move-wide v12, v6

    .local v12, "i":J
    :goto_4
    cmp-long v14, v12, v8

    if-ltz v14, :cond_a

    .line 1896
    invoke-static {v2, v12, v13}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v14

    .line 1897
    .local v14, "val":Ljava/lang/Object;
    sget-object v15, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v14, v15, :cond_9

    invoke-static {v14, v1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 1898
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    return-object v8

    .line 1895
    .end local v14    # "val":Ljava/lang/Object;
    :cond_9
    sub-long/2addr v12, v10

    goto :goto_4

    .line 1901
    .end local v12    # "i":J
    :cond_a
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v8
.end method

.method private static js_of(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 887
    array-length v0, p3

    int-to-long v4, v0

    .line 888
    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 890
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_1

    instance-of v1, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v1, :cond_1

    .line 891
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->buildDataDescriptor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    .line 892
    .local v1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p3

    if-ge v2, v3, :cond_0

    .line 893
    const-string v3, "value"

    aget-object v4, p3, v2

    invoke-virtual {v1, v3, v1, v4}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 894
    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/ScriptableObject;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, p0, v4, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 892
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 896
    .end local v1    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "i":I
    :cond_0
    goto :goto_2

    .line 897
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    array-length v2, p3

    if-ge v1, v2, :cond_2

    .line 898
    int-to-long v2, v1

    aget-object v4, p3, v1

    invoke-static {p0, v0, v2, v3, v4}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 897
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 901
    .end local v1    # "i":I
    :cond_2
    :goto_2
    array-length v1, p3

    int-to-long v1, v1

    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 903
    return-object v0
.end method

.method private static js_pop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1395
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1398
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_0

    .line 1399
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1400
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_0

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v6, v4

    if-lez v6, :cond_0

    .line 1401
    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v4, v2

    iput-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1402
    iget v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1403
    iget-object v2, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v3, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v3, v3

    aget-object v2, v2, v3

    .line 1404
    .local v2, "result":Ljava/lang/Object;
    iget-object v3, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    sget-object v5, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 1405
    return-object v2

    .line 1408
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v2    # "result":Ljava/lang/Object;
    :cond_0
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v6

    .line 1409
    .local v6, "length":J
    cmp-long v1, v6, v4

    if-lez v1, :cond_1

    .line 1410
    sub-long/2addr v6, v2

    .line 1413
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 1417
    .local v1, "result":Ljava/lang/Object;
    invoke-static {v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    goto :goto_0

    .line 1419
    .end local v1    # "result":Ljava/lang/Object;
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1423
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1425
    return-object v1
.end method

.method private static js_push(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1363
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1365
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v1, :cond_1

    .line 1366
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1367
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v2, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v2, :cond_1

    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v2, v2

    array-length v3, p3

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1368
    array-length v2, p3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p3, v3

    .line 1369
    .local v4, "arg":Ljava/lang/Object;
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    const-wide/16 v8, 0x1

    add-long/2addr v8, v6

    iput-wide v8, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v6, v6

    aput-object v4, v5, v6

    .line 1370
    iget v5, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1368
    .end local v4    # "arg":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1372
    :cond_0
    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v2, v2

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    return-object v2

    .line 1375
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1376
    .local v1, "length":J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    array-length v4, p3

    if-ge v3, v4, :cond_2

    .line 1377
    int-to-long v4, v3

    add-long/2addr v4, v1

    aget-object v6, p3, v3

    invoke-static {p0, v0, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1376
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1380
    .end local v3    # "i":I
    :cond_2
    array-length v3, p3

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 1381
    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v3

    .line 1387
    .local v3, "lengthObj":Ljava/lang/Object;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_4

    .line 1389
    array-length v4, p3

    if-nez v4, :cond_3

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_2

    :cond_3
    array-length v4, p3

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p3, v4

    :goto_2
    return-object v4

    .line 1391
    :cond_4
    return-object v3
.end method

.method private static js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 14
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1277
    move-object v0, p0

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1279
    .local v1, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_1

    .line 1280
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    .line 1281
    .local v2, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v3, v2, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v3, :cond_1

    .line 1282
    const/4 v3, 0x0

    .local v3, "i":I
    iget-wide v4, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "j":I
    :goto_0
    if-ge v3, v4, :cond_0

    .line 1283
    iget-object v5, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v5, v5, v3

    .line 1284
    .local v5, "temp":Ljava/lang/Object;
    iget-object v6, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v7, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v7, v7, v4

    aput-object v7, v6, v3

    .line 1285
    iget-object v6, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object v5, v6, v4

    .line 1282
    .end local v5    # "temp":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 1287
    .end local v3    # "i":I
    .end local v4    # "j":I
    :cond_0
    return-object v1

    .line 1290
    .end local v2    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_1
    invoke-static {p0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 1292
    .local v2, "len":J
    const-wide/16 v4, 0x2

    div-long v4, v2, v4

    .line 1293
    .local v4, "half":J
    const-wide/16 v6, 0x0

    .local v6, "i":J
    :goto_1
    cmp-long v8, v6, v4

    if-gez v8, :cond_2

    .line 1294
    sub-long v8, v2, v6

    const-wide/16 v10, 0x1

    sub-long/2addr v8, v10

    .line 1295
    .local v8, "j":J
    invoke-static {v1, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v12

    .line 1296
    .local v12, "temp1":Ljava/lang/Object;
    invoke-static {v1, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v13

    .line 1297
    .local v13, "temp2":Ljava/lang/Object;
    invoke-static {p0, v1, v6, v7, v13}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1298
    invoke-static {p0, v1, v8, v9, v12}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1293
    .end local v8    # "j":J
    .end local v12    # "temp1":Ljava/lang/Object;
    .end local v13    # "temp2":Ljava/lang/Object;
    add-long/2addr v6, v10

    goto :goto_1

    .line 1300
    .end local v6    # "i":J
    :cond_2
    return-object v1
.end method

.method private static js_shift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1430
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1432
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_1

    .line 1433
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1434
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_1

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v6, v2

    if-lez v6, :cond_1

    .line 1435
    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1436
    iget v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1437
    iget-object v2, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v2, v2, v4

    .line 1438
    .local v2, "result":Ljava/lang/Object;
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v6, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v7, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v7, v7

    invoke-static {v5, v3, v6, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1439
    iget-object v3, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    sget-object v5, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 1440
    sget-object v3, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v2, v3, :cond_0

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    return-object v3

    .line 1444
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v2    # "result":Ljava/lang/Object;
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v6

    .line 1445
    .local v6, "length":J
    cmp-long v1, v6, v2

    if-lez v1, :cond_3

    .line 1446
    const-wide/16 v8, 0x0

    .line 1447
    .local v8, "i":J
    sub-long/2addr v6, v4

    .line 1450
    invoke-static {p0, v0, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 1456
    .local v1, "result":Ljava/lang/Object;
    cmp-long v2, v6, v2

    if-lez v2, :cond_2

    .line 1457
    const-wide/16 v2, 0x1

    move-wide v8, v2

    :goto_1
    cmp-long v2, v8, v6

    if-gtz v2, :cond_2

    .line 1458
    invoke-static {v0, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v2

    .line 1459
    .local v2, "temp":Ljava/lang/Object;
    sub-long v10, v8, v4

    invoke-static {p0, v0, v10, v11, v2}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1457
    .end local v2    # "temp":Ljava/lang/Object;
    add-long/2addr v8, v4

    goto :goto_1

    .line 1464
    :cond_2
    invoke-static {v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 1465
    .end local v8    # "i":J
    goto :goto_2

    .line 1466
    .end local v1    # "result":Ljava/lang/Object;
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1468
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_2
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1469
    return-object v1
.end method

.method private static js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1749
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1751
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 1754
    .local v3, "len":J
    array-length v5, v1

    const/4 v6, 0x0

    if-nez v5, :cond_0

    .line 1755
    const-wide/16 v7, 0x0

    .line 1756
    .local v7, "begin":J
    move-wide v9, v3

    .local v9, "end":J
    goto :goto_1

    .line 1758
    .end local v7    # "begin":J
    .end local v9    # "end":J
    :cond_0
    aget-object v5, v1, v6

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v7

    invoke-static {v7, v8, v3, v4}, Lorg/mozilla/javascript/NativeArray;->toSliceIndex(DJ)J

    move-result-wide v7

    .line 1759
    .restart local v7    # "begin":J
    array-length v5, v1

    const/4 v9, 0x1

    if-eq v5, v9, :cond_2

    aget-object v5, v1, v9

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v10, :cond_1

    goto :goto_0

    .line 1762
    :cond_1
    aget-object v5, v1, v9

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    invoke-static {v9, v10, v3, v4}, Lorg/mozilla/javascript/NativeArray;->toSliceIndex(DJ)J

    move-result-wide v9

    .restart local v9    # "end":J
    goto :goto_1

    .line 1760
    .end local v9    # "end":J
    :cond_2
    :goto_0
    move-wide v9, v3

    .line 1766
    .restart local v9    # "end":J
    :goto_1
    sub-long v11, v9, v7

    const-wide/32 v13, 0x7fffffff

    cmp-long v5, v11, v13

    if-gtz v5, :cond_5

    .line 1771
    move-object/from16 v5, p1

    invoke-virtual {v0, v5, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 1772
    .local v6, "result":Lorg/mozilla/javascript/Scriptable;
    move-wide v11, v7

    .local v11, "slot":J
    :goto_2
    cmp-long v13, v11, v9

    if-gez v13, :cond_4

    .line 1773
    invoke-static {v2, v11, v12}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v13

    .line 1774
    .local v13, "temp":Ljava/lang/Object;
    sget-object v14, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v13, v14, :cond_3

    .line 1775
    sub-long v14, v11, v7

    invoke-static {v0, v6, v14, v15, v13}, Lorg/mozilla/javascript/NativeArray;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1772
    .end local v13    # "temp":Ljava/lang/Object;
    :cond_3
    const-wide/16 v13, 0x1

    add-long/2addr v11, v13

    goto :goto_2

    .line 1778
    .end local v11    # "slot":J
    :cond_4
    const-wide/16 v11, 0x0

    sub-long v13, v9, v7

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-static {v0, v6, v11, v12}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1780
    return-object v6

    .line 1767
    .end local v6    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_5
    move-object/from16 v5, p1

    const-string v11, "msg.arraylength.bad"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v11, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1768
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v11

    throw v11
.end method

.method private static js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1309
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1312
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p3

    if-lez v1, :cond_0

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v3, p3, v2

    if-eq v1, v3, :cond_0

    .line 1313
    aget-object v1, p3, v2

    invoke-static {v1, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getValueFunctionAndThis(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    .line 1314
    .local v1, "jsCompareFunction":Lorg/mozilla/javascript/Callable;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 1315
    .local v8, "funThis":Lorg/mozilla/javascript/Scriptable;
    const/4 v2, 0x2

    new-array v9, v2, [Ljava/lang/Object;

    .line 1316
    .local v9, "cmpBuf":[Ljava/lang/Object;
    new-instance v10, Lorg/mozilla/javascript/NativeArray$ElementComparator;

    new-instance v11, Lorg/mozilla/javascript/NativeArray$1;

    move-object v2, v11

    move-object v3, v9

    move-object v4, v1

    move-object v5, p0

    move-object v6, p1

    move-object v7, v8

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/javascript/NativeArray$1;-><init>([Ljava/lang/Object;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    invoke-direct {v10, v11}, Lorg/mozilla/javascript/NativeArray$ElementComparator;-><init>(Ljava/util/Comparator;)V

    move-object v1, v10

    .line 1335
    .end local v8    # "funThis":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "cmpBuf":[Ljava/lang/Object;
    .local v1, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    goto :goto_0

    .line 1336
    .end local v1    # "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    :cond_0
    sget-object v1, Lorg/mozilla/javascript/NativeArray;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    .line 1339
    .restart local v1    # "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    :goto_0
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 1340
    .local v2, "llength":J
    long-to-int v4, v2

    .line 1341
    .local v4, "length":I
    int-to-long v5, v4

    cmp-long v5, v2, v5

    if-nez v5, :cond_3

    .line 1347
    new-array v5, v4, [Ljava/lang/Object;

    .line 1348
    .local v5, "working":[Ljava/lang/Object;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    if-eq v6, v4, :cond_1

    .line 1349
    int-to-long v7, v6

    invoke-static {v0, v7, v8}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v7

    aput-object v7, v5, v6

    .line 1348
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1352
    .end local v6    # "i":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Sorting;->get()Lorg/mozilla/javascript/Sorting;

    move-result-object v6

    invoke-virtual {v6, v5, v1}, Lorg/mozilla/javascript/Sorting;->hybridSort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 1355
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_2
    if-ge v6, v4, :cond_2

    .line 1356
    int-to-long v7, v6

    aget-object v9, v5, v6

    invoke-static {p0, v0, v7, v8, v9}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1355
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 1359
    .end local v6    # "i":I
    :cond_2
    return-object v0

    .line 1342
    .end local v5    # "working":[Ljava/lang/Object;
    :cond_3
    nop

    .line 1343
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 1342
    const-string v6, "msg.arraylength.too.big"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    throw v5
.end method

.method private static js_splice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1514
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1516
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    const/4 v3, 0x0

    .line 1517
    .local v3, "na":Lorg/mozilla/javascript/NativeArray;
    const/4 v4, 0x0

    .line 1518
    .local v4, "denseMode":Z
    instance-of v5, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_0

    .line 1519
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/NativeArray;

    .line 1520
    iget-boolean v4, v3, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 1524
    :cond_0
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/NativeArray;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 1525
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v5, "scope":Lorg/mozilla/javascript/Scriptable;
    array-length v6, v1

    .line 1526
    .local v6, "argc":I
    const/4 v7, 0x0

    if-nez v6, :cond_1

    invoke-virtual {v0, v5, v7}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    return-object v7

    .line 1527
    :cond_1
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v8

    .line 1530
    .local v8, "length":J
    aget-object v10, v1, v7

    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    invoke-static {v10, v11, v8, v9}, Lorg/mozilla/javascript/NativeArray;->toSliceIndex(DJ)J

    move-result-wide v10

    .line 1531
    .local v10, "begin":J
    add-int/lit8 v6, v6, -0x1

    .line 1535
    array-length v12, v1

    const/4 v13, 0x1

    if-ne v12, v13, :cond_2

    .line 1536
    sub-long v14, v8, v10

    .local v14, "actualDeleteCount":J
    goto :goto_1

    .line 1538
    .end local v14    # "actualDeleteCount":J
    :cond_2
    aget-object v12, v1, v13

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v14

    .line 1539
    .local v14, "dcount":D
    const-wide/16 v16, 0x0

    cmpg-double v12, v14, v16

    if-gez v12, :cond_3

    .line 1540
    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    .local v16, "actualDeleteCount":J
    goto :goto_0

    .line 1541
    .end local v16    # "actualDeleteCount":J
    :cond_3
    sub-long v12, v8, v10

    long-to-double v12, v12

    cmpl-double v12, v14, v12

    if-lez v12, :cond_4

    .line 1542
    sub-long v12, v8, v10

    .local v12, "actualDeleteCount":J
    goto :goto_0

    .line 1544
    .end local v12    # "actualDeleteCount":J
    :cond_4
    double-to-long v12, v14

    .line 1546
    .restart local v12    # "actualDeleteCount":J
    :goto_0
    add-int/lit8 v6, v6, -0x1

    move-wide v14, v12

    .line 1549
    .end local v12    # "actualDeleteCount":J
    .local v14, "actualDeleteCount":J
    :goto_1
    add-long v12, v10, v14

    .line 1550
    .local v12, "end":J
    move-wide/from16 v17, v8

    .end local v8    # "length":J
    .local v17, "length":J
    int-to-long v7, v6

    sub-long/2addr v7, v14

    .line 1552
    .local v7, "delta":J
    move-object v9, v5

    move/from16 v19, v6

    .end local v5    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "argc":I
    .local v9, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v19, "argc":I
    add-long v5, v17, v7

    long-to-double v5, v5

    const-wide v20, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v5, v5, v20

    if-gtz v5, :cond_15

    .line 1555
    const-wide/32 v5, 0x7fffffff

    cmp-long v20, v14, v5

    if-gtz v20, :cond_14

    .line 1562
    const-wide/16 v20, 0x0

    cmp-long v22, v14, v20

    const/16 v5, 0x78

    const-wide/16 v25, 0x1

    if-eqz v22, :cond_9

    .line 1563
    cmp-long v6, v14, v25

    if-nez v6, :cond_5

    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v6

    if-ne v6, v5, :cond_5

    .line 1575
    invoke-static {v0, v2, v10, v11}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v22, v3

    move-wide/from16 v27, v14

    move-object v15, v2

    .local v5, "result":Ljava/lang/Object;
    goto/16 :goto_4

    .line 1577
    .end local v5    # "result":Ljava/lang/Object;
    :cond_5
    if-eqz v4, :cond_6

    .line 1578
    sub-long v5, v12, v10

    long-to-int v5, v5

    .line 1579
    .local v5, "intLen":I
    new-array v6, v5, [Ljava/lang/Object;

    .line 1580
    .local v6, "copy":[Ljava/lang/Object;
    move-wide/from16 v27, v14

    .end local v14    # "actualDeleteCount":J
    .local v27, "actualDeleteCount":J
    iget-object v14, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v15, v10

    const/4 v1, 0x0

    invoke-static {v14, v15, v6, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1581
    invoke-virtual {v0, v9, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 1582
    .end local v6    # "copy":[Ljava/lang/Object;
    .local v5, "result":Ljava/lang/Object;
    move-object v15, v2

    move-object/from16 v22, v3

    goto :goto_4

    .line 1583
    .end local v5    # "result":Ljava/lang/Object;
    .end local v27    # "actualDeleteCount":J
    .restart local v14    # "actualDeleteCount":J
    :cond_6
    move-wide/from16 v27, v14

    const/4 v1, 0x0

    .end local v14    # "actualDeleteCount":J
    .restart local v27    # "actualDeleteCount":J
    invoke-virtual {v0, v9, v1}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1584
    .local v1, "resultArray":Lorg/mozilla/javascript/Scriptable;
    move-wide v5, v10

    .local v5, "last":J
    :goto_2
    cmp-long v14, v5, v12

    if-eqz v14, :cond_8

    .line 1585
    invoke-static {v2, v5, v6}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v14

    .line 1586
    .local v14, "temp":Ljava/lang/Object;
    sget-object v15, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v14, v15, :cond_7

    .line 1587
    move-object v15, v2

    move-object/from16 v22, v3

    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .local v15, "o":Lorg/mozilla/javascript/Scriptable;
    .local v22, "na":Lorg/mozilla/javascript/NativeArray;
    sub-long v2, v5, v10

    invoke-static {v0, v1, v2, v3, v14}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    goto :goto_3

    .line 1586
    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_7
    move-object v15, v2

    move-object/from16 v22, v3

    .line 1584
    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v14    # "temp":Ljava/lang/Object;
    .restart local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    :goto_3
    add-long v5, v5, v25

    move-object v2, v15

    move-object/from16 v3, v22

    goto :goto_2

    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_8
    move-object v15, v2

    move-object/from16 v22, v3

    .line 1591
    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v5    # "last":J
    .restart local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    sub-long v2, v12, v10

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1592
    move-object v5, v1

    .line 1593
    .end local v1    # "resultArray":Lorg/mozilla/javascript/Scriptable;
    .local v5, "result":Ljava/lang/Object;
    goto :goto_4

    .line 1596
    .end local v5    # "result":Ljava/lang/Object;
    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v27    # "actualDeleteCount":J
    .restart local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .local v14, "actualDeleteCount":J
    :cond_9
    move-object/from16 v22, v3

    move-wide/from16 v27, v14

    move-object v15, v2

    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v14    # "actualDeleteCount":J
    .restart local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v27    # "actualDeleteCount":J
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    if-ne v1, v5, :cond_a

    .line 1598
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .restart local v5    # "result":Ljava/lang/Object;
    goto :goto_4

    .line 1600
    .end local v5    # "result":Ljava/lang/Object;
    :cond_a
    const/4 v1, 0x0

    invoke-virtual {v0, v9, v1}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 1605
    .restart local v5    # "result":Ljava/lang/Object;
    :goto_4
    if-eqz v4, :cond_e

    add-long v1, v17, v7

    const-wide/32 v23, 0x7fffffff

    cmp-long v1, v1, v23

    if-gez v1, :cond_e

    add-long v1, v17, v7

    long-to-int v1, v1

    .line 1607
    move-object/from16 v3, v22

    .end local v22    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    invoke-direct {v3, v1}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1608
    iget-object v1, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v2, v12

    iget-object v6, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    move-object/from16 v16, v5

    move/from16 v14, v19

    move/from16 v19, v4

    .end local v4    # "denseMode":Z
    .end local v5    # "result":Ljava/lang/Object;
    .local v14, "argc":I
    .local v16, "result":Ljava/lang/Object;
    .local v19, "denseMode":Z
    int-to-long v4, v14

    add-long/2addr v4, v10

    long-to-int v4, v4

    move-wide/from16 v22, v7

    .end local v7    # "delta":J
    .local v22, "delta":J
    sub-long v7, v17, v12

    long-to-int v5, v7

    invoke-static {v1, v2, v6, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1610
    if-lez v14, :cond_b

    .line 1611
    iget-object v1, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v2, v10

    const/4 v4, 0x2

    move-object/from16 v5, p3

    invoke-static {v5, v4, v1, v2, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_5

    .line 1610
    :cond_b
    move-object/from16 v5, p3

    .line 1613
    :goto_5
    cmp-long v1, v22, v20

    if-gez v1, :cond_c

    .line 1614
    iget-object v1, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    add-long v6, v17, v22

    long-to-int v2, v6

    move-wide/from16 v6, v17

    .end local v17    # "length":J
    .local v6, "length":J
    long-to-int v4, v6

    sget-object v8, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v1, v2, v4, v8}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_6

    .line 1613
    .end local v6    # "length":J
    .restart local v17    # "length":J
    :cond_c
    move-wide/from16 v6, v17

    .line 1616
    .end local v17    # "length":J
    .restart local v6    # "length":J
    :goto_6
    add-long v1, v6, v22

    iput-wide v1, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1617
    iget v1, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1618
    return-object v16

    .line 1607
    .end local v6    # "length":J
    .end local v14    # "argc":I
    .end local v16    # "result":Ljava/lang/Object;
    .end local v22    # "delta":J
    .restart local v4    # "denseMode":Z
    .restart local v5    # "result":Ljava/lang/Object;
    .restart local v7    # "delta":J
    .restart local v17    # "length":J
    .local v19, "argc":I
    :cond_d
    move-object/from16 v16, v5

    move-wide/from16 v22, v7

    move-wide/from16 v6, v17

    move/from16 v14, v19

    move-object/from16 v5, p3

    move/from16 v19, v4

    .end local v4    # "denseMode":Z
    .end local v5    # "result":Ljava/lang/Object;
    .end local v7    # "delta":J
    .end local v17    # "length":J
    .restart local v6    # "length":J
    .restart local v14    # "argc":I
    .restart local v16    # "result":Ljava/lang/Object;
    .local v19, "denseMode":Z
    .restart local v22    # "delta":J
    goto :goto_7

    .line 1605
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v6    # "length":J
    .end local v14    # "argc":I
    .end local v16    # "result":Ljava/lang/Object;
    .restart local v4    # "denseMode":Z
    .restart local v5    # "result":Ljava/lang/Object;
    .restart local v7    # "delta":J
    .restart local v17    # "length":J
    .local v19, "argc":I
    .local v22, "na":Lorg/mozilla/javascript/NativeArray;
    :cond_e
    move-object/from16 v16, v5

    move/from16 v14, v19

    move-object/from16 v3, v22

    move-object/from16 v5, p3

    move/from16 v19, v4

    move-wide/from16 v22, v7

    move-wide/from16 v6, v17

    .line 1621
    .end local v4    # "denseMode":Z
    .end local v5    # "result":Ljava/lang/Object;
    .end local v7    # "delta":J
    .end local v17    # "length":J
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v6    # "length":J
    .restart local v14    # "argc":I
    .restart local v16    # "result":Ljava/lang/Object;
    .local v19, "denseMode":Z
    .local v22, "delta":J
    :goto_7
    cmp-long v1, v22, v20

    if-lez v1, :cond_10

    .line 1622
    sub-long v1, v6, v25

    .local v1, "last":J
    :goto_8
    cmp-long v4, v1, v12

    if-ltz v4, :cond_f

    .line 1623
    move-object v4, v15

    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v4, v1, v2}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1624
    .local v8, "temp":Ljava/lang/Object;
    move-wide/from16 v17, v10

    move-object v11, v9

    .end local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "begin":J
    .local v11, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v17, "begin":J
    add-long v9, v1, v22

    invoke-static {v0, v4, v9, v10, v8}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1622
    .end local v8    # "temp":Ljava/lang/Object;
    sub-long v1, v1, v25

    move-object v9, v11

    move-wide/from16 v10, v17

    goto :goto_8

    .end local v4    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v11    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v17    # "begin":J
    .restart local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "begin":J
    .restart local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    :cond_f
    move-wide/from16 v17, v10

    move-object v4, v15

    move-object v11, v9

    .end local v1    # "last":J
    .end local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "begin":J
    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v11    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v17    # "begin":J
    goto :goto_b

    .line 1626
    .end local v4    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v11    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v17    # "begin":J
    .restart local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "begin":J
    .restart local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    :cond_10
    move-wide/from16 v17, v10

    move-object v4, v15

    move-object v11, v9

    .end local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "begin":J
    .end local v15    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v11    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v17    # "begin":J
    cmp-long v1, v22, v20

    if-gez v1, :cond_12

    .line 1627
    move-wide v1, v12

    .restart local v1    # "last":J
    :goto_9
    cmp-long v8, v1, v6

    if-gez v8, :cond_11

    .line 1628
    invoke-static {v4, v1, v2}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1629
    .restart local v8    # "temp":Ljava/lang/Object;
    add-long v9, v1, v22

    invoke-static {v0, v4, v9, v10, v8}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1627
    .end local v8    # "temp":Ljava/lang/Object;
    add-long v1, v1, v25

    goto :goto_9

    .line 1635
    .end local v1    # "last":J
    :cond_11
    sub-long v8, v6, v25

    .local v8, "k":J
    :goto_a
    add-long v1, v6, v22

    cmp-long v1, v8, v1

    if-ltz v1, :cond_12

    .line 1636
    invoke-static {v4, v8, v9}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 1635
    sub-long v8, v8, v25

    goto :goto_a

    .line 1641
    .end local v8    # "k":J
    :cond_12
    :goto_b
    array-length v1, v5

    sub-int/2addr v1, v14

    .line 1642
    .local v1, "argoffset":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    if-ge v2, v14, :cond_13

    .line 1643
    int-to-long v8, v2

    add-long v8, v17, v8

    add-int v10, v2, v1

    aget-object v10, v5, v10

    invoke-static {v0, v4, v8, v9, v10}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1642
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 1647
    .end local v2    # "i":I
    :cond_13
    add-long v8, v6, v22

    invoke-static {v0, v4, v8, v9}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1648
    return-object v16

    .line 1556
    .end local v1    # "argoffset":I
    .end local v6    # "length":J
    .end local v11    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v16    # "result":Ljava/lang/Object;
    .end local v22    # "delta":J
    .end local v27    # "actualDeleteCount":J
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    .local v4, "denseMode":Z
    .restart local v7    # "delta":J
    .restart local v9    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "begin":J
    .local v14, "actualDeleteCount":J
    .local v17, "length":J
    .local v19, "argc":I
    :cond_14
    move-object v5, v1

    move-wide/from16 v27, v14

    move/from16 v14, v19

    move/from16 v19, v4

    move-object v4, v2

    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    .local v14, "argc":I
    .local v19, "denseMode":Z
    .restart local v27    # "actualDeleteCount":J
    const-string v1, "msg.arraylength.bad"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1557
    .local v1, "msg":Ljava/lang/String;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1553
    .end local v1    # "msg":Ljava/lang/String;
    .end local v27    # "actualDeleteCount":J
    .restart local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v4, "denseMode":Z
    .local v14, "actualDeleteCount":J
    .local v19, "argc":I
    :cond_15
    move-object v5, v1

    move-wide/from16 v22, v7

    move-wide/from16 v27, v14

    move-wide/from16 v6, v17

    move/from16 v14, v19

    move/from16 v19, v4

    move-object v4, v2

    .end local v2    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "delta":J
    .end local v17    # "length":J
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "length":J
    .local v14, "argc":I
    .local v19, "denseMode":Z
    .restart local v22    # "delta":J
    .restart local v27    # "actualDeleteCount":J
    add-long v8, v6, v22

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.arraylength.too.big"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static js_unshift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1474
    move-object v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1476
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v3, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v3, :cond_0

    .line 1477
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/NativeArray;

    .line 1478
    .local v3, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v4, v3, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v4, :cond_0

    iget-wide v4, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    array-length v5, v1

    add-int/2addr v4, v5

    invoke-direct {v3, v4}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1479
    iget-object v4, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v5, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v6, v1

    iget-wide v7, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v7, v7

    const/4 v8, 0x0

    invoke-static {v4, v8, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1480
    iget-object v4, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v5, v1

    invoke-static {v1, v8, v4, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1481
    iget-wide v4, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    array-length v6, v1

    int-to-long v6, v6

    add-long/2addr v4, v6

    iput-wide v4, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1482
    iget v4, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1483
    iget-wide v4, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    return-object v4

    .line 1486
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_0
    invoke-static {p0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 1487
    .local v3, "length":J
    array-length v5, v1

    .line 1489
    .local v5, "argc":I
    if-lez v5, :cond_3

    .line 1490
    int-to-long v6, v5

    add-long/2addr v6, v3

    long-to-double v6, v6

    const-wide v8, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v6, v6, v8

    if-gtz v6, :cond_2

    .line 1495
    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-lez v8, :cond_1

    .line 1496
    const-wide/16 v8, 0x1

    sub-long v10, v3, v8

    .local v10, "last":J
    :goto_0
    cmp-long v12, v10, v6

    if-ltz v12, :cond_1

    .line 1497
    invoke-static {v2, v10, v11}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v12

    .line 1498
    .local v12, "temp":Ljava/lang/Object;
    int-to-long v13, v5

    add-long/2addr v13, v10

    invoke-static {p0, v2, v13, v14, v12}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1496
    .end local v12    # "temp":Ljava/lang/Object;
    sub-long/2addr v10, v8

    goto :goto_0

    .line 1503
    .end local v10    # "last":J
    :cond_1
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    array-length v7, v1

    if-ge v6, v7, :cond_3

    .line 1504
    int-to-long v7, v6

    aget-object v9, v1, v6

    invoke-static {p0, v2, v7, v8, v9}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1503
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1491
    .end local v6    # "i":I
    :cond_2
    int-to-long v6, v5

    add-long/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "msg.arraylength.too.big"

    invoke-static {v7, v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 1508
    :cond_3
    int-to-long v6, v5

    add-long/2addr v3, v6

    .line 1509
    invoke-static {p0, v2, v3, v4}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    return-object v6
.end method

.method private static reduceMethod(Lorg/mozilla/javascript/Context;ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "id"    # I
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 2254
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 2256
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v4}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v5

    .line 2257
    .local v5, "length":J
    array-length v7, v1

    const/4 v8, 0x0

    if-lez v7, :cond_0

    aget-object v7, v1, v8

    goto :goto_0

    :cond_0
    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2258
    .local v7, "callbackArg":Ljava/lang/Object;
    :goto_0
    if-eqz v7, :cond_8

    instance-of v9, v7, Lorg/mozilla/javascript/Function;

    if-eqz v9, :cond_8

    .line 2261
    move-object v9, v7

    check-cast v9, Lorg/mozilla/javascript/Function;

    .line 2262
    .local v9, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 2264
    .local v10, "parent":Lorg/mozilla/javascript/Scriptable;
    const/16 v11, 0x18

    const/4 v12, 0x1

    move/from16 v13, p1

    if-ne v13, v11, :cond_1

    move v11, v12

    goto :goto_1

    :cond_1
    move v11, v8

    .line 2265
    .local v11, "movingLeft":Z
    :goto_1
    array-length v14, v1

    if-le v14, v12, :cond_2

    aget-object v12, v1, v12

    goto :goto_2

    :cond_2
    sget-object v12, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    .line 2266
    .local v12, "value":Ljava/lang/Object;
    :goto_2
    const-wide/16 v14, 0x0

    .local v14, "i":J
    :goto_3
    cmp-long v16, v14, v5

    if-gez v16, :cond_6

    .line 2267
    const-wide/16 v16, 0x1

    if-eqz v11, :cond_3

    move-wide/from16 v18, v14

    goto :goto_4

    :cond_3
    sub-long v18, v5, v16

    sub-long v18, v18, v14

    :goto_4
    move-wide/from16 v20, v18

    .line 2268
    .local v20, "index":J
    move-object/from16 v19, v9

    move-wide/from16 v8, v20

    .end local v9    # "f":Lorg/mozilla/javascript/Function;
    .end local v20    # "index":J
    .local v8, "index":J
    .local v19, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v4, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 2269
    .local v1, "elem":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v1, v2, :cond_4

    .line 2270
    move-object/from16 v1, v19

    goto :goto_5

    .line 2272
    :cond_4
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v12, v2, :cond_5

    .line 2274
    move-object v2, v1

    move-object v12, v2

    move-object/from16 v1, v19

    .end local v12    # "value":Ljava/lang/Object;
    .local v2, "value":Ljava/lang/Object;
    goto :goto_5

    .line 2276
    .end local v2    # "value":Ljava/lang/Object;
    .restart local v12    # "value":Ljava/lang/Object;
    :cond_5
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v12, v1, v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 2277
    .local v2, "innerArgs":[Ljava/lang/Object;
    move-object/from16 v20, v1

    move-object/from16 v1, v19

    .end local v19    # "f":Lorg/mozilla/javascript/Function;
    .local v1, "f":Lorg/mozilla/javascript/Function;
    .local v20, "elem":Ljava/lang/Object;
    invoke-interface {v1, v0, v10, v10, v2}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 2266
    .end local v2    # "innerArgs":[Ljava/lang/Object;
    .end local v8    # "index":J
    .end local v20    # "elem":Ljava/lang/Object;
    :goto_5
    add-long v14, v14, v16

    move-object/from16 v2, p2

    move-object v9, v1

    const/4 v8, 0x0

    move-object/from16 v1, p4

    goto :goto_3

    .end local v1    # "f":Lorg/mozilla/javascript/Function;
    .restart local v9    # "f":Lorg/mozilla/javascript/Function;
    :cond_6
    move-object v1, v9

    .line 2280
    .end local v9    # "f":Lorg/mozilla/javascript/Function;
    .end local v14    # "i":J
    .restart local v1    # "f":Lorg/mozilla/javascript/Function;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v12, v2, :cond_7

    .line 2284
    return-object v12

    .line 2282
    :cond_7
    const-string v2, "msg.empty.array.reduce"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v2, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 2258
    .end local v1    # "f":Lorg/mozilla/javascript/Function;
    .end local v10    # "parent":Lorg/mozilla/javascript/Scriptable;
    .end local v11    # "movingLeft":Z
    .end local v12    # "value":Ljava/lang/Object;
    :cond_8
    move/from16 v13, p1

    .line 2259
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private static setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1080
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 1081
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 1082
    .local v0, "id":Ljava/lang/String;
    invoke-static {p1, v0, p4}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1083
    .end local v0    # "id":Ljava/lang/String;
    goto :goto_0

    .line 1084
    :cond_0
    long-to-int v0, p2

    invoke-static {p1, v0, p4}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)V

    .line 1086
    :goto_0
    return-void
.end method

.method private setLength(Ljava/lang/Object;)V
    .locals 12
    .param p1, "val"    # Ljava/lang/Object;

    .line 937
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 938
    return-void

    .line 941
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 942
    .local v0, "d":D
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v2

    .line 943
    .local v2, "longVal":J
    long-to-double v4, v2

    cmpl-double v4, v4, v0

    const/4 v5, 0x0

    if-nez v4, :cond_a

    .line 948
    iget-boolean v4, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v4, :cond_3

    .line 949
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v4, v2, v6

    if-gez v4, :cond_1

    .line 951
    iget-object v4, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v5, v2

    iget-object v6, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v6, v6

    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v4, v5, v6, v7}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 952
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 953
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 954
    return-void

    .line 955
    :cond_1
    const-wide/32 v6, 0x55555554

    cmp-long v4, v2, v6

    if-gez v4, :cond_2

    long-to-double v6, v2

    iget-wide v8, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v8, v8

    const-wide/high16 v10, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v8, v10

    cmpg-double v4, v6, v8

    if-gez v4, :cond_2

    long-to-int v4, v2

    .line 957
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 958
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 959
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 960
    return-void

    .line 962
    :cond_2
    iput-boolean v5, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 965
    :cond_3
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v4, v2, v6

    if-gez v4, :cond_9

    .line 967
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v6, v2

    const-wide/16 v8, 0x1000

    cmp-long v4, v6, v8

    if-lez v4, :cond_8

    .line 969
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getIds()[Ljava/lang/Object;

    move-result-object v4

    .line 970
    .local v4, "e":[Ljava/lang/Object;
    array-length v6, v4

    :goto_0
    if-ge v5, v6, :cond_7

    aget-object v7, v4, v5

    .line 971
    .local v7, "id":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_5

    .line 973
    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .line 974
    .local v8, "strId":Ljava/lang/String;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v9

    .line 975
    .local v9, "index":J
    cmp-long v11, v9, v2

    if-ltz v11, :cond_4

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/NativeArray;->delete(Ljava/lang/String;)V

    .line 976
    .end local v8    # "strId":Ljava/lang/String;
    .end local v9    # "index":J
    :cond_4
    goto :goto_1

    .line 977
    :cond_5
    move-object v8, v7

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 978
    .local v8, "index":I
    int-to-long v9, v8

    cmp-long v9, v9, v2

    if-ltz v9, :cond_6

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/NativeArray;->delete(I)V

    .line 970
    .end local v7    # "id":Ljava/lang/Object;
    .end local v8    # "index":I
    :cond_6
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 981
    .end local v4    # "e":[Ljava/lang/Object;
    :cond_7
    goto :goto_3

    .line 983
    :cond_8
    move-wide v4, v2

    .local v4, "i":J
    :goto_2
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v4, v6

    if-gez v6, :cond_9

    .line 984
    invoke-static {p0, v4, v5}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 983
    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    goto :goto_2

    .line 988
    .end local v4    # "i":J
    :cond_9
    :goto_3
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 989
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 990
    return-void

    .line 944
    :cond_a
    const-string v4, "msg.arraylength.bad"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 945
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5
.end method

.method private static setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "length"    # J

    .line 1030
    long-to-double v0, p2

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 1031
    .local v0, "len":Ljava/lang/Object;
    const-string v1, "length"

    invoke-static {p1, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1032
    return-object v0
.end method

.method static setMaximumInitialCapacity(I)V
    .locals 0
    .param p0, "maximumInitialCapacity"    # I

    .line 60
    sput p0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    .line 61
    return-void
.end method

.method private static setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1090
    sget-object v0, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne p4, v0, :cond_0

    .line 1091
    invoke-static {p1, p2, p3}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    goto :goto_0

    .line 1093
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1095
    :goto_0
    return-void
.end method

.method private static toArrayIndex(D)J
    .locals 4
    .param p0, "d"    # D

    .line 559
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    .line 560
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v0

    .line 561
    .local v0, "index":J
    long-to-double v2, v0

    cmpl-double v2, v2, p0

    if-nez v2, :cond_0

    const-wide v2, 0xffffffffL

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 562
    return-wide v0

    .line 565
    .end local v0    # "index":J
    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static toArrayIndex(Ljava/lang/Object;)J
    .locals 2
    .param p0, "id"    # Ljava/lang/Object;

    .line 538
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 539
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0

    .line 540
    :cond_0
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 541
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(D)J

    move-result-wide v0

    return-wide v0

    .line 543
    :cond_1
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static toArrayIndex(Ljava/lang/String;)J
    .locals 4
    .param p0, "id"    # Ljava/lang/String;

    .line 549
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(D)J

    move-result-wide v0

    .line 552
    .local v0, "index":J
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 553
    return-wide v0

    .line 555
    :cond_0
    const-wide/16 v2, -0x1

    return-wide v2
.end method

.method private static toDenseIndex(Ljava/lang/Object;)I
    .locals 4
    .param p0, "id"    # Ljava/lang/Object;

    .line 569
    invoke-static {p0}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/Object;)J

    move-result-wide v0

    .line 570
    .local v0, "index":J
    const-wide/16 v2, 0x0

    cmp-long v2, v2, v0

    if-gtz v2, :cond_0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    long-to-int v2, v0

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    return v2
.end method

.method private static toSliceIndex(DJ)J
    .locals 4
    .param p0, "value"    # D
    .param p2, "length"    # J

    .line 1785
    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_1

    .line 1786
    long-to-double v2, p2

    add-double/2addr v2, p0

    cmpg-double v0, v2, v0

    if-gez v0, :cond_0

    .line 1787
    const-wide/16 v0, 0x0

    .local v0, "result":J
    goto :goto_0

    .line 1789
    .end local v0    # "result":J
    :cond_0
    long-to-double v0, p2

    add-double/2addr v0, p0

    double-to-long v0, v0

    .restart local v0    # "result":J
    goto :goto_0

    .line 1791
    .end local v0    # "result":J
    :cond_1
    long-to-double v0, p2

    cmpl-double v0, p0, v0

    if-lez v0, :cond_2

    .line 1792
    move-wide v0, p2

    .restart local v0    # "result":J
    goto :goto_0

    .line 1794
    .end local v0    # "result":J
    :cond_2
    double-to-long v0, p0

    .line 1796
    .restart local v0    # "result":J
    :goto_0
    return-wide v0
.end method

.method private static toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;
    .locals 17
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "toSource"    # Z
    .param p4, "toLocale"    # Z

    .line 1099
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1104
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v1, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1106
    .local v4, "length":J
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v6, 0x100

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v6, v0

    .line 1111
    .local v6, "result":Ljava/lang/StringBuilder;
    if-eqz p3, :cond_0

    .line 1112
    const/16 v0, 0x5b

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1113
    const-string v0, ", "

    move-object v7, v0

    .local v0, "separator":Ljava/lang/String;
    goto :goto_0

    .line 1115
    .end local v0    # "separator":Ljava/lang/String;
    :cond_0
    const-string v0, ","

    move-object v7, v0

    .line 1118
    .local v7, "separator":Ljava/lang/String;
    :goto_0
    const/4 v8, 0x0

    .line 1119
    .local v8, "haslast":Z
    const-wide/16 v9, 0x0

    .line 1122
    .local v9, "i":J
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    if-nez v0, :cond_1

    .line 1123
    const/4 v0, 0x1

    .line 1124
    .local v0, "toplevel":Z
    const/4 v11, 0x0

    .line 1125
    .local v11, "iterating":Z
    new-instance v12, Lorg/mozilla/javascript/ObjToIntMap;

    const/16 v13, 0x1f

    invoke-direct {v12, v13}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    iput-object v12, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    move v12, v11

    move v11, v0

    goto :goto_1

    .line 1127
    .end local v0    # "toplevel":Z
    .end local v11    # "iterating":Z
    :cond_1
    const/4 v0, 0x0

    .line 1128
    .restart local v0    # "toplevel":Z
    iget-object v11, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v11, v3}, Lorg/mozilla/javascript/ObjToIntMap;->has(Ljava/lang/Object;)Z

    move-result v11

    move v12, v11

    move v11, v0

    .line 1134
    .end local v0    # "toplevel":Z
    .local v11, "toplevel":Z
    .local v12, "iterating":Z
    :goto_1
    const-wide/16 v13, 0x0

    if-nez v12, :cond_d

    .line 1136
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    const/4 v15, 0x0

    invoke-virtual {v0, v3, v15}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 1139
    if-eqz p3, :cond_3

    .line 1140
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v15, 0x96

    if-ge v0, v15, :cond_2

    goto :goto_2

    :cond_2
    const/4 v15, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v15, 0x1

    :goto_3
    move v0, v15

    .line 1141
    .local v0, "skipUndefinedAndNull":Z
    const-wide/16 v9, 0x0

    :goto_4
    cmp-long v15, v9, v4

    if-gez v15, :cond_b

    .line 1142
    cmp-long v15, v9, v13

    if-lez v15, :cond_4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1143
    :cond_4
    invoke-static {v3, v9, v10}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v15

    .line 1144
    .local v15, "elem":Ljava/lang/Object;
    sget-object v13, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v15, v13, :cond_a

    if-eqz v0, :cond_6

    if-eqz v15, :cond_5

    sget-object v13, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v15, v13, :cond_6

    :cond_5
    move/from16 v16, v0

    goto :goto_6

    .line 1150
    :cond_6
    const/4 v8, 0x1

    .line 1152
    if-eqz p3, :cond_7

    .line 1153
    invoke-static {v1, v2, v15}, Lorg/mozilla/javascript/ScriptRuntime;->uneval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v16, v0

    goto :goto_7

    .line 1155
    :cond_7
    instance-of v13, v15, Ljava/lang/String;

    if-eqz v13, :cond_8

    .line 1156
    move-object v13, v15

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v16, v0

    goto :goto_7

    .line 1159
    :cond_8
    if-eqz p4, :cond_9

    .line 1162
    const-string v13, "toLocaleString"

    .line 1163
    invoke-static {v15, v13, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v13

    .line 1165
    .local v13, "fun":Lorg/mozilla/javascript/Callable;
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 1166
    .local v14, "funThis":Lorg/mozilla/javascript/Scriptable;
    move/from16 v16, v0

    .end local v0    # "skipUndefinedAndNull":Z
    .local v16, "skipUndefinedAndNull":Z
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v13, v1, v2, v14, v0}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    goto :goto_5

    .line 1159
    .end local v13    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v14    # "funThis":Lorg/mozilla/javascript/Scriptable;
    .end local v16    # "skipUndefinedAndNull":Z
    .restart local v0    # "skipUndefinedAndNull":Z
    :cond_9
    move/from16 v16, v0

    .line 1168
    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v16    # "skipUndefinedAndNull":Z
    :goto_5
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 1144
    .end local v16    # "skipUndefinedAndNull":Z
    .restart local v0    # "skipUndefinedAndNull":Z
    :cond_a
    move/from16 v16, v0

    .line 1147
    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v16    # "skipUndefinedAndNull":Z
    :goto_6
    const/4 v0, 0x0

    .line 1148
    .end local v8    # "haslast":Z
    .local v0, "haslast":Z
    move v8, v0

    .line 1141
    .end local v0    # "haslast":Z
    .end local v15    # "elem":Ljava/lang/Object;
    .restart local v8    # "haslast":Z
    :goto_7
    const-wide/16 v13, 0x1

    add-long/2addr v9, v13

    move/from16 v0, v16

    const-wide/16 v13, 0x0

    goto :goto_4

    .line 1174
    .end local v16    # "skipUndefinedAndNull":Z
    .local v0, "skipUndefinedAndNull":Z
    :cond_b
    move/from16 v16, v0

    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v16    # "skipUndefinedAndNull":Z
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ObjToIntMap;->remove(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v13, 0x0

    goto :goto_8

    .line 1177
    .end local v16    # "skipUndefinedAndNull":Z
    :catchall_0
    move-exception v0

    if-eqz v11, :cond_c

    .line 1178
    const/4 v13, 0x0

    iput-object v13, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    .line 1180
    :cond_c
    throw v0

    .line 1134
    :cond_d
    const/4 v13, 0x0

    .line 1177
    :goto_8
    if-eqz v11, :cond_e

    .line 1178
    iput-object v13, v1, Lorg/mozilla/javascript/Context;->iterating:Lorg/mozilla/javascript/ObjToIntMap;

    .line 1182
    :cond_e
    if-eqz p3, :cond_10

    .line 1184
    if-nez v8, :cond_f

    const-wide/16 v13, 0x0

    cmp-long v0, v9, v13

    if-lez v0, :cond_f

    const-string v0, ", ]"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 1185
    :cond_f
    const/16 v0, 0x5d

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1187
    :cond_10
    :goto_9
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Object;

    .line 2509
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 2479
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "c"    # Ljava/util/Collection;

    .line 2514
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2489
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public clear()V
    .locals 1

    .line 2504
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 2298
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/NativeArray;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 3
    .param p1, "c"    # Ljava/util/Collection;

    .line 2323
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .local v1, "aC":Ljava/lang/Object;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return v0

    .end local v1    # "aC":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 2324
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)V
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p4, "checkValid"    # Z

    .line 745
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/Object;)J

    move-result-wide v0

    .line 746
    .local v0, "index":J
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 747
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 748
    iget v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 751
    :cond_0
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v2, :cond_3

    .line 752
    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 753
    .local v2, "values":[Ljava/lang/Object;
    const/4 v3, 0x0

    iput-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 754
    const/4 v3, 0x0

    iput-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 755
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, v2

    if-ge v4, v5, :cond_3

    .line 756
    aget-object v5, v2, v4

    sget-object v6, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v5, v6, :cond_2

    .line 757
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isExtensible()Z

    move-result v5

    if-nez v5, :cond_1

    .line 761
    invoke-virtual {p0, v4, v3}, Lorg/mozilla/javascript/NativeArray;->setAttributes(II)V

    .line 763
    :cond_1
    aget-object v5, v2, v4

    invoke-virtual {p0, v4, p0, v5}, Lorg/mozilla/javascript/NativeArray;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 755
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 768
    .end local v2    # "values":[Ljava/lang/Object;
    .end local v4    # "i":I
    :cond_3
    invoke-super {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IdScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)V

    .line 770
    const-string v2, "length"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 771
    nop

    .line 772
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/NativeArray;->getAttributes(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 774
    :cond_4
    return-void
.end method

.method public delete(I)V
    .locals 2
    .param p1, "index"    # I

    .line 642
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 645
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isSealed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v0, :cond_0

    .line 646
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_1

    .line 647
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    sget-object v1, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v1, v0, p1

    goto :goto_0

    .line 649
    :cond_1
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->delete(I)V

    .line 651
    :goto_0
    return-void
.end method

.method public delete(Lorg/mozilla/javascript/Symbol;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 530
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 531
    const-string v0, "values"

    invoke-super {p0, v0}, Lorg/mozilla/javascript/IdScriptableObject;->delete(Ljava/lang/String;)V

    .line 534
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->delete(Lorg/mozilla/javascript/Symbol;)V

    .line 535
    return-void
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 312
    sget-object v0, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 313
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 315
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 318
    .local v0, "id":I
    :goto_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 474
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Array.prototype has no method: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 475
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 445
    :pswitch_1
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_flatMap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 442
    :pswitch_2
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 439
    :pswitch_3
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 436
    :pswitch_4
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 430
    :pswitch_5
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    .line 465
    :pswitch_6
    invoke-static {p2, p3, p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 466
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->ENTRIES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p3, p4, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1

    .line 470
    :pswitch_7
    invoke-static {p2, p3, p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 471
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->VALUES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p3, p4, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1

    .line 460
    :pswitch_8
    invoke-static {p2, p3, p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 461
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->KEYS:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p3, p4, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1

    .line 433
    :pswitch_9
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 457
    :pswitch_a
    invoke-static {p2, v0, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->reduceMethod(Lorg/mozilla/javascript/Context;ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 454
    :pswitch_b
    invoke-static {p2, p1, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 427
    :pswitch_c
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 424
    :pswitch_d
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 421
    :pswitch_e
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 418
    :pswitch_f
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_concat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 415
    :pswitch_10
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_splice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 412
    :pswitch_11
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_unshift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 409
    :pswitch_12
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_shift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 406
    :pswitch_13
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_pop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 403
    :pswitch_14
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_push(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 400
    :pswitch_15
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 397
    :pswitch_16
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 394
    :pswitch_17
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 391
    :pswitch_18
    invoke-static {p2, p3, p4, v1, v2}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 388
    :pswitch_19
    invoke-static {p2, p3, p4, v2, v1}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 380
    :pswitch_1a
    nop

    .line 384
    const/4 v1, 0x4

    invoke-virtual {p2, v1}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v1

    .line 380
    invoke-static {p2, p3, p4, v1, v2}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 371
    :pswitch_1b
    if-nez p4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 372
    .local v1, "inNewExpr":Z
    :goto_1
    if-nez v1, :cond_2

    .line 374
    invoke-virtual {p1, p2, p3, p5}, Lorg/mozilla/javascript/IdFunctionObject;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    return-object v2

    .line 376
    :cond_2
    invoke-static {p2, p3, p5}, Lorg/mozilla/javascript/NativeArray;->jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 346
    .end local v1    # "inNewExpr":Z
    :pswitch_1c
    array-length v3, p5

    if-lez v3, :cond_3

    .line 347
    aget-object v3, p5, v2

    invoke-static {p2, p3, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 348
    array-length v3, p5

    sub-int/2addr v3, v1

    new-array v3, v3, [Ljava/lang/Object;

    .line 349
    .local v3, "newArgs":[Ljava/lang/Object;
    array-length v4, v3

    invoke-static {p5, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 350
    move-object p5, v3

    .line 352
    .end local v3    # "newArgs":[Ljava/lang/Object;
    :cond_3
    neg-int v0, v0

    .line 353
    goto/16 :goto_0

    .line 357
    :pswitch_1d
    array-length v3, p5

    if-lez v3, :cond_4

    aget-object v3, p5, v2

    invoke-static {v3}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :goto_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    .line 361
    :pswitch_1e
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_of(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 366
    :pswitch_1f
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/javascript/NativeArray;->js_from(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch -0x1c
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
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
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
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
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 134
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "join"

    const/4 v5, 0x1

    const/4 v3, -0x5

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 135
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "reverse"

    const/4 v11, 0x0

    const/4 v9, -0x6

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 136
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "sort"

    const/4 v3, -0x7

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 137
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "push"

    const/4 v11, 0x1

    const/4 v9, -0x8

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 138
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "pop"

    const/4 v5, 0x0

    const/16 v3, -0x9

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 139
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "shift"

    const/4 v11, 0x0

    const/16 v9, -0xa

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 140
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "unshift"

    const/4 v5, 0x1

    const/16 v3, -0xb

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 141
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "splice"

    const/4 v11, 0x2

    const/16 v9, -0xc

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 142
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "concat"

    const/16 v3, -0xd

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 143
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "slice"

    const/16 v9, -0xe

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 144
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "indexOf"

    const/16 v3, -0xf

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 145
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "lastIndexOf"

    const/4 v11, 0x1

    const/16 v9, -0x10

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 146
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "every"

    const/16 v3, -0x11

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 147
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "filter"

    const/16 v9, -0x12

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 148
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "forEach"

    const/16 v3, -0x13

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 149
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "map"

    const/16 v9, -0x14

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 150
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "some"

    const/16 v3, -0x15

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 151
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "find"

    const/16 v9, -0x16

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 152
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "findIndex"

    const/16 v3, -0x17

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 153
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "reduce"

    const/16 v9, -0x18

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 154
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "reduceRight"

    const/16 v3, -0x19

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 155
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "isArray"

    const/16 v9, -0x1a

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 156
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "of"

    const/4 v5, 0x0

    const/16 v3, -0x1b

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 157
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "from"

    const/16 v9, -0x1c

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 158
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 159
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 101
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 104
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 2630
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "indexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "reverse"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "reduceRight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "findIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "slice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "shift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "every"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "includes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "sort"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "some"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "push"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "keys"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "join"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "flat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "find"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "fill"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "pop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "map"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "unshift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "lastIndexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "forEach"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "flatMap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "copyWithin"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "values"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_19
    const-string v0, "splice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_1a
    const-string v0, "reduce"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto :goto_1

    :sswitch_1b
    const-string v0, "filter"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto :goto_1

    :sswitch_1c
    const-string v0, "concat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_1d
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1e
    const-string v0, "entries"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto :goto_1

    :sswitch_1f
    const-string v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_20
    const-string v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_21
    const-string v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2734
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 2731
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x22

    .line 2732
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2728
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x21

    .line 2729
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2725
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x20

    .line 2726
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2722
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x1f

    .line 2723
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2719
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x1e

    .line 2720
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2716
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x1d

    .line 2717
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2713
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x1c

    .line 2714
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2710
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x1b

    .line 2711
    .restart local v0    # "id":I
    goto :goto_2

    .line 2707
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x1a

    .line 2708
    .restart local v0    # "id":I
    goto :goto_2

    .line 2704
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x19

    .line 2705
    .restart local v0    # "id":I
    goto :goto_2

    .line 2701
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x18

    .line 2702
    .restart local v0    # "id":I
    goto :goto_2

    .line 2698
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x17

    .line 2699
    .restart local v0    # "id":I
    goto :goto_2

    .line 2695
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x16

    .line 2696
    .restart local v0    # "id":I
    goto :goto_2

    .line 2692
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x15

    .line 2693
    .restart local v0    # "id":I
    goto :goto_2

    .line 2689
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x14

    .line 2690
    .restart local v0    # "id":I
    goto :goto_2

    .line 2686
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x13

    .line 2687
    .restart local v0    # "id":I
    goto :goto_2

    .line 2683
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x12

    .line 2684
    .restart local v0    # "id":I
    goto :goto_2

    .line 2680
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x11

    .line 2681
    .restart local v0    # "id":I
    goto :goto_2

    .line 2677
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x10

    .line 2678
    .restart local v0    # "id":I
    goto :goto_2

    .line 2674
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0xf

    .line 2675
    .restart local v0    # "id":I
    goto :goto_2

    .line 2671
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0xe

    .line 2672
    .restart local v0    # "id":I
    goto :goto_2

    .line 2668
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0xd

    .line 2669
    .restart local v0    # "id":I
    goto :goto_2

    .line 2665
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0xc

    .line 2666
    .restart local v0    # "id":I
    goto :goto_2

    .line 2662
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0xb

    .line 2663
    .restart local v0    # "id":I
    goto :goto_2

    .line 2659
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0xa

    .line 2660
    .restart local v0    # "id":I
    goto :goto_2

    .line 2656
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0x9

    .line 2657
    .restart local v0    # "id":I
    goto :goto_2

    .line 2653
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0x8

    .line 2654
    .restart local v0    # "id":I
    goto :goto_2

    .line 2650
    .end local v0    # "id":I
    :pswitch_1b
    const/4 v0, 0x7

    .line 2651
    .restart local v0    # "id":I
    goto :goto_2

    .line 2647
    .end local v0    # "id":I
    :pswitch_1c
    const/4 v0, 0x6

    .line 2648
    .restart local v0    # "id":I
    goto :goto_2

    .line 2644
    .end local v0    # "id":I
    :pswitch_1d
    const/4 v0, 0x5

    .line 2645
    .restart local v0    # "id":I
    goto :goto_2

    .line 2641
    .end local v0    # "id":I
    :pswitch_1e
    const/4 v0, 0x4

    .line 2642
    .restart local v0    # "id":I
    goto :goto_2

    .line 2638
    .end local v0    # "id":I
    :pswitch_1f
    const/4 v0, 0x3

    .line 2639
    .restart local v0    # "id":I
    goto :goto_2

    .line 2635
    .end local v0    # "id":I
    :pswitch_20
    const/4 v0, 0x2

    .line 2636
    .restart local v0    # "id":I
    goto :goto_2

    .line 2632
    .end local v0    # "id":I
    :pswitch_21
    const/4 v0, 0x1

    .line 2633
    .restart local v0    # "id":I
    nop

    .line 2737
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_21
        -0x6a2ea58a -> :sswitch_20
        -0x69e9ad94 -> :sswitch_1f
        -0x5edd7b70 -> :sswitch_1e
        -0x5ead2806 -> :sswitch_1d
        -0x50c088ec -> :sswitch_1c
        -0x4bf73488 -> :sswitch_1b
        -0x37b90a9a -> :sswitch_1a
        -0x3565b984 -> :sswitch_19
        -0x311a62de -> :sswitch_18
        -0x3023ebc0 -> :sswitch_17
        -0x2e6c30dd -> :sswitch_16
        -0x28732996 -> :sswitch_15
        -0x1bdda92d -> :sswitch_14
        -0x108c6a77 -> :sswitch_13
        0xc33 -> :sswitch_12
        0x1a55c -> :sswitch_11
        0x1b251 -> :sswitch_10
        0x2ff583 -> :sswitch_f
        0x2ff5b9 -> :sswitch_e
        0x2fff79 -> :sswitch_d
        0x31dd2a -> :sswitch_c
        0x322df4 -> :sswitch_b
        0x34af1a -> :sswitch_a
        0x35f4f4 -> :sswitch_9
        0x35f59e -> :sswitch_8
        0x56140cb -> :sswitch_7
        0x5c6731b -> :sswitch_6
        0x6856c82 -> :sswitch_5
        0x6873d92 -> :sswitch_4
        0x1869ee99 -> :sswitch_3
        0x398d4c56 -> :sswitch_2
        0x418e52e2 -> :sswitch_1
        0x73d44649 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

    .line 2560
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2564
    const/16 v0, 0x1c

    return v0

    .line 2566
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I

    .line 2358
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/NativeArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 489
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 490
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    return-object v0

    .line 491
    :cond_1
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(J)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # J

    .line 2343
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_3

    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_3

    .line 2346
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeArray;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v0

    .line 2347
    .local v0, "value":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_2

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 2349
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v1, :cond_1

    .line 2350
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v1}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2352
    :cond_1
    return-object v0

    .line 2348
    :cond_2
    :goto_0
    const/4 v1, 0x0

    return-object v1

    .line 2344
    .end local v0    # "value":Ljava/lang/Object;
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 512
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 513
    const-string v0, "values"

    invoke-super {p0, v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 516
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getAttributes(I)I
    .locals 2
    .param p1, "index"    # I

    .line 724
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    sget-object v1, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    .line 725
    const/4 v0, 0x0

    return v0

    .line 727
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 82
    const-string v0, "Array"

    return-object v0
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 703
    .local p1, "hint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NumberClass:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    .line 704
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 705
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0x78

    if-ne v1, v2, :cond_0

    iget-wide v1, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 707
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getIds(ZZ)[Ljava/lang/Object;
    .locals 10
    .param p1, "nonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 655
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    .line 656
    .local v0, "superIds":[Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-nez v1, :cond_0

    .line 657
    return-object v0

    .line 659
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    .line 660
    .local v1, "N":I
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 661
    .local v2, "currentLength":J
    int-to-long v4, v1

    cmp-long v4, v4, v2

    if-lez v4, :cond_1

    .line 662
    long-to-int v1, v2

    .line 664
    :cond_1
    if-nez v1, :cond_2

    .line 665
    return-object v0

    .line 667
    :cond_2
    array-length v4, v0

    .line 668
    .local v4, "superLength":I
    add-int v5, v1, v4

    new-array v5, v5, [Ljava/lang/Object;

    .line 670
    .local v5, "ids":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 671
    .local v6, "presentCount":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-eq v7, v1, :cond_4

    .line 673
    iget-object v8, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v8, v8, v7

    sget-object v9, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    .line 674
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    .line 675
    add-int/lit8 v6, v6, 0x1

    .line 671
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 678
    .end local v7    # "i":I
    :cond_4
    const/4 v7, 0x0

    if-eq v6, v1, :cond_5

    .line 680
    add-int v8, v6, v4

    new-array v8, v8, [Ljava/lang/Object;

    .line 681
    .local v8, "tmp":[Ljava/lang/Object;
    invoke-static {v5, v7, v8, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 682
    move-object v5, v8

    .line 684
    .end local v8    # "tmp":[Ljava/lang/Object;
    :cond_5
    invoke-static {v0, v7, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 685
    return-object v5
.end method

.method public getIndexIds()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 689
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getIds()[Ljava/lang/Object;

    move-result-object v0

    .line 690
    .local v0, "ids":[Ljava/lang/Object;
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 691
    .local v1, "indices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 692
    .local v4, "id":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v5

    .line 693
    .local v5, "int32Id":I
    if-ltz v5, :cond_0

    int-to-double v6, v5

    .line 694
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->toString(D)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 695
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 691
    .end local v4    # "id":Ljava/lang/Object;
    .end local v5    # "int32Id":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 698
    :cond_1
    return-object v1
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 109
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 110
    const-string v0, "length"

    return-object v0

    .line 112
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 2
    .param p1, "id"    # I

    .line 117
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 118
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v0, v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    return-object v0

    .line 120
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLength()J
    .locals 2

    .line 907
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    return-wide v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 89
    const/4 v0, 0x1

    return v0
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 732
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 733
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->toDenseIndex(Ljava/lang/Object;)I

    move-result v0

    .line 734
    .local v0, "index":I
    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v1, v1, v0

    sget-object v2, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_0

    .line 735
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v1, v1, v0

    .line 736
    .local v1, "value":Ljava/lang/Object;
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/NativeArray;->defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2

    return-object v2

    .line 739
    .end local v0    # "index":I
    .end local v1    # "value":Ljava/lang/Object;
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 3
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 496
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 497
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_2

    if-ltz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    sget-object v2, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 498
    :cond_2
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 503
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 504
    const-string v0, "values"

    invoke-super {p0, v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 507
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 2363
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2364
    .local v0, "len":I
    if-nez p1, :cond_2

    .line 2365
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 2366
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2367
    return v1

    .line 2365
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_1
    goto :goto_2

    .line 2371
    :cond_2
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    if-ge v1, v0, :cond_4

    .line 2372
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2373
    return v1

    .line 2371
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2377
    .end local v1    # "i":I
    :cond_4
    :goto_2
    const/4 v1, -0x1

    return v1
.end method

.method protected initPrototypeId(I)V
    .locals 9
    .param p1, "id"    # I

    .line 163
    const/4 v6, 0x0

    .line 165
    .local v6, "fnName":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 303
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 299
    :pswitch_0
    const/4 v0, 0x1

    .line 300
    .local v0, "arity":I
    const-string v1, "flatMap"

    .line 301
    .local v1, "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 295
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x0

    .line 296
    .restart local v0    # "arity":I
    const-string v1, "flat"

    .line 297
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 291
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 292
    .restart local v0    # "arity":I
    const-string v1, "at"

    .line 293
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 287
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x2

    .line 288
    .restart local v0    # "arity":I
    const-string v1, "copyWithin"

    .line 289
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 283
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x1

    .line 284
    .restart local v0    # "arity":I
    const-string v1, "includes"

    .line 285
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 279
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x0

    .line 280
    .restart local v0    # "arity":I
    const-string v1, "entries"

    .line 281
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 275
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x0

    .line 276
    .restart local v0    # "arity":I
    const-string v1, "values"

    .line 277
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 271
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x0

    .line 272
    .restart local v0    # "arity":I
    const-string v1, "keys"

    .line 273
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 267
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x1

    .line 268
    .restart local v0    # "arity":I
    const-string v1, "fill"

    .line 269
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 263
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x1

    .line 264
    .restart local v0    # "arity":I
    const-string v1, "reduceRight"

    .line 265
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 259
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x1

    .line 260
    .restart local v0    # "arity":I
    const-string v1, "reduce"

    .line 261
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 255
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x1

    .line 256
    .restart local v0    # "arity":I
    const-string v1, "findIndex"

    .line 257
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 251
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_c
    const/4 v0, 0x1

    .line 252
    .restart local v0    # "arity":I
    const-string v1, "find"

    .line 253
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 247
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_d
    const/4 v0, 0x1

    .line 248
    .restart local v0    # "arity":I
    const-string v1, "some"

    .line 249
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 243
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_e
    const/4 v0, 0x1

    .line 244
    .restart local v0    # "arity":I
    const-string v1, "map"

    .line 245
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 239
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_f
    const/4 v0, 0x1

    .line 240
    .restart local v0    # "arity":I
    const-string v1, "forEach"

    .line 241
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 235
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_10
    const/4 v0, 0x1

    .line 236
    .restart local v0    # "arity":I
    const-string v1, "filter"

    .line 237
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 231
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_11
    const/4 v0, 0x1

    .line 232
    .restart local v0    # "arity":I
    const-string v1, "every"

    .line 233
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 227
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_12
    const/4 v0, 0x1

    .line 228
    .restart local v0    # "arity":I
    const-string v1, "lastIndexOf"

    .line 229
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 223
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_13
    const/4 v0, 0x1

    .line 224
    .restart local v0    # "arity":I
    const-string v1, "indexOf"

    .line 225
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 219
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_14
    const/4 v0, 0x2

    .line 220
    .restart local v0    # "arity":I
    const-string v1, "slice"

    .line 221
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 215
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_15
    const/4 v0, 0x1

    .line 216
    .restart local v0    # "arity":I
    const-string v1, "concat"

    .line 217
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 211
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_16
    const/4 v0, 0x2

    .line 212
    .restart local v0    # "arity":I
    const-string v1, "splice"

    .line 213
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto/16 :goto_0

    .line 207
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_17
    const/4 v0, 0x1

    .line 208
    .restart local v0    # "arity":I
    const-string v1, "unshift"

    .line 209
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 203
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_18
    const/4 v0, 0x0

    .line 204
    .restart local v0    # "arity":I
    const-string v1, "shift"

    .line 205
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 199
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_19
    const/4 v0, 0x0

    .line 200
    .restart local v0    # "arity":I
    const-string v1, "pop"

    .line 201
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 195
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1a
    const/4 v0, 0x1

    .line 196
    .restart local v0    # "arity":I
    const-string v1, "push"

    .line 197
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 191
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1b
    const/4 v0, 0x1

    .line 192
    .restart local v0    # "arity":I
    const-string v1, "sort"

    .line 193
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 187
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1c
    const/4 v0, 0x0

    .line 188
    .restart local v0    # "arity":I
    const-string v1, "reverse"

    .line 189
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 183
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1d
    const/4 v0, 0x1

    .line 184
    .restart local v0    # "arity":I
    const-string v1, "join"

    .line 185
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 179
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1e
    const/4 v0, 0x0

    .line 180
    .restart local v0    # "arity":I
    const-string v1, "toSource"

    .line 181
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 175
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1f
    const/4 v0, 0x0

    .line 176
    .restart local v0    # "arity":I
    const-string v1, "toLocaleString"

    .line 177
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 171
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_20
    const/4 v0, 0x0

    .line 172
    .restart local v0    # "arity":I
    const-string v1, "toString"

    .line 173
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    goto :goto_0

    .line 167
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_21
    const/4 v0, 0x1

    .line 168
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 169
    .restart local v1    # "s":Ljava/lang/String;
    move v7, v0

    move-object v8, v1

    .line 306
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    .local v7, "arity":I
    .local v8, "s":Ljava/lang/String;
    :goto_0
    sget-object v1, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    move-object v0, p0

    move v2, p1

    move-object v3, v8

    move-object v4, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 307
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method public isEmpty()Z
    .locals 4

    .line 2339
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 2401
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public jsGet_length()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 913
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 2382
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2383
    .local v0, "len":I
    if-nez p1, :cond_2

    .line 2384
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_1

    .line 2385
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2386
    return v1

    .line 2384
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_1
    goto :goto_2

    .line 2390
    :cond_2
    add-int/lit8 v1, v0, -0x1

    .restart local v1    # "i":I
    :goto_1
    if-ltz v1, :cond_4

    .line 2391
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2392
    return v1

    .line 2390
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 2396
    .end local v1    # "i":I
    :cond_4
    :goto_2
    const/4 v1, -0x1

    return v1
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1

    .line 2406
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 4
    .param p1, "start"    # I

    .line 2411
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2413
    .local v0, "len":I
    if-ltz p1, :cond_0

    if-gt p1, v0, :cond_0

    .line 2417
    new-instance v1, Lorg/mozilla/javascript/NativeArray$2;

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/javascript/NativeArray$2;-><init>(Lorg/mozilla/javascript/NativeArray;II)V

    return-object v1

    .line 2414
    :cond_0
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Index: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 9
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 604
    const-wide/16 v0, 0x1

    const/4 v2, 0x1

    if-ne p2, p0, :cond_5

    .line 605
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isSealed()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v3, :cond_5

    if-ltz p1, :cond_5

    iget-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v3, :cond_0

    .line 608
    const/4 v3, 0x0

    invoke-virtual {p0, v3, p1, v2}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v3

    if-nez v3, :cond_5

    .line 609
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isExtensible()Z

    move-result v3

    if-nez v3, :cond_1

    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    .line 610
    return-void

    .line 611
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v3, v3

    if-ge p1, v3, :cond_3

    .line 612
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object p3, v3, p1

    .line 613
    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_2

    .line 614
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 615
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 617
    :cond_2
    return-void

    .line 618
    :cond_3
    iget-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v3, :cond_4

    int-to-double v3, p1

    iget-object v5, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v5, v5

    int-to-double v5, v5

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v5, v7

    cmpg-double v3, v3, v5

    if-gez v3, :cond_4

    add-int/lit8 v3, p1, 0x1

    .line 620
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 621
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object p3, v3, p1

    .line 622
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 623
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 624
    return-void

    .line 626
    :cond_4
    const/4 v3, 0x0

    iput-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 629
    :cond_5
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 630
    if-ne p2, p0, :cond_6

    iget v3, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    and-int/2addr v3, v2

    if-nez v3, :cond_6

    .line 632
    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_6

    .line 634
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 635
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 638
    :cond_6
    return-void
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 575
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 576
    if-ne p2, p0, :cond_0

    .line 578
    invoke-static {p1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v0

    .line 579
    .local v0, "index":J
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 580
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 581
    iget v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 582
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 585
    .end local v0    # "index":J
    :cond_0
    return-void
.end method

.method public put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 521
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    const-string v0, "values"

    invoke-super {p0, v0, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 525
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 526
    return-void
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 2524
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 2484
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2494
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2499
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Object;

    .line 2519
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method setDenseOnly(Z)V
    .locals 1
    .param p1, "denseOnly"    # Z

    .line 926
    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 927
    :cond_1
    :goto_0
    iput-boolean p1, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 928
    return-void
.end method

.method protected setInstanceIdAttributes(II)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 94
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 95
    iput p2, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 97
    :cond_0
    return-void
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 125
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 126
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/NativeArray;->setLength(Ljava/lang/Object;)V

    .line 127
    return-void

    .line 129
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 130
    return-void
.end method

.method public setPrototype(Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "p"    # Lorg/mozilla/javascript/Scriptable;

    .line 481
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 482
    instance-of v0, p1, Lorg/mozilla/javascript/NativeArray;

    if-nez v0, :cond_0

    .line 483
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->setDenseOnly(Z)V

    .line 485
    :cond_0
    return-void
.end method

.method public size()I
    .locals 6

    .line 2329
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 2330
    .local v0, "longLen":J
    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 2334
    long-to-int v2, v0

    return v2

    .line 2331
    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "list.length ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") exceeds Integer.MAX_VALUE"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public subList(II)Ljava/util/List;
    .locals 3
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I

    .line 2529
    if-ltz p1, :cond_2

    .line 2530
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    if-gt p2, v0, :cond_1

    .line 2531
    if-gt p1, p2, :cond_0

    .line 2535
    new-instance v0, Lorg/mozilla/javascript/NativeArray$3;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/NativeArray$3;-><init>(Lorg/mozilla/javascript/NativeArray;II)V

    return-object v0

    .line 2532
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fromIndex("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") > toIndex("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2530
    :cond_1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "toIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2529
    :cond_2
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fromIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 2303
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4
    .param p1, "a"    # [Ljava/lang/Object;

    .line 2308
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2309
    .local v0, "len":I
    array-length v1, p1

    if-lt v1, v0, :cond_0

    move-object v1, p1

    goto :goto_0

    .line 2314
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    .line 2313
    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    :goto_0
    nop

    .line 2315
    .local v1, "array":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_1

    .line 2316
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    .line 2315
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2318
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method
