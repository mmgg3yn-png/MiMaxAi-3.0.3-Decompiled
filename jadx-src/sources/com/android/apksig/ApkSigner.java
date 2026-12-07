package com.android.apksig;

import com.android.apksig.ApkSignerEngine;
import com.android.apksig.DefaultApkSignerEngine;
import com.android.apksig.Hints;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkSigningBlockNotFoundException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.apk.MinSdkVersionException;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.util.ByteBufferDataSource;
import com.android.apksig.internal.zip.CentralDirectoryRecord;
import com.android.apksig.internal.zip.EocdRecord;
import com.android.apksig.internal.zip.LocalFileRecord;
import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSinks;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import com.android.apksig.util.ReadableDataSink;
import com.android.apksig.zip.ZipFormatException;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.SignatureException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class ApkSigner {
    private static final short ALIGNMENT_ZIP_EXTRA_DATA_FIELD_HEADER_ID = -9931;
    private static final short ALIGNMENT_ZIP_EXTRA_DATA_FIELD_MIN_SIZE_BYTES = 6;
    private static final short ANDROID_COMMON_PAGE_ALIGNMENT_BYTES = 4096;
    private static final short ANDROID_FILE_ALIGNMENT_BYTES = 4096;
    private static final String ANDROID_MANIFEST_ZIP_ENTRY_NAME = "AndroidManifest.xml";
    private final boolean mAlignFileSize;
    private final String mCreatedBy;
    private final boolean mDebuggableApkPermitted;
    private final boolean mForceSourceStampOverwrite;
    private final DataSource mInputApkDataSource;
    private final File mInputApkFile;
    private final Integer mMinSdkVersion;
    private final boolean mOtherSignersSignaturesPreserved;
    private final DataSink mOutputApkDataSink;
    private final DataSource mOutputApkDataSource;
    private final File mOutputApkFile;
    private final File mOutputV4File;
    private final int mRotationMinSdkVersion;
    private final boolean mRotationTargetsDevRelease;
    private final List<SignerConfig> mSignerConfigs;
    private final ApkSignerEngine mSignerEngine;
    private final SigningCertificateLineage mSigningCertificateLineage;
    private final SignerConfig mSourceStampSignerConfig;
    private final SigningCertificateLineage mSourceStampSigningCertificateLineage;
    private final boolean mSourceStampTimestampEnabled;
    private final boolean mV1SigningEnabled;
    private final boolean mV2SigningEnabled;
    private final boolean mV3SigningEnabled;
    private final boolean mV4ErrorReportingEnabled;
    private final boolean mV4SigningEnabled;
    private final boolean mVerityEnabled;

    private ApkSigner(List<SignerConfig> signerConfigs, SignerConfig sourceStampSignerConfig, SigningCertificateLineage sourceStampSigningCertificateLineage, boolean forceSourceStampOverwrite, boolean sourceStampTimestampEnabled, Integer minSdkVersion, int rotationMinSdkVersion, boolean rotationTargetsDevRelease, boolean v1SigningEnabled, boolean v2SigningEnabled, boolean v3SigningEnabled, boolean v4SigningEnabled, boolean alignFileSize, boolean verityEnabled, boolean v4ErrorReportingEnabled, boolean debuggableApkPermitted, boolean otherSignersSignaturesPreserved, String createdBy, ApkSignerEngine signerEngine, File inputApkFile, DataSource inputApkDataSource, File outputApkFile, DataSink outputApkDataSink, DataSource outputApkDataSource, File outputV4File, SigningCertificateLineage signingCertificateLineage) {
        this.mSignerConfigs = signerConfigs;
        this.mSourceStampSignerConfig = sourceStampSignerConfig;
        this.mSourceStampSigningCertificateLineage = sourceStampSigningCertificateLineage;
        this.mForceSourceStampOverwrite = forceSourceStampOverwrite;
        this.mSourceStampTimestampEnabled = sourceStampTimestampEnabled;
        this.mMinSdkVersion = minSdkVersion;
        this.mRotationMinSdkVersion = rotationMinSdkVersion;
        this.mRotationTargetsDevRelease = rotationTargetsDevRelease;
        this.mV1SigningEnabled = v1SigningEnabled;
        this.mV2SigningEnabled = v2SigningEnabled;
        this.mV3SigningEnabled = v3SigningEnabled;
        this.mV4SigningEnabled = v4SigningEnabled;
        this.mAlignFileSize = alignFileSize;
        this.mVerityEnabled = verityEnabled;
        this.mV4ErrorReportingEnabled = v4ErrorReportingEnabled;
        this.mDebuggableApkPermitted = debuggableApkPermitted;
        this.mOtherSignersSignaturesPreserved = otherSignersSignaturesPreserved;
        this.mCreatedBy = createdBy;
        this.mSignerEngine = signerEngine;
        this.mInputApkFile = inputApkFile;
        this.mInputApkDataSource = inputApkDataSource;
        this.mOutputApkFile = outputApkFile;
        this.mOutputApkDataSink = outputApkDataSink;
        this.mOutputApkDataSource = outputApkDataSource;
        this.mOutputV4File = outputV4File;
        this.mSigningCertificateLineage = signingCertificateLineage;
    }

    public void sign() throws IOException, ApkFormatException, NoSuchAlgorithmException, InvalidKeyException, SignatureException, IllegalStateException {
        DataSource inputApk;
        DataSource outputApkIn;
        DataSink outputApkOut;
        Closeable in = null;
        try {
            if (this.mInputApkDataSource != null) {
                inputApk = this.mInputApkDataSource;
            } else if (this.mInputApkFile != null) {
                RandomAccessFile inputFile = new RandomAccessFile(this.mInputApkFile, "r");
                in = inputFile;
                inputApk = DataSources.asDataSource(inputFile);
            } else {
                throw new IllegalStateException("Input APK not specified");
            }
            Closeable out = null;
            try {
                if (this.mOutputApkDataSink != null) {
                    outputApkOut = this.mOutputApkDataSink;
                    outputApkIn = this.mOutputApkDataSource;
                } else if (this.mOutputApkFile != null) {
                    RandomAccessFile outputFile = new RandomAccessFile(this.mOutputApkFile, "rw");
                    out = outputFile;
                    outputFile.setLength(0L);
                    DataSink outputApkOut2 = DataSinks.asDataSink(outputFile);
                    DataSource outputApkIn2 = DataSources.asDataSource(outputFile);
                    outputApkIn = outputApkIn2;
                    outputApkOut = outputApkOut2;
                } else {
                    throw new IllegalStateException("Output APK not specified");
                }
                sign(inputApk, outputApkOut, outputApkIn);
            } finally {
                if (0 != 0) {
                    out.close();
                }
            }
        } finally {
            if (in != null) {
                in.close();
            }
        }
    }

    private void sign(DataSource inputApk, DataSink outputApkOut, DataSource outputApkIn) throws IOException, ApkFormatException, NoSuchAlgorithmException, InvalidKeyException, SignatureException {
        long inputApkSigningBlockOffset;
        DataSource inputApkSigningBlock;
        long zipCentralDirectoryOffset;
        int minSdkVersion;
        List<Hints.ByteRange> pinByteRanges;
        ByteBuffer inputCd;
        ApkSignerEngine signerEngine;
        DataSource inputApkLfhSection;
        ApkSigner apkSigner;
        long outputOffset;
        long outputCentralDirSizeBytes;
        DataSink dataSink;
        ByteBuffer outputEocd;
        byte[] sourceStampCertificateDigest;
        boolean shouldOutput;
        int i;
        byte[] sourceStampCertificateDigest2;
        int lastModifiedTimeForNewEntries;
        int lastModifiedDateForNewEntries;
        ByteBuffer inputCd2;
        DataSource inputApkLfhSection2;
        ApkUtils.ZipSections inputZipSections;
        List<Hints.ByteRange> pinByteRanges2;
        List<CentralDirectoryRecord> inputCdRecords;
        int lastModifiedDateForNewEntries2;
        int lastModifiedTimeForNewEntries2;
        long outputOffset2;
        int lastModifiedTimeForNewEntries3;
        CentralDirectoryRecord outputCdRecord;
        long outputOffset3;
        DataSink dataSink2 = outputApkOut;
        try {
            ApkUtils.ZipSections inputZipSections2 = ApkUtils.findZipSections(inputApk);
            long inputApkSigningBlockOffset2 = -1;
            try {
                ApkUtils.ApkSigningBlock apkSigningBlockInfo = ApkUtils.findApkSigningBlock(inputApk, inputZipSections2);
                inputApkSigningBlockOffset2 = apkSigningBlockInfo.getStartOffset();
                DataSource inputApkSigningBlock2 = apkSigningBlockInfo.getContents();
                inputApkSigningBlockOffset = inputApkSigningBlockOffset2;
                inputApkSigningBlock = inputApkSigningBlock2;
            } catch (ApkSigningBlockNotFoundException e) {
                inputApkSigningBlockOffset = inputApkSigningBlockOffset2;
                inputApkSigningBlock = null;
            }
            if (inputApkSigningBlockOffset != -1) {
                zipCentralDirectoryOffset = inputApkSigningBlockOffset;
            } else {
                zipCentralDirectoryOffset = inputZipSections2.getZipCentralDirectoryOffset();
            }
            DataSource inputApkLfhSection3 = inputApk.slice(0L, zipCentralDirectoryOffset);
            ByteBuffer inputCd3 = getZipCentralDirectory(inputApk, inputZipSections2);
            List<CentralDirectoryRecord> inputCdRecords2 = parseZipCentralDirectory(inputCd3, inputZipSections2);
            List<Hints.PatternWithRange> pinPatterns = extractPinPatterns(inputCdRecords2, inputApkLfhSection3);
            List<Hints.ByteRange> pinByteRanges3 = pinPatterns == null ? null : new ArrayList<>();
            if (this.mSignerEngine != null) {
                signerEngine = this.mSignerEngine;
                pinByteRanges = pinByteRanges3;
                inputCd = inputCd3;
            } else {
                if (this.mMinSdkVersion != null) {
                    minSdkVersion = this.mMinSdkVersion.intValue();
                } else {
                    minSdkVersion = getMinSdkVersionFromApk(inputCdRecords2, inputApkLfhSection3);
                }
                List<DefaultApkSignerEngine.SignerConfig> engineSignerConfigs = new ArrayList<>(this.mSignerConfigs.size());
                Iterator<SignerConfig> it = this.mSignerConfigs.iterator();
                while (it.hasNext()) {
                    SignerConfig signerConfig = it.next();
                    engineSignerConfigs.add(new DefaultApkSignerEngine.SignerConfig.Builder(signerConfig.getName(), signerConfig.getPrivateKey(), signerConfig.getCertificates(), signerConfig.getDeterministicDsaSigning()).build());
                    pinByteRanges3 = pinByteRanges3;
                    inputCd3 = inputCd3;
                    it = it;
                    inputApkSigningBlockOffset = inputApkSigningBlockOffset;
                }
                pinByteRanges = pinByteRanges3;
                inputCd = inputCd3;
                DefaultApkSignerEngine.Builder signerEngineBuilder = new DefaultApkSignerEngine.Builder(engineSignerConfigs, minSdkVersion).setV1SigningEnabled(this.mV1SigningEnabled).setV2SigningEnabled(this.mV2SigningEnabled).setV3SigningEnabled(this.mV3SigningEnabled).setVerityEnabled(this.mVerityEnabled).setDebuggableApkPermitted(this.mDebuggableApkPermitted).setOtherSignersSignaturesPreserved(this.mOtherSignersSignaturesPreserved).setSigningCertificateLineage(this.mSigningCertificateLineage).setMinSdkVersionForRotation(this.mRotationMinSdkVersion).setRotationTargetsDevRelease(this.mRotationTargetsDevRelease);
                if (this.mCreatedBy != null) {
                    signerEngineBuilder.setCreatedBy(this.mCreatedBy);
                }
                if (this.mSourceStampSignerConfig != null) {
                    signerEngineBuilder.setStampSignerConfig(new DefaultApkSignerEngine.SignerConfig.Builder(this.mSourceStampSignerConfig.getName(), this.mSourceStampSignerConfig.getPrivateKey(), this.mSourceStampSignerConfig.getCertificates(), this.mSourceStampSignerConfig.getDeterministicDsaSigning()).build());
                    signerEngineBuilder.setSourceStampTimestampEnabled(this.mSourceStampTimestampEnabled);
                }
                if (this.mSourceStampSigningCertificateLineage != null) {
                    signerEngineBuilder.setSourceStampSigningCertificateLineage(this.mSourceStampSigningCertificateLineage);
                }
                signerEngine = signerEngineBuilder.build();
            }
            if (inputApkSigningBlock != null) {
                signerEngine.inputApkSigningBlock(inputApkSigningBlock);
            }
            List<CentralDirectoryRecord> inputCdRecordsSortedByLfhOffset = new ArrayList<>(inputCdRecords2);
            Collections.sort(inputCdRecordsSortedByLfhOffset, CentralDirectoryRecord.BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR);
            byte[] sourceStampCertificateDigest3 = null;
            Map<String, CentralDirectoryRecord> outputCdRecordsByName = new HashMap<>(inputCdRecords2.size());
            Iterator<CentralDirectoryRecord> it2 = inputCdRecordsSortedByLfhOffset.iterator();
            long outputOffset4 = 0;
            long inputOffset = 0;
            int lastModifiedDateForNewEntries3 = -1;
            int lastModifiedTimeForNewEntries4 = -1;
            while (true) {
                DataSource inputApkSigningBlock3 = inputApkSigningBlock;
                if (it2.hasNext()) {
                    Iterator<CentralDirectoryRecord> it3 = it2;
                    CentralDirectoryRecord inputCdRecord = it2.next();
                    List<CentralDirectoryRecord> inputCdRecordsSortedByLfhOffset2 = inputCdRecordsSortedByLfhOffset;
                    String entryName = inputCdRecord.getName();
                    if (Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME.equals(entryName)) {
                        inputApkSigningBlock = inputApkSigningBlock3;
                        it2 = it3;
                        inputCdRecordsSortedByLfhOffset = inputCdRecordsSortedByLfhOffset2;
                    } else if ("stamp-cert-sha256".equals(entryName)) {
                        List<CentralDirectoryRecord> inputCdRecords3 = inputCdRecords2;
                        try {
                            sourceStampCertificateDigest3 = LocalFileRecord.getUncompressedData(inputApkLfhSection3, inputCdRecord, inputApkLfhSection3.size());
                            inputApkSigningBlock = inputApkSigningBlock3;
                            it2 = it3;
                            inputCdRecordsSortedByLfhOffset = inputCdRecordsSortedByLfhOffset2;
                            inputCdRecords2 = inputCdRecords3;
                        } catch (ZipFormatException e2) {
                            throw new ApkFormatException("Bad source stamp entry");
                        }
                    } else {
                        List<CentralDirectoryRecord> inputCdRecords4 = inputCdRecords2;
                        ApkSignerEngine.InputJarEntryInstructions entryInstructions = signerEngine.inputJarEntry(entryName);
                        switch (entryInstructions.getOutputPolicy()) {
                            case OUTPUT:
                                shouldOutput = true;
                                break;
                            case OUTPUT_BY_ENGINE:
                            case SKIP:
                                shouldOutput = false;
                                break;
                            default:
                                throw new RuntimeException("Unknown output policy: " + entryInstructions.getOutputPolicy());
                        }
                        long inputLocalFileHeaderStartOffset = inputCdRecord.getLocalFileHeaderOffset();
                        if (inputLocalFileHeaderStartOffset <= inputOffset) {
                            i = -1;
                            sourceStampCertificateDigest2 = sourceStampCertificateDigest3;
                            lastModifiedTimeForNewEntries = lastModifiedTimeForNewEntries4;
                            lastModifiedDateForNewEntries = lastModifiedDateForNewEntries3;
                            inputCd2 = inputCd;
                            inputApkLfhSection2 = inputApkLfhSection3;
                            inputZipSections = inputZipSections2;
                            pinByteRanges2 = pinByteRanges;
                            inputCdRecords = inputCdRecords4;
                        } else {
                            long chunkSize = inputLocalFileHeaderStartOffset - inputOffset;
                            i = -1;
                            inputZipSections = inputZipSections2;
                            pinByteRanges2 = pinByteRanges;
                            inputCdRecords = inputCdRecords4;
                            sourceStampCertificateDigest2 = sourceStampCertificateDigest3;
                            inputCd2 = inputCd;
                            inputApkLfhSection2 = inputApkLfhSection3;
                            lastModifiedTimeForNewEntries = lastModifiedTimeForNewEntries4;
                            lastModifiedDateForNewEntries = lastModifiedDateForNewEntries3;
                            inputApkLfhSection3.feed(inputOffset, chunkSize, outputApkOut);
                            outputOffset4 += chunkSize;
                            inputOffset = inputLocalFileHeaderStartOffset;
                        }
                        try {
                            DataSource inputApkLfhSection4 = inputApkLfhSection2;
                            try {
                                LocalFileRecord inputLocalFileRecord = LocalFileRecord.getRecord(inputApkLfhSection4, inputCdRecord, inputApkLfhSection2.size());
                                inputOffset += inputLocalFileRecord.getSize();
                                ApkSignerEngine.InspectJarEntryRequest inspectEntryRequest = entryInstructions.getInspectJarEntryRequest();
                                if (inspectEntryRequest != null) {
                                    fulfillInspectInputJarEntryRequest(inputApkLfhSection4, inputLocalFileRecord, inspectEntryRequest);
                                }
                                if (!shouldOutput) {
                                    lastModifiedTimeForNewEntries4 = lastModifiedTimeForNewEntries;
                                } else {
                                    int lastModifiedDate = inputCdRecord.getLastModificationDate();
                                    int lastModifiedTime = inputCdRecord.getLastModificationTime();
                                    if (lastModifiedDateForNewEntries == i || lastModifiedDate > lastModifiedDateForNewEntries || (lastModifiedDate == lastModifiedDateForNewEntries && lastModifiedTime > lastModifiedTimeForNewEntries)) {
                                        lastModifiedDateForNewEntries2 = lastModifiedDate;
                                        lastModifiedTimeForNewEntries2 = lastModifiedTime;
                                    } else {
                                        lastModifiedDateForNewEntries2 = lastModifiedDateForNewEntries;
                                        lastModifiedTimeForNewEntries2 = lastModifiedTimeForNewEntries;
                                    }
                                    ApkSignerEngine.InspectJarEntryRequest inspectEntryRequest2 = signerEngine.outputJarEntry(entryName);
                                    if (inspectEntryRequest2 != null) {
                                        fulfillInspectInputJarEntryRequest(inputApkLfhSection4, inputLocalFileRecord, inspectEntryRequest2);
                                    }
                                    long outputLocalFileHeaderOffset = outputOffset4;
                                    int lastModifiedDateForNewEntries4 = lastModifiedDateForNewEntries2;
                                    OutputSizeAndDataOffset outputLfrResult = outputInputJarEntryLfhRecordPreservingDataAlignment(inputApkLfhSection4, inputLocalFileRecord, dataSink2, outputLocalFileHeaderOffset);
                                    long outputOffset5 = outputOffset4 + outputLfrResult.outputBytes;
                                    long outputDataOffset = outputLfrResult.dataOffsetBytes + outputLocalFileHeaderOffset;
                                    if (pinPatterns != null) {
                                        boolean pinFileHeader = false;
                                        for (Hints.PatternWithRange pinPattern : pinPatterns) {
                                            OutputSizeAndDataOffset outputLfrResult2 = outputLfrResult;
                                            int lastModifiedTimeForNewEntries5 = lastModifiedTimeForNewEntries2;
                                            if (!pinPattern.matcher(inputCdRecord.getName()).matches()) {
                                                outputOffset3 = outputOffset5;
                                            } else {
                                                Hints.ByteRange dataRange = new Hints.ByteRange(outputDataOffset, outputOffset5);
                                                outputOffset3 = outputOffset5;
                                                Hints.ByteRange pinRange = pinPattern.ClampToAbsoluteByteRange(dataRange);
                                                if (pinRange != null) {
                                                    pinByteRanges2.add(pinRange);
                                                    pinFileHeader = true;
                                                }
                                            }
                                            lastModifiedTimeForNewEntries2 = lastModifiedTimeForNewEntries5;
                                            outputLfrResult = outputLfrResult2;
                                            outputOffset5 = outputOffset3;
                                        }
                                        outputOffset2 = outputOffset5;
                                        lastModifiedTimeForNewEntries3 = lastModifiedTimeForNewEntries2;
                                        if (pinFileHeader) {
                                            pinByteRanges2.add(new Hints.ByteRange(outputLocalFileHeaderOffset, outputDataOffset));
                                        }
                                    } else {
                                        outputOffset2 = outputOffset5;
                                        lastModifiedTimeForNewEntries3 = lastModifiedTimeForNewEntries2;
                                    }
                                    if (outputLocalFileHeaderOffset == inputLocalFileRecord.getStartOffsetInArchive()) {
                                        outputCdRecord = inputCdRecord;
                                    } else {
                                        outputCdRecord = inputCdRecord.createWithModifiedLocalFileHeaderOffset(outputLocalFileHeaderOffset);
                                    }
                                    outputCdRecordsByName.put(entryName, outputCdRecord);
                                    lastModifiedDateForNewEntries = lastModifiedDateForNewEntries4;
                                    lastModifiedTimeForNewEntries4 = lastModifiedTimeForNewEntries3;
                                    outputOffset4 = outputOffset2;
                                }
                                dataSink2 = outputApkOut;
                                inputApkLfhSection3 = inputApkLfhSection4;
                                inputCdRecords2 = inputCdRecords;
                                inputApkSigningBlock = inputApkSigningBlock3;
                                it2 = it3;
                                inputCdRecordsSortedByLfhOffset = inputCdRecordsSortedByLfhOffset2;
                                sourceStampCertificateDigest3 = sourceStampCertificateDigest2;
                                inputCd = inputCd2;
                                lastModifiedDateForNewEntries3 = lastModifiedDateForNewEntries;
                                pinByteRanges = pinByteRanges2;
                                inputZipSections2 = inputZipSections;
                            } catch (ZipFormatException e3) {
                                e = e3;
                                throw new ApkFormatException("Malformed ZIP entry: " + inputCdRecord.getName(), e);
                            }
                        } catch (ZipFormatException e4) {
                            e = e4;
                        }
                    }
                } else {
                    byte[] sourceStampCertificateDigest4 = sourceStampCertificateDigest3;
                    int lastModifiedTimeForNewEntries6 = lastModifiedTimeForNewEntries4;
                    int lastModifiedDateForNewEntries5 = lastModifiedDateForNewEntries3;
                    ApkUtils.ZipSections inputZipSections3 = inputZipSections2;
                    List<Hints.ByteRange> pinByteRanges4 = pinByteRanges;
                    List<CentralDirectoryRecord> inputCdRecords5 = inputCdRecords2;
                    DataSource inputApkLfhSection5 = inputApkLfhSection3;
                    long inputLfhSectionSize = inputApkLfhSection5.size();
                    if (inputOffset >= inputLfhSectionSize) {
                        inputApkLfhSection = inputApkLfhSection5;
                    } else {
                        long chunkSize2 = inputLfhSectionSize - inputOffset;
                        inputApkLfhSection = inputApkLfhSection5;
                        inputApkLfhSection5.feed(inputOffset, chunkSize2, outputApkOut);
                        outputOffset4 += chunkSize2;
                    }
                    List<CentralDirectoryRecord> outputCdRecords = new ArrayList<>(inputCdRecords5.size() + 10);
                    Iterator<CentralDirectoryRecord> it4 = inputCdRecords5.iterator();
                    while (it4.hasNext()) {
                        CentralDirectoryRecord outputCdRecord2 = outputCdRecordsByName.get(it4.next().getName());
                        if (outputCdRecord2 != null) {
                            outputCdRecords.add(outputCdRecord2);
                        }
                    }
                    if (lastModifiedDateForNewEntries5 == -1) {
                        lastModifiedTimeForNewEntries6 = 0;
                        lastModifiedDateForNewEntries5 = 14881;
                    }
                    if (signerEngine.isEligibleForSourceStamp()) {
                        byte[] uncompressedData = signerEngine.generateSourceStampCertificateDigest();
                        if (this.mForceSourceStampOverwrite || sourceStampCertificateDigest4 == null) {
                            sourceStampCertificateDigest = sourceStampCertificateDigest4;
                        } else {
                            sourceStampCertificateDigest = sourceStampCertificateDigest4;
                            if (!Arrays.equals(uncompressedData, sourceStampCertificateDigest)) {
                                throw new ApkFormatException(String.format("Cannot generate SourceStamp. APK contains an existing entry with the name: %s, and it is different than the provided source stamp certificate", "stamp-cert-sha256"));
                            }
                        }
                        apkSigner = this;
                        outputOffset = outputOffset4 + outputDataToOutputApk("stamp-cert-sha256", uncompressedData, outputOffset4, outputCdRecords, lastModifiedTimeForNewEntries6, lastModifiedDateForNewEntries5, outputApkOut);
                    } else {
                        apkSigner = this;
                        outputOffset = outputOffset4;
                    }
                    if (pinByteRanges4 != null) {
                        pinByteRanges4.add(new Hints.ByteRange(outputOffset, Long.MAX_VALUE));
                        byte[] uncompressedData2 = Hints.encodeByteRangeList(pinByteRanges4);
                        requestOutputEntryInspection(signerEngine, Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME, uncompressedData2);
                        outputOffset += outputDataToOutputApk(Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME, uncompressedData2, outputOffset, outputCdRecords, lastModifiedTimeForNewEntries6, lastModifiedDateForNewEntries5, outputApkOut);
                    }
                    ApkSignerEngine.OutputJarSignatureRequest outputJarSignatureRequest = signerEngine.outputJarEntries();
                    if (outputJarSignatureRequest != null) {
                        long outputOffset6 = outputOffset;
                        for (ApkSignerEngine.OutputJarSignatureRequest.JarEntry entry : outputJarSignatureRequest.getAdditionalJarEntries()) {
                            String entryName2 = entry.getName();
                            byte[] uncompressedData3 = entry.getData();
                            requestOutputEntryInspection(signerEngine, entryName2, uncompressedData3);
                            outputOffset6 += outputDataToOutputApk(entryName2, uncompressedData3, outputOffset6, outputCdRecords, lastModifiedTimeForNewEntries6, lastModifiedDateForNewEntries5, outputApkOut);
                        }
                        outputJarSignatureRequest.done();
                        outputOffset = outputOffset6;
                    }
                    long outputCentralDirSizeBytes2 = 0;
                    for (CentralDirectoryRecord record : outputCdRecords) {
                        outputCentralDirSizeBytes2 += record.getSize();
                        lastModifiedDateForNewEntries5 = lastModifiedDateForNewEntries5;
                        outputJarSignatureRequest = outputJarSignatureRequest;
                    }
                    if (outputCentralDirSizeBytes2 > 2147483647L) {
                        throw new IOException("Output ZIP Central Directory too large: " + outputCentralDirSizeBytes2 + " bytes");
                    }
                    ByteBuffer outputCentralDir = ByteBuffer.allocate((int) outputCentralDirSizeBytes2);
                    for (CentralDirectoryRecord record2 : outputCdRecords) {
                        record2.copyTo(outputCentralDir);
                    }
                    outputCentralDir.flip();
                    DataSource outputCentralDirDataSource = new ByteBufferDataSource(outputCentralDir);
                    long outputCentralDirStartOffset = outputOffset;
                    int outputCentralDirRecordCount = outputCdRecords.size();
                    ByteBuffer outputEocd2 = EocdRecord.createWithModifiedCentralDirectoryInfo(inputZipSections3.getZipEndOfCentralDirectory(), outputCentralDirRecordCount, outputCentralDirDataSource.size(), outputCentralDirStartOffset);
                    ApkSignerEngine.OutputApkSigningBlockRequest2 outputApkSigningBlockRequest = signerEngine.outputZipSections2(outputApkIn, outputCentralDirDataSource, DataSources.asDataSource(outputEocd2));
                    if (outputApkSigningBlockRequest == null) {
                        outputCentralDirSizeBytes = outputCentralDirSizeBytes2;
                        dataSink = outputApkOut;
                        outputEocd = outputEocd2;
                    } else {
                        int padding = outputApkSigningBlockRequest.getPaddingSizeBeforeApkSigningBlock();
                        outputCentralDirSizeBytes = outputCentralDirSizeBytes2;
                        byte[] outputApkSigningBlock = outputApkSigningBlockRequest.getApkSigningBlock();
                        outputApkSigningBlockRequest.done();
                        long outputOffset7 = padding;
                        long fileSize = outputCentralDirStartOffset + outputCentralDirDataSource.size() + outputOffset7 + outputApkSigningBlock.length + outputEocd2.remaining();
                        if (apkSigner.mAlignFileSize && fileSize % 4096 != 0) {
                            int eocdPadding = (int) (4096 - (fileSize % 4096));
                            outputEocd2 = EocdRecord.createWithPaddedComment(outputEocd2, eocdPadding);
                            outputApkSigningBlockRequest = signerEngine.outputZipSections2(outputApkIn, new ByteBufferDataSource(outputCentralDir), DataSources.asDataSource(outputEocd2));
                            outputApkSigningBlock = outputApkSigningBlockRequest.getApkSigningBlock();
                            outputApkSigningBlockRequest.done();
                        }
                        dataSink = outputApkOut;
                        dataSink.consume(ByteBuffer.allocate(padding));
                        dataSink.consume(outputApkSigningBlock, 0, outputApkSigningBlock.length);
                        ZipUtils.setZipEocdCentralDirectoryOffset(outputEocd2, outputCentralDirStartOffset + padding + outputApkSigningBlock.length);
                        outputEocd = outputEocd2;
                    }
                    outputCentralDirDataSource.feed(0L, outputCentralDirDataSource.size(), outputApkOut);
                    dataSink.consume(outputEocd);
                    signerEngine.outputDone();
                    if (apkSigner.mV4SigningEnabled) {
                        signerEngine.signV4(outputApkIn, apkSigner.mOutputV4File, !apkSigner.mV4ErrorReportingEnabled);
                        return;
                    }
                    return;
                }
            }
        } catch (ZipFormatException e5) {
            throw new ApkFormatException("Malformed APK: not a ZIP archive", e5);
        }
    }

    private static void requestOutputEntryInspection(ApkSignerEngine signerEngine, String entryName, byte[] uncompressedData) throws IOException {
        ApkSignerEngine.InspectJarEntryRequest inspectEntryRequest = signerEngine.outputJarEntry(entryName);
        if (inspectEntryRequest != null) {
            inspectEntryRequest.getDataSink().consume(uncompressedData, 0, uncompressedData.length);
            inspectEntryRequest.done();
        }
    }

    private static long outputDataToOutputApk(String entryName, byte[] uncompressedData, long localFileHeaderOffset, List<CentralDirectoryRecord> outputCdRecords, int lastModifiedTimeForNewEntries, int lastModifiedDateForNewEntries, DataSink outputApkOut) throws IOException {
        ZipUtils.DeflateResult deflateResult = ZipUtils.deflate(ByteBuffer.wrap(uncompressedData));
        byte[] compressedData = deflateResult.output;
        long uncompressedDataCrc32 = deflateResult.inputCrc32;
        long numOfDataBytes = LocalFileRecord.outputRecordWithDeflateCompressedData(entryName, lastModifiedTimeForNewEntries, lastModifiedDateForNewEntries, compressedData, uncompressedDataCrc32, uncompressedData.length, outputApkOut);
        outputCdRecords.add(CentralDirectoryRecord.createWithDeflateCompressedData(entryName, lastModifiedTimeForNewEntries, lastModifiedDateForNewEntries, uncompressedDataCrc32, compressedData.length, uncompressedData.length, localFileHeaderOffset));
        return numOfDataBytes;
    }

    private static void fulfillInspectInputJarEntryRequest(DataSource lfhSection, LocalFileRecord localFileRecord, ApkSignerEngine.InspectJarEntryRequest inspectEntryRequest) throws IOException, ApkFormatException {
        try {
            localFileRecord.outputUncompressedData(lfhSection, inspectEntryRequest.getDataSink());
            inspectEntryRequest.done();
        } catch (ZipFormatException e) {
            throw new ApkFormatException("Malformed ZIP entry: " + localFileRecord.getName(), e);
        }
    }

    private static class OutputSizeAndDataOffset {
        public long dataOffsetBytes;
        public long outputBytes;

        public OutputSizeAndDataOffset(long outputBytes, long dataOffsetBytes) {
            this.outputBytes = outputBytes;
            this.dataOffsetBytes = dataOffsetBytes;
        }
    }

    private static OutputSizeAndDataOffset outputInputJarEntryLfhRecordPreservingDataAlignment(DataSource inputLfhSection, LocalFileRecord inputRecord, DataSink outputLfhSection, long outputOffset) throws IOException {
        long inputOffset = inputRecord.getStartOffsetInArchive();
        if (inputOffset == outputOffset) {
            return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
        }
        int dataAlignmentMultiple = getInputJarEntryDataAlignmentMultiple(inputRecord);
        if (dataAlignmentMultiple <= 1 || inputOffset % dataAlignmentMultiple == outputOffset % dataAlignmentMultiple) {
            return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
        }
        long inputDataStartOffset = inputRecord.getDataStartOffsetInRecord() + inputOffset;
        if (inputDataStartOffset % dataAlignmentMultiple != 0) {
            return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
        }
        ByteBuffer aligningExtra = createExtraFieldToAlignData(inputRecord.getExtra(), inputRecord.getExtraFieldStartOffsetInsideRecord() + outputOffset, dataAlignmentMultiple);
        long dataOffset = (inputRecord.getDataStartOffsetInRecord() + aligningExtra.remaining()) - inputRecord.getExtra().remaining();
        return new OutputSizeAndDataOffset(inputRecord.outputRecordWithModifiedExtra(inputLfhSection, aligningExtra, outputLfhSection), dataOffset);
    }

    private static int getInputJarEntryDataAlignmentMultiple(LocalFileRecord entry) {
        if (entry.isDataCompressed()) {
            return 1;
        }
        ByteBuffer extra = entry.getExtra();
        if (extra.hasRemaining()) {
            extra.order(ByteOrder.LITTLE_ENDIAN);
            while (true) {
                if (extra.remaining() < 4) {
                    break;
                }
                short headerId = extra.getShort();
                int dataSize = ZipUtils.getUnsignedInt16(extra);
                if (dataSize > extra.remaining()) {
                    break;
                }
                if (headerId != -9931) {
                    extra.position(extra.position() + dataSize);
                } else if (dataSize >= 2) {
                    return ZipUtils.getUnsignedInt16(extra);
                }
            }
        }
        if (entry.getName().endsWith(".so")) {
            return ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES;
        }
        return 4;
    }

    private static ByteBuffer createExtraFieldToAlignData(ByteBuffer original, long extraStartOffset, int dataAlignmentMultiple) {
        if (dataAlignmentMultiple <= 1) {
            return original;
        }
        ByteBuffer result = ByteBuffer.allocate(original.remaining() + 5 + dataAlignmentMultiple);
        result.order(ByteOrder.LITTLE_ENDIAN);
        while (original.remaining() >= 4) {
            short headerId = original.getShort();
            int dataSize = ZipUtils.getUnsignedInt16(original);
            if (dataSize > original.remaining()) {
                break;
            }
            if ((headerId == 0 && dataSize == 0) || headerId == -9931) {
                original.position(original.position() + dataSize);
            } else {
                original.position(original.position() - 4);
                int originalLimit = original.limit();
                original.limit(original.position() + 4 + dataSize);
                result.put(original);
                original.limit(originalLimit);
            }
        }
        long dataMinStartOffset = result.position() + extraStartOffset + 6;
        int paddingSizeBytes = (dataAlignmentMultiple - ((int) (dataMinStartOffset % dataAlignmentMultiple))) % dataAlignmentMultiple;
        result.putShort(ALIGNMENT_ZIP_EXTRA_DATA_FIELD_HEADER_ID);
        ZipUtils.putUnsignedInt16(result, paddingSizeBytes + 2);
        ZipUtils.putUnsignedInt16(result, dataAlignmentMultiple);
        result.position(result.position() + paddingSizeBytes);
        result.flip();
        return result;
    }

    private static ByteBuffer getZipCentralDirectory(DataSource apk, ApkUtils.ZipSections apkSections) throws IOException, ApkFormatException {
        long cdSizeBytes = apkSections.getZipCentralDirectorySizeBytes();
        if (cdSizeBytes > 2147483647L) {
            throw new ApkFormatException("ZIP Central Directory too large: " + cdSizeBytes);
        }
        long cdOffset = apkSections.getZipCentralDirectoryOffset();
        ByteBuffer cd = apk.getByteBuffer(cdOffset, (int) cdSizeBytes);
        cd.order(ByteOrder.LITTLE_ENDIAN);
        return cd;
    }

    private static List<CentralDirectoryRecord> parseZipCentralDirectory(ByteBuffer cd, ApkUtils.ZipSections apkSections) throws ApkFormatException {
        long cdOffset = apkSections.getZipCentralDirectoryOffset();
        int expectedCdRecordCount = apkSections.getZipCentralDirectoryRecordCount();
        List<CentralDirectoryRecord> cdRecords = new ArrayList<>(expectedCdRecordCount);
        Set<String> entryNames = new HashSet<>(expectedCdRecordCount);
        for (int i = 0; i < expectedCdRecordCount; i++) {
            int offsetInsideCd = cd.position();
            try {
                CentralDirectoryRecord cdRecord = CentralDirectoryRecord.getRecord(cd);
                String entryName = cdRecord.getName();
                if (!entryNames.add(entryName)) {
                    throw new ApkFormatException("Multiple ZIP entries with the same name: " + entryName);
                }
                cdRecords.add(cdRecord);
            } catch (ZipFormatException e) {
                throw new ApkFormatException("Malformed ZIP Central Directory record #" + (i + 1) + " at file offset " + (offsetInsideCd + cdOffset), e);
            }
        }
        if (cd.hasRemaining()) {
            throw new ApkFormatException("Unused space at the end of ZIP Central Directory: " + cd.remaining() + " bytes starting at file offset " + (cd.position() + cdOffset));
        }
        return cdRecords;
    }

    private static CentralDirectoryRecord findCdRecord(List<CentralDirectoryRecord> cdRecords, String name) {
        for (CentralDirectoryRecord cdRecord : cdRecords) {
            if (name.equals(cdRecord.getName())) {
                return cdRecord;
            }
        }
        return null;
    }

    static ByteBuffer getAndroidManifestFromApk(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, ApkFormatException, ZipFormatException {
        CentralDirectoryRecord androidManifestCdRecord = findCdRecord(cdRecords, "AndroidManifest.xml");
        if (androidManifestCdRecord == null) {
            throw new ApkFormatException("Missing AndroidManifest.xml");
        }
        return ByteBuffer.wrap(LocalFileRecord.getUncompressedData(lhfSection, androidManifestCdRecord, lhfSection.size()));
    }

    private static List<Hints.PatternWithRange> extractPinPatterns(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, ApkFormatException {
        CentralDirectoryRecord pinListCdRecord = findCdRecord(cdRecords, Hints.PIN_HINT_ASSET_ZIP_ENTRY_NAME);
        if (pinListCdRecord == null) {
            return null;
        }
        new ArrayList();
        try {
            byte[] patternBlob = LocalFileRecord.getUncompressedData(lhfSection, pinListCdRecord, lhfSection.size());
            List<Hints.PatternWithRange> pinPatterns = Hints.parsePinPatterns(patternBlob);
            return pinPatterns;
        } catch (ZipFormatException e) {
            throw new ApkFormatException("Bad " + pinListCdRecord);
        }
    }

    private static int getMinSdkVersionFromApk(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, MinSdkVersionException {
        try {
            ByteBuffer androidManifest = getAndroidManifestFromApk(cdRecords, lhfSection);
            return ApkUtils.getMinSdkVersionFromBinaryAndroidManifest(androidManifest);
        } catch (ApkFormatException | ZipFormatException e) {
            throw new MinSdkVersionException("Failed to determine APK's minimum supported Android platform version", e);
        }
    }

    public static class SignerConfig {
        private final List<X509Certificate> mCertificates;
        private boolean mDeterministicDsaSigning;
        private final String mName;
        private final PrivateKey mPrivateKey;

        private SignerConfig(String name, PrivateKey privateKey, List<X509Certificate> certificates, boolean deterministicDsaSigning) {
            this.mName = name;
            this.mPrivateKey = privateKey;
            this.mCertificates = Collections.unmodifiableList(new ArrayList(certificates));
            this.mDeterministicDsaSigning = deterministicDsaSigning;
        }

        public String getName() {
            return this.mName;
        }

        public PrivateKey getPrivateKey() {
            return this.mPrivateKey;
        }

        public List<X509Certificate> getCertificates() {
            return this.mCertificates;
        }

        public boolean getDeterministicDsaSigning() {
            return this.mDeterministicDsaSigning;
        }

        public static class Builder {
            private final List<X509Certificate> mCertificates;
            private final boolean mDeterministicDsaSigning;
            private final String mName;
            private final PrivateKey mPrivateKey;

            public Builder(String name, PrivateKey privateKey, List<X509Certificate> certificates) {
                this(name, privateKey, certificates, false);
            }

            public Builder(String name, PrivateKey privateKey, List<X509Certificate> certificates, boolean deterministicDsaSigning) {
                if (name.isEmpty()) {
                    throw new IllegalArgumentException("Empty name");
                }
                this.mName = name;
                this.mPrivateKey = privateKey;
                this.mCertificates = new ArrayList(certificates);
                this.mDeterministicDsaSigning = deterministicDsaSigning;
            }

            public SignerConfig build() {
                return new SignerConfig(this.mName, this.mPrivateKey, this.mCertificates, this.mDeterministicDsaSigning);
            }
        }
    }

    public static class Builder {
        private boolean mAlignFileSize;
        private String mCreatedBy;
        private boolean mDebuggableApkPermitted;
        private boolean mForceSourceStampOverwrite;
        private DataSource mInputApkDataSource;
        private File mInputApkFile;
        private Integer mMinSdkVersion;
        private boolean mOtherSignersSignaturesPreserved;
        private DataSink mOutputApkDataSink;
        private DataSource mOutputApkDataSource;
        private File mOutputApkFile;
        private File mOutputV4File;
        private int mRotationMinSdkVersion;
        private boolean mRotationTargetsDevRelease;
        private final List<SignerConfig> mSignerConfigs;
        private final ApkSignerEngine mSignerEngine;
        private SigningCertificateLineage mSigningCertificateLineage;
        private SignerConfig mSourceStampSignerConfig;
        private SigningCertificateLineage mSourceStampSigningCertificateLineage;
        private boolean mSourceStampTimestampEnabled;
        private boolean mV1SigningEnabled;
        private boolean mV2SigningEnabled;
        private boolean mV3SigningEnabled;
        private boolean mV3SigningExplicitlyDisabled;
        private boolean mV3SigningExplicitlyEnabled;
        private boolean mV4ErrorReportingEnabled;
        private boolean mV4SigningEnabled;
        private boolean mVerityEnabled;

        public Builder(List<SignerConfig> signerConfigs) {
            this.mForceSourceStampOverwrite = false;
            this.mSourceStampTimestampEnabled = true;
            this.mV1SigningEnabled = true;
            this.mV2SigningEnabled = true;
            this.mV3SigningEnabled = true;
            this.mV4SigningEnabled = false;
            this.mAlignFileSize = false;
            this.mVerityEnabled = false;
            this.mV4ErrorReportingEnabled = false;
            this.mDebuggableApkPermitted = true;
            this.mRotationMinSdkVersion = 33;
            this.mRotationTargetsDevRelease = false;
            this.mV3SigningExplicitlyDisabled = false;
            this.mV3SigningExplicitlyEnabled = false;
            if (!signerConfigs.isEmpty()) {
                if (signerConfigs.size() > 1) {
                    this.mV3SigningEnabled = false;
                }
                this.mSignerConfigs = new ArrayList(signerConfigs);
                this.mSignerEngine = null;
                return;
            }
            throw new IllegalArgumentException("At least one signer config must be provided");
        }

        public Builder(ApkSignerEngine signerEngine) {
            this.mForceSourceStampOverwrite = false;
            this.mSourceStampTimestampEnabled = true;
            this.mV1SigningEnabled = true;
            this.mV2SigningEnabled = true;
            this.mV3SigningEnabled = true;
            this.mV4SigningEnabled = false;
            this.mAlignFileSize = false;
            this.mVerityEnabled = false;
            this.mV4ErrorReportingEnabled = false;
            this.mDebuggableApkPermitted = true;
            this.mRotationMinSdkVersion = 33;
            this.mRotationTargetsDevRelease = false;
            this.mV3SigningExplicitlyDisabled = false;
            this.mV3SigningExplicitlyEnabled = false;
            if (signerEngine == null) {
                throw new NullPointerException("signerEngine == null");
            }
            this.mSignerEngine = signerEngine;
            this.mSignerConfigs = null;
        }

        public Builder setSourceStampSignerConfig(SignerConfig sourceStampSignerConfig) {
            this.mSourceStampSignerConfig = sourceStampSignerConfig;
            return this;
        }

        public Builder setSourceStampSigningCertificateLineage(SigningCertificateLineage sourceStampSigningCertificateLineage) {
            this.mSourceStampSigningCertificateLineage = sourceStampSigningCertificateLineage;
            return this;
        }

        public Builder setForceSourceStampOverwrite(boolean force) {
            this.mForceSourceStampOverwrite = force;
            return this;
        }

        public Builder setSourceStampTimestampEnabled(boolean value) {
            this.mSourceStampTimestampEnabled = value;
            return this;
        }

        public Builder setInputApk(File inputApk) {
            if (inputApk == null) {
                throw new NullPointerException("inputApk == null");
            }
            this.mInputApkFile = inputApk;
            this.mInputApkDataSource = null;
            return this;
        }

        public Builder setInputApk(DataSource inputApk) {
            if (inputApk == null) {
                throw new NullPointerException("inputApk == null");
            }
            this.mInputApkDataSource = inputApk;
            this.mInputApkFile = null;
            return this;
        }

        public Builder setOutputApk(File outputApk) {
            if (outputApk == null) {
                throw new NullPointerException("outputApk == null");
            }
            this.mOutputApkFile = outputApk;
            this.mOutputApkDataSink = null;
            this.mOutputApkDataSource = null;
            return this;
        }

        public Builder setOutputApk(ReadableDataSink outputApk) {
            if (outputApk == null) {
                throw new NullPointerException("outputApk == null");
            }
            return setOutputApk(outputApk, outputApk);
        }

        public Builder setOutputApk(DataSink outputApkOut, DataSource outputApkIn) {
            if (outputApkOut == null) {
                throw new NullPointerException("outputApkOut == null");
            }
            if (outputApkIn == null) {
                throw new NullPointerException("outputApkIn == null");
            }
            this.mOutputApkFile = null;
            this.mOutputApkDataSink = outputApkOut;
            this.mOutputApkDataSource = outputApkIn;
            return this;
        }

        public Builder setV4SignatureOutputFile(File v4SignatureOutputFile) {
            if (v4SignatureOutputFile == null) {
                throw new NullPointerException("v4HashRootOutputFile == null");
            }
            this.mOutputV4File = v4SignatureOutputFile;
            return this;
        }

        public Builder setMinSdkVersion(int minSdkVersion) {
            checkInitializedWithoutEngine();
            this.mMinSdkVersion = Integer.valueOf(minSdkVersion);
            return this;
        }

        public Builder setMinSdkVersionForRotation(int minSdkVersion) {
            checkInitializedWithoutEngine();
            if (minSdkVersion < 33) {
                this.mRotationMinSdkVersion = 28;
            } else {
                this.mRotationMinSdkVersion = minSdkVersion;
            }
            return this;
        }

        public Builder setRotationTargetsDevRelease(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mRotationTargetsDevRelease = enabled;
            return this;
        }

        public Builder setV1SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV1SigningEnabled = enabled;
            return this;
        }

        public Builder setV2SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV2SigningEnabled = enabled;
            return this;
        }

        public Builder setV3SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV3SigningEnabled = enabled;
            if (enabled) {
                this.mV3SigningExplicitlyEnabled = true;
            } else {
                this.mV3SigningExplicitlyDisabled = true;
            }
            return this;
        }

        public Builder setV4SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV4SigningEnabled = enabled;
            this.mV4ErrorReportingEnabled = enabled;
            return this;
        }

        public Builder setV4ErrorReportingEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV4ErrorReportingEnabled = enabled;
            return this;
        }

        public Builder setAlignFileSize(boolean alignFileSize) {
            checkInitializedWithoutEngine();
            this.mAlignFileSize = alignFileSize;
            return this;
        }

        public Builder setVerityEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mVerityEnabled = enabled;
            return this;
        }

        public Builder setDebuggableApkPermitted(boolean permitted) {
            checkInitializedWithoutEngine();
            this.mDebuggableApkPermitted = permitted;
            return this;
        }

        public Builder setOtherSignersSignaturesPreserved(boolean preserved) {
            checkInitializedWithoutEngine();
            this.mOtherSignersSignaturesPreserved = preserved;
            return this;
        }

        public Builder setCreatedBy(String createdBy) {
            checkInitializedWithoutEngine();
            if (createdBy == null) {
                throw new NullPointerException();
            }
            this.mCreatedBy = createdBy;
            return this;
        }

        private void checkInitializedWithoutEngine() {
            if (this.mSignerEngine != null) {
                throw new IllegalStateException("Operation is not available when builder initialized with an engine");
            }
        }

        public Builder setSigningCertificateLineage(SigningCertificateLineage signingCertificateLineage) {
            if (signingCertificateLineage != null) {
                this.mV3SigningEnabled = true;
                this.mSigningCertificateLineage = signingCertificateLineage;
            }
            return this;
        }

        public ApkSigner build() {
            if (this.mV3SigningExplicitlyDisabled && this.mV3SigningExplicitlyEnabled) {
                throw new IllegalStateException("Builder configured to both enable and disable APK Signature Scheme v3 signing");
            }
            if (this.mV3SigningExplicitlyDisabled) {
                this.mV3SigningEnabled = false;
            }
            if (this.mV3SigningExplicitlyEnabled) {
                this.mV3SigningEnabled = true;
            }
            if (this.mV4SigningEnabled && !this.mV2SigningEnabled && !this.mV3SigningEnabled) {
                if (!this.mV4ErrorReportingEnabled) {
                    this.mV4SigningEnabled = false;
                } else {
                    throw new IllegalStateException("APK Signature Scheme v4 signing requires at least v2 or v3 signing to be enabled");
                }
            }
            return new ApkSigner(this.mSignerConfigs, this.mSourceStampSignerConfig, this.mSourceStampSigningCertificateLineage, this.mForceSourceStampOverwrite, this.mSourceStampTimestampEnabled, this.mMinSdkVersion, this.mRotationMinSdkVersion, this.mRotationTargetsDevRelease, this.mV1SigningEnabled, this.mV2SigningEnabled, this.mV3SigningEnabled, this.mV4SigningEnabled, this.mAlignFileSize, this.mVerityEnabled, this.mV4ErrorReportingEnabled, this.mDebuggableApkPermitted, this.mOtherSignersSignaturesPreserved, this.mCreatedBy, this.mSignerEngine, this.mInputApkFile, this.mInputApkDataSource, this.mOutputApkFile, this.mOutputApkDataSink, this.mOutputApkDataSource, this.mOutputV4File, this.mSigningCertificateLineage);
        }
    }
}
