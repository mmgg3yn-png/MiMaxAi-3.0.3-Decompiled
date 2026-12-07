.class public abstract Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;
.super Ljava/lang/Object;
.source "CachingModuleScriptProviderBase.java"

# interfaces
.implements Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    }
.end annotation


# static fields
.field private static final loadConcurrencyLevel:I

.field private static final loadLockCount:I

.field private static final loadLockMask:I

.field private static final loadLockShift:I

.field private static final serialVersionUID:J = -0x1L


# instance fields
.field private final loadLocks:[Ljava/lang/Object;

.field private final moduleSourceProvider:Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    sput v0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadConcurrencyLevel:I

    .line 35
    const/4 v0, 0x0

    .line 36
    .local v0, "sshift":I
    const/4 v1, 0x1

    .line 37
    .local v1, "ssize":I
    :goto_0
    sget v2, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadConcurrencyLevel:I

    if-ge v1, v2, :cond_0

    .line 38
    add-int/lit8 v0, v0, 0x1

    .line 39
    shl-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 41
    :cond_0
    rsub-int/lit8 v2, v0, 0x20

    sput v2, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockShift:I

    .line 42
    add-int/lit8 v2, v1, -0x1

    sput v2, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockMask:I

    .line 43
    sput v1, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockCount:I

    .line 44
    .end local v0    # "sshift":I
    .end local v1    # "ssize":I
    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;)V
    .locals 3
    .param p1, "moduleSourceProvider"    # Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    sget v0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockCount:I

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLocks:[Ljava/lang/Object;

    .line 49
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLocks:[Ljava/lang/Object;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 50
    iget-object v1, p0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLocks:[Ljava/lang/Object;

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    aput-object v2, v1, v0

    .line 49
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 62
    .end local v0    # "i":I
    :cond_0
    iput-object p1, p0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->moduleSourceProvider:Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;

    .line 63
    return-void
.end method

.method private static equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1
    .param p0, "o1"    # Ljava/lang/Object;
    .param p1, "o2"    # Ljava/lang/Object;

    .line 171
    if-nez p0, :cond_1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    return v0
.end method

.method protected static getConcurrencyLevel()I
    .locals 1

    .line 180
    sget v0, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockCount:I

    return v0
.end method

.method private static getValidator(Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;)Ljava/lang/Object;
    .locals 1
    .param p0, "cachedModule"    # Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;

    .line 167
    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;->getValidator()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0
.end method


# virtual methods
.method protected abstract getLoadedModule(Ljava/lang/String;)Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
.end method

.method public getModuleScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/net/URI;Ljava/net/URI;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    .locals 17
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "moduleId"    # Ljava/lang/String;
    .param p3, "moduleUri"    # Ljava/net/URI;
    .param p4, "baseUri"    # Ljava/net/URI;
    .param p5, "paths"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->getLoadedModule(Ljava/lang/String;)Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;

    move-result-object v4

    .line 70
    .local v4, "cachedModule1":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    invoke-static {v4}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->getValidator(Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;)Ljava/lang/Object;

    move-result-object v5

    .line 71
    .local v5, "validator1":Ljava/lang/Object;
    if-nez v3, :cond_0

    iget-object v0, v1, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->moduleSourceProvider:Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;

    .line 73
    move-object/from16 v6, p5

    invoke-interface {v0, v2, v6, v5}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;->loadSource(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;

    move-result-object v0

    move-object/from16 v7, p4

    goto :goto_0

    :cond_0
    move-object/from16 v6, p5

    iget-object v0, v1, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->moduleSourceProvider:Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;

    .line 74
    move-object/from16 v7, p4

    invoke-interface {v0, v3, v7, v5}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;->loadSource(Ljava/net/URI;Ljava/net/URI;Ljava/lang/Object;)Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;

    move-result-object v0

    :goto_0
    move-object v8, v0

    .line 75
    .local v8, "moduleSource":Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;
    sget-object v0, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSourceProvider;->NOT_MODIFIED:Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;

    if-ne v8, v0, :cond_1

    .line 76
    invoke-virtual {v4}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;->getModule()Lorg/mozilla/javascript/commonjs/module/ModuleScript;

    move-result-object v0

    return-object v0

    .line 78
    :cond_1
    if-nez v8, :cond_2

    .line 79
    const/4 v0, 0x0

    return-object v0

    .line 81
    :cond_2
    invoke-virtual {v8}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;->getReader()Ljava/io/Reader;

    move-result-object v9

    .line 82
    .local v9, "reader":Ljava/io/Reader;
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    move v10, v0

    .line 83
    .local v10, "idHash":I
    iget-object v0, v1, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLocks:[Ljava/lang/Object;

    sget v11, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockShift:I

    ushr-int v11, v10, v11

    sget v12, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->loadLockMask:I

    and-int/2addr v11, v12

    aget-object v11, v0, v11

    monitor-enter v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 84
    :try_start_1
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->getLoadedModule(Ljava/lang/String;)Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;

    move-result-object v0

    .line 85
    .local v0, "cachedModule2":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    if-eqz v0, :cond_4

    .line 86
    invoke-static {v0}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->getValidator(Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v5, v12}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 87
    invoke-virtual {v0}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;->getModule()Lorg/mozilla/javascript/commonjs/module/ModuleScript;

    move-result-object v12

    monitor-exit v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/io/Reader;->close()V

    .line 87
    :cond_3
    return-object v12

    .line 90
    :cond_4
    :try_start_2
    invoke-virtual {v8}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;->getUri()Ljava/net/URI;

    move-result-object v12

    .line 91
    .local v12, "sourceUri":Ljava/net/URI;
    new-instance v13, Lorg/mozilla/javascript/commonjs/module/ModuleScript;

    .line 95
    invoke-virtual {v12}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v14

    .line 97
    invoke-virtual {v8}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;->getSecurityDomain()Ljava/lang/Object;

    move-result-object v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 93
    move-object/from16 v16, v0

    .end local v0    # "cachedModule2":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    .local v16, "cachedModule2":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    const/4 v0, 0x1

    move-object/from16 v3, p1

    :try_start_3
    invoke-virtual {v3, v9, v14, v0, v15}, Lorg/mozilla/javascript/Context;->compileReader(Ljava/io/Reader;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v0

    .line 99
    invoke-virtual {v8}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;->getBase()Ljava/net/URI;

    move-result-object v14

    invoke-direct {v13, v0, v12, v14}, Lorg/mozilla/javascript/commonjs/module/ModuleScript;-><init>(Lorg/mozilla/javascript/Script;Ljava/net/URI;Ljava/net/URI;)V

    move-object v0, v13

    .line 100
    .local v0, "moduleScript":Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    invoke-virtual {v8}, Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;->getValidator()Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v1, v2, v0, v13}, Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase;->putLoadedModule(Ljava/lang/String;Lorg/mozilla/javascript/commonjs/module/ModuleScript;Ljava/lang/Object;)V

    .line 101
    monitor-exit v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 103
    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/io/Reader;->close()V

    .line 101
    :cond_5
    return-object v0

    .line 102
    .end local v0    # "moduleScript":Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    .end local v12    # "sourceUri":Ljava/net/URI;
    .end local v16    # "cachedModule2":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    :catchall_0
    move-exception v0

    move-object/from16 v3, p1

    :goto_1
    :try_start_4
    monitor-exit v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v4    # "cachedModule1":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    .end local v5    # "validator1":Ljava/lang/Object;
    .end local v8    # "moduleSource":Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;
    .end local v9    # "reader":Ljava/io/Reader;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "moduleId":Ljava/lang/String;
    .end local p3    # "moduleUri":Ljava/net/URI;
    .end local p4    # "baseUri":Ljava/net/URI;
    .end local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 81
    .end local v10    # "idHash":I
    .restart local v4    # "cachedModule1":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    .restart local v5    # "validator1":Ljava/lang/Object;
    .restart local v8    # "moduleSource":Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;
    .restart local v9    # "reader":Ljava/io/Reader;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "moduleId":Ljava/lang/String;
    .restart local p3    # "moduleUri":Ljava/net/URI;
    .restart local p4    # "baseUri":Ljava/net/URI;
    .restart local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    :catchall_1
    move-exception v0

    goto :goto_2

    .line 102
    .restart local v10    # "idHash":I
    :catchall_2
    move-exception v0

    goto :goto_1

    .line 81
    .end local v10    # "idHash":I
    :catchall_3
    move-exception v0

    move-object/from16 v3, p1

    :goto_2
    move-object v10, v0

    .end local v4    # "cachedModule1":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    .end local v5    # "validator1":Ljava/lang/Object;
    .end local v8    # "moduleSource":Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;
    .end local v9    # "reader":Ljava/io/Reader;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "moduleId":Ljava/lang/String;
    .end local p3    # "moduleUri":Ljava/net/URI;
    .end local p4    # "baseUri":Ljava/net/URI;
    .end local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    :try_start_6
    throw v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 103
    .restart local v4    # "cachedModule1":Lorg/mozilla/javascript/commonjs/module/provider/CachingModuleScriptProviderBase$CachedModuleScript;
    .restart local v5    # "validator1":Ljava/lang/Object;
    .restart local v8    # "moduleSource":Lorg/mozilla/javascript/commonjs/module/provider/ModuleSource;
    .restart local v9    # "reader":Ljava/io/Reader;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "moduleId":Ljava/lang/String;
    .restart local p3    # "moduleUri":Ljava/net/URI;
    .restart local p4    # "baseUri":Ljava/net/URI;
    .restart local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    :catchall_4
    move-exception v0

    move-object v11, v0

    if-eqz v9, :cond_6

    :try_start_7
    invoke-virtual {v9}, Ljava/io/Reader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v0

    move-object v12, v0

    invoke-virtual {v10, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v11
.end method

.method protected abstract putLoadedModule(Ljava/lang/String;Lorg/mozilla/javascript/commonjs/module/ModuleScript;Ljava/lang/Object;)V
.end method
