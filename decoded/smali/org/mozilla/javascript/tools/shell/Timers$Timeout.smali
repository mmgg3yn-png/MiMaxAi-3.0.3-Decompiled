.class final Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
.super Ljava/lang/Object;
.source "Timers.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/tools/shell/Timers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Timeout"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/javascript/tools/shell/Timers$Timeout;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field expiration:J

.field func:Lorg/mozilla/javascript/Function;

.field funcArgs:[Ljava/lang/Object;

.field id:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 133
    const-class v0, Lorg/mozilla/javascript/tools/shell/Timers;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->funcArgs:[Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/javascript/tools/shell/Timers$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/javascript/tools/shell/Timers$1;

    .line 133
    invoke-direct {p0}, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 133
    check-cast p1, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->compareTo(Lorg/mozilla/javascript/tools/shell/Timers$Timeout;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/javascript/tools/shell/Timers$Timeout;)I
    .locals 4
    .param p1, "o"    # Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    .line 141
    iget-wide v0, p0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J

    iget-wide v2, p1, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 147
    const/4 v0, 0x0

    :try_start_0
    iget-wide v1, p0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J

    move-object v3, p1

    check-cast v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    iget-wide v3, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 148
    :catch_0
    move-exception v1

    .line 149
    .local v1, "cce":Ljava/lang/ClassCastException;
    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 156
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
