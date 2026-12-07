package com.android.apksig.internal.util;

import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.function.ToLongFunction;

/* loaded from: classes.dex */
public class ChainedDataSource implements DataSource {
    private final DataSource[] mSources;
    private final long mTotalSize;

    public ChainedDataSource(DataSource... sources) {
        this.mSources = sources;
        this.mTotalSize = Arrays.stream(sources).mapToLong(new ToLongFunction() { // from class: com.android.apksig.internal.util.ChainedDataSource$$ExternalSyntheticLambda0
            @Override // java.util.function.ToLongFunction
            public final long applyAsLong(Object obj) {
                long size;
                size = ((DataSource) obj).size();
                return size;
            }
        }).sum();
    }

    @Override // com.android.apksig.util.DataSource
    public long size() {
        return this.mTotalSize;
    }

    @Override // com.android.apksig.util.DataSource
    public void feed(long offset, long size, DataSink sink) throws IOException {
        if (offset + size > this.mTotalSize) {
            throw new IndexOutOfBoundsException("Requested more than available");
        }
        long offset2 = offset;
        long size2 = size;
        for (DataSource src : this.mSources) {
            if (offset2 >= src.size()) {
                offset2 -= src.size();
            } else {
                long remaining = src.size() - offset2;
                if (remaining >= size2) {
                    src.feed(offset2, size2, sink);
                    return;
                } else {
                    src.feed(offset2, remaining, sink);
                    size2 -= remaining;
                    offset2 = 0;
                }
            }
        }
    }

    @Override // com.android.apksig.util.DataSource
    public ByteBuffer getByteBuffer(long offset, int size) throws IOException {
        if (size + offset > this.mTotalSize) {
            throw new IndexOutOfBoundsException("Requested more than available");
        }
        Pair<Integer, Long> firstSource = locateDataSource(offset);
        int i = firstSource.getFirst().intValue();
        long offset2 = firstSource.getSecond().longValue();
        if (size + offset2 <= this.mSources[i].size()) {
            return this.mSources[i].getByteBuffer(offset2, size);
        }
        ByteBuffer buffer = ByteBuffer.allocate(size);
        while (i < this.mSources.length && buffer.hasRemaining()) {
            long sizeToCopy = Math.min(this.mSources[i].size() - offset2, buffer.remaining());
            this.mSources[i].copyTo(offset2, Math.toIntExact(sizeToCopy), buffer);
            offset2 = 0;
            i++;
        }
        buffer.rewind();
        return buffer;
    }

    @Override // com.android.apksig.util.DataSource
    public void copyTo(long offset, int size, ByteBuffer dest) throws IOException {
        feed(offset, size, new ByteBufferSink(dest));
    }

    @Override // com.android.apksig.util.DataSource
    public DataSource slice(long offset, long size) {
        Pair<Integer, Long> firstSource = locateDataSource(offset);
        int beginIndex = firstSource.getFirst().intValue();
        long beginLocalOffset = firstSource.getSecond().longValue();
        DataSource beginSource = this.mSources[beginIndex];
        if (beginLocalOffset + size <= beginSource.size()) {
            return beginSource.slice(beginLocalOffset, size);
        }
        ArrayList<DataSource> sources = new ArrayList<>();
        sources.add(beginSource.slice(beginLocalOffset, beginSource.size() - beginLocalOffset));
        Pair<Integer, Long> lastSource = locateDataSource((offset + size) - 1);
        int endIndex = lastSource.getFirst().intValue();
        long endLocalOffset = lastSource.getSecond().longValue();
        for (int i = beginIndex + 1; i < endIndex; i++) {
            sources.add(this.mSources[i]);
        }
        sources.add(this.mSources[endIndex].slice(0L, endLocalOffset + 1));
        return new ChainedDataSource((DataSource[]) sources.toArray(new DataSource[0]));
    }

    private Pair<Integer, Long> locateDataSource(long offset) {
        long localOffset = offset;
        for (int i = 0; i < this.mSources.length; i++) {
            if (localOffset < this.mSources[i].size()) {
                return Pair.of(Integer.valueOf(i), Long.valueOf(localOffset));
            }
            localOffset -= this.mSources[i].size();
        }
        throw new IndexOutOfBoundsException("Access is out of bound, offset: " + offset + ", totalSize: " + this.mTotalSize);
    }
}
