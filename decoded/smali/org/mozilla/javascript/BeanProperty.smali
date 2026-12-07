.class Lorg/mozilla/javascript/BeanProperty;
.super Ljava/lang/Object;
.source "JavaMembers.java"


# instance fields
.field getter:Lorg/mozilla/javascript/MemberBox;

.field setter:Lorg/mozilla/javascript/MemberBox;

.field setters:Lorg/mozilla/javascript/NativeJavaMethod;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/MemberBox;Lorg/mozilla/javascript/MemberBox;Lorg/mozilla/javascript/NativeJavaMethod;)V
    .locals 0
    .param p1, "getter"    # Lorg/mozilla/javascript/MemberBox;
    .param p2, "setter"    # Lorg/mozilla/javascript/MemberBox;
    .param p3, "setters"    # Lorg/mozilla/javascript/NativeJavaMethod;

    .line 873
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 874
    iput-object p1, p0, Lorg/mozilla/javascript/BeanProperty;->getter:Lorg/mozilla/javascript/MemberBox;

    .line 875
    iput-object p2, p0, Lorg/mozilla/javascript/BeanProperty;->setter:Lorg/mozilla/javascript/MemberBox;

    .line 876
    iput-object p3, p0, Lorg/mozilla/javascript/BeanProperty;->setters:Lorg/mozilla/javascript/NativeJavaMethod;

    .line 877
    return-void
.end method
