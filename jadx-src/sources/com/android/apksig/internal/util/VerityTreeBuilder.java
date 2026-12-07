package com.android.apksig.internal.util;

import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Phaser;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class VerityTreeBuilder implements AutoCloseable {
    private static final int CHUNK_SIZE = 4096;
    private static final int DIGEST_PARALLELISM = Math.min(32, Runtime.getRuntime().availableProcessors());
    private static final String JCA_ALGORITHM = "SHA-256";
    private static final int MAX_OUTSTANDING_CHUNKS = 4;
    private static final int MAX_PREFETCH_CHUNKS = 1024;
    private static final int MIN_CHUNKS_PER_WORKER = 8;
    private final ExecutorService mExecutor = new ThreadPoolExecutor(DIGEST_PARALLELISM, DIGEST_PARALLELISM, 0, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(4), new ThreadPoolExecutor.CallerRunsPolicy());
    private final MessageDigest mMd = getNewMessageDigest();
    private final byte[] mSalt;

    public VerityTreeBuilder(byte[] salt) throws NoSuchAlgorithmException {
        this.mSalt = salt;
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        this.mExecutor.shutdownNow();
    }

    public byte[] generateVerityTreeRootHash(DataSource beforeApkSigningBlock, DataSource centralDir, DataSource eocd) throws IOException {
        if (beforeApkSigningBlock.size() % 4096 != 0) {
            throw new IllegalStateException("APK Signing Block size not a multiple of 4096: " + beforeApkSigningBlock.size());
        }
        long centralDirOffsetForDigesting = beforeApkSigningBlock.size();
        ByteBuffer eocdBuf = ByteBuffer.allocate((int) eocd.size());
        eocdBuf.order(ByteOrder.LITTLE_ENDIAN);
        eocd.copyTo(0L, (int) eocd.size(), eocdBuf);
        eocdBuf.flip();
        ZipUtils.setZipEocdCentralDirectoryOffset(eocdBuf, centralDirOffsetForDigesting);
        return generateVerityTreeRootHash(new ChainedDataSource(beforeApkSigningBlock, centralDir, DataSources.asDataSource(eocdBuf)));
    }

    public byte[] generateVerityTreeRootHash(DataSource fileSource) throws IOException {
        ByteBuffer verityBuffer = generateVerityTree(fileSource);
        return getRootHashFromTree(verityBuffer);
    }

    public ByteBuffer generateVerityTree(DataSource fileSource) throws IOException {
        DataSource src;
        int digestSize = this.mMd.getDigestLength();
        int[] levelOffset = calculateLevelOffset(fileSource.size(), digestSize);
        ByteBuffer verityBuffer = ByteBuffer.allocate(levelOffset[levelOffset.length - 1]);
        for (int i = levelOffset.length - 2; i >= 0; i--) {
            DataSink middleBufferSink = new ByteBufferSink(slice(verityBuffer, levelOffset[i], levelOffset[i + 1]));
            if (i == levelOffset.length - 2) {
                src = fileSource;
                digestDataByChunks(src, middleBufferSink);
            } else {
                src = DataSources.asDataSource(slice(verityBuffer.asReadOnlyBuffer(), levelOffset[i + 1], levelOffset[i + 2]));
                digestDataByChunks(src, middleBufferSink);
            }
            long totalOutput = divideRoundup(src.size(), 4096L) * digestSize;
            int incomplete = (int) (totalOutput % 4096);
            if (incomplete > 0) {
                byte[] padding = new byte[4096 - incomplete];
                middleBufferSink.consume(padding, 0, padding.length);
            }
        }
        return verityBuffer;
    }

    public byte[] getRootHashFromTree(ByteBuffer verityBuffer) throws IOException {
        ByteBuffer firstPage = slice(verityBuffer.asReadOnlyBuffer(), 0, 4096);
        return saltedDigest(firstPage);
    }

    private static int[] calculateLevelOffset(long dataSize, int digestSize) {
        ArrayList<Long> levelSize = new ArrayList<>();
        while (true) {
            long chunkCount = divideRoundup(dataSize, 4096L);
            long size = divideRoundup(digestSize * chunkCount, 4096L) * 4096;
            levelSize.add(Long.valueOf(size));
            if (digestSize * chunkCount <= 4096) {
                break;
            }
            dataSize = chunkCount * digestSize;
        }
        int[] levelOffset = new int[levelSize.size() + 1];
        levelOffset[0] = 0;
        for (int i = 0; i < levelSize.size(); i++) {
            levelOffset[i + 1] = levelOffset[i] + Math.toIntExact(levelSize.get((levelSize.size() - i) - 1).longValue());
        }
        return levelOffset;
    }

    private void digestDataByChunks(DataSource dataSource, DataSink dataSink) throws IOException {
        long size = dataSource.size();
        long j = 4096;
        int chunks = (int) divideRoundup(size, 4096L);
        final byte[][] hashes = new byte[chunks][];
        final Phaser tasks = new Phaser(1);
        int startChunkIndex = 0;
        long readOffset = 0;
        while (readOffset < size) {
            long readLimit = Math.min(4194304 + readOffset, size);
            int readSize = (int) (readLimit - readOffset);
            long size2 = size;
            int bufferSizeChunks = (int) divideRoundup(readSize, j);
            final ByteBuffer buffer = ByteBuffer.allocate(bufferSizeChunks * 4096);
            dataSource.copyTo(readOffset, readSize, buffer);
            buffer.rewind();
            final int readChunkIndex = startChunkIndex;
            Runnable task = new Runnable() { // from class: com.android.apksig.internal.util.VerityTreeBuilder$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    VerityTreeBuilder.this.m0x53c710b9(buffer, readChunkIndex, hashes, tasks);
                }
            };
            tasks.register();
            this.mExecutor.execute(task);
            startChunkIndex += bufferSizeChunks;
            readOffset += readSize;
            size = size2;
            j = 4096;
        }
        tasks.arriveAndAwaitAdvance();
        for (byte[] hash : hashes) {
            dataSink.consume(hash, 0, hash.length);
        }
    }

    /* renamed from: lambda$digestDataByChunks$0$com-android-apksig-internal-util-VerityTreeBuilder, reason: not valid java name */
    /* synthetic */ void m0x53c710b9(ByteBuffer buffer, int readChunkIndex, byte[][] hashes, Phaser tasks) {
        MessageDigest md = cloneMessageDigest();
        int offset = 0;
        int finish = buffer.capacity();
        int chunkIndex = readChunkIndex;
        while (offset < finish) {
            ByteBuffer chunk = slice(buffer, offset, offset + 4096);
            hashes[chunkIndex] = saltedDigest(md, chunk);
            offset += 4096;
            chunkIndex++;
        }
        tasks.arriveAndDeregister();
    }

    private byte[] saltedDigest(ByteBuffer data) {
        return saltedDigest(this.mMd, data);
    }

    private byte[] saltedDigest(MessageDigest md, ByteBuffer data) {
        md.reset();
        if (this.mSalt != null) {
            md.update(this.mSalt);
        }
        md.update(data);
        return md.digest();
    }

    private static long divideRoundup(long dividend, long divisor) {
        return ((dividend + divisor) - 1) / divisor;
    }

    private static ByteBuffer slice(ByteBuffer buffer, int begin, int end) {
        ByteBuffer b = buffer.duplicate();
        b.position(0);
        b.limit(end);
        b.position(begin);
        return b.slice();
    }

    private static MessageDigest getNewMessageDigest() throws NoSuchAlgorithmException {
        return MessageDigest.getInstance(JCA_ALGORITHM);
    }

    private MessageDigest cloneMessageDigest() {
        try {
            return (MessageDigest) this.mMd.clone();
        } catch (CloneNotSupportedException e) {
            try {
                return getNewMessageDigest();
            } catch (NoSuchAlgorithmException e2) {
                throw new IllegalStateException("Failed to obtain an instance of a previously available message digest", e2);
            }
        }
    }
}
