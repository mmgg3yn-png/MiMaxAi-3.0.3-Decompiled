.class final enum Lorg/mozilla/javascript/NativePromise$ReactionType;
.super Ljava/lang/Enum;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativePromise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ReactionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/javascript/NativePromise$ReactionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/javascript/NativePromise$ReactionType;

.field public static final enum FULFILL:Lorg/mozilla/javascript/NativePromise$ReactionType;

.field public static final enum REJECT:Lorg/mozilla/javascript/NativePromise$ReactionType;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 19
    new-instance v0, Lorg/mozilla/javascript/NativePromise$ReactionType;

    const-string v1, "FULFILL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativePromise$ReactionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/NativePromise$ReactionType;->FULFILL:Lorg/mozilla/javascript/NativePromise$ReactionType;

    .line 20
    new-instance v0, Lorg/mozilla/javascript/NativePromise$ReactionType;

    const-string v1, "REJECT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativePromise$ReactionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/NativePromise$ReactionType;->REJECT:Lorg/mozilla/javascript/NativePromise$ReactionType;

    .line 18
    sget-object v0, Lorg/mozilla/javascript/NativePromise$ReactionType;->FULFILL:Lorg/mozilla/javascript/NativePromise$ReactionType;

    sget-object v1, Lorg/mozilla/javascript/NativePromise$ReactionType;->REJECT:Lorg/mozilla/javascript/NativePromise$ReactionType;

    filled-new-array {v0, v1}, [Lorg/mozilla/javascript/NativePromise$ReactionType;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativePromise$ReactionType;->$VALUES:[Lorg/mozilla/javascript/NativePromise$ReactionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/javascript/NativePromise$ReactionType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 18
    const-class v0, Lorg/mozilla/javascript/NativePromise$ReactionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/NativePromise$ReactionType;

    return-object v0
.end method

.method public static values()[Lorg/mozilla/javascript/NativePromise$ReactionType;
    .locals 1

    .line 18
    sget-object v0, Lorg/mozilla/javascript/NativePromise$ReactionType;->$VALUES:[Lorg/mozilla/javascript/NativePromise$ReactionType;

    invoke-virtual {v0}, [Lorg/mozilla/javascript/NativePromise$ReactionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/javascript/NativePromise$ReactionType;

    return-object v0
.end method
