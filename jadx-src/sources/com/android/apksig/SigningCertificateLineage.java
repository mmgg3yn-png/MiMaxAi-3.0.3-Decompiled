package com.android.apksig;

import com.android.apksig.DefaultApkSignerEngine;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.apk.SignatureInfo;
import com.android.apksig.internal.apk.v3.V3SchemeSigner;
import com.android.apksig.internal.apk.v3.V3SigningCertificateLineage;
import com.android.apksig.internal.util.ByteBufferUtils;
import com.android.apksig.internal.util.Pair;
import com.android.apksig.internal.util.RandomAccessFileDataSink;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import com.android.apksig.zip.ZipFormatException;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.SignatureException;
import java.security.cert.CertificateEncodingException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
public class SigningCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;
    public static final int MAGIC = 1056913873;
    private static final int PAST_CERT_AUTH = 16;
    private static final int PAST_CERT_INSTALLED_DATA = 1;
    private static final int PAST_CERT_PERMISSION = 4;
    private static final int PAST_CERT_ROLLBACK = 8;
    private static final int PAST_CERT_SHARED_USER_ID = 2;
    private final int mMinSdkVersion;
    private final List<V3SigningCertificateLineage.SigningCertificateNode> mSigningLineage;

    private SigningCertificateLineage(int minSdkVersion, List<V3SigningCertificateLineage.SigningCertificateNode> list) {
        this.mMinSdkVersion = minSdkVersion;
        this.mSigningLineage = list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SigningCertificateLineage createSigningLineage(int minSdkVersion, SignerConfig parent, SignerCapabilities parentCapabilities, SignerConfig child, SignerCapabilities childCapabilities) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        SigningCertificateLineage signingCertificateLineage = new SigningCertificateLineage(minSdkVersion, new ArrayList());
        return signingCertificateLineage.spawnFirstDescendant(parent, parentCapabilities).spawnDescendant(parent, child, childCapabilities);
    }

    public static SigningCertificateLineage readFromBytes(byte[] lineageBytes) throws IOException {
        return readFromDataSource(DataSources.asDataSource(ByteBuffer.wrap(lineageBytes)));
    }

    public static SigningCertificateLineage readFromFile(File file) throws IOException {
        if (file == null) {
            throw new NullPointerException("file == null");
        }
        RandomAccessFile inputFile = new RandomAccessFile(file, "r");
        return readFromDataSource(DataSources.asDataSource(inputFile));
    }

    public static SigningCertificateLineage readFromDataSource(DataSource dataSource) throws IOException {
        if (dataSource == null) {
            throw new NullPointerException("dataSource == null");
        }
        ByteBuffer inBuff = dataSource.getByteBuffer(0L, (int) dataSource.size());
        inBuff.order(ByteOrder.LITTLE_ENDIAN);
        return read(inBuff);
    }

    public static SigningCertificateLineage readFromV3AttributeValue(byte[] attrValue) throws IOException {
        List<V3SigningCertificateLineage.SigningCertificateNode> parsedLineage = V3SigningCertificateLineage.readSigningCertificateLineage(ByteBuffer.wrap(attrValue).order(ByteOrder.LITTLE_ENDIAN));
        int minSdkVersion = calculateMinSdkVersion(parsedLineage);
        return new SigningCertificateLineage(minSdkVersion, parsedLineage);
    }

    public static SigningCertificateLineage readFromApkFile(File apkFile) throws IOException, ApkFormatException {
        RandomAccessFile f = new RandomAccessFile(apkFile, "r");
        try {
            DataSource apk = DataSources.asDataSource(f, 0L, f.length());
            SigningCertificateLineage readFromApkDataSource = readFromApkDataSource(apk);
            f.close();
            return readFromApkDataSource;
        } catch (Throwable th) {
            try {
                f.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static SigningCertificateLineage readFromApkDataSource(DataSource apk) throws IOException, ApkFormatException {
        try {
            ApkUtils.ZipSections zipSections = ApkUtils.findZipSections(apk);
            List<SignatureInfo> signatureInfoList = new ArrayList<>();
            try {
                ApkSigningBlockUtils.Result result = new ApkSigningBlockUtils.Result(31);
                signatureInfoList.add(ApkSigningBlockUtils.findSignature(apk, zipSections, 462663009, result));
            } catch (ApkSigningBlockUtils.SignatureNotFoundException e) {
            }
            try {
                ApkSigningBlockUtils.Result result2 = new ApkSigningBlockUtils.Result(3);
                signatureInfoList.add(ApkSigningBlockUtils.findSignature(apk, zipSections, -262969152, result2));
            } catch (ApkSigningBlockUtils.SignatureNotFoundException e2) {
            }
            if (signatureInfoList.isEmpty()) {
                throw new IllegalArgumentException("The provided APK does not contain a valid V3 signature block.");
            }
            List<SigningCertificateLineage> lineages = new ArrayList<>(1);
            for (SignatureInfo signatureInfo : signatureInfoList) {
                ByteBuffer signers = ApkSigningBlockUtils.getLengthPrefixedSlice(signatureInfo.signatureBlock);
                while (signers.hasRemaining()) {
                    ByteBuffer signer = ApkSigningBlockUtils.getLengthPrefixedSlice(signers);
                    ByteBuffer signedData = ApkSigningBlockUtils.getLengthPrefixedSlice(signer);
                    try {
                        SigningCertificateLineage lineage = readFromSignedData(signedData);
                        lineages.add(lineage);
                    } catch (IllegalArgumentException e3) {
                    }
                }
            }
            if (lineages.isEmpty()) {
                throw new IllegalArgumentException("The provided APK does not contain a valid lineage.");
            }
            if (lineages.size() > 1) {
                SigningCertificateLineage result3 = consolidateLineages(lineages);
                return result3;
            }
            SigningCertificateLineage result4 = lineages.get(0);
            return result4;
        } catch (ZipFormatException e4) {
            throw new ApkFormatException(e4.getMessage());
        }
    }

    public static SigningCertificateLineage readFromSignedData(ByteBuffer signedData) throws IOException, ApkFormatException {
        ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        signedData.getInt();
        signedData.getInt();
        ByteBuffer additionalAttributes = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        List<SigningCertificateLineage> lineages = new ArrayList<>(1);
        while (additionalAttributes.hasRemaining()) {
            ByteBuffer attribute = ApkSigningBlockUtils.getLengthPrefixedSlice(additionalAttributes);
            int id = attribute.getInt();
            if (id == 1000370060) {
                byte[] value = ByteBufferUtils.toByteArray(attribute);
                SigningCertificateLineage lineage = readFromV3AttributeValue(value);
                lineages.add(lineage);
            }
        }
        if (lineages.isEmpty()) {
            throw new IllegalArgumentException("The signed data does not contain a valid lineage.");
        }
        if (lineages.size() > 1) {
            SigningCertificateLineage result = consolidateLineages(lineages);
            return result;
        }
        SigningCertificateLineage result2 = lineages.get(0);
        return result2;
    }

    public byte[] getBytes() {
        return write().array();
    }

    public void writeToFile(File file) throws IOException {
        if (file == null) {
            throw new NullPointerException("file == null");
        }
        RandomAccessFile outputFile = new RandomAccessFile(file, "rw");
        writeToDataSink(new RandomAccessFileDataSink(outputFile));
    }

    public void writeToDataSink(DataSink dataSink) throws IOException {
        if (dataSink == null) {
            throw new NullPointerException("dataSink == null");
        }
        dataSink.consume(write());
    }

    public SigningCertificateLineage spawnDescendant(SignerConfig parent, SignerConfig child) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        if (parent == null || child == null) {
            throw new NullPointerException("can't add new descendant to lineage with null inputs");
        }
        SignerCapabilities signerCapabilities = new SignerCapabilities.Builder().build();
        return spawnDescendant(parent, child, signerCapabilities);
    }

    public SigningCertificateLineage spawnDescendant(SignerConfig parent, SignerConfig child, SignerCapabilities childCapabilities) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        if (parent == null) {
            throw new NullPointerException("parent == null");
        }
        if (child == null) {
            throw new NullPointerException("child == null");
        }
        if (childCapabilities == null) {
            throw new NullPointerException("childCapabilities == null");
        }
        if (!this.mSigningLineage.isEmpty()) {
            V3SigningCertificateLineage.SigningCertificateNode currentGeneration = this.mSigningLineage.get(this.mSigningLineage.size() - 1);
            if (!Arrays.equals(currentGeneration.signingCert.getEncoded(), parent.getCertificate().getEncoded())) {
                throw new IllegalArgumentException("SignerConfig Certificate containing private key to sign the new SigningCertificateLineage record does not match the existing most recent record");
            }
            SignatureAlgorithm signatureAlgorithm = getSignatureAlgorithm(parent);
            ByteBuffer prefixedSignedData = ByteBuffer.wrap(V3SigningCertificateLineage.encodeSignedData(child.getCertificate(), signatureAlgorithm.getId()));
            prefixedSignedData.position(4);
            ByteBuffer signedDataBuffer = ByteBuffer.allocate(prefixedSignedData.remaining());
            signedDataBuffer.put(prefixedSignedData);
            byte[] signedData = signedDataBuffer.array();
            List<X509Certificate> certificates = new ArrayList<>(1);
            certificates.add(parent.getCertificate());
            ApkSigningBlockUtils.SignerConfig newSignerConfig = new ApkSigningBlockUtils.SignerConfig();
            newSignerConfig.privateKey = parent.getPrivateKey();
            newSignerConfig.certificates = certificates;
            newSignerConfig.signatureAlgorithms = Collections.singletonList(signatureAlgorithm);
            List<Pair<Integer, byte[]>> signatures = ApkSigningBlockUtils.generateSignaturesOverData(newSignerConfig, signedData);
            SignatureAlgorithm sigAlgorithm = SignatureAlgorithm.findById(signatures.get(0).getFirst().intValue());
            byte[] signature = signatures.get(0).getSecond();
            currentGeneration.sigAlgorithm = sigAlgorithm;
            V3SigningCertificateLineage.SigningCertificateNode childNode = new V3SigningCertificateLineage.SigningCertificateNode(child.getCertificate(), sigAlgorithm, null, signature, childCapabilities.getFlags());
            List<V3SigningCertificateLineage.SigningCertificateNode> lineageCopy = new ArrayList<>(this.mSigningLineage);
            lineageCopy.add(childNode);
            return new SigningCertificateLineage(this.mMinSdkVersion, lineageCopy);
        }
        throw new IllegalArgumentException("Cannot spawn descendant signing certificate on an empty SigningCertificateLineage: no parent node");
    }

    public int size() {
        return this.mSigningLineage.size();
    }

    private SignatureAlgorithm getSignatureAlgorithm(SignerConfig parent) throws InvalidKeyException {
        PublicKey publicKey = parent.getCertificate().getPublicKey();
        List<SignatureAlgorithm> algorithms = V3SchemeSigner.getSuggestedSignatureAlgorithms(publicKey, this.mMinSdkVersion, false, false);
        return algorithms.get(0);
    }

    private SigningCertificateLineage spawnFirstDescendant(SignerConfig parent, SignerCapabilities signerCapabilities) {
        if (!this.mSigningLineage.isEmpty()) {
            throw new IllegalStateException("SigningCertificateLineage already has its first node");
        }
        try {
            getSignatureAlgorithm(parent);
            V3SigningCertificateLineage.SigningCertificateNode firstNode = new V3SigningCertificateLineage.SigningCertificateNode(parent.getCertificate(), null, null, new byte[0], signerCapabilities.getFlags());
            return new SigningCertificateLineage(this.mMinSdkVersion, Collections.singletonList(firstNode));
        } catch (InvalidKeyException e) {
            throw new IllegalArgumentException("Algorithm associated with first signing certificate invalid on desired platform versions", e);
        }
    }

    private static SigningCertificateLineage read(ByteBuffer inputByteBuffer) throws IOException {
        ApkSigningBlockUtils.checkByteOrderLittleEndian(inputByteBuffer);
        if (inputByteBuffer.remaining() < 8) {
            throw new IllegalArgumentException("Improper SigningCertificateLineage format: insufficient data for header.");
        }
        if (inputByteBuffer.getInt() != 1056913873) {
            throw new IllegalArgumentException("Improper SigningCertificateLineage format: MAGIC header mismatch.");
        }
        return read(inputByteBuffer, inputByteBuffer.getInt());
    }

    private static SigningCertificateLineage read(ByteBuffer inputByteBuffer, int version) throws IOException {
        switch (version) {
            case 1:
                try {
                    List<V3SigningCertificateLineage.SigningCertificateNode> nodes = V3SigningCertificateLineage.readSigningCertificateLineage(ApkSigningBlockUtils.getLengthPrefixedSlice(inputByteBuffer));
                    int minSdkVersion = calculateMinSdkVersion(nodes);
                    return new SigningCertificateLineage(minSdkVersion, nodes);
                } catch (ApkFormatException e) {
                    throw new IOException("Unable to read list of signing certificate nodes in SigningCertificateLineage", e);
                }
            default:
                throw new IllegalArgumentException("Improper SigningCertificateLineage format: unrecognized version.");
        }
    }

    private static int calculateMinSdkVersion(List<V3SigningCertificateLineage.SigningCertificateNode> nodes) {
        int nodeMinSdkVersion;
        if (nodes == null) {
            throw new IllegalArgumentException("Can't calculate minimum SDK version of null nodes");
        }
        int minSdkVersion = 28;
        for (V3SigningCertificateLineage.SigningCertificateNode node : nodes) {
            if (node.sigAlgorithm != null && (nodeMinSdkVersion = node.sigAlgorithm.getMinSdkVersion()) > minSdkVersion) {
                minSdkVersion = nodeMinSdkVersion;
            }
        }
        return minSdkVersion;
    }

    private ByteBuffer write() {
        byte[] encodedLineage = V3SigningCertificateLineage.encodeSigningCertificateLineage(this.mSigningLineage);
        int payloadSize = encodedLineage.length + 12;
        ByteBuffer result = ByteBuffer.allocate(payloadSize);
        result.order(ByteOrder.LITTLE_ENDIAN);
        result.putInt(MAGIC);
        result.putInt(1);
        result.putInt(encodedLineage.length);
        result.put(encodedLineage);
        result.flip();
        return result;
    }

    public byte[] encodeSigningCertificateLineage() {
        return V3SigningCertificateLineage.encodeSigningCertificateLineage(this.mSigningLineage);
    }

    public List<DefaultApkSignerEngine.SignerConfig> sortSignerConfigs(List<DefaultApkSignerEngine.SignerConfig> signerConfigs) {
        if (signerConfigs == null) {
            throw new NullPointerException("signerConfigs == null");
        }
        List<DefaultApkSignerEngine.SignerConfig> sortedSignerConfigs = new ArrayList<>(signerConfigs.size());
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            int j = 0;
            while (true) {
                if (j < signerConfigs.size()) {
                    DefaultApkSignerEngine.SignerConfig config = signerConfigs.get(j);
                    if (!this.mSigningLineage.get(i).signingCert.equals(config.getCertificates().get(0))) {
                        j++;
                    } else {
                        sortedSignerConfigs.add(config);
                        break;
                    }
                }
            }
        }
        int i2 = sortedSignerConfigs.size();
        if (i2 != signerConfigs.size()) {
            throw new IllegalArgumentException("SignerConfigs supplied which are not present in the SigningCertificateLineage");
        }
        return sortedSignerConfigs;
    }

    public SignerCapabilities getSignerCapabilities(SignerConfig config) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        X509Certificate cert = config.getCertificate();
        return getSignerCapabilities(cert);
    }

    public SignerCapabilities getSignerCapabilities(X509Certificate cert) {
        if (cert == null) {
            throw new NullPointerException("cert == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            V3SigningCertificateLineage.SigningCertificateNode lineageNode = this.mSigningLineage.get(i);
            if (lineageNode.signingCert.equals(cert)) {
                int flags = lineageNode.flags;
                return new SignerCapabilities.Builder(flags).build();
            }
        }
        throw new IllegalArgumentException("Certificate (" + cert.getSubjectDN() + ") not found in the SigningCertificateLineage");
    }

    public void updateSignerCapabilities(SignerConfig config, SignerCapabilities capabilities) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        X509Certificate cert = config.getCertificate();
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            V3SigningCertificateLineage.SigningCertificateNode lineageNode = this.mSigningLineage.get(i);
            if (lineageNode.signingCert.equals(cert)) {
                int flags = lineageNode.flags;
                SignerCapabilities newCapabilities = new SignerCapabilities.Builder(flags).setCallerConfiguredCapabilities(capabilities).build();
                lineageNode.flags = newCapabilities.getFlags();
                return;
            }
        }
        throw new IllegalArgumentException("Certificate (" + cert.getSubjectDN() + ") not found in the SigningCertificateLineage");
    }

    public List<X509Certificate> getCertificatesInLineage() {
        List<X509Certificate> certs = new ArrayList<>();
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            X509Certificate cert = this.mSigningLineage.get(i).signingCert;
            certs.add(cert);
        }
        return certs;
    }

    public boolean isSignerInLineage(SignerConfig config) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        X509Certificate cert = config.getCertificate();
        return isCertificateInLineage(cert);
    }

    public boolean isCertificateInLineage(X509Certificate cert) {
        if (cert == null) {
            throw new NullPointerException("cert == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            if (this.mSigningLineage.get(i).signingCert.equals(cert)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int calculateDefaultFlags() {
        return 23;
    }

    public SigningCertificateLineage getSubLineage(X509Certificate x509Certificate) {
        if (x509Certificate == null) {
            throw new NullPointerException("x509Certificate == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            if (this.mSigningLineage.get(i).signingCert.equals(x509Certificate)) {
                return new SigningCertificateLineage(this.mMinSdkVersion, new ArrayList(this.mSigningLineage.subList(0, i + 1)));
            }
        }
        throw new IllegalArgumentException("Certificate not found in SigningCertificateLineage");
    }

    public static SigningCertificateLineage consolidateLineages(List<SigningCertificateLineage> lineages) {
        if (lineages == null || lineages.isEmpty()) {
            return null;
        }
        int largestIndex = 0;
        int maxSize = 0;
        for (int i = 0; i < lineages.size(); i++) {
            int curSize = lineages.get(i).size();
            if (curSize > maxSize) {
                largestIndex = i;
                maxSize = curSize;
            }
        }
        List<V3SigningCertificateLineage.SigningCertificateNode> largestList = lineages.get(largestIndex).mSigningLineage;
        for (int i2 = 0; i2 < lineages.size(); i2++) {
            if (i2 != largestIndex) {
                List<V3SigningCertificateLineage.SigningCertificateNode> underTest = lineages.get(i2).mSigningLineage;
                if (!underTest.equals(largestList.subList(0, underTest.size()))) {
                    throw new IllegalArgumentException("Inconsistent SigningCertificateLineages. Not all lineages are subsets of each other.");
                }
            }
        }
        return lineages.get(largestIndex);
    }

    public static class SignerCapabilities {
        private final int mCallerConfiguredFlags;
        private final int mFlags;

        private SignerCapabilities(int flags) {
            this(flags, 0);
        }

        private SignerCapabilities(int flags, int callerConfiguredFlags) {
            this.mFlags = flags;
            this.mCallerConfiguredFlags = callerConfiguredFlags;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getFlags() {
            return this.mFlags;
        }

        public boolean equals(SignerCapabilities other) {
            return this.mFlags == other.mFlags;
        }

        public boolean hasInstalledData() {
            return (this.mFlags & 1) != 0;
        }

        public boolean hasSharedUid() {
            return (this.mFlags & 2) != 0;
        }

        public boolean hasPermission() {
            return (this.mFlags & 4) != 0;
        }

        public boolean hasRollback() {
            return (this.mFlags & 8) != 0;
        }

        public boolean hasAuth() {
            return (this.mFlags & 16) != 0;
        }

        public static class Builder {
            private int mCallerConfiguredFlags;
            private int mFlags;

            public Builder() {
                this.mFlags = SigningCertificateLineage.calculateDefaultFlags();
            }

            public Builder(int flags) {
                this.mFlags = flags;
            }

            public Builder setInstalledData(boolean enabled) {
                this.mCallerConfiguredFlags |= 1;
                if (enabled) {
                    this.mFlags |= 1;
                } else {
                    this.mFlags &= -2;
                }
                return this;
            }

            public Builder setSharedUid(boolean enabled) {
                this.mCallerConfiguredFlags |= 2;
                if (enabled) {
                    this.mFlags |= 2;
                } else {
                    this.mFlags &= -3;
                }
                return this;
            }

            public Builder setPermission(boolean enabled) {
                this.mCallerConfiguredFlags |= 4;
                if (enabled) {
                    this.mFlags |= 4;
                } else {
                    this.mFlags &= -5;
                }
                return this;
            }

            public Builder setRollback(boolean enabled) {
                this.mCallerConfiguredFlags |= 8;
                if (enabled) {
                    this.mFlags |= 8;
                } else {
                    this.mFlags &= -9;
                }
                return this;
            }

            public Builder setAuth(boolean enabled) {
                this.mCallerConfiguredFlags |= 16;
                if (enabled) {
                    this.mFlags |= 16;
                } else {
                    this.mFlags &= -17;
                }
                return this;
            }

            public Builder setCallerConfiguredCapabilities(SignerCapabilities capabilities) {
                this.mFlags = (this.mFlags & (~capabilities.mCallerConfiguredFlags)) | (capabilities.mFlags & capabilities.mCallerConfiguredFlags);
                return this;
            }

            public SignerCapabilities build() {
                return new SignerCapabilities(this.mFlags, this.mCallerConfiguredFlags);
            }
        }
    }

    public static class SignerConfig {
        private final X509Certificate mCertificate;
        private final PrivateKey mPrivateKey;

        private SignerConfig(PrivateKey privateKey, X509Certificate certificate) {
            this.mPrivateKey = privateKey;
            this.mCertificate = certificate;
        }

        public PrivateKey getPrivateKey() {
            return this.mPrivateKey;
        }

        public X509Certificate getCertificate() {
            return this.mCertificate;
        }

        public static class Builder {
            private final X509Certificate mCertificate;
            private final PrivateKey mPrivateKey;

            public Builder(PrivateKey privateKey, X509Certificate certificate) {
                this.mPrivateKey = privateKey;
                this.mCertificate = certificate;
            }

            public SignerConfig build() {
                return new SignerConfig(this.mPrivateKey, this.mCertificate);
            }
        }
    }

    public static class Builder {
        private int mMinSdkVersion;
        private SignerCapabilities mNewCapabilities;
        private final SignerConfig mNewSignerConfig;
        private SignerCapabilities mOriginalCapabilities;
        private final SignerConfig mOriginalSignerConfig;

        public Builder(SignerConfig originalSignerConfig, SignerConfig newSignerConfig) {
            if (originalSignerConfig == null || newSignerConfig == null) {
                throw new NullPointerException("Can't pass null SignerConfigs when constructing a new SigningCertificateLineage");
            }
            this.mOriginalSignerConfig = originalSignerConfig;
            this.mNewSignerConfig = newSignerConfig;
        }

        public Builder setMinSdkVersion(int minSdkVersion) {
            this.mMinSdkVersion = minSdkVersion;
            return this;
        }

        public Builder setOriginalCapabilities(SignerCapabilities signerCapabilities) {
            if (signerCapabilities == null) {
                throw new NullPointerException("signerCapabilities == null");
            }
            this.mOriginalCapabilities = signerCapabilities;
            return this;
        }

        public Builder setNewCapabilities(SignerCapabilities signerCapabilities) {
            if (signerCapabilities == null) {
                throw new NullPointerException("signerCapabilities == null");
            }
            this.mNewCapabilities = signerCapabilities;
            return this;
        }

        public SigningCertificateLineage build() throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
            if (this.mMinSdkVersion < 28) {
                this.mMinSdkVersion = 28;
            }
            if (this.mOriginalCapabilities == null) {
                this.mOriginalCapabilities = new SignerCapabilities.Builder().build();
            }
            if (this.mNewCapabilities == null) {
                this.mNewCapabilities = new SignerCapabilities.Builder().build();
            }
            return SigningCertificateLineage.createSigningLineage(this.mMinSdkVersion, this.mOriginalSignerConfig, this.mOriginalCapabilities, this.mNewSignerConfig, this.mNewCapabilities);
        }
    }
}
