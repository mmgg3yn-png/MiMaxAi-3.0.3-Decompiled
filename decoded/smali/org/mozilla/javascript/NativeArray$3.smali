.class Lorg/mozilla/javascript/NativeArray$3;
.super Ljava/util/AbstractList;
.source "NativeArray.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/javascript/NativeArray;->subList(II)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private modCount:I

.field final synthetic this$0:Lorg/mozilla/javascript/NativeArray;

.field final synthetic val$fromIndex:I

.field final synthetic val$toIndex:I


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/NativeArray;II)V
    .locals 0
    .param p1, "this$0"    # Lorg/mozilla/javascript/NativeArray;

    .line 2535
    iput-object p1, p0, Lorg/mozilla/javascript/NativeArray$3;->this$0:Lorg/mozilla/javascript/NativeArray;

    iput p2, p0, Lorg/mozilla/javascript/NativeArray$3;->val$fromIndex:I

    iput p3, p0, Lorg/mozilla/javascript/NativeArray$3;->val$toIndex:I

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2536
    iget-object p2, p0, Lorg/mozilla/javascript/NativeArray$3;->this$0:Lorg/mozilla/javascript/NativeArray;

    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->access$000(Lorg/mozilla/javascript/NativeArray;)I

    move-result p2

    iput p2, p0, Lorg/mozilla/javascript/NativeArray$3;->modCount:I

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I

    .line 2540
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray$3;->this$0:Lorg/mozilla/javascript/NativeArray;

    iget v1, p0, Lorg/mozilla/javascript/NativeArray$3;->modCount:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->access$100(Lorg/mozilla/javascript/NativeArray;I)V

    .line 2541
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray$3;->this$0:Lorg/mozilla/javascript/NativeArray;

    iget v1, p0, Lorg/mozilla/javascript/NativeArray$3;->val$fromIndex:I

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 2

    .line 2546
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray$3;->this$0:Lorg/mozilla/javascript/NativeArray;

    iget v1, p0, Lorg/mozilla/javascript/NativeArray$3;->modCount:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->access$100(Lorg/mozilla/javascript/NativeArray;I)V

    .line 2547
    iget v0, p0, Lorg/mozilla/javascript/NativeArray$3;->val$toIndex:I

    iget v1, p0, Lorg/mozilla/javascript/NativeArray$3;->val$fromIndex:I

    sub-int/2addr v0, v1

    return v0
.end method
