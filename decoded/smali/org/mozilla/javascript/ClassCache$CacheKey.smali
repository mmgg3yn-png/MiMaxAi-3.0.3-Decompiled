.class Lorg/mozilla/javascript/ClassCache$CacheKey;
.super Ljava/lang/Object;
.source "ClassCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/ClassCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CacheKey"
.end annotation


# instance fields
.field final cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field final sec:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .param p2, "securityContext"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 39
    .local p1, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->cls:Ljava/lang/Class;

    .line 41
    iput-object p2, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->sec:Ljava/lang/Object;

    .line 42
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .line 55
    instance-of v0, p1, Lorg/mozilla/javascript/ClassCache$CacheKey;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->cls:Ljava/lang/Class;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ClassCache$CacheKey;

    iget-object v1, v1, Lorg/mozilla/javascript/ClassCache$CacheKey;->cls:Ljava/lang/Class;

    .line 56
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->sec:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ClassCache$CacheKey;

    iget-object v1, v1, Lorg/mozilla/javascript/ClassCache$CacheKey;->sec:Ljava/lang/Object;

    .line 57
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 55
    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 46
    iget-object v0, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->cls:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 47
    .local v0, "result":I
    iget-object v1, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->sec:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 48
    iget-object v1, p0, Lorg/mozilla/javascript/ClassCache$CacheKey;->sec:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    mul-int/lit8 v0, v1, 0x1f

    .line 50
    :cond_0
    return v0
.end method
