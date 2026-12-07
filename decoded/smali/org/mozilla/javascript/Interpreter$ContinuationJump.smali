.class final Lorg/mozilla/javascript/Interpreter$ContinuationJump;
.super Ljava/lang/Object;
.source "Interpreter.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/Interpreter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ContinuationJump"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x6ab05607ef7f8517L


# instance fields
.field branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

.field capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

.field result:Ljava/lang/Object;

.field resultDbl:D


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/NativeContinuation;Lorg/mozilla/javascript/Interpreter$CallFrame;)V
    .locals 5
    .param p1, "c"    # Lorg/mozilla/javascript/NativeContinuation;
    .param p2, "current"    # Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    invoke-virtual {p1}, Lorg/mozilla/javascript/NativeContinuation;->getImplementation()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Interpreter$CallFrame;

    iput-object v0, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 348
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v0, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 356
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 357
    .local v0, "chain1":Lorg/mozilla/javascript/Interpreter$CallFrame;
    move-object v1, p2

    .line 361
    .local v1, "chain2":Lorg/mozilla/javascript/Interpreter$CallFrame;
    iget v2, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    iget v3, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    sub-int/2addr v2, v3

    .line 362
    .local v2, "diff":I
    if-eqz v2, :cond_2

    .line 363
    if-gez v2, :cond_1

    .line 366
    move-object v0, p2

    .line 367
    iget-object v1, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->capturedFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 368
    neg-int v2, v2

    .line 371
    :cond_1
    iget-object v0, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 372
    add-int/lit8 v2, v2, -0x1

    if-nez v2, :cond_1

    .line 373
    iget v3, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    iget v4, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->frameIndex:I

    if-eq v3, v4, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 378
    :cond_2
    :goto_0
    if-eq v0, v1, :cond_3

    if-eqz v0, :cond_3

    .line 379
    iget-object v0, v0, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 380
    iget-object v1, v1, Lorg/mozilla/javascript/Interpreter$CallFrame;->parentFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    goto :goto_0

    .line 383
    :cond_3
    iput-object v0, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 384
    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    iget-boolean v3, v3, Lorg/mozilla/javascript/Interpreter$CallFrame;->frozen:Z

    if-nez v3, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_2

    .line 352
    .end local v0    # "chain1":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v1    # "chain2":Lorg/mozilla/javascript/Interpreter$CallFrame;
    .end local v2    # "diff":I
    :cond_4
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/Interpreter$ContinuationJump;->branchFrame:Lorg/mozilla/javascript/Interpreter$CallFrame;

    .line 386
    :cond_5
    :goto_2
    return-void
.end method
