package com.mimax.ai;

import android.app.Application;
import java.lang.Thread;

/* loaded from: classes4.dex */
public class MiMaxApplication extends Application {
    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        final Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.mimax.ai.MiMaxApplication$$ExternalSyntheticLambda0
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                MiMaxApplication.this.m365lambda$onCreate$0$commimaxaiMiMaxApplication(previous, thread, th);
            }
        });
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-MiMaxApplication, reason: not valid java name */
    /* synthetic */ void m365lambda$onCreate$0$commimaxaiMiMaxApplication(Thread.UncaughtExceptionHandler previous, Thread thread, Throwable error) {
        try {
            ExtensionState.recordCrash(getApplicationContext(), error);
        } catch (Exception e) {
        }
        if (previous != null) {
            previous.uncaughtException(thread, error);
        }
    }
}
