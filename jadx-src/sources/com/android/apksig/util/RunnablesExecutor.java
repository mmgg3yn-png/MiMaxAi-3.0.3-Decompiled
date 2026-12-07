package com.android.apksig.util;

import com.android.apksig.util.RunnablesExecutor;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Phaser;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public interface RunnablesExecutor {
    public static final RunnablesExecutor SINGLE_THREADED = new RunnablesExecutor() { // from class: com.android.apksig.util.RunnablesExecutor$$ExternalSyntheticLambda0
        @Override // com.android.apksig.util.RunnablesExecutor
        public final void execute(RunnablesProvider runnablesProvider) {
            runnablesProvider.createRunnable().run();
        }
    };
    public static final RunnablesExecutor MULTI_THREADED = new AnonymousClass1();

    void execute(RunnablesProvider provider);

    /* renamed from: com.android.apksig.util.RunnablesExecutor$1, reason: invalid class name */
    class AnonymousClass1 implements RunnablesExecutor {
        private final int PARALLELISM = Math.min(32, Runtime.getRuntime().availableProcessors());
        private final int QUEUE_SIZE = 4;

        AnonymousClass1() {
        }

        @Override // com.android.apksig.util.RunnablesExecutor
        public void execute(final RunnablesProvider provider) {
            ExecutorService mExecutor = new ThreadPoolExecutor(this.PARALLELISM, this.PARALLELISM, 0L, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(4), new ThreadPoolExecutor.CallerRunsPolicy());
            final Phaser tasks = new Phaser(1);
            for (int i = 0; i < this.PARALLELISM; i++) {
                Runnable task = new Runnable() { // from class: com.android.apksig.util.RunnablesExecutor$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        RunnablesExecutor.AnonymousClass1.lambda$execute$0(RunnablesProvider.this, tasks);
                    }
                };
                tasks.register();
                mExecutor.execute(task);
            }
            tasks.arriveAndAwaitAdvance();
            mExecutor.shutdownNow();
        }

        static /* synthetic */ void lambda$execute$0(RunnablesProvider provider, Phaser tasks) {
            Runnable r = provider.createRunnable();
            r.run();
            tasks.arriveAndDeregister();
        }
    }
}
