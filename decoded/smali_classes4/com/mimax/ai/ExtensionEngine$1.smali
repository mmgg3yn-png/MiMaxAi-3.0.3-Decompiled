.class Lcom/mimax/ai/ExtensionEngine$1;
.super Ljava/lang/Object;
.source "ExtensionEngine.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/ExtensionEngine;->list()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/mimax/ai/ExtensionEngine$Item;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/ExtensionEngine;


# direct methods
.method constructor <init>(Lcom/mimax/ai/ExtensionEngine;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/ExtensionEngine;

    .line 64
    iput-object p1, p0, Lcom/mimax/ai/ExtensionEngine$1;->this$0:Lcom/mimax/ai/ExtensionEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mimax/ai/ExtensionEngine$Item;Lcom/mimax/ai/ExtensionEngine$Item;)I
    .locals 2
    .param p1, "a"    # Lcom/mimax/ai/ExtensionEngine$Item;
    .param p2, "b"    # Lcom/mimax/ai/ExtensionEngine$Item;

    .line 65
    iget-object v0, p1, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    iget-object v1, p2, Lcom/mimax/ai/ExtensionEngine$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 64
    check-cast p1, Lcom/mimax/ai/ExtensionEngine$Item;

    check-cast p2, Lcom/mimax/ai/ExtensionEngine$Item;

    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/ExtensionEngine$1;->compare(Lcom/mimax/ai/ExtensionEngine$Item;Lcom/mimax/ai/ExtensionEngine$Item;)I

    move-result p1

    return p1
.end method
