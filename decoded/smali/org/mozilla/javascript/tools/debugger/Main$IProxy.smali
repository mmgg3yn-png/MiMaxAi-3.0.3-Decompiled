.class Lorg/mozilla/javascript/tools/debugger/Main$IProxy;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lorg/mozilla/javascript/tools/debugger/ScopeProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/tools/debugger/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IProxy"
.end annotation


# static fields
.field public static final EXIT_ACTION:I = 0x1

.field public static final SCOPE_PROVIDER:I = 0x2


# instance fields
.field private scope:Lorg/mozilla/javascript/Scriptable;

.field private final type:I


# direct methods
.method public constructor <init>(I)V
    .locals 0
    .param p1, "type"    # I

    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 297
    iput p1, p0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->type:I

    .line 298
    return-void
.end method

.method public static newScopeProvider(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/tools/debugger/ScopeProvider;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 302
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;-><init>(I)V

    .line 303
    .local v0, "scopeProvider":Lorg/mozilla/javascript/tools/debugger/Main$IProxy;
    iput-object p0, v0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->scope:Lorg/mozilla/javascript/Scriptable;

    .line 304
    return-object v0
.end method


# virtual methods
.method public getScope()Lorg/mozilla/javascript/Scriptable;
    .locals 2

    .line 321
    iget v0, p0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 322
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->scope:Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 323
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->scope:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method public run()V
    .locals 2

    .line 312
    iget v0, p0, Lorg/mozilla/javascript/tools/debugger/Main$IProxy;->type:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 313
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 314
    return-void
.end method
