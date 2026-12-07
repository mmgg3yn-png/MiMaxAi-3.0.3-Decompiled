.class Lorg/mozilla/javascript/JavaMembers;
.super Ljava/lang/Object;
.source "JavaMembers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    }
.end annotation


# static fields
.field private static final STRICT_REFLECTIVE_ACCESS:Z

.field private static final allPermission:Ljava/security/Permission;


# instance fields
.field private cl:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field ctors:Lorg/mozilla/javascript/NativeJavaMethod;

.field private fieldAndMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/FieldAndMethods;",
            ">;"
        }
    .end annotation
.end field

.field private members:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private staticFieldAndMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/FieldAndMethods;",
            ">;"
        }
    .end annotation
.end field

.field private staticMembers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    invoke-static {}, Lorg/mozilla/javascript/JavaMembers;->isModularJava()Z

    move-result v0

    sput-boolean v0, Lorg/mozilla/javascript/JavaMembers;->STRICT_REFLECTIVE_ACCESS:Z

    .line 37
    new-instance v0, Ljava/security/AllPermission;

    invoke-direct {v0}, Ljava/security/AllPermission;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/JavaMembers;->allPermission:Ljava/security/Permission;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 40
    .local p2, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/javascript/JavaMembers;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V

    .line 41
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V
    .locals 4
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "includeProtected"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation

    .line 43
    .local p2, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-static {}, Lorg/mozilla/javascript/ContextFactory;->getGlobal()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ContextFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 45
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    :try_start_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getClassShutter()Lorg/mozilla/javascript/ClassShutter;

    move-result-object v1

    .line 46
    .local v1, "shutter":Lorg/mozilla/javascript/ClassShutter;
    if-eqz v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/mozilla/javascript/ClassShutter;->visibleToScripts(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    const-string v2, "msg.access.prohibited"

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p3    # "includeProtected":Z
    throw v2

    .line 49
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p3    # "includeProtected":Z
    :cond_1
    :goto_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 50
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    .line 51
    iput-object p2, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    .line 52
    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v2

    .line 53
    .local v2, "includePrivate":Z
    invoke-direct {p0, v0, p1, p3, v2}, Lorg/mozilla/javascript/JavaMembers;->reflect(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    .end local v1    # "shutter":Lorg/mozilla/javascript/ClassShutter;
    .end local v2    # "includePrivate":Z
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V

    .line 55
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_2
    return-void

    .line 44
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_0
    move-exception v1

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p3    # "includeProtected":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 54
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p3    # "includeProtected":Z
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v2
.end method

.method private static createJavaMembers(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)Lorg/mozilla/javascript/JavaMembers;
    .locals 1
    .param p0, "associatedScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "includeProtected"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;Z)",
            "Lorg/mozilla/javascript/JavaMembers;"
        }
    .end annotation

    .line 834
    .local p1, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-boolean v0, Lorg/mozilla/javascript/JavaMembers;->STRICT_REFLECTIVE_ACCESS:Z

    if-eqz v0, :cond_0

    .line 835
    new-instance v0, Lorg/mozilla/javascript/JavaMembers_jdk11;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/JavaMembers_jdk11;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V

    return-object v0

    .line 837
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/JavaMembers;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/JavaMembers;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V

    return-object v0
.end method

.method private discoverAccessibleMethods(Ljava/lang/Class;Ljava/util/Map;ZZ)V
    .locals 8
    .param p3, "includeProtected"    # Z
    .param p4, "includePrivate"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/JavaMembers$MethodSignature;",
            "Ljava/lang/reflect/Method;",
            ">;ZZ)V"
        }
    .end annotation

    .line 318
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "map":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaMembers$MethodSignature;Ljava/lang/reflect/Method;>;"
    invoke-virtual {p1}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-eqz p4, :cond_a

    .line 320
    :cond_0
    if-nez p3, :cond_2

    if-eqz p4, :cond_1

    goto :goto_0

    .line 356
    :cond_1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/JavaMembers;->discoverPublicMethods(Ljava/lang/Class;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_6

    .line 359
    :catch_0
    move-exception v0

    goto/16 :goto_4

    .line 321
    :cond_2
    :goto_0
    if-eqz p1, :cond_d

    .line 323
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 324
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v2, v0

    move v3, v1

    :goto_1
    if-ge v3, v2, :cond_6

    aget-object v4, v0, v3

    .line 325
    .local v4, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v5

    .line 327
    .local v5, "mods":I
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v6

    if-nez v6, :cond_3

    if-eqz p4, :cond_5

    .line 328
    :cond_3
    new-instance v6, Lorg/mozilla/javascript/JavaMembers$MethodSignature;

    invoke-direct {v6, v4}, Lorg/mozilla/javascript/JavaMembers$MethodSignature;-><init>(Ljava/lang/reflect/Method;)V

    .line 329
    .local v6, "sig":Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    invoke-interface {p2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 330
    if-eqz p4, :cond_4

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->isAccessible()Z

    move-result v7

    if-nez v7, :cond_4

    .line 331
    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 332
    :cond_4
    invoke-interface {p2, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v5    # "mods":I
    .end local v6    # "sig":Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 336
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v2

    .line 337
    .local v2, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v3, v2

    move v4, v1

    :goto_2
    if-ge v4, v3, :cond_7

    aget-object v5, v2, v4

    .line 338
    .local v5, "intface":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0, v5, p2, p3, p4}, Lorg/mozilla/javascript/JavaMembers;->discoverAccessibleMethods(Ljava/lang/Class;Ljava/util/Map;ZZ)V

    .line 337
    .end local v5    # "intface":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 341
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    move-object p1, v3

    .line 353
    .end local v0    # "methods":[Ljava/lang/reflect/Method;
    .end local v2    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    goto :goto_0

    .line 342
    :catch_1
    move-exception v0

    .line 346
    .local v0, "e":Ljava/lang/SecurityException;
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    .line 347
    .local v2, "methods":[Ljava/lang/reflect/Method;
    array-length v3, v2

    move v4, v1

    :goto_3
    if-ge v4, v3, :cond_9

    aget-object v5, v2, v4

    .line 348
    .local v5, "method":Ljava/lang/reflect/Method;
    new-instance v6, Lorg/mozilla/javascript/JavaMembers$MethodSignature;

    invoke-direct {v6, v5}, Lorg/mozilla/javascript/JavaMembers$MethodSignature;-><init>(Ljava/lang/reflect/Method;)V

    .line 349
    .restart local v6    # "sig":Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    invoke-interface {p2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-interface {p2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 347
    .end local v5    # "method":Ljava/lang/reflect/Method;
    .end local v6    # "sig":Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 351
    :cond_9
    goto :goto_6

    .line 360
    .end local v2    # "methods":[Ljava/lang/reflect/Method;
    :goto_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not discover accessible methods of class "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 362
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " due to lack of privileges, attemping superclasses/interfaces."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 360
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 370
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_a
    invoke-virtual {p1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v0

    .line 371
    .local v0, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v2, v0

    :goto_5
    if-ge v1, v2, :cond_b

    aget-object v3, v0, v1

    .line 372
    .local v3, "intface":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0, v3, p2, p3, p4}, Lorg/mozilla/javascript/JavaMembers;->discoverAccessibleMethods(Ljava/lang/Class;Ljava/util/Map;ZZ)V

    .line 371
    .end local v3    # "intface":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 374
    :cond_b
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    .line 375
    .local v1, "superclass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz v1, :cond_c

    .line 376
    invoke-direct {p0, v1, p2, p3, p4}, Lorg/mozilla/javascript/JavaMembers;->discoverAccessibleMethods(Ljava/lang/Class;Ljava/util/Map;ZZ)V

    .line 378
    :cond_c
    return-void

    .line 358
    .end local v0    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v1    # "superclass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_d
    :goto_6
    return-void
.end method

.method private discoverAccessibleMethods(Ljava/lang/Class;ZZ)[Ljava/lang/reflect/Method;
    .locals 3
    .param p2, "includeProtected"    # Z
    .param p3, "includePrivate"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;ZZ)[",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 308
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 309
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaMembers$MethodSignature;Ljava/lang/reflect/Method;>;"
    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/JavaMembers;->discoverAccessibleMethods(Ljava/lang/Class;Ljava/util/Map;ZZ)V

    .line 310
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/reflect/Method;

    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/reflect/Method;

    return-object v1
.end method

.method private static extractGetMethod([Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;
    .locals 4
    .param p0, "methods"    # [Lorg/mozilla/javascript/MemberBox;
    .param p1, "isStatic"    # Z

    .line 703
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 706
    .local v2, "method":Lorg/mozilla/javascript/MemberBox;
    iget-object v3, v2, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    array-length v3, v3

    if-nez v3, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 707
    :cond_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    .line 708
    .local v0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_2

    .line 709
    return-object v2

    .line 703
    .end local v0    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "method":Lorg/mozilla/javascript/MemberBox;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 714
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private static extractSetMethod(Ljava/lang/Class;[Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;
    .locals 9
    .param p1, "methods"    # [Lorg/mozilla/javascript/MemberBox;
    .param p2, "isStatic"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;[",
            "Lorg/mozilla/javascript/MemberBox;",
            "Z)",
            "Lorg/mozilla/javascript/MemberBox;"
        }
    .end annotation

    .line 727
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x1

    .local v0, "pass":I
    :goto_0
    const/4 v1, 0x2

    if-gt v0, v1, :cond_5

    .line 728
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_4

    aget-object v5, p1, v4

    .line 729
    .local v5, "method":Lorg/mozilla/javascript/MemberBox;
    if-eqz p2, :cond_0

    invoke-virtual {v5}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 730
    :cond_0
    iget-object v6, v5, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 731
    .local v6, "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v7, v6

    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    .line 732
    if-ne v0, v8, :cond_1

    .line 733
    aget-object v7, v6, v3

    if-ne v7, p0, :cond_3

    .line 734
    return-object v5

    .line 737
    :cond_1
    if-eq v0, v1, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 738
    :cond_2
    aget-object v7, v6, v3

    invoke-virtual {v7, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 739
    return-object v5

    .line 728
    .end local v5    # "method":Lorg/mozilla/javascript/MemberBox;
    .end local v6    # "params":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 727
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 746
    .end local v0    # "pass":I
    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method private static extractSetMethod([Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;
    .locals 5
    .param p0, "methods"    # [Lorg/mozilla/javascript/MemberBox;
    .param p1, "isStatic"    # Z

    .line 751
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 752
    .local v2, "method":Lorg/mozilla/javascript/MemberBox;
    if-eqz p1, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 753
    :cond_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_1

    .line 754
    iget-object v3, v2, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    array-length v3, v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 755
    return-object v2

    .line 751
    .end local v2    # "method":Lorg/mozilla/javascript/MemberBox;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 760
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private findExplicitFunction(Ljava/lang/String;Z)Lorg/mozilla/javascript/MemberBox;
    .locals 13
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isStatic"    # Z

    .line 229
    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 230
    .local v0, "sigStart":I
    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 231
    return-object v1

    .line 234
    :cond_0
    if-eqz p2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 235
    .local v2, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    const/4 v3, 0x0

    .line 236
    .local v3, "methodsOrCtors":[Lorg/mozilla/javascript/MemberBox;
    const/4 v4, 0x0

    if-eqz p2, :cond_2

    if-nez v0, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    move v5, v4

    .line 238
    .local v5, "isCtor":Z
    :goto_1
    if-eqz v5, :cond_3

    .line 240
    iget-object v6, p0, Lorg/mozilla/javascript/JavaMembers;->ctors:Lorg/mozilla/javascript/NativeJavaMethod;

    iget-object v3, v6, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    goto :goto_2

    .line 243
    :cond_3
    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 244
    .local v6, "trueName":Ljava/lang/String;
    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 245
    .local v7, "obj":Ljava/lang/Object;
    if-nez p2, :cond_4

    if-nez v7, :cond_4

    .line 247
    iget-object v8, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 249
    :cond_4
    instance-of v8, v7, Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v8, :cond_5

    .line 250
    move-object v8, v7

    check-cast v8, Lorg/mozilla/javascript/NativeJavaMethod;

    .line 251
    .local v8, "njm":Lorg/mozilla/javascript/NativeJavaMethod;
    iget-object v3, v8, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    .line 255
    .end local v6    # "trueName":Ljava/lang/String;
    .end local v7    # "obj":Ljava/lang/Object;
    .end local v8    # "njm":Lorg/mozilla/javascript/NativeJavaMethod;
    :cond_5
    :goto_2
    if-eqz v3, :cond_7

    .line 256
    array-length v6, v3

    move v7, v4

    :goto_3
    if-ge v7, v6, :cond_7

    aget-object v8, v3, v7

    .line 257
    .local v8, "methodsOrCtor":Lorg/mozilla/javascript/MemberBox;
    iget-object v9, v8, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 258
    .local v9, "type":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {v9}, Lorg/mozilla/javascript/JavaMembers;->liveConnectSignature([Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v10

    .line 259
    .local v10, "sig":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v11, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v11, v12, :cond_6

    .line 260
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {p1, v0, v10, v4, v11}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 261
    return-object v8

    .line 256
    .end local v8    # "methodsOrCtor":Lorg/mozilla/javascript/MemberBox;
    .end local v9    # "type":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v10    # "sig":Ljava/lang/String;
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 266
    :cond_7
    return-object v1
.end method

.method private static findGetter(ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/MemberBox;
    .locals 4
    .param p0, "isStatic"    # Z
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "propertyName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/javascript/MemberBox;"
        }
    .end annotation

    .line 688
    .local p1, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 689
    .local v0, "getterName":Ljava/lang/String;
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 691
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 692
    .local v1, "member":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v2, :cond_0

    .line 693
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeJavaMethod;

    .line 694
    .local v2, "njmGet":Lorg/mozilla/javascript/NativeJavaMethod;
    iget-object v3, v2, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-static {v3, p0}, Lorg/mozilla/javascript/JavaMembers;->extractGetMethod([Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;

    move-result-object v3

    return-object v3

    .line 697
    .end local v1    # "member":Ljava/lang/Object;
    .end local v2    # "njmGet":Lorg/mozilla/javascript/NativeJavaMethod;
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAccessibleConstructors(Z)[Ljava/lang/reflect/Constructor;
    .locals 3
    .param p1, "includePrivate"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)[",
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation

    .line 638
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->ClassClass:Ljava/lang/Class;

    if-eq v0, v1, :cond_0

    .line 640
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 641
    .local v0, "cons":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible([Ljava/lang/reflect/AccessibleObject;Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 643
    return-object v0

    .line 644
    .end local v0    # "cons":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :catch_0
    move-exception v0

    .line 646
    .local v0, "e":Ljava/lang/SecurityException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not access constructor  of class "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    .line 649
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " due to lack of privileges."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 646
    invoke-static {v1}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 653
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    return-object v0
.end method

.method private getAccessibleFields(ZZ)[Ljava/lang/reflect/Field;
    .locals 8
    .param p1, "includeProtected"    # Z
    .param p2, "includePrivate"    # Z

    .line 657
    if-nez p2, :cond_0

    if-eqz p1, :cond_6

    .line 659
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 660
    .local v0, "fieldsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/reflect/Field;>;"
    iget-object v1, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    .line 662
    .local v1, "currentClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 665
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    .line 666
    .local v3, "declared":[Ljava/lang/reflect/Field;
    array-length v4, v3

    :goto_1
    if-ge v2, v4, :cond_4

    aget-object v5, v3, v2

    .line 667
    .local v5, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    .line 668
    .local v6, "mod":I
    if-nez p2, :cond_1

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 669
    :cond_1
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->isAccessible()Z

    move-result v7

    if-nez v7, :cond_2

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 670
    :cond_2
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 666
    .end local v5    # "field":Ljava/lang/reflect/Field;
    .end local v6    # "mod":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 675
    :cond_4
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    move-object v1, v2

    .line 676
    .end local v3    # "declared":[Ljava/lang/reflect/Field;
    goto :goto_0

    .line 678
    :cond_5
    new-array v2, v2, [Ljava/lang/reflect/Field;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 679
    .end local v0    # "fieldsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/reflect/Field;>;"
    .end local v1    # "currentClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v0

    .line 683
    :cond_6
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    return-object v0
.end method

.method private getExplicitFunction(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 7
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "javaObject"    # Ljava/lang/Object;
    .param p4, "isStatic"    # Z

    .line 271
    if-eqz p4, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 272
    .local v0, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    const/4 v1, 0x0

    .line 273
    .local v1, "member":Ljava/lang/Object;
    invoke-direct {p0, p2, p4}, Lorg/mozilla/javascript/JavaMembers;->findExplicitFunction(Ljava/lang/String;Z)Lorg/mozilla/javascript/MemberBox;

    move-result-object v2

    .line 275
    .local v2, "methodOrCtor":Lorg/mozilla/javascript/MemberBox;
    if-eqz v2, :cond_2

    .line 276
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getFunctionPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 278
    .local v3, "prototype":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->isCtor()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 279
    new-instance v4, Lorg/mozilla/javascript/NativeJavaConstructor;

    invoke-direct {v4, v2}, Lorg/mozilla/javascript/NativeJavaConstructor;-><init>(Lorg/mozilla/javascript/MemberBox;)V

    .line 280
    .local v4, "fun":Lorg/mozilla/javascript/NativeJavaConstructor;
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/NativeJavaConstructor;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 281
    move-object v1, v4

    .line 282
    invoke-interface {v0, p2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .end local v4    # "fun":Lorg/mozilla/javascript/NativeJavaConstructor;
    goto :goto_1

    .line 284
    :cond_1
    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->getName()Ljava/lang/String;

    move-result-object v4

    .line 285
    .local v4, "trueName":Ljava/lang/String;
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 287
    instance-of v5, v1, Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v5, :cond_2

    move-object v5, v1

    check-cast v5, Lorg/mozilla/javascript/NativeJavaMethod;

    iget-object v5, v5, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v5, v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2

    .line 289
    new-instance v5, Lorg/mozilla/javascript/NativeJavaMethod;

    invoke-direct {v5, v2, p2}, Lorg/mozilla/javascript/NativeJavaMethod;-><init>(Lorg/mozilla/javascript/MemberBox;Ljava/lang/String;)V

    .line 290
    .local v5, "fun":Lorg/mozilla/javascript/NativeJavaMethod;
    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/NativeJavaMethod;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 291
    invoke-interface {v0, p2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    move-object v1, v5

    .line 297
    .end local v3    # "prototype":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "trueName":Ljava/lang/String;
    .end local v5    # "fun":Lorg/mozilla/javascript/NativeJavaMethod;
    :cond_2
    :goto_1
    return-object v1
.end method

.method private static getSecurityContext()Ljava/lang/Object;
    .locals 4

    .line 842
    const/4 v0, 0x0

    .line 843
    .local v0, "sec":Ljava/lang/Object;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v1

    .line 844
    .local v1, "sm":Ljava/lang/SecurityManager;
    if-eqz v1, :cond_0

    .line 845
    invoke-virtual {v1}, Ljava/lang/SecurityManager;->getSecurityContext()Ljava/lang/Object;

    move-result-object v0

    .line 846
    instance-of v2, v0, Ljava/security/AccessControlContext;

    if-eqz v2, :cond_0

    .line 848
    :try_start_0
    move-object v2, v0

    check-cast v2, Ljava/security/AccessControlContext;

    sget-object v3, Lorg/mozilla/javascript/JavaMembers;->allPermission:Ljava/security/Permission;

    invoke-virtual {v2, v3}, Ljava/security/AccessControlContext;->checkPermission(Ljava/security/Permission;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 851
    const/4 v2, 0x0

    return-object v2

    .line 852
    :catch_0
    move-exception v2

    .line 856
    :cond_0
    return-object v0
.end method

.method private static isModularJava()Z
    .locals 4

    .line 63
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Ljava/lang/Class;

    const-string v2, "getModule"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    const/4 v0, 0x1

    return v0

    .line 65
    :catch_0
    move-exception v1

    .line 66
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    return v0
.end method

.method static javaSignature(Ljava/lang/Class;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 188
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 191
    :cond_0
    const/4 v0, 0x0

    .line 193
    .local v0, "arrayDimension":I
    :cond_1
    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 194
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p0

    .line 195
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v2

    if-nez v2, :cond_1

    .line 196
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 197
    .local v2, "name":Ljava/lang/String;
    const-string v3, "[]"

    .line 198
    .local v3, "suffix":Ljava/lang/String;
    if-ne v0, v1, :cond_2

    .line 199
    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 201
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    mul-int/2addr v4, v0

    add-int/2addr v1, v4

    .line 202
    .local v1, "length":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 203
    .local v4, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    :goto_0
    if-eqz v0, :cond_3

    .line 205
    add-int/lit8 v0, v0, -0x1

    .line 206
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 208
    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method static liveConnectSignature([Ljava/lang/Class;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 212
    .local p0, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v0, p0

    .line 213
    .local v0, "N":I
    if-nez v0, :cond_0

    .line 214
    const-string v1, "()"

    return-object v1

    .line 216
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 217
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 218
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 219
    if-eqz v2, :cond_1

    .line 220
    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    :cond_1
    aget-object v3, p0, v2

    invoke-static {v3}, Lorg/mozilla/javascript/JavaMembers;->javaSignature(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 224
    .end local v2    # "i":I
    :cond_2
    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method static lookupClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Ljava/lang/Class;Z)Lorg/mozilla/javascript/JavaMembers;
    .locals 8
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "includeProtected"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;Z)",
            "Lorg/mozilla/javascript/JavaMembers;"
        }
    .end annotation

    .line 780
    .local p1, "dynamicType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "staticType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Lorg/mozilla/javascript/ClassCache;->get(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ClassCache;

    move-result-object v0

    .line 781
    .local v0, "cache":Lorg/mozilla/javascript/ClassCache;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->getClassCacheMap()Ljava/util/Map;

    move-result-object v1

    .line 783
    .local v1, "ct":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/ClassCache$CacheKey;Lorg/mozilla/javascript/JavaMembers;>;"
    move-object v2, p1

    .line 784
    .local v2, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {}, Lorg/mozilla/javascript/JavaMembers;->getSecurityContext()Ljava/lang/Object;

    move-result-object v3

    .line 786
    .local v3, "secCtx":Ljava/lang/Object;
    :goto_0
    new-instance v4, Lorg/mozilla/javascript/ClassCache$CacheKey;

    invoke-direct {v4, v2, v3}, Lorg/mozilla/javascript/ClassCache$CacheKey;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/JavaMembers;

    .line 787
    .local v4, "members":Lorg/mozilla/javascript/JavaMembers;
    if-eqz v4, :cond_1

    .line 788
    if-eq v2, p1, :cond_0

    .line 791
    new-instance v5, Lorg/mozilla/javascript/ClassCache$CacheKey;

    invoke-direct {v5, p1, v3}, Lorg/mozilla/javascript/ClassCache$CacheKey;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 793
    :cond_0
    return-object v4

    .line 796
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->getAssociatedScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    invoke-static {v5, v2, p3}, Lorg/mozilla/javascript/JavaMembers;->createJavaMembers(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)Lorg/mozilla/javascript/JavaMembers;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v5

    .line 797
    nop

    .line 821
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->isCachingEnabled()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 822
    new-instance v5, Lorg/mozilla/javascript/ClassCache$CacheKey;

    invoke-direct {v5, v2, v3}, Lorg/mozilla/javascript/ClassCache$CacheKey;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 823
    if-eq v2, p1, :cond_2

    .line 826
    new-instance v5, Lorg/mozilla/javascript/ClassCache$CacheKey;

    invoke-direct {v5, p1, v3}, Lorg/mozilla/javascript/ClassCache$CacheKey;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    :cond_2
    return-object v4

    .line 798
    :catch_0
    move-exception v5

    .line 803
    .local v5, "e":Ljava/lang/SecurityException;
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Class;->isInterface()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 804
    move-object v2, p2

    .line 805
    const/4 p2, 0x0

    goto :goto_2

    .line 807
    :cond_3
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v6

    .line 808
    .local v6, "parent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v6, :cond_5

    .line 809
    invoke-virtual {v2}, Ljava/lang/Class;->isInterface()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 811
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    goto :goto_1

    .line 813
    :cond_4
    throw v5

    .line 816
    :cond_5
    :goto_1
    move-object v2, v6

    .line 818
    .end local v5    # "e":Ljava/lang/SecurityException;
    .end local v6    # "parent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2
    goto :goto_0
.end method

.method private reflect(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ZZ)V
    .locals 27
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "includeProtected"    # Z
    .param p4, "includePrivate"    # Z

    .line 429
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    iget-object v0, v1, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    invoke-direct {v1, v0, v3, v4}, Lorg/mozilla/javascript/JavaMembers;->discoverAccessibleMethods(Ljava/lang/Class;ZZ)[Ljava/lang/reflect/Method;

    move-result-object v5

    .line 430
    .local v5, "methods":[Ljava/lang/reflect/Method;
    array-length v0, v5

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v0, :cond_4

    aget-object v8, v5, v7

    .line 431
    .local v8, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v9

    .line 432
    .local v9, "mods":I
    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    .line 433
    .local v10, "isStatic":Z
    if-eqz v10, :cond_0

    iget-object v11, v1, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_1

    :cond_0
    iget-object v11, v1, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 434
    .local v11, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_1
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    .line 435
    .local v12, "name":Ljava/lang/String;
    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 436
    .local v13, "value":Ljava/lang/Object;
    if-nez v13, :cond_1

    .line 437
    invoke-interface {v11, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 440
    :cond_1
    instance-of v14, v13, Lorg/mozilla/javascript/ObjArray;

    if-eqz v14, :cond_2

    .line 441
    move-object v14, v13

    check-cast v14, Lorg/mozilla/javascript/ObjArray;

    .local v14, "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    goto :goto_2

    .line 443
    .end local v14    # "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    :cond_2
    instance-of v14, v13, Ljava/lang/reflect/Method;

    if-nez v14, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 446
    :cond_3
    new-instance v14, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v14}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    .line 447
    .restart local v14    # "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    invoke-virtual {v14, v13}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 448
    invoke-interface {v11, v12, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    :goto_2
    invoke-virtual {v14, v8}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 430
    .end local v8    # "method":Ljava/lang/reflect/Method;
    .end local v9    # "mods":I
    .end local v10    # "isStatic":Z
    .end local v11    # "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v12    # "name":Ljava/lang/String;
    .end local v13    # "value":Ljava/lang/Object;
    .end local v14    # "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 456
    :cond_4
    const/4 v0, 0x0

    .local v0, "tableCursor":I
    :goto_4
    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v0, v7, :cond_c

    .line 457
    if-nez v0, :cond_5

    move v9, v8

    goto :goto_5

    :cond_5
    move v9, v6

    .line 458
    .local v9, "isStatic":Z
    :goto_5
    if-eqz v9, :cond_6

    iget-object v10, v1, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_6

    :cond_6
    iget-object v10, v1, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 459
    .local v10, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_6
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 461
    .local v12, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    .line 462
    .restart local v13    # "value":Ljava/lang/Object;
    instance-of v14, v13, Ljava/lang/reflect/Method;

    if-eqz v14, :cond_7

    .line 463
    new-array v14, v8, [Lorg/mozilla/javascript/MemberBox;

    .line 464
    .local v14, "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    new-instance v15, Lorg/mozilla/javascript/MemberBox;

    move-object v8, v13

    check-cast v8, Ljava/lang/reflect/Method;

    invoke-direct {v15, v8}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    aput-object v15, v14, v6

    move-object/from16 v17, v5

    goto :goto_9

    .line 466
    .end local v14    # "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    :cond_7
    move-object v8, v13

    check-cast v8, Lorg/mozilla/javascript/ObjArray;

    .line 467
    .local v8, "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    invoke-virtual {v8}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v14

    .line 468
    .local v14, "N":I
    if-ge v14, v7, :cond_8

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 469
    :cond_8
    new-array v15, v14, [Lorg/mozilla/javascript/MemberBox;

    .line 470
    .local v15, "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    const/16 v17, 0x0

    move/from16 v7, v17

    .local v7, "i":I
    :goto_8
    if-eq v7, v14, :cond_9

    .line 471
    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v6, v17

    check-cast v6, Ljava/lang/reflect/Method;

    .line 472
    .local v6, "method":Ljava/lang/reflect/Method;
    move-object/from16 v17, v5

    .end local v5    # "methods":[Ljava/lang/reflect/Method;
    .local v17, "methods":[Ljava/lang/reflect/Method;
    new-instance v5, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    aput-object v5, v15, v7

    .line 470
    .end local v6    # "method":Ljava/lang/reflect/Method;
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v5, v17

    const/4 v6, 0x0

    goto :goto_8

    .end local v17    # "methods":[Ljava/lang/reflect/Method;
    .restart local v5    # "methods":[Ljava/lang/reflect/Method;
    :cond_9
    move-object/from16 v17, v5

    .end local v5    # "methods":[Ljava/lang/reflect/Method;
    .restart local v17    # "methods":[Ljava/lang/reflect/Method;
    move-object v14, v15

    .line 475
    .end local v7    # "i":I
    .end local v8    # "overloadedMethods":Lorg/mozilla/javascript/ObjArray;
    .end local v15    # "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    .local v14, "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    :goto_9
    new-instance v5, Lorg/mozilla/javascript/NativeJavaMethod;

    invoke-direct {v5, v14}, Lorg/mozilla/javascript/NativeJavaMethod;-><init>([Lorg/mozilla/javascript/MemberBox;)V

    .line 476
    .local v5, "fun":Lorg/mozilla/javascript/NativeJavaMethod;
    if-eqz v2, :cond_a

    .line 477
    move-object/from16 v6, p1

    const/4 v7, 0x0

    invoke-static {v5, v6, v2, v7}, Lorg/mozilla/javascript/ScriptRuntime;->setFunctionProtoAndParent(Lorg/mozilla/javascript/BaseFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V

    goto :goto_a

    .line 476
    :cond_a
    move-object/from16 v6, p1

    .line 479
    :goto_a
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v10, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    .end local v5    # "fun":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v12    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v13    # "value":Ljava/lang/Object;
    .end local v14    # "methodBoxes":[Lorg/mozilla/javascript/MemberBox;
    move-object/from16 v5, v17

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    goto :goto_7

    .line 459
    .end local v17    # "methods":[Ljava/lang/reflect/Method;
    .local v5, "methods":[Ljava/lang/reflect/Method;
    :cond_b
    move-object/from16 v6, p1

    move-object/from16 v17, v5

    .line 456
    .end local v5    # "methods":[Ljava/lang/reflect/Method;
    .end local v9    # "isStatic":Z
    .end local v10    # "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v17    # "methods":[Ljava/lang/reflect/Method;
    add-int/lit8 v0, v0, 0x1

    const/4 v6, 0x0

    goto/16 :goto_4

    .end local v17    # "methods":[Ljava/lang/reflect/Method;
    .restart local v5    # "methods":[Ljava/lang/reflect/Method;
    :cond_c
    move-object/from16 v6, p1

    move-object/from16 v17, v5

    .line 484
    .end local v0    # "tableCursor":I
    .end local v5    # "methods":[Ljava/lang/reflect/Method;
    .restart local v17    # "methods":[Ljava/lang/reflect/Method;
    invoke-direct {v1, v3, v4}, Lorg/mozilla/javascript/JavaMembers;->getAccessibleFields(ZZ)[Ljava/lang/reflect/Field;

    move-result-object v5

    .line 485
    .local v5, "fields":[Ljava/lang/reflect/Field;
    array-length v7, v5

    const/4 v8, 0x0

    :goto_b
    if-ge v8, v7, :cond_15

    aget-object v9, v5, v8

    .line 486
    .local v9, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v10

    .line 487
    .local v10, "name":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v11

    .line 489
    .local v11, "mods":I
    :try_start_0
    invoke-static {v11}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    .line 490
    .local v0, "isStatic":Z
    if-eqz v0, :cond_d

    iget-object v12, v1, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_c

    :cond_d
    iget-object v12, v1, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 491
    .local v12, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_c
    invoke-interface {v12, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 492
    .local v13, "member":Ljava/lang/Object;
    if-nez v13, :cond_e

    .line 493
    invoke-interface {v12, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 494
    :cond_e
    instance-of v14, v13, Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v14, :cond_12

    .line 495
    move-object v14, v13

    check-cast v14, Lorg/mozilla/javascript/NativeJavaMethod;

    .line 496
    .local v14, "method":Lorg/mozilla/javascript/NativeJavaMethod;
    new-instance v15, Lorg/mozilla/javascript/FieldAndMethods;

    iget-object v3, v14, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v15, v2, v3, v9}, Lorg/mozilla/javascript/FieldAndMethods;-><init>(Lorg/mozilla/javascript/Scriptable;[Lorg/mozilla/javascript/MemberBox;Ljava/lang/reflect/Field;)V

    move-object v3, v15

    .line 497
    .local v3, "fam":Lorg/mozilla/javascript/FieldAndMethods;
    if-eqz v0, :cond_f

    iget-object v15, v1, Lorg/mozilla/javascript/JavaMembers;->staticFieldAndMethods:Ljava/util/Map;

    goto :goto_d

    :cond_f
    iget-object v15, v1, Lorg/mozilla/javascript/JavaMembers;->fieldAndMethods:Ljava/util/Map;

    .line 499
    .local v15, "fmht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/FieldAndMethods;>;"
    :goto_d
    if-nez v15, :cond_11

    .line 500
    new-instance v19, Ljava/util/HashMap;

    invoke-direct/range {v19 .. v19}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v15, v19

    .line 501
    if-eqz v0, :cond_10

    .line 502
    iput-object v15, v1, Lorg/mozilla/javascript/JavaMembers;->staticFieldAndMethods:Ljava/util/Map;

    goto :goto_e

    .line 504
    :cond_10
    iput-object v15, v1, Lorg/mozilla/javascript/JavaMembers;->fieldAndMethods:Ljava/util/Map;

    .line 507
    :cond_11
    :goto_e
    invoke-interface {v15, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    invoke-interface {v12, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    nop

    .end local v3    # "fam":Lorg/mozilla/javascript/FieldAndMethods;
    .end local v14    # "method":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v15    # "fmht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/FieldAndMethods;>;"
    goto :goto_f

    :cond_12
    instance-of v3, v13, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_14

    .line 510
    move-object v3, v13

    check-cast v3, Ljava/lang/reflect/Field;

    .line 517
    .local v3, "oldField":Ljava/lang/reflect/Field;
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v14

    if-eqz v14, :cond_13

    .line 518
    invoke-interface {v12, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    .end local v3    # "oldField":Ljava/lang/reflect/Field;
    :cond_13
    goto :goto_f

    .line 522
    :cond_14
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 532
    .end local v0    # "isStatic":Z
    .end local v12    # "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v13    # "member":Ljava/lang/Object;
    :goto_f
    goto :goto_10

    .line 524
    :catch_0
    move-exception v0

    .line 526
    .local v0, "e":Ljava/lang/SecurityException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Could not access field "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, " of class "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v12, v1, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    .line 530
    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, " due to lack of privileges."

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 526
    invoke-static {v3}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 485
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v9    # "field":Ljava/lang/reflect/Field;
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "mods":I
    :goto_10
    add-int/lit8 v8, v8, 0x1

    move/from16 v3, p3

    goto/16 :goto_b

    .line 537
    :cond_15
    const/4 v0, 0x0

    .local v0, "tableCursor":I
    :goto_11
    const/4 v3, 0x2

    if-eq v0, v3, :cond_28

    .line 538
    if-nez v0, :cond_16

    const/4 v7, 0x1

    goto :goto_12

    :cond_16
    const/4 v7, 0x0

    .line 539
    .local v7, "isStatic":Z
    :goto_12
    if-eqz v7, :cond_17

    iget-object v8, v1, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_13

    :cond_17
    iget-object v8, v1, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 541
    .local v8, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_13
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 544
    .local v9, "toAdd":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/BeanProperty;>;"
    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_14
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_27

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 546
    .local v11, "name":Ljava/lang/String;
    const-string v12, "get"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    .line 547
    .local v13, "memberIsGetMethod":Z
    const-string v14, "set"

    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    .line 548
    .local v15, "memberIsSetMethod":Z
    const-string v3, "is"

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    .line 549
    .local v19, "memberIsIsMethod":Z
    if-nez v13, :cond_19

    if-nez v19, :cond_19

    if-eqz v15, :cond_18

    goto :goto_15

    :cond_18
    move-object/from16 v21, v5

    move-object/from16 v24, v10

    const/4 v2, 0x1

    goto/16 :goto_1c

    .line 551
    :cond_19
    :goto_15
    if-eqz v19, :cond_1a

    const/4 v2, 0x2

    goto :goto_16

    :cond_1a
    const/16 v20, 0x3

    move/from16 v2, v20

    :goto_16
    invoke-virtual {v11, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 552
    .local v2, "nameComponent":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v20

    if-nez v20, :cond_1b

    move-object/from16 v2, p2

    const/4 v3, 0x2

    goto :goto_14

    .line 555
    :cond_1b
    move-object/from16 v20, v2

    .line 556
    .local v20, "beanPropertyName":Ljava/lang/String;
    move-object/from16 v21, v5

    const/4 v5, 0x0

    .end local v5    # "fields":[Ljava/lang/reflect/Field;
    .local v21, "fields":[Ljava/lang/reflect/Field;
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v18

    .line 557
    .local v18, "ch0":C
    invoke-static/range {v18 .. v18}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v22

    if-eqz v22, :cond_1e

    .line 558
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1c

    .line 559
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v24, v10

    move-object/from16 v5, v20

    goto :goto_18

    .line 561
    :cond_1c
    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 562
    .local v5, "ch1":C
    invoke-static {v5}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v16

    if-nez v16, :cond_1d

    .line 563
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 564
    move/from16 v23, v5

    .end local v5    # "ch1":C
    .local v23, "ch1":C
    invoke-static/range {v18 .. v18}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v24, v10

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v5, v20

    goto :goto_18

    .line 562
    .end local v23    # "ch1":C
    .restart local v5    # "ch1":C
    :cond_1d
    move/from16 v23, v5

    move-object/from16 v24, v10

    .end local v5    # "ch1":C
    .restart local v23    # "ch1":C
    goto :goto_17

    .line 557
    .end local v23    # "ch1":C
    :cond_1e
    move-object/from16 v24, v10

    .line 571
    :goto_17
    move-object/from16 v5, v20

    .end local v20    # "beanPropertyName":Ljava/lang/String;
    .local v5, "beanPropertyName":Ljava/lang/String;
    :goto_18
    invoke-interface {v9, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    move-object/from16 v6, p1

    move-object/from16 v2, p2

    move-object/from16 v5, v21

    move-object/from16 v10, v24

    const/4 v3, 0x2

    goto/16 :goto_14

    .line 572
    :cond_1f
    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 573
    .local v6, "v":Ljava/lang/Object;
    if-eqz v6, :cond_21

    .line 575
    if-eqz v4, :cond_20

    instance-of v10, v6, Ljava/lang/reflect/Member;

    if-eqz v10, :cond_20

    move-object v10, v6

    check-cast v10, Ljava/lang/reflect/Member;

    .line 577
    invoke-interface {v10}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isPrivate(I)Z

    move-result v10

    if-nez v10, :cond_21

    .line 579
    move-object/from16 v6, p1

    move-object/from16 v2, p2

    move-object/from16 v5, v21

    move-object/from16 v10, v24

    const/4 v3, 0x2

    goto/16 :goto_14

    .line 575
    :cond_20
    move-object/from16 v6, p1

    move-object/from16 v2, p2

    move-object/from16 v5, v21

    move-object/from16 v10, v24

    const/4 v3, 0x2

    goto/16 :goto_14

    .line 585
    :cond_21
    const/4 v10, 0x0

    .line 586
    .local v10, "getter":Lorg/mozilla/javascript/MemberBox;
    invoke-static {v7, v8, v12, v2}, Lorg/mozilla/javascript/JavaMembers;->findGetter(ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/MemberBox;

    move-result-object v10

    .line 588
    if-nez v10, :cond_22

    .line 589
    invoke-static {v7, v8, v3, v2}, Lorg/mozilla/javascript/JavaMembers;->findGetter(ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/MemberBox;

    move-result-object v10

    .line 593
    :cond_22
    const/4 v3, 0x0

    .line 594
    .local v3, "setter":Lorg/mozilla/javascript/MemberBox;
    const/4 v12, 0x0

    .line 595
    .local v12, "setters":Lorg/mozilla/javascript/NativeJavaMethod;
    invoke-virtual {v14, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 597
    .local v14, "setterName":Ljava/lang/String;
    invoke-interface {v8, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_26

    .line 599
    move-object/from16 v20, v2

    .end local v2    # "nameComponent":Ljava/lang/String;
    .local v20, "nameComponent":Ljava/lang/String;
    invoke-interface {v8, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 600
    .local v2, "member":Ljava/lang/Object;
    move-object/from16 v23, v3

    .end local v3    # "setter":Lorg/mozilla/javascript/MemberBox;
    .local v23, "setter":Lorg/mozilla/javascript/MemberBox;
    instance-of v3, v2, Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v3, :cond_25

    .line 601
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/NativeJavaMethod;

    .line 602
    .local v3, "njmSet":Lorg/mozilla/javascript/NativeJavaMethod;
    if-eqz v10, :cond_23

    .line 605
    invoke-virtual {v10}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v25

    move-object/from16 v26, v2

    .end local v2    # "member":Ljava/lang/Object;
    .local v26, "member":Ljava/lang/Object;
    invoke-virtual/range {v25 .. v25}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    .line 606
    .local v2, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    move-object/from16 v25, v6

    .end local v6    # "v":Ljava/lang/Object;
    .local v25, "v":Ljava/lang/Object;
    iget-object v6, v3, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-static {v2, v6, v7}, Lorg/mozilla/javascript/JavaMembers;->extractSetMethod(Ljava/lang/Class;[Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;

    move-result-object v2

    .line 607
    .end local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    .local v2, "setter":Lorg/mozilla/javascript/MemberBox;
    goto :goto_19

    .line 609
    .end local v25    # "v":Ljava/lang/Object;
    .end local v26    # "member":Ljava/lang/Object;
    .local v2, "member":Ljava/lang/Object;
    .restart local v6    # "v":Ljava/lang/Object;
    .restart local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    :cond_23
    move-object/from16 v26, v2

    move-object/from16 v25, v6

    .end local v2    # "member":Ljava/lang/Object;
    .end local v6    # "v":Ljava/lang/Object;
    .restart local v25    # "v":Ljava/lang/Object;
    .restart local v26    # "member":Ljava/lang/Object;
    iget-object v2, v3, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    invoke-static {v2, v7}, Lorg/mozilla/javascript/JavaMembers;->extractSetMethod([Lorg/mozilla/javascript/MemberBox;Z)Lorg/mozilla/javascript/MemberBox;

    move-result-object v2

    .line 611
    .end local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    .local v2, "setter":Lorg/mozilla/javascript/MemberBox;
    :goto_19
    iget-object v6, v3, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    array-length v6, v6

    move-object/from16 v23, v2

    const/4 v2, 0x1

    .end local v2    # "setter":Lorg/mozilla/javascript/MemberBox;
    .restart local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    if-le v6, v2, :cond_24

    .line 612
    move-object v12, v3

    move-object/from16 v3, v23

    goto :goto_1b

    .line 611
    :cond_24
    move-object/from16 v3, v23

    goto :goto_1b

    .line 600
    .end local v3    # "njmSet":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v25    # "v":Ljava/lang/Object;
    .end local v26    # "member":Ljava/lang/Object;
    .local v2, "member":Ljava/lang/Object;
    .restart local v6    # "v":Ljava/lang/Object;
    :cond_25
    move-object/from16 v26, v2

    move-object/from16 v25, v6

    const/4 v2, 0x1

    .end local v2    # "member":Ljava/lang/Object;
    .end local v6    # "v":Ljava/lang/Object;
    .restart local v25    # "v":Ljava/lang/Object;
    .restart local v26    # "member":Ljava/lang/Object;
    goto :goto_1a

    .line 597
    .end local v20    # "nameComponent":Ljava/lang/String;
    .end local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    .end local v25    # "v":Ljava/lang/Object;
    .end local v26    # "member":Ljava/lang/Object;
    .local v2, "nameComponent":Ljava/lang/String;
    .local v3, "setter":Lorg/mozilla/javascript/MemberBox;
    .restart local v6    # "v":Ljava/lang/Object;
    :cond_26
    move-object/from16 v20, v2

    move-object/from16 v23, v3

    move-object/from16 v25, v6

    const/4 v2, 0x1

    .line 617
    .end local v2    # "nameComponent":Ljava/lang/String;
    .end local v3    # "setter":Lorg/mozilla/javascript/MemberBox;
    .end local v6    # "v":Ljava/lang/Object;
    .restart local v20    # "nameComponent":Ljava/lang/String;
    .restart local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    .restart local v25    # "v":Ljava/lang/Object;
    :goto_1a
    move-object/from16 v3, v23

    .end local v23    # "setter":Lorg/mozilla/javascript/MemberBox;
    .restart local v3    # "setter":Lorg/mozilla/javascript/MemberBox;
    :goto_1b
    new-instance v6, Lorg/mozilla/javascript/BeanProperty;

    invoke-direct {v6, v10, v3, v12}, Lorg/mozilla/javascript/BeanProperty;-><init>(Lorg/mozilla/javascript/MemberBox;Lorg/mozilla/javascript/MemberBox;Lorg/mozilla/javascript/NativeJavaMethod;)V

    .line 618
    .local v6, "bp":Lorg/mozilla/javascript/BeanProperty;
    invoke-interface {v9, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    .end local v3    # "setter":Lorg/mozilla/javascript/MemberBox;
    .end local v5    # "beanPropertyName":Ljava/lang/String;
    .end local v6    # "bp":Lorg/mozilla/javascript/BeanProperty;
    .end local v10    # "getter":Lorg/mozilla/javascript/MemberBox;
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "setters":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v13    # "memberIsGetMethod":Z
    .end local v14    # "setterName":Ljava/lang/String;
    .end local v15    # "memberIsSetMethod":Z
    .end local v18    # "ch0":C
    .end local v19    # "memberIsIsMethod":Z
    .end local v20    # "nameComponent":Ljava/lang/String;
    .end local v25    # "v":Ljava/lang/Object;
    :goto_1c
    move-object/from16 v6, p1

    move-object/from16 v2, p2

    move-object/from16 v5, v21

    move-object/from16 v10, v24

    const/4 v3, 0x2

    goto/16 :goto_14

    .line 623
    .end local v21    # "fields":[Ljava/lang/reflect/Field;
    .local v5, "fields":[Ljava/lang/reflect/Field;
    :cond_27
    move-object/from16 v21, v5

    const/4 v2, 0x1

    .end local v5    # "fields":[Ljava/lang/reflect/Field;
    .restart local v21    # "fields":[Ljava/lang/reflect/Field;
    invoke-interface {v8, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 537
    .end local v7    # "isStatic":Z
    .end local v8    # "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v9    # "toAdd":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/BeanProperty;>;"
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v6, p1

    move-object/from16 v2, p2

    goto/16 :goto_11

    .end local v21    # "fields":[Ljava/lang/reflect/Field;
    .restart local v5    # "fields":[Ljava/lang/reflect/Field;
    :cond_28
    move-object/from16 v21, v5

    .line 627
    .end local v0    # "tableCursor":I
    .end local v5    # "fields":[Ljava/lang/reflect/Field;
    .restart local v21    # "fields":[Ljava/lang/reflect/Field;
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/JavaMembers;->getAccessibleConstructors(Z)[Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 628
    .local v0, "constructors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    array-length v2, v0

    new-array v2, v2, [Lorg/mozilla/javascript/MemberBox;

    .line 629
    .local v2, "ctorMembers":[Lorg/mozilla/javascript/MemberBox;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    array-length v5, v0

    if-eq v3, v5, :cond_29

    .line 630
    new-instance v5, Lorg/mozilla/javascript/MemberBox;

    aget-object v6, v0, v3

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Constructor;)V

    aput-object v5, v2, v3

    .line 629
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 632
    .end local v3    # "i":I
    :cond_29
    new-instance v3, Lorg/mozilla/javascript/NativeJavaMethod;

    iget-object v5, v1, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v2, v5}, Lorg/mozilla/javascript/NativeJavaMethod;-><init>([Lorg/mozilla/javascript/MemberBox;Ljava/lang/String;)V

    iput-object v3, v1, Lorg/mozilla/javascript/JavaMembers;->ctors:Lorg/mozilla/javascript/NativeJavaMethod;

    .line 633
    return-void
.end method

.method static registerMethod(Ljava/util/Map;Ljava/lang/reflect/Method;)V
    .locals 2
    .param p1, "method"    # Ljava/lang/reflect/Method;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/JavaMembers$MethodSignature;",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Ljava/lang/reflect/Method;",
            ")V"
        }
    .end annotation

    .line 388
    .local p0, "map":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaMembers$MethodSignature;Ljava/lang/reflect/Method;>;"
    new-instance v0, Lorg/mozilla/javascript/JavaMembers$MethodSignature;

    invoke-direct {v0, p1}, Lorg/mozilla/javascript/JavaMembers$MethodSignature;-><init>(Ljava/lang/reflect/Method;)V

    .line 390
    .local v0, "sig":Lorg/mozilla/javascript/JavaMembers$MethodSignature;
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 391
    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    :cond_0
    return-void
.end method


# virtual methods
.method discoverPublicMethods(Ljava/lang/Class;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/JavaMembers$MethodSignature;",
            "Ljava/lang/reflect/Method;",
            ">;)V"
        }
    .end annotation

    .line 381
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "map":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaMembers$MethodSignature;Ljava/lang/reflect/Method;>;"
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 382
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 383
    .local v3, "method":Ljava/lang/reflect/Method;
    invoke-static {p2, v3}, Lorg/mozilla/javascript/JavaMembers;->registerMethod(Ljava/util/Map;Ljava/lang/reflect/Method;)V

    .line 382
    .end local v3    # "method":Ljava/lang/reflect/Method;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 385
    :cond_0
    return-void
.end method

.method get(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 6
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "javaObject"    # Ljava/lang/Object;
    .param p4, "isStatic"    # Z

    .line 80
    if-eqz p4, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 81
    .local v0, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 82
    .local v1, "member":Ljava/lang/Object;
    if-nez p4, :cond_1

    if-nez v1, :cond_1

    .line 84
    iget-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 86
    :cond_1
    if-nez v1, :cond_2

    .line 87
    nop

    .line 88
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/JavaMembers;->getExplicitFunction(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    .line 91
    if-nez v1, :cond_2

    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v2

    .line 93
    :cond_2
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_3

    .line 94
    return-object v1

    .line 96
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v2

    .line 100
    .local v2, "cx":Lorg/mozilla/javascript/Context;
    :try_start_0
    instance-of v3, v1, Lorg/mozilla/javascript/BeanProperty;

    if-eqz v3, :cond_5

    .line 101
    move-object v3, v1

    check-cast v3, Lorg/mozilla/javascript/BeanProperty;

    .line 102
    .local v3, "bp":Lorg/mozilla/javascript/BeanProperty;
    iget-object v4, v3, Lorg/mozilla/javascript/BeanProperty;->getter:Lorg/mozilla/javascript/MemberBox;

    if-nez v4, :cond_4

    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v4

    .line 103
    :cond_4
    iget-object v4, v3, Lorg/mozilla/javascript/BeanProperty;->getter:Lorg/mozilla/javascript/MemberBox;

    sget-object v5, Lorg/mozilla/javascript/Context;->emptyArgs:[Ljava/lang/Object;

    invoke-virtual {v4, p3, v5}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 104
    .local v4, "rval":Ljava/lang/Object;
    iget-object v5, v3, Lorg/mozilla/javascript/BeanProperty;->getter:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v5}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v5

    move-object v3, v5

    .line 105
    .local v3, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_2

    .line 106
    .end local v3    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "rval":Ljava/lang/Object;
    :cond_5
    move-object v3, v1

    check-cast v3, Ljava/lang/reflect/Field;

    .line 107
    .local v3, "field":Ljava/lang/reflect/Field;
    if-eqz p4, :cond_6

    const/4 v4, 0x0

    goto :goto_1

    :cond_6
    move-object v4, p3

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 108
    .restart local v4    # "rval":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v5

    .line 112
    .local v3, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2
    nop

    .line 114
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p1

    .line 115
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v5

    invoke-virtual {v5, v2, p1, v4, v3}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 110
    .end local v3    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "rval":Ljava/lang/Object;
    :catch_0
    move-exception v3

    .line 111
    .local v3, "ex":Ljava/lang/Exception;
    invoke-static {v3}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4
.end method

.method getFieldAndMethodsObjects(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Ljava/util/Map;
    .locals 8
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "javaObject"    # Ljava/lang/Object;
    .param p3, "isStatic"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/FieldAndMethods;",
            ">;"
        }
    .end annotation

    .line 765
    if-eqz p3, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticFieldAndMethods:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->fieldAndMethods:Ljava/util/Map;

    .line 766
    .local v0, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/FieldAndMethods;>;"
    :goto_0
    if-nez v0, :cond_1

    const/4 v1, 0x0

    return-object v1

    .line 767
    :cond_1
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    .line 768
    .local v1, "len":I
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 769
    .local v2, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/FieldAndMethods;>;"
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/FieldAndMethods;

    .line 770
    .local v4, "fam":Lorg/mozilla/javascript/FieldAndMethods;
    new-instance v5, Lorg/mozilla/javascript/FieldAndMethods;

    iget-object v6, v4, Lorg/mozilla/javascript/FieldAndMethods;->methods:[Lorg/mozilla/javascript/MemberBox;

    iget-object v7, v4, Lorg/mozilla/javascript/FieldAndMethods;->field:Ljava/lang/reflect/Field;

    invoke-direct {v5, p1, v6, v7}, Lorg/mozilla/javascript/FieldAndMethods;-><init>(Lorg/mozilla/javascript/Scriptable;[Lorg/mozilla/javascript/MemberBox;Ljava/lang/reflect/Field;)V

    .line 771
    .local v5, "famNew":Lorg/mozilla/javascript/FieldAndMethods;
    iput-object p2, v5, Lorg/mozilla/javascript/FieldAndMethods;->javaObject:Ljava/lang/Object;

    .line 772
    iget-object v6, v4, Lorg/mozilla/javascript/FieldAndMethods;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 773
    .end local v4    # "fam":Lorg/mozilla/javascript/FieldAndMethods;
    .end local v5    # "famNew":Lorg/mozilla/javascript/FieldAndMethods;
    goto :goto_1

    .line 774
    :cond_2
    return-object v2
.end method

.method getIds(Z)[Ljava/lang/Object;
    .locals 3
    .param p1, "isStatic"    # Z

    .line 183
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 184
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method has(Ljava/lang/String;Z)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isStatic"    # Z

    .line 71
    if-eqz p2, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 72
    .local v0, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 73
    .local v1, "obj":Ljava/lang/Object;
    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 74
    return v2

    .line 76
    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/JavaMembers;->findExplicitFunction(Ljava/lang/String;Z)Lorg/mozilla/javascript/MemberBox;

    move-result-object v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method put(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Z)V
    .locals 7
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "javaObject"    # Ljava/lang/Object;
    .param p4, "value"    # Ljava/lang/Object;
    .param p5, "isStatic"    # Z

    .line 119
    if-eqz p5, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->members:Ljava/util/Map;

    .line 120
    .local v0, "ht":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 121
    .local v1, "member":Ljava/lang/Object;
    if-nez p5, :cond_1

    if-nez v1, :cond_1

    .line 123
    iget-object v2, p0, Lorg/mozilla/javascript/JavaMembers;->staticMembers:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 125
    :cond_1
    if-eqz v1, :cond_a

    .line 126
    instance-of v2, v1, Lorg/mozilla/javascript/FieldAndMethods;

    if-eqz v2, :cond_2

    .line 127
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/FieldAndMethods;

    .line 128
    .local v2, "fam":Lorg/mozilla/javascript/FieldAndMethods;
    iget-object v1, v2, Lorg/mozilla/javascript/FieldAndMethods;->field:Ljava/lang/reflect/Field;

    .line 132
    .end local v2    # "fam":Lorg/mozilla/javascript/FieldAndMethods;
    :cond_2
    instance-of v2, v1, Lorg/mozilla/javascript/BeanProperty;

    if-eqz v2, :cond_6

    .line 133
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/BeanProperty;

    .line 134
    .local v2, "bp":Lorg/mozilla/javascript/BeanProperty;
    iget-object v3, v2, Lorg/mozilla/javascript/BeanProperty;->setter:Lorg/mozilla/javascript/MemberBox;

    if-eqz v3, :cond_5

    .line 140
    iget-object v3, v2, Lorg/mozilla/javascript/BeanProperty;->setters:Lorg/mozilla/javascript/NativeJavaMethod;

    if-eqz v3, :cond_4

    if-nez p4, :cond_3

    goto :goto_1

    .line 149
    :cond_3
    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object v3

    .line 150
    .local v3, "args":[Ljava/lang/Object;
    iget-object v4, v2, Lorg/mozilla/javascript/BeanProperty;->setters:Lorg/mozilla/javascript/NativeJavaMethod;

    .line 151
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v5

    .line 152
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 150
    invoke-virtual {v4, v5, v6, p1, v3}, Lorg/mozilla/javascript/NativeJavaMethod;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 141
    .end local v3    # "args":[Ljava/lang/Object;
    :cond_4
    :goto_1
    iget-object v3, v2, Lorg/mozilla/javascript/BeanProperty;->setter:Lorg/mozilla/javascript/MemberBox;

    iget-object v3, v3, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 142
    .local v3, "setType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p4, v3}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 144
    .local v4, "args":[Ljava/lang/Object;
    :try_start_0
    iget-object v5, v2, Lorg/mozilla/javascript/BeanProperty;->setter:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v5, p3, v4}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    nop

    .line 148
    .end local v3    # "setType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "args":[Ljava/lang/Object;
    nop

    .line 156
    .end local v2    # "bp":Lorg/mozilla/javascript/BeanProperty;
    :goto_2
    goto :goto_4

    .line 145
    .restart local v2    # "bp":Lorg/mozilla/javascript/BeanProperty;
    .restart local v3    # "setType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v4    # "args":[Ljava/lang/Object;
    :catch_0
    move-exception v5

    .line 146
    .local v5, "ex":Ljava/lang/Exception;
    invoke-static {v5}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 135
    .end local v3    # "setType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "args":[Ljava/lang/Object;
    .end local v5    # "ex":Ljava/lang/Exception;
    :cond_5
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/JavaMembers;->reportMemberNotFound(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 157
    .end local v2    # "bp":Lorg/mozilla/javascript/BeanProperty;
    :cond_6
    instance-of v2, v1, Ljava/lang/reflect/Field;

    if-nez v2, :cond_8

    .line 158
    if-nez v1, :cond_7

    const-string v2, "msg.java.internal.private"

    goto :goto_3

    :cond_7
    const-string v2, "msg.java.method.assign"

    .line 160
    .local v2, "str":Ljava/lang/String;
    :goto_3
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v3

    throw v3

    .line 162
    .end local v2    # "str":Ljava/lang/String;
    :cond_8
    move-object v2, v1

    check-cast v2, Ljava/lang/reflect/Field;

    .line 163
    .local v2, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-static {p4, v3}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    .line 165
    .local v3, "javaValue":Ljava/lang/Object;
    :try_start_1
    invoke-virtual {v2, p3, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 178
    nop

    .line 180
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .end local v3    # "javaValue":Ljava/lang/Object;
    :goto_4
    return-void

    .line 172
    .restart local v2    # "field":Ljava/lang/reflect/Field;
    .restart local v3    # "javaValue":Ljava/lang/Object;
    :catch_1
    move-exception v4

    .line 173
    .local v4, "argEx":Ljava/lang/IllegalArgumentException;
    nop

    .line 175
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    .line 177
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v2, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 173
    const-string v6, "msg.java.internal.field.type"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    throw v5

    .line 166
    .end local v4    # "argEx":Ljava/lang/IllegalArgumentException;
    :catch_2
    move-exception v4

    .line 167
    .local v4, "accessEx":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    and-int/lit8 v5, v5, 0x10

    if-eqz v5, :cond_9

    .line 169
    return-void

    .line 171
    :cond_9
    invoke-static {v4}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 125
    .end local v2    # "field":Ljava/lang/reflect/Field;
    .end local v3    # "javaValue":Ljava/lang/Object;
    .end local v4    # "accessEx":Ljava/lang/IllegalAccessException;
    :cond_a
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/JavaMembers;->reportMemberNotFound(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method reportMemberNotFound(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 2
    .param p1, "memberName"    # Ljava/lang/String;

    .line 860
    iget-object v0, p0, Lorg/mozilla/javascript/JavaMembers;->cl:Ljava/lang/Class;

    .line 861
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    .line 860
    const-string v1, "msg.java.member.not.found"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    return-object v0
.end method
