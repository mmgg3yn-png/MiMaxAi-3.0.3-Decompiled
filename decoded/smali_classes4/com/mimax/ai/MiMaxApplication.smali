.class public Lcom/mimax/ai/MiMaxApplication;
.super Landroid/app/Application;
.source "MiMaxApplication.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-MiMaxApplication(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "previous"    # Ljava/lang/Thread$UncaughtExceptionHandler;
    .param p2, "thread"    # Ljava/lang/Thread;
    .param p3, "error"    # Ljava/lang/Throwable;

    .line 10
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/MiMaxApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/mimax/ai/ExtensionState;->recordCrash(Landroid/content/Context;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 11
    :goto_0
    if-eqz p1, :cond_0

    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 12
    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 7
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 8
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 9
    .local v0, "previous":Ljava/lang/Thread$UncaughtExceptionHandler;
    new-instance v1, Lcom/mimax/ai/MiMaxApplication$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/MiMaxApplication$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/MiMaxApplication;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 13
    return-void
.end method
