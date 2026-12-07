package com.android.apksig;

import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkUtilsLite;
import com.android.apksig.internal.apk.ApkSigResult;
import com.android.apksig.internal.apk.ApkSignerInfo;
import com.android.apksig.internal.apk.ApkSigningBlockUtilsLite;
import com.android.apksig.internal.apk.ContentDigestAlgorithm;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.apk.SignatureInfo;
import com.android.apksig.internal.apk.SignatureNotFoundException;
import com.android.apksig.internal.apk.stamp.V2SourceStampVerifier;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import com.android.apksig.internal.zip.CentralDirectoryRecord;
import com.android.apksig.internal.zip.LocalFileRecord;
import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import com.android.apksig.zip.ZipFormatException;
import com.android.apksig.zip.ZipSections;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.security.NoSuchAlgorithmException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class SourceStampVerifier {
    private final DataSource mApkDataSource;
    private final File mApkFile;
    private final int mMaxSdkVersion;
    private final int mMinSdkVersion;

    private SourceStampVerifier(File apkFile, DataSource apkDataSource, int minSdkVersion, int maxSdkVersion) {
        this.mApkFile = apkFile;
        this.mApkDataSource = apkDataSource;
        this.mMinSdkVersion = minSdkVersion;
        this.mMaxSdkVersion = maxSdkVersion;
    }

    public Result verifySourceStamp() {
        return verifySourceStamp(null);
    }

    public Result verifySourceStamp(String expectedCertDigest) {
        DataSource apk;
        Closeable in = null;
        try {
            try {
                if (this.mApkDataSource != null) {
                    apk = this.mApkDataSource;
                } else {
                    if (this.mApkFile == null) {
                        throw new IllegalStateException("APK not provided");
                    }
                    RandomAccessFile f = new RandomAccessFile(this.mApkFile, "r");
                    in = f;
                    apk = DataSources.asDataSource(f, 0L, f.length());
                }
                Result verifySourceStamp = verifySourceStamp(apk, expectedCertDigest);
                if (in != null) {
                    try {
                        in.close();
                    } catch (IOException e) {
                    }
                }
                return verifySourceStamp;
            } catch (IOException e2) {
                Result result = new Result();
                result.addVerificationError(29, e2);
                if (0 != 0) {
                    try {
                        in.close();
                    } catch (IOException e3) {
                    }
                }
                return result;
            }
        } catch (Throwable th) {
            if (0 != 0) {
                try {
                    in.close();
                } catch (IOException e4) {
                }
            }
            throw th;
        }
    }

    private Result verifySourceStamp(DataSource apk, String expectedCertDigest) {
        CentralDirectoryRecord sourceStampCdRecord;
        SignatureInfo signatureInfo;
        SignatureInfo signatureInfo2;
        boolean stampSigningBlockFound;
        Result result = new Result();
        try {
            try {
                ZipSections zipSections = ApkUtilsLite.findZipSections(apk);
                List<CentralDirectoryRecord> cdRecords = ZipUtils.parseZipCentralDirectory(apk, zipSections);
                Iterator<CentralDirectoryRecord> it = cdRecords.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        sourceStampCdRecord = null;
                        break;
                    }
                    CentralDirectoryRecord cdRecord = it.next();
                    if ("stamp-cert-sha256".equals(cdRecord.getName())) {
                        sourceStampCdRecord = cdRecord;
                        break;
                    }
                }
                int i = 24;
                if (sourceStampCdRecord == null) {
                    try {
                        ApkSigningBlockUtilsLite.findSignature(apk, zipSections, 1845461005);
                        stampSigningBlockFound = true;
                    } catch (SignatureNotFoundException e) {
                        stampSigningBlockFound = false;
                    }
                    if (!stampSigningBlockFound) {
                        i = 25;
                    }
                    result.addVerificationError(i, new Object[0]);
                    return result;
                }
                byte[] sourceStampCertificateDigest = LocalFileRecord.getUncompressedData(apk, sourceStampCdRecord, zipSections.getZipCentralDirectoryOffset());
                if (expectedCertDigest != null) {
                    String actualCertDigest = ApkSigningBlockUtilsLite.toHex(sourceStampCertificateDigest);
                    if (!expectedCertDigest.equalsIgnoreCase(actualCertDigest)) {
                        result.addVerificationError(23, actualCertDigest, expectedCertDigest);
                        return result;
                    }
                }
                Map<Integer, Map<ContentDigestAlgorithm, byte[]>> signatureSchemeApkContentDigests = new HashMap<>();
                if (this.mMaxSdkVersion >= 28) {
                    try {
                        signatureInfo2 = ApkSigningBlockUtilsLite.findSignature(apk, zipSections, -262969152);
                    } catch (SignatureNotFoundException e2) {
                        signatureInfo2 = null;
                    }
                    if (signatureInfo2 != null) {
                        Map<ContentDigestAlgorithm, byte[]> apkContentDigests = new EnumMap<>(ContentDigestAlgorithm.class);
                        parseSigners(signatureInfo2.signatureBlock, 3, apkContentDigests, result);
                        signatureSchemeApkContentDigests.put(3, apkContentDigests);
                    }
                }
                if (this.mMaxSdkVersion >= 24 && (this.mMinSdkVersion < 28 || signatureSchemeApkContentDigests.isEmpty())) {
                    try {
                        signatureInfo = ApkSigningBlockUtilsLite.findSignature(apk, zipSections, 1896449818);
                    } catch (SignatureNotFoundException e3) {
                        signatureInfo = null;
                    }
                    if (signatureInfo != null) {
                        Map<ContentDigestAlgorithm, byte[]> apkContentDigests2 = new EnumMap<>(ContentDigestAlgorithm.class);
                        parseSigners(signatureInfo.signatureBlock, 2, apkContentDigests2, result);
                        signatureSchemeApkContentDigests.put(2, apkContentDigests2);
                    }
                }
                if (this.mMinSdkVersion < 24 || signatureSchemeApkContentDigests.isEmpty()) {
                    signatureSchemeApkContentDigests.put(1, getApkContentDigestFromV1SigningScheme(cdRecords, apk, zipSections, result));
                }
                ApkSigResult sourceStampResult = V2SourceStampVerifier.verify(apk, zipSections, sourceStampCertificateDigest, signatureSchemeApkContentDigests, this.mMinSdkVersion, this.mMaxSdkVersion);
                result.mergeFrom(sourceStampResult);
                return result;
            } catch (SignatureNotFoundException e4) {
                result.addVerificationError(30, new Object[0]);
                return result;
            }
        } catch (ApkFormatException e5) {
            e = e5;
            result.addVerificationError(28, e);
            return result;
        } catch (ZipFormatException e6) {
            e = e6;
            result.addVerificationError(28, e);
            return result;
        } catch (IOException e7) {
            e = e7;
            result.addVerificationError(28, e);
            return result;
        } catch (NoSuchAlgorithmException e8) {
            result.addVerificationError(29, e8);
            return result;
        }
    }

    public static void parseSigners(ByteBuffer apkSignatureSchemeBlock, int apkSigSchemeVersion, Map<ContentDigestAlgorithm, byte[]> apkContentDigests, Result result) {
        int i = 1;
        boolean isV2Block = apkSigSchemeVersion == 2;
        try {
            ByteBuffer signers = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(apkSignatureSchemeBlock);
            if (!signers.hasRemaining()) {
                result.addVerificationWarning(isV2Block ? 2 : 10, new Object[0]);
                return;
            }
            try {
                CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
                while (signers.hasRemaining()) {
                    Result.SignerInfo signerInfo = new Result.SignerInfo();
                    if (isV2Block) {
                        result.addV2Signer(signerInfo);
                    } else {
                        result.addV3Signer(signerInfo);
                    }
                    try {
                        ByteBuffer signer = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(signers);
                        parseSigner(signer, apkSigSchemeVersion, certFactory, apkContentDigests, signerInfo);
                    } catch (ApkFormatException | BufferUnderflowException e) {
                        signerInfo.addVerificationWarning(isV2Block ? 3 : 11, new Object[0]);
                        return;
                    }
                }
            } catch (CertificateException e2) {
                throw new RuntimeException("Failed to obtain X.509 CertificateFactory", e2);
            }
        } catch (ApkFormatException e3) {
            if (!isV2Block) {
                i = 9;
            }
            result.addVerificationWarning(i, new Object[0]);
        }
    }

    private static void parseSigner(ByteBuffer signerBlock, int apkSigSchemeVersion, CertificateFactory certFactory, Map<ContentDigestAlgorithm, byte[]> apkContentDigests, Result.SignerInfo signerInfo) throws ApkFormatException {
        boolean isV2Signer = apkSigSchemeVersion == 2;
        ByteBuffer signedData = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(signerBlock);
        ByteBuffer digests = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(signedData);
        ByteBuffer certificates = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(signedData);
        while (digests.hasRemaining()) {
            try {
                ByteBuffer digest = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(digests);
                int sigAlgorithmId = digest.getInt();
                byte[] digestBytes = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(digest);
                SignatureAlgorithm signatureAlgorithm = SignatureAlgorithm.findById(sigAlgorithmId);
                if (signatureAlgorithm != null) {
                    apkContentDigests.put(signatureAlgorithm.getContentDigestAlgorithm(), digestBytes);
                }
            } catch (ApkFormatException | BufferUnderflowException e) {
                signerInfo.addVerificationWarning(isV2Signer ? 8 : 16, new Object[0]);
                return;
            }
        }
        if (certificates.hasRemaining()) {
            byte[] encodedCert = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(certificates);
            try {
                X509Certificate certificate = (X509Certificate) certFactory.generateCertificate(new ByteArrayInputStream(encodedCert));
                signerInfo.setSigningCertificate(new GuaranteedEncodedFormX509Certificate(certificate, encodedCert));
            } catch (CertificateException e2) {
                signerInfo.addVerificationWarning(isV2Signer ? 6 : 14, new Object[0]);
                return;
            }
        }
        if (signerInfo.getSigningCertificate() == null) {
            signerInfo.addVerificationWarning(isV2Signer ? 7 : 15, new Object[0]);
        }
    }

    private static Map<ContentDigestAlgorithm, byte[]> getApkContentDigestFromV1SigningScheme(List<CentralDirectoryRecord> cdRecords, DataSource apk, ZipSections zipSections, Result result) throws IOException, ApkFormatException {
        CentralDirectoryRecord manifestCdRecord = null;
        List<CentralDirectoryRecord> signatureBlockRecords = new ArrayList<>(1);
        Map<ContentDigestAlgorithm, byte[]> v1ContentDigest = new EnumMap<>(ContentDigestAlgorithm.class);
        for (CentralDirectoryRecord cdRecord : cdRecords) {
            String cdRecordName = cdRecord.getName();
            if (cdRecordName != null) {
                if (manifestCdRecord == null && "META-INF/MANIFEST.MF".equals(cdRecordName)) {
                    manifestCdRecord = cdRecord;
                } else if (cdRecordName.startsWith("META-INF/") && (cdRecordName.endsWith(".RSA") || cdRecordName.endsWith(".DSA") || cdRecordName.endsWith(".EC"))) {
                    signatureBlockRecords.add(cdRecord);
                }
            }
        }
        if (manifestCdRecord == null) {
            return v1ContentDigest;
        }
        if (signatureBlockRecords.isEmpty()) {
            result.addVerificationWarning(36, new Object[0]);
        } else {
            for (CentralDirectoryRecord signatureBlockRecord : signatureBlockRecords) {
                try {
                    CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
                    byte[] signatureBlockBytes = LocalFileRecord.getUncompressedData(apk, signatureBlockRecord, zipSections.getZipCentralDirectoryOffset());
                    Iterator<? extends Certificate> it = certFactory.generateCertificates(new ByteArrayInputStream(signatureBlockBytes)).iterator();
                    while (true) {
                        if (it.hasNext()) {
                            Certificate certificate = it.next();
                            if (certificate instanceof X509Certificate) {
                                Result.SignerInfo signerInfo = new Result.SignerInfo();
                                signerInfo.setSigningCertificate((X509Certificate) certificate);
                                result.addV1Signer(signerInfo);
                                break;
                            }
                        }
                    }
                } catch (ZipFormatException e) {
                    throw new ApkFormatException("Failed to read APK", e);
                } catch (CertificateException e2) {
                    result.addVerificationWarning(37, signatureBlockRecord.getName(), e2);
                }
            }
        }
        try {
            byte[] manifestBytes = LocalFileRecord.getUncompressedData(apk, manifestCdRecord, zipSections.getZipCentralDirectoryOffset());
            v1ContentDigest.put(ContentDigestAlgorithm.SHA256, ApkUtilsLite.computeSha256DigestBytes(manifestBytes));
            return v1ContentDigest;
        } catch (ZipFormatException e3) {
            throw new ApkFormatException("Failed to read APK", e3);
        }
    }

    public static class Result {
        private SourceStampInfo mSourceStampInfo;
        private boolean mVerified;
        private final List<SignerInfo> mV1SchemeSigners = new ArrayList();
        private final List<SignerInfo> mV2SchemeSigners = new ArrayList();
        private final List<SignerInfo> mV3SchemeSigners = new ArrayList();
        private final List<List<SignerInfo>> mAllSchemeSigners = Arrays.asList(this.mV1SchemeSigners, this.mV2SchemeSigners, this.mV3SchemeSigners);
        private final List<ApkVerificationIssue> mErrors = new ArrayList();
        private final List<ApkVerificationIssue> mWarnings = new ArrayList();

        void addVerificationError(int errorId, Object... params) {
            this.mErrors.add(new ApkVerificationIssue(errorId, params));
        }

        void addVerificationWarning(int warningId, Object... params) {
            this.mWarnings.add(new ApkVerificationIssue(warningId, params));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addV1Signer(SignerInfo signerInfo) {
            this.mV1SchemeSigners.add(signerInfo);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addV2Signer(SignerInfo signerInfo) {
            this.mV2SchemeSigners.add(signerInfo);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addV3Signer(SignerInfo signerInfo) {
            this.mV3SchemeSigners.add(signerInfo);
        }

        public boolean isVerified() {
            return this.mVerified;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void mergeFrom(ApkSigResult source) {
            switch (source.signatureSchemeVersion) {
                case 0:
                    this.mVerified = source.verified;
                    if (!source.mSigners.isEmpty()) {
                        this.mSourceStampInfo = new SourceStampInfo(source.mSigners.get(0));
                        return;
                    }
                    return;
                default:
                    throw new IllegalArgumentException("Unknown ApkSigResult Signing Block Scheme Id " + source.signatureSchemeVersion);
            }
        }

        public List<SignerInfo> getV1SchemeSigners() {
            return this.mV1SchemeSigners;
        }

        public List<SignerInfo> getV2SchemeSigners() {
            return this.mV2SchemeSigners;
        }

        public List<SignerInfo> getV3SchemeSigners() {
            return this.mV3SchemeSigners;
        }

        public SourceStampInfo getSourceStampInfo() {
            return this.mSourceStampInfo;
        }

        public boolean containsErrors() {
            if (!this.mErrors.isEmpty()) {
                return true;
            }
            for (List<SignerInfo> signers : this.mAllSchemeSigners) {
                for (SignerInfo signer : signers) {
                    if (signer.containsErrors()) {
                        return true;
                    }
                }
            }
            return this.mSourceStampInfo != null && this.mSourceStampInfo.containsErrors();
        }

        public List<ApkVerificationIssue> getErrors() {
            return this.mErrors;
        }

        public List<ApkVerificationIssue> getWarnings() {
            return this.mWarnings;
        }

        public List<ApkVerificationIssue> getAllErrors() {
            List<ApkVerificationIssue> errors = new ArrayList<>();
            errors.addAll(this.mErrors);
            for (List<SignerInfo> signers : this.mAllSchemeSigners) {
                for (SignerInfo signer : signers) {
                    errors.addAll(signer.getErrors());
                }
            }
            if (this.mSourceStampInfo != null) {
                errors.addAll(this.mSourceStampInfo.getErrors());
            }
            return errors;
        }

        public List<ApkVerificationIssue> getAllWarnings() {
            List<ApkVerificationIssue> warnings = new ArrayList<>();
            warnings.addAll(this.mWarnings);
            for (List<SignerInfo> signers : this.mAllSchemeSigners) {
                for (SignerInfo signer : signers) {
                    warnings.addAll(signer.getWarnings());
                }
            }
            if (this.mSourceStampInfo != null) {
                warnings.addAll(this.mSourceStampInfo.getWarnings());
            }
            return warnings;
        }

        public static class SignerInfo {
            private X509Certificate mSigningCertificate;
            private final List<ApkVerificationIssue> mErrors = new ArrayList();
            private final List<ApkVerificationIssue> mWarnings = new ArrayList();

            void setSigningCertificate(X509Certificate signingCertificate) {
                this.mSigningCertificate = signingCertificate;
            }

            void addVerificationError(int errorId, Object... params) {
                this.mErrors.add(new ApkVerificationIssue(errorId, params));
            }

            void addVerificationWarning(int warningId, Object... params) {
                this.mWarnings.add(new ApkVerificationIssue(warningId, params));
            }

            public X509Certificate getSigningCertificate() {
                return this.mSigningCertificate;
            }

            public List<ApkVerificationIssue> getErrors() {
                return this.mErrors;
            }

            public List<ApkVerificationIssue> getWarnings() {
                return this.mWarnings;
            }

            public boolean containsErrors() {
                return !this.mErrors.isEmpty();
            }
        }

        public static class SourceStampInfo {
            private static final boolean mWarningsAsErrors = true;
            private final List<X509Certificate> mCertificateLineage;
            private final List<X509Certificate> mCertificates;
            private final List<ApkVerificationIssue> mErrors;
            private final List<ApkVerificationIssue> mInfoMessages;
            private final long mTimestamp;
            private final List<ApkVerificationIssue> mWarnings;

            private SourceStampInfo(ApkSignerInfo result) {
                this.mErrors = new ArrayList();
                this.mWarnings = new ArrayList();
                this.mInfoMessages = new ArrayList();
                this.mCertificates = result.certs;
                this.mCertificateLineage = result.certificateLineage;
                this.mErrors.addAll(result.getErrors());
                this.mWarnings.addAll(result.getWarnings());
                this.mInfoMessages.addAll(result.getInfoMessages());
                this.mTimestamp = result.timestamp;
            }

            public X509Certificate getCertificate() {
                if (this.mCertificates.isEmpty()) {
                    return null;
                }
                return this.mCertificates.get(0);
            }

            public List<X509Certificate> getCertificatesInLineage() {
                return this.mCertificateLineage;
            }

            public boolean containsErrors() {
                if (this.mErrors.isEmpty() && this.mWarnings.isEmpty()) {
                    return false;
                }
                return mWarningsAsErrors;
            }

            public boolean containsInfoMessages() {
                return this.mInfoMessages.isEmpty() ^ mWarningsAsErrors;
            }

            public List<ApkVerificationIssue> getErrors() {
                List<ApkVerificationIssue> result = new ArrayList<>();
                result.addAll(this.mErrors);
                result.addAll(this.mWarnings);
                return result;
            }

            public List<ApkVerificationIssue> getWarnings() {
                return this.mWarnings;
            }

            public List<ApkVerificationIssue> getInfoMessages() {
                return this.mInfoMessages;
            }

            public long getTimestampEpochSeconds() {
                return this.mTimestamp;
            }
        }
    }

    public static class Builder {
        private final DataSource mApkDataSource;
        private final File mApkFile;
        private int mMinSdkVersion = 1;
        private int mMaxSdkVersion = Integer.MAX_VALUE;

        public Builder(File apk) {
            if (apk == null) {
                throw new NullPointerException("apk == null");
            }
            this.mApkFile = apk;
            this.mApkDataSource = null;
        }

        public Builder(DataSource apk) {
            if (apk == null) {
                throw new NullPointerException("apk == null");
            }
            this.mApkDataSource = apk;
            this.mApkFile = null;
        }

        public Builder setMinCheckedPlatformVersion(int minSdkVersion) {
            this.mMinSdkVersion = minSdkVersion;
            return this;
        }

        public Builder setMaxCheckedPlatformVersion(int maxSdkVersion) {
            this.mMaxSdkVersion = maxSdkVersion;
            return this;
        }

        public SourceStampVerifier build() {
            return new SourceStampVerifier(this.mApkFile, this.mApkDataSource, this.mMinSdkVersion, this.mMaxSdkVersion);
        }
    }
}
