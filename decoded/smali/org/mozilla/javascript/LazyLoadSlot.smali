.class public Lorg/mozilla/javascript/LazyLoadSlot;
.super Lorg/mozilla/javascript/Slot;
.source "LazyLoadSlot.java"


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Slot;)V
    .locals 0
    .param p1, "oldSlot"    # Lorg/mozilla/javascript/Slot;

    .line 9
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Slot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 10
    return-void
.end method


# virtual methods
.method public getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 4
    .param p1, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 14
    iget-object v0, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 15
    .local v0, "val":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/LazilyLoadedCtor;

    if-eqz v1, :cond_0

    .line 16
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/LazilyLoadedCtor;

    .line 18
    .local v1, "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :try_start_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->init()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    iput-object v2, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 21
    goto :goto_0

    .line 20
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    iput-object v3, p0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 21
    throw v2

    .line 23
    .end local v1    # "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :cond_0
    :goto_0
    return-object v0
.end method
