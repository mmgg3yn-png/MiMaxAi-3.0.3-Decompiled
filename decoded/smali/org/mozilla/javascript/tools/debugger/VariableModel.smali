.class Lorg/mozilla/javascript/tools/debugger/VariableModel;
.super Ljava/lang/Object;
.source "SwingGui.java"

# interfaces
.implements Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    }
.end annotation


# static fields
.field private static final CHILDLESS:[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

.field private static final cNames:[Ljava/lang/String;

.field private static final cTypes:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

.field private root:Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 2186
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, " Name"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, " Value"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lorg/mozilla/javascript/tools/debugger/VariableModel;->cNames:[Ljava/lang/String;

    .line 2189
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;

    aput-object v1, v0, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v4

    sput-object v0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->cTypes:[Ljava/lang/Class;

    .line 2192
    new-array v0, v3, [Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    sput-object v0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->CHILDLESS:[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 2201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/tools/debugger/Dim;Ljava/lang/Object;)V
    .locals 2
    .param p1, "debugger"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p2, "scope"    # Ljava/lang/Object;

    .line 2204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2205
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 2206
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    const-string v1, "this"

    invoke-direct {v0, p2, v1}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->root:Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2207
    return-void
.end method

.method private children(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2344
    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->access$000(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2345
    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->access$000(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v0

    return-object v0

    .line 2350
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->getValue(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)Ljava/lang/Object;

    move-result-object v0

    .line 2351
    .local v0, "value":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/tools/debugger/Dim;->getObjectIds(Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 2352
    .local v1, "ids":[Ljava/lang/Object;
    if-eqz v1, :cond_2

    array-length v2, v1

    if-nez v2, :cond_1

    goto :goto_1

    .line 2355
    :cond_1
    new-instance v2, Lorg/mozilla/javascript/tools/debugger/VariableModel$1;

    invoke-direct {v2, p0}, Lorg/mozilla/javascript/tools/debugger/VariableModel$1;-><init>(Lorg/mozilla/javascript/tools/debugger/VariableModel;)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 2374
    array-length v2, v1

    new-array v2, v2, [Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2375
    .local v2, "children":[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-eq v3, v4, :cond_3

    .line 2376
    new-instance v4, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    aget-object v5, v1, v3

    invoke-direct {v4, v0, v5}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v2, v3

    .line 2375
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2353
    .end local v2    # "children":[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    .end local v3    # "i":I
    :cond_2
    :goto_1
    sget-object v2, Lorg/mozilla/javascript/tools/debugger/VariableModel;->CHILDLESS:[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2379
    .restart local v2    # "children":[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    :cond_3
    invoke-static {p1, v2}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->access$002(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2380
    return-object v2
.end method


# virtual methods
.method public addTreeModelListener(Ljavax/swing/event/TreeModelListener;)V
    .locals 0
    .param p1, "l"    # Ljavax/swing/event/TreeModelListener;

    .line 2279
    return-void
.end method

.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2
    .param p1, "nodeObj"    # Ljava/lang/Object;
    .param p2, "i"    # I

    .line 2233
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    if-nez v0, :cond_0

    .line 2234
    const/4 v0, 0x0

    return-object v0

    .line 2236
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2237
    .local v0, "node":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->children(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v1

    aget-object v1, v1, p2

    return-object v1
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 2
    .param p1, "nodeObj"    # Ljava/lang/Object;

    .line 2223
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    if-nez v0, :cond_0

    .line 2224
    const/4 v0, 0x0

    return v0

    .line 2226
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2227
    .local v0, "node":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->children(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v1

    array-length v1, v1

    return v1
.end method

.method public getColumnClass(I)Ljava/lang/Class;
    .locals 1
    .param p1, "column"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 2305
    sget-object v0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->cTypes:[Ljava/lang/Class;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getColumnCount()I
    .locals 1

    .line 2293
    sget-object v0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->cNames:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getColumnName(I)Ljava/lang/String;
    .locals 1
    .param p1, "column"    # I

    .line 2299
    sget-object v0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->cNames:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6
    .param p1, "parentObj"    # Ljava/lang/Object;
    .param p2, "childObj"    # Ljava/lang/Object;

    .line 2253
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 2254
    return v1

    .line 2256
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2257
    .local v0, "parent":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2258
    .local v2, "child":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->children(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v3

    .line 2259
    .local v3, "children":[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, v3

    if-eq v4, v5, :cond_2

    .line 2260
    aget-object v5, v3, v4

    if-ne v5, v2, :cond_1

    .line 2261
    return v4

    .line 2259
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2264
    .end local v4    # "i":I
    :cond_2
    return v1
.end method

.method public getRoot()Ljava/lang/Object;
    .locals 1

    .line 2214
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    if-nez v0, :cond_0

    .line 2215
    const/4 v0, 0x0

    return-object v0

    .line 2217
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->root:Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    return-object v0
.end method

.method public getValue(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)Ljava/lang/Object;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2386
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->access$100(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->access$200(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim;->getObjectProperty(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 2387
    :catch_0
    move-exception v0

    .line 2388
    .local v0, "exc":Ljava/lang/Exception;
    const-string v1, "undefined"

    return-object v1
.end method

.method public getValueAt(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 7
    .param p1, "nodeObj"    # Ljava/lang/Object;
    .param p2, "column"    # I

    .line 2311
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2312
    return-object v1

    .line 2314
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2315
    .local v0, "node":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    packed-switch p2, :pswitch_data_0

    .line 2339
    return-object v1

    .line 2321
    :pswitch_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->getValue(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim;->objectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2327
    .local v1, "result":Ljava/lang/String;
    goto :goto_0

    .line 2322
    .end local v1    # "result":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 2323
    .local v1, "exc":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 2324
    .local v2, "result":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 2325
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    goto :goto_0

    .line 2324
    :cond_1
    move-object v1, v2

    .line 2328
    .end local v2    # "result":Ljava/lang/String;
    .local v1, "result":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2329
    .local v2, "buf":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    .line 2330
    .local v3, "len":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v3, :cond_3

    .line 2331
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 2332
    .local v5, "ch":C
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 2333
    const/16 v5, 0x20

    .line 2335
    :cond_2
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2330
    .end local v5    # "ch":C
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2337
    .end local v4    # "i":I
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 2317
    .end local v1    # "result":Ljava/lang/String;
    .end local v2    # "buf":Ljava/lang/StringBuilder;
    .end local v3    # "len":I
    :pswitch_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isCellEditable(Ljava/lang/Object;I)Z
    .locals 1
    .param p1, "node"    # Ljava/lang/Object;
    .param p2, "column"    # I

    .line 2270
    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "nodeObj"    # Ljava/lang/Object;

    .line 2243
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/VariableModel;->debugger:Lorg/mozilla/javascript/tools/debugger/Dim;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2244
    return v1

    .line 2246
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    .line 2247
    .local v0, "node":Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/tools/debugger/VariableModel;->children(Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;)[Lorg/mozilla/javascript/tools/debugger/VariableModel$VariableNode;

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public removeTreeModelListener(Ljavax/swing/event/TreeModelListener;)V
    .locals 0
    .param p1, "l"    # Ljavax/swing/event/TreeModelListener;

    .line 2283
    return-void
.end method

.method public setValueAt(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "node"    # Ljava/lang/Object;
    .param p3, "column"    # I

    .line 2275
    return-void
.end method

.method public valueForPathChanged(Ljavax/swing/tree/TreePath;Ljava/lang/Object;)V
    .locals 0
    .param p1, "path"    # Ljavax/swing/tree/TreePath;
    .param p2, "newValue"    # Ljava/lang/Object;

    .line 2286
    return-void
.end method
