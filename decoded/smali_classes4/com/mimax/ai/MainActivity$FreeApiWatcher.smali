.class final Lcom/mimax/ai/MainActivity$FreeApiWatcher;
.super Ljava/lang/Object;
.implements Lcom/mimax/ai/MainActivity$Txt;
.source "MainActivity.java"

.field private final key:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$FreeApiWatcher;->key:Ljava/lang/String;
    return-void
.end method

.method public on(Ljava/lang/String;)V
    .locals 1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$FreeApiWatcher;->key:Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
