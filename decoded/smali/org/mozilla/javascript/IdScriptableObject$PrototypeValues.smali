.class final Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;
.super Ljava/lang/Object;
.source "IdScriptableObject.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/IdScriptableObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PrototypeValues"
.end annotation


# static fields
.field private static final NAME_SLOT:I = 0x1

.field private static final SLOT_SPAN:I = 0x2

.field private static final serialVersionUID:J = 0x2a2b6fc82e6217a3L


# instance fields
.field private attributeArray:[S

.field private constructor:Lorg/mozilla/javascript/IdFunctionObject;

.field private constructorAttrs:S

.field constructorId:I

.field private maxId:I

.field private obj:Lorg/mozilla/javascript/IdScriptableObject;

.field private valueArray:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/IdScriptableObject;I)V
    .locals 1
    .param p1, "obj"    # Lorg/mozilla/javascript/IdScriptableObject;
    .param p2, "maxId"    # I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    if-eqz p1, :cond_1

    .line 50
    const/4 v0, 0x1

    if-lt p2, v0, :cond_0

    .line 51
    iput-object p1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    .line 52
    iput p2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    .line 53
    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 49
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private ensureId(I)Ljava/lang/Object;
    .locals 7
    .param p1, "id"    # I

    .line 272
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    .line 273
    .local v0, "array":[Ljava/lang/Object;
    if-nez v0, :cond_1

    .line 274
    monitor-enter p0

    .line 275
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    move-object v0, v1

    .line 276
    if-nez v0, :cond_0

    .line 277
    iget v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    move-object v0, v1

    .line 278
    iput-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    .line 279
    iget v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    new-array v1, v1, [S

    iput-object v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    .line 281
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 283
    :cond_1
    :goto_0
    add-int/lit8 v1, p1, -0x1

    mul-int/lit8 v1, v1, 0x2

    .line 284
    .local v1, "valueSlot":I
    aget-object v2, v0, v1

    .line 285
    .local v2, "value":Ljava/lang/Object;
    if-nez v2, :cond_4

    .line 286
    iget v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    if-ne p1, v3, :cond_2

    .line 287
    iget v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    const-string v4, "constructor"

    iget-object v5, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    iget-short v6, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorAttrs:S

    invoke-direct {p0, v3, v4, v5, v6}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->initSlot(ILjava/lang/Object;Ljava/lang/Object;I)V

    .line 288
    const/4 v3, 0x0

    iput-object v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    goto :goto_1

    .line 290
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/IdScriptableObject;->initPrototypeId(I)V

    .line 292
    :goto_1
    aget-object v2, v0, v1

    .line 293
    if-eqz v2, :cond_3

    goto :goto_2

    .line 294
    :cond_3
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    .line 295
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".initPrototypeId(int id) did not initialize id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 301
    :cond_4
    :goto_2
    return-object v2
.end method

.method private initSlot(ILjava/lang/Object;Ljava/lang/Object;I)V
    .locals 6
    .param p1, "id"    # I
    .param p2, "name"    # Ljava/lang/Object;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "attributes"    # I

    .line 100
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    .line 101
    .local v0, "array":[Ljava/lang/Object;
    if-eqz v0, :cond_3

    .line 103
    if-nez p3, :cond_0

    .line 104
    sget-object p3, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    move-object v1, p3

    goto :goto_0

    .line 103
    :cond_0
    move-object v1, p3

    .line 106
    .end local p3    # "value":Ljava/lang/Object;
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    add-int/lit8 p3, p1, -0x1

    mul-int/lit8 v2, p3, 0x2

    .line 107
    .local v2, "index":I
    monitor-enter p0

    .line 108
    :try_start_0
    aget-object p3, v0, v2

    .line 109
    .local p3, "value2":Ljava/lang/Object;
    if-nez p3, :cond_1

    .line 110
    aput-object v1, v0, v2

    .line 111
    add-int/lit8 v3, v2, 0x1

    aput-object p2, v0, v3

    .line 112
    iget-object v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v4, p1, -0x1

    int-to-short v5, p4

    aput-short v5, v3, v4

    goto :goto_1

    .line 114
    :cond_1
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 116
    .end local p3    # "value2":Ljava/lang/Object;
    :goto_1
    monitor-exit p0

    .line 117
    return-void

    .line 114
    .restart local p3    # "value2":Ljava/lang/Object;
    :cond_2
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3}, Ljava/lang/IllegalStateException;-><init>()V

    .end local v0    # "array":[Ljava/lang/Object;
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "index":I
    .end local p1    # "id":I
    .end local p2    # "name":Ljava/lang/Object;
    .end local p4    # "attributes":I
    throw v3

    .line 116
    .end local p3    # "value2":Ljava/lang/Object;
    .restart local v0    # "array":[Ljava/lang/Object;
    .restart local v1    # "value":Ljava/lang/Object;
    .restart local v2    # "index":I
    .restart local p1    # "id":I
    .restart local p2    # "name":Ljava/lang/Object;
    .restart local p4    # "attributes":I
    :catchall_0
    move-exception p3

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p3

    .line 101
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "index":I
    .local p3, "value":Ljava/lang/Object;
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1
.end method


# virtual methods
.method final createPrecachedConstructor()Lorg/mozilla/javascript/IdFunctionObject;
    .locals 3

    .line 120
    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    if-nez v0, :cond_2

    .line 121
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    const-string v1, "constructor"

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/IdScriptableObject;->findPrototypeId(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    .line 122
    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    if-eqz v0, :cond_1

    .line 125
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    iget v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/IdScriptableObject;->initPrototypeId(I)V

    .line 126
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    iget-object v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v1}, Lorg/mozilla/javascript/IdScriptableObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/IdFunctionObject;->initFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V

    .line 134
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    iget-object v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/IdFunctionObject;->markAsConstructor(Lorg/mozilla/javascript/Scriptable;)V

    .line 135
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    return-object v0

    .line 127
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    .line 128
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".initPrototypeId() did not initialize id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No id for constructor property"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 120
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method final delete(I)V
    .locals 6
    .param p1, "id"    # I

    .line 197
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    .line 198
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v1, p1, -0x1

    aget-short v0, v0, v1

    .line 200
    .local v0, "attr":I
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_1

    .line 201
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    .line 202
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v2

    if-nez v2, :cond_0

    .line 208
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    goto :goto_0

    .line 203
    .restart local v1    # "cx":Lorg/mozilla/javascript/Context;
    :cond_0
    add-int/lit8 v2, p1, -0x1

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    .line 204
    .local v2, "nameSlot":I
    iget-object v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    aget-object v3, v3, v2

    check-cast v3, Ljava/lang/String;

    .line 205
    .local v3, "name":Ljava/lang/String;
    const-string v4, "msg.delete.property.with.configurable.false"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 209
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .end local v2    # "nameSlot":I
    .end local v3    # "name":Ljava/lang/String;
    :cond_1
    add-int/lit8 v1, p1, -0x1

    mul-int/lit8 v1, v1, 0x2

    .line 210
    .local v1, "valueSlot":I
    monitor-enter p0

    .line 211
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    aput-object v3, v2, v1

    .line 212
    iget-object v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    aput-short v4, v2, v3

    .line 213
    monitor-exit p0

    .line 215
    .end local v1    # "valueSlot":I
    :goto_0
    return-void

    .line 213
    .restart local v1    # "valueSlot":I
    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method final findId(Ljava/lang/String;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 139
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findPrototypeId(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method final findId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 143
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findPrototypeId(Lorg/mozilla/javascript/Symbol;)I

    move-result v0

    return v0
.end method

.method final get(I)Ljava/lang/Object;
    .locals 2
    .param p1, "id"    # I

    .line 162
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    move-result-object v0

    .line 163
    .local v0, "value":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_0

    .line 164
    const/4 v0, 0x0

    .line 166
    :cond_0
    return-object v0
.end method

.method final getAttributes(I)I
    .locals 2
    .param p1, "id"    # I

    .line 218
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    .line 219
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v1, p1, -0x1

    aget-short v0, v0, v1

    return v0
.end method

.method final getMaxId()I
    .locals 1

    .line 56
    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    return v0
.end method

.method final getNames(ZZ[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 8
    .param p1, "getAll"    # Z
    .param p2, "getSymbols"    # Z
    .param p3, "extraEntries"    # [Ljava/lang/Object;

    .line 231
    const/4 v0, 0x0

    .line 232
    .local v0, "names":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 233
    .local v1, "count":I
    const/4 v2, 0x1

    .local v2, "id":I
    :goto_0
    iget v3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    if-gt v2, v3, :cond_5

    .line 234
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    move-result-object v3

    .line 235
    .local v3, "value":Ljava/lang/Object;
    if-nez p1, :cond_0

    iget-object v4, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v5, v2, -0x1

    aget-short v4, v4, v5

    and-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_4

    .line 236
    :cond_0
    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v3, v4, :cond_4

    .line 237
    add-int/lit8 v4, v2, -0x1

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    .line 238
    .local v4, "nameSlot":I
    iget-object v5, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    aget-object v5, v5, v4

    .line 239
    .local v5, "name":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_2

    .line 240
    if-nez v0, :cond_1

    .line 241
    iget v6, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    new-array v0, v6, [Ljava/lang/Object;

    .line 243
    :cond_1
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "count":I
    .local v6, "count":I
    aput-object v5, v0, v1

    move v1, v6

    goto :goto_1

    .line 244
    .end local v6    # "count":I
    .restart local v1    # "count":I
    :cond_2
    if-eqz p2, :cond_4

    instance-of v6, v5, Lorg/mozilla/javascript/Symbol;

    if-eqz v6, :cond_4

    .line 245
    if-nez v0, :cond_3

    .line 246
    iget v6, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    new-array v0, v6, [Ljava/lang/Object;

    .line 248
    :cond_3
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "count":I
    .restart local v6    # "count":I
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    move v1, v6

    .line 233
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "nameSlot":I
    .end local v5    # "name":Ljava/lang/Object;
    .end local v6    # "count":I
    .restart local v1    # "count":I
    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 253
    .end local v2    # "id":I
    :cond_5
    if-nez v1, :cond_6

    .line 254
    return-object p3

    .line 255
    :cond_6
    const/4 v2, 0x0

    if-eqz p3, :cond_8

    array-length v3, p3

    if-nez v3, :cond_7

    goto :goto_2

    .line 263
    :cond_7
    array-length v3, p3

    .line 264
    .local v3, "extra":I
    add-int v4, v3, v1

    new-array v4, v4, [Ljava/lang/Object;

    .line 265
    .local v4, "tmp":[Ljava/lang/Object;
    invoke-static {p3, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 266
    invoke-static {v0, v2, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 267
    return-object v4

    .line 256
    .end local v3    # "extra":I
    .end local v4    # "tmp":[Ljava/lang/Object;
    :cond_8
    :goto_2
    array-length v3, v0

    if-eq v1, v3, :cond_9

    .line 257
    new-array v3, v1, [Ljava/lang/Object;

    .line 258
    .local v3, "tmp":[Ljava/lang/Object;
    invoke-static {v0, v2, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 259
    move-object v0, v3

    .line 261
    .end local v3    # "tmp":[Ljava/lang/Object;
    :cond_9
    return-object v0
.end method

.method final has(I)Z
    .locals 5
    .param p1, "id"    # I

    .line 147
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    .line 148
    .local v0, "array":[Ljava/lang/Object;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 150
    return v1

    .line 152
    :cond_0
    add-int/lit8 v2, p1, -0x1

    mul-int/lit8 v2, v2, 0x2

    .line 153
    .local v2, "valueSlot":I
    aget-object v3, v0, v2

    .line 154
    .local v3, "value":Ljava/lang/Object;
    if-nez v3, :cond_1

    .line 156
    return v1

    .line 158
    :cond_1
    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v3, v4, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method final initValue(ILjava/lang/String;Ljava/lang/Object;I)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "attributes"    # I

    .line 60
    const/4 v0, 0x1

    if-gt v0, p1, :cond_5

    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    if-gt p1, v0, :cond_5

    .line 61
    if-eqz p2, :cond_4

    .line 62
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq p3, v0, :cond_3

    .line 63
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->checkValidAttributes(I)V

    .line 64
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->findPrototypeId(Ljava/lang/String;)I

    move-result v0

    if-ne v0, p1, :cond_2

    .line 66
    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    if-ne p1, v0, :cond_1

    .line 67
    instance-of v0, p3, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v0, :cond_0

    .line 71
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/IdFunctionObject;

    iput-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    .line 72
    int-to-short v0, p4

    iput-short v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorAttrs:S

    .line 73
    return-void

    .line 68
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "consructor should be initialized with IdFunctionObject"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->initSlot(ILjava/lang/Object;Ljava/lang/Object;I)V

    .line 77
    return-void

    .line 64
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 61
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 60
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method final initValue(ILorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "attributes"    # I

    .line 80
    const/4 v0, 0x1

    if-gt v0, p1, :cond_5

    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->maxId:I

    if-gt p1, v0, :cond_5

    .line 81
    if-eqz p2, :cond_4

    .line 82
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq p3, v0, :cond_3

    .line 83
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->checkValidAttributes(I)V

    .line 84
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->findPrototypeId(Lorg/mozilla/javascript/Symbol;)I

    move-result v0

    if-ne v0, p1, :cond_2

    .line 86
    iget v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorId:I

    if-ne p1, v0, :cond_1

    .line 87
    instance-of v0, p3, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v0, :cond_0

    .line 91
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/IdFunctionObject;

    iput-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructor:Lorg/mozilla/javascript/IdFunctionObject;

    .line 92
    int-to-short v0, p4

    iput-short v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->constructorAttrs:S

    .line 93
    return-void

    .line 88
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "consructor should be initialized with IdFunctionObject"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->initSlot(ILjava/lang/Object;Ljava/lang/Object;I)V

    .line 97
    return-void

    .line 84
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 81
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 80
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method final set(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 5
    .param p1, "id"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 170
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq p3, v0, :cond_4

    .line 171
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    .line 172
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v1, p1, -0x1

    aget-short v0, v0, v1

    .line 173
    .local v0, "attr":I
    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_3

    .line 174
    iget-object v1, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->obj:Lorg/mozilla/javascript/IdScriptableObject;

    if-ne p2, v1, :cond_1

    .line 175
    if-nez p3, :cond_0

    .line 176
    sget-object p3, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    move-object v1, p3

    goto :goto_0

    .line 175
    :cond_0
    move-object v1, p3

    .line 178
    .end local p3    # "value":Ljava/lang/Object;
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    add-int/lit8 p3, p1, -0x1

    mul-int/lit8 v2, p3, 0x2

    .line 179
    .local v2, "valueSlot":I
    monitor-enter p0

    .line 180
    :try_start_0
    iget-object p3, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    aput-object v1, p3, v2

    .line 181
    monitor-exit p0

    .line 182
    .end local v2    # "valueSlot":I
    move-object p3, v1

    goto :goto_1

    .line 181
    .restart local v2    # "valueSlot":I
    :catchall_0
    move-exception p3

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p3

    .line 183
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "valueSlot":I
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_1
    add-int/lit8 v1, p1, -0x1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    .line 184
    .local v1, "nameSlot":I
    iget-object v2, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->valueArray:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 185
    .local v2, "name":Ljava/lang/Object;
    instance-of v3, v2, Lorg/mozilla/javascript/Symbol;

    if-eqz v3, :cond_2

    .line 186
    instance-of v3, p2, Lorg/mozilla/javascript/SymbolScriptable;

    if-eqz v3, :cond_3

    .line 187
    move-object v3, p2

    check-cast v3, Lorg/mozilla/javascript/SymbolScriptable;

    move-object v4, v2

    check-cast v4, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v3, v4, p2, p3}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_1

    .line 190
    :cond_2
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-interface {p2, v3, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 194
    .end local v1    # "nameSlot":I
    .end local v2    # "name":Ljava/lang/Object;
    :cond_3
    :goto_1
    return-void

    .line 170
    .end local v0    # "attr":I
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method final setAttributes(II)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "attributes"    # I

    .line 223
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->checkValidAttributes(I)V

    .line 224
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->ensureId(I)Ljava/lang/Object;

    .line 225
    monitor-enter p0

    .line 226
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/IdScriptableObject$PrototypeValues;->attributeArray:[S

    add-int/lit8 v1, p1, -0x1

    int-to-short v2, p2

    aput-short v2, v0, v1

    .line 227
    monitor-exit p0

    .line 228
    return-void

    .line 227
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
