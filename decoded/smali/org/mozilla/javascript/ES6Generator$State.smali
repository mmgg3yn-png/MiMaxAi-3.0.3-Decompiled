.class final enum Lorg/mozilla/javascript/ES6Generator$State;
.super Ljava/lang/Enum;
.source "ES6Generator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/ES6Generator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/javascript/ES6Generator$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/javascript/ES6Generator$State;

.field public static final enum COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

.field public static final enum EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

.field public static final enum SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

.field public static final enum SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 443
    new-instance v0, Lorg/mozilla/javascript/ES6Generator$State;

    const-string v1, "SUSPENDED_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ES6Generator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    .line 444
    new-instance v0, Lorg/mozilla/javascript/ES6Generator$State;

    const-string v1, "SUSPENDED_YIELD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ES6Generator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    .line 445
    new-instance v0, Lorg/mozilla/javascript/ES6Generator$State;

    const-string v1, "EXECUTING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ES6Generator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    .line 446
    new-instance v0, Lorg/mozilla/javascript/ES6Generator$State;

    const-string v1, "COMPLETED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ES6Generator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    .line 442
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    filled-new-array {v0, v1, v2, v3}, [Lorg/mozilla/javascript/ES6Generator$State;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/ES6Generator$State;->$VALUES:[Lorg/mozilla/javascript/ES6Generator$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 442
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/javascript/ES6Generator$State;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 442
    const-class v0, Lorg/mozilla/javascript/ES6Generator$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ES6Generator$State;

    return-object v0
.end method

.method public static values()[Lorg/mozilla/javascript/ES6Generator$State;
    .locals 1

    .line 442
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->$VALUES:[Lorg/mozilla/javascript/ES6Generator$State;

    invoke-virtual {v0}, [Lorg/mozilla/javascript/ES6Generator$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/javascript/ES6Generator$State;

    return-object v0
.end method
