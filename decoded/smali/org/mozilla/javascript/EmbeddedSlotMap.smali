.class public Lorg/mozilla/javascript/EmbeddedSlotMap;
.super Ljava/lang/Object;
.source "EmbeddedSlotMap.java"

# interfaces
.implements Lorg/mozilla/javascript/SlotMap;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final INITIAL_SLOT_SIZE:I = 0x4


# instance fields
.field private count:I

.field private firstAdded:Lorg/mozilla/javascript/Slot;

.field private lastAdded:Lorg/mozilla/javascript/Slot;

.field private slots:[Lorg/mozilla/javascript/Slot;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 20
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V
    .locals 2
    .param p0, "addSlots"    # [Lorg/mozilla/javascript/Slot;
    .param p1, "slot"    # Lorg/mozilla/javascript/Slot;

    .line 272
    array-length v0, p0

    iget v1, p1, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v0

    .line 273
    .local v0, "insertPos":I
    aget-object v1, p0, v0

    .line 274
    .local v1, "old":Lorg/mozilla/javascript/Slot;
    aput-object p1, p0, v0

    .line 275
    iput-object v1, p1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 276
    return-void
.end method

.method private static copyTable([Lorg/mozilla/javascript/Slot;[Lorg/mozilla/javascript/Slot;)V
    .locals 5
    .param p0, "oldSlots"    # [Lorg/mozilla/javascript/Slot;
    .param p1, "newSlots"    # [Lorg/mozilla/javascript/Slot;

    .line 257
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 258
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v2, :cond_0

    .line 259
    iget-object v3, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 260
    .local v3, "nextSlot":Lorg/mozilla/javascript/Slot;
    const/4 v4, 0x0

    iput-object v4, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 261
    invoke-static {p1, v2}, Lorg/mozilla/javascript/EmbeddedSlotMap;->addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 262
    move-object v2, v3

    .line 263
    .end local v3    # "nextSlot":Lorg/mozilla/javascript/Slot;
    goto :goto_1

    .line 257
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 265
    :cond_1
    return-void
.end method

.method private createSlot(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "indexOrHash"    # I
    .param p3, "attributes"    # I

    .line 118
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    const/4 v1, 0x4

    if-nez v0, :cond_0

    .line 120
    new-array v0, v1, [Lorg/mozilla/javascript/Slot;

    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 124
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v0, v0, 0x1

    mul-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x3

    if-le v0, v1, :cond_1

    .line 126
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Lorg/mozilla/javascript/Slot;

    .line 127
    .local v0, "newSlots":[Lorg/mozilla/javascript/Slot;
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->copyTable([Lorg/mozilla/javascript/Slot;[Lorg/mozilla/javascript/Slot;)V

    .line 128
    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 131
    .end local v0    # "newSlots":[Lorg/mozilla/javascript/Slot;
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/Slot;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    .line 132
    .local v0, "newSlot":Lorg/mozilla/javascript/Slot;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->insertNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 133
    return-object v0
.end method

.method private static getSlotIndex(II)I
    .locals 1
    .param p0, "tableSize"    # I
    .param p1, "indexOrHash"    # I

    .line 282
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p1

    return v0
.end method

.method private insertNewSlot(Lorg/mozilla/javascript/Slot;)V
    .locals 1
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 188
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    .line 190
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-eqz v0, :cond_0

    .line 191
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    iput-object p1, v0, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 193
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-nez v0, :cond_1

    .line 194
    iput-object p1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 196
    :cond_1
    iput-object p1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 198
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    invoke-static {v0, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 199
    return-void
.end method


# virtual methods
.method public add(Lorg/mozilla/javascript/Slot;)V
    .locals 1
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 181
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    if-nez v0, :cond_0

    .line 182
    const/4 v0, 0x4

    new-array v0, v0, [Lorg/mozilla/javascript/Slot;

    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 184
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->insertNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 185
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    .line 65
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/javascript/Slot;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;

    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;-><init>(Lorg/mozilla/javascript/Slot;)V

    return-object v0
.end method

.method public modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "attributes"    # I

    .line 98
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 101
    .local v0, "indexOrHash":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    if-eqz v1, :cond_3

    .line 102
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v1

    .line 103
    .local v1, "slotIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v2, v2, v1

    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v2, :cond_2

    .line 104
    iget v3, v2, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v0, v3, :cond_1

    iget-object v3, v2, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v3, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 105
    goto :goto_2

    .line 103
    :cond_1
    iget-object v2, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 108
    :cond_2
    :goto_2
    if-eqz v2, :cond_3

    .line 109
    return-object v2

    .line 114
    .end local v1    # "slotIndex":I
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_3
    invoke-direct {p0, p1, v0, p3}, Lorg/mozilla/javascript/EmbeddedSlotMap;->createSlot(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    return-object v1
.end method

.method public query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;
    .locals 5
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 76
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 77
    return-object v1

    .line 80
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, p2

    .line 81
    .local v0, "indexOrHash":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v2, v2

    invoke-static {v2, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v2

    .line 82
    .local v2, "slotIndex":I
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v3, v3, v2

    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v3, :cond_3

    .line 83
    iget v4, v3, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v0, v4, :cond_2

    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 84
    return-object v3

    .line 82
    :cond_2
    iget-object v3, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 87
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_3
    return-object v1
.end method

.method public remove(Ljava/lang/Object;I)V
    .locals 7
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 203
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 205
    .local v0, "indexOrHash":I
    :goto_0
    iget v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    if-eqz v1, :cond_8

    .line 206
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v1

    .line 207
    .local v1, "slotIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v2, v2, v1

    .line 208
    .local v2, "prev":Lorg/mozilla/javascript/Slot;
    move-object v3, v2

    .line 209
    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v3, :cond_2

    .line 210
    iget v4, v3, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v4, v0, :cond_1

    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 211
    goto :goto_2

    .line 213
    :cond_1
    move-object v2, v3

    .line 214
    iget-object v3, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 216
    :cond_2
    :goto_2
    if-eqz v3, :cond_8

    .line 218
    invoke-virtual {v3}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v4

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_4

    .line 219
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v4

    .line 220
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v4}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v5

    if-nez v5, :cond_3

    .line 224
    return-void

    .line 221
    :cond_3
    const-string v5, "msg.delete.property.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 226
    .end local v4    # "cx":Lorg/mozilla/javascript/Context;
    :cond_4
    iget v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    .line 228
    if-ne v2, v3, :cond_5

    .line 229
    iget-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    iget-object v5, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    aput-object v5, v4, v1

    goto :goto_3

    .line 231
    :cond_5
    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    iput-object v4, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 239
    :goto_3
    iget-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-ne v3, v4, :cond_6

    .line 240
    const/4 v2, 0x0

    .line 241
    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    goto :goto_5

    .line 243
    :cond_6
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 244
    :goto_4
    iget-object v4, v2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    if-eq v4, v3, :cond_7

    .line 245
    iget-object v2, v2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    goto :goto_4

    .line 247
    :cond_7
    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v4, v2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 249
    :goto_5
    iget-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-ne v3, v4, :cond_8

    .line 250
    iput-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 254
    .end local v1    # "slotIndex":I
    .end local v2    # "prev":Lorg/mozilla/javascript/Slot;
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_8
    return-void
.end method

.method public replace(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V
    .locals 5
    .param p1, "oldSlot"    # Lorg/mozilla/javascript/Slot;
    .param p2, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 138
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v0, v0

    iget v1, p1, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v0

    .line 139
    .local v0, "insertPos":I
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v1, v1, v0

    .line 140
    .local v1, "prev":Lorg/mozilla/javascript/Slot;
    move-object v2, v1

    .line 142
    .local v2, "tmpSlot":Lorg/mozilla/javascript/Slot;
    :goto_0
    if-eqz v2, :cond_1

    .line 143
    if-ne v2, p1, :cond_0

    .line 144
    goto :goto_1

    .line 146
    :cond_0
    move-object v1, v2

    .line 147
    iget-object v2, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_0

    .line 151
    :cond_1
    :goto_1
    if-ne v2, p1, :cond_7

    .line 154
    if-ne v1, p1, :cond_2

    .line 155
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aput-object p2, v3, v0

    goto :goto_2

    .line 157
    :cond_2
    iput-object p2, v1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 159
    :goto_2
    iget-object v3, p1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    iput-object v3, p2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 162
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-ne p1, v3, :cond_3

    .line 163
    iput-object p2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    goto :goto_4

    .line 165
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 166
    .local v3, "ps":Lorg/mozilla/javascript/Slot;
    :goto_3
    if-eqz v3, :cond_4

    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    if-eq v4, p1, :cond_4

    .line 167
    iget-object v3, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    goto :goto_3

    .line 169
    :cond_4
    if-eqz v3, :cond_5

    .line 170
    iput-object p2, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 173
    .end local v3    # "ps":Lorg/mozilla/javascript/Slot;
    :cond_5
    :goto_4
    iget-object v3, p1, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v3, p2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 174
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-ne p1, v3, :cond_6

    .line 175
    iput-object p2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 177
    :cond_6
    return-void

    .line 151
    :cond_7
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3
.end method

.method public size()I
    .locals 1

    .line 60
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    return v0
.end method
