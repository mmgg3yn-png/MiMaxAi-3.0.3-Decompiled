package com.android.apksig.internal.apk.v3;

import com.android.apksig.ApkVerifier;
import com.android.apksig.SigningCertificateLineage;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.ContentDigestAlgorithm;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.apk.SignatureInfo;
import com.android.apksig.internal.util.ByteBufferUtils;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import com.android.apksig.internal.util.X509CertificateUtils;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.RunnablesExecutor;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.AlgorithmParameterSpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.OptionalInt;
import java.util.Set;

/* loaded from: classes.dex */
public class V3SchemeVerifier {
    private final DataSource mApk;
    private ByteBuffer mApkSignatureSchemeV3Block;
    private final int mBlockId;
    private final Set<ContentDigestAlgorithm> mContentDigestsToVerify;
    private final RunnablesExecutor mExecutor;
    private final boolean mFullVerification;
    private final int mMaxSdkVersion;
    private final int mMinSdkVersion;
    private final OptionalInt mOptionalRotationMinSdkVersion;
    private final ApkSigningBlockUtils.Result mResult;
    private final ApkUtils.ZipSections mZipSections;

    private V3SchemeVerifier(RunnablesExecutor executor, DataSource apk, ApkUtils.ZipSections zipSections, Set<ContentDigestAlgorithm> contentDigestsToVerify, ApkSigningBlockUtils.Result result, int minSdkVersion, int maxSdkVersion, int blockId, OptionalInt optionalRotationMinSdkVersion, boolean fullVerification) {
        this.mExecutor = executor;
        this.mApk = apk;
        this.mZipSections = zipSections;
        this.mContentDigestsToVerify = contentDigestsToVerify;
        this.mResult = result;
        this.mMinSdkVersion = minSdkVersion;
        this.mMaxSdkVersion = maxSdkVersion;
        this.mBlockId = blockId;
        this.mOptionalRotationMinSdkVersion = optionalRotationMinSdkVersion;
        this.mFullVerification = fullVerification;
    }

    public static ApkSigningBlockUtils.Result verify(RunnablesExecutor executor, DataSource apk, ApkUtils.ZipSections zipSections, int minSdkVersion, int maxSdkVersion) throws IOException, NoSuchAlgorithmException, ApkSigningBlockUtils.SignatureNotFoundException {
        return new Builder(apk, zipSections, minSdkVersion, maxSdkVersion).setRunnablesExecutor(executor).setBlockId(-262969152).build().verify();
    }

    /* JADX WARN: Code restructure failed: missing block: B:35:0x0101, code lost:
    
        if (r7 < r0) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x00e8, code lost:
    
        r2 = r16;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.android.apksig.internal.apk.ApkSigningBlockUtils.Result verify() throws java.io.IOException, java.security.NoSuchAlgorithmException, com.android.apksig.internal.apk.ApkSigningBlockUtils.SignatureNotFoundException {
        /*
            Method dump skipped, instructions count: 320
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.android.apksig.internal.apk.v3.V3SchemeVerifier.verify():com.android.apksig.internal.apk.ApkSigningBlockUtils$Result");
    }

    public static void parseSigners(ByteBuffer apkSignatureSchemeV3Block, Set<ContentDigestAlgorithm> contentDigestsToVerify, ApkSigningBlockUtils.Result result) throws NoSuchAlgorithmException {
        try {
            new Builder(apkSignatureSchemeV3Block).setResult(result).setContentDigestsToVerify(contentDigestsToVerify).setFullVerification(false).build().parseSigners();
        } catch (ApkSigningBlockUtils.SignatureNotFoundException | IOException e) {
            throw new IllegalStateException("An exception was encountered when attempting to parse the signers from the provided APK Signature Scheme v3 block", e);
        }
    }

    public ApkSigningBlockUtils.Result parseSigners() throws IOException, NoSuchAlgorithmException, ApkSigningBlockUtils.SignatureNotFoundException {
        try {
            if (this.mApkSignatureSchemeV3Block == null) {
                SignatureInfo signatureInfo = ApkSigningBlockUtils.findSignature(this.mApk, this.mZipSections, this.mBlockId, this.mResult);
                this.mApkSignatureSchemeV3Block = signatureInfo.signatureBlock;
            }
            ByteBuffer signers = ApkSigningBlockUtils.getLengthPrefixedSlice(this.mApkSignatureSchemeV3Block);
            if (!signers.hasRemaining()) {
                this.mResult.addError(ApkVerifier.Issue.V3_SIG_NO_SIGNERS, new Object[0]);
                return this.mResult;
            }
            try {
                CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
                int signerCount = 0;
                while (signers.hasRemaining()) {
                    int signerIndex = signerCount;
                    signerCount++;
                    ApkSigningBlockUtils.Result.SignerInfo signerInfo = new ApkSigningBlockUtils.Result.SignerInfo();
                    signerInfo.index = signerIndex;
                    this.mResult.signers.add(signerInfo);
                    try {
                        ByteBuffer signer = ApkSigningBlockUtils.getLengthPrefixedSlice(signers);
                        parseSigner(signer, certFactory, signerInfo);
                    } catch (ApkFormatException | BufferUnderflowException e) {
                        signerInfo.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_SIGNER, new Object[0]);
                        return this.mResult;
                    }
                }
                return this.mResult;
            } catch (CertificateException e2) {
                throw new RuntimeException("Failed to obtain X.509 CertificateFactory", e2);
            }
        } catch (ApkFormatException e3) {
            this.mResult.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_SIGNERS, new Object[0]);
            return this.mResult;
        }
    }

    private void parseSigner(ByteBuffer signerBlock, CertificateFactory certFactory, ApkSigningBlockUtils.Result.SignerInfo result) throws ApkFormatException, NoSuchAlgorithmException {
        byte[] certificatePublicKeyBytes;
        int digestCount;
        boolean rotationAttrFound;
        int sigAlgorithmId;
        byte[] digestBytes;
        X509Certificate mainCertificate;
        ByteBuffer digests;
        byte[] signedDataBytes;
        ByteBuffer signedData = ApkSigningBlockUtils.getLengthPrefixedSlice(signerBlock);
        byte[] signedDataBytes2 = new byte[signedData.remaining()];
        signedData.get(signedDataBytes2);
        signedData.flip();
        result.signedData = signedDataBytes2;
        int parsedMinSdkVersion = signerBlock.getInt();
        int parsedMaxSdkVersion = signerBlock.getInt();
        result.minSdkVersion = parsedMinSdkVersion;
        result.maxSdkVersion = parsedMaxSdkVersion;
        if (parsedMinSdkVersion < 0 || parsedMinSdkVersion > parsedMaxSdkVersion) {
            result.addError(ApkVerifier.Issue.V3_SIG_INVALID_SDK_VERSIONS, Integer.valueOf(parsedMinSdkVersion), Integer.valueOf(parsedMaxSdkVersion));
        }
        ByteBuffer signatures = ApkSigningBlockUtils.getLengthPrefixedSlice(signerBlock);
        byte[] publicKeyBytes = ApkSigningBlockUtils.readLengthPrefixedByteArray(signerBlock);
        List<ApkSigningBlockUtils.SupportedSignature> supportedSignatures = new ArrayList<>(1);
        int signatureCount = 0;
        while (signatures.hasRemaining()) {
            signatureCount++;
            try {
                ByteBuffer signature = ApkSigningBlockUtils.getLengthPrefixedSlice(signatures);
                int sigAlgorithmId2 = signature.getInt();
                byte[] sigBytes = ApkSigningBlockUtils.readLengthPrefixedByteArray(signature);
                result.signatures.add(new ApkSigningBlockUtils.Result.SignerInfo.Signature(sigAlgorithmId2, sigBytes));
                SignatureAlgorithm signatureAlgorithm = SignatureAlgorithm.findById(sigAlgorithmId2);
                if (signatureAlgorithm == null) {
                    result.addWarning(ApkVerifier.Issue.V3_SIG_UNKNOWN_SIG_ALGORITHM, Integer.valueOf(sigAlgorithmId2));
                } else {
                    supportedSignatures.add(new ApkSigningBlockUtils.SupportedSignature(signatureAlgorithm, sigBytes));
                }
            } catch (ApkFormatException | BufferUnderflowException e) {
                result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_SIGNATURE, Integer.valueOf(signatureCount));
                return;
            }
        }
        if (result.signatures.isEmpty()) {
            result.addError(ApkVerifier.Issue.V3_SIG_NO_SIGNATURES, new Object[0]);
            return;
        }
        try {
            List<ApkSigningBlockUtils.SupportedSignature> signaturesToVerify = ApkSigningBlockUtils.getSignaturesToVerify(supportedSignatures, result.minSdkVersion, result.maxSdkVersion);
            Iterator<ApkSigningBlockUtils.SupportedSignature> it = signaturesToVerify.iterator();
            while (it.hasNext()) {
                ApkSigningBlockUtils.SupportedSignature signature2 = it.next();
                SignatureAlgorithm signatureAlgorithm2 = signature2.algorithm;
                String jcaSignatureAlgorithm = signatureAlgorithm2.getJcaSignatureAlgorithmAndParams().getFirst();
                AlgorithmParameterSpec jcaSignatureAlgorithmParams = signatureAlgorithm2.getJcaSignatureAlgorithmAndParams().getSecond();
                String keyAlgorithm = signatureAlgorithm2.getJcaKeyAlgorithm();
                Iterator<ApkSigningBlockUtils.SupportedSignature> it2 = it;
                try {
                    signedDataBytes = signedDataBytes2;
                } catch (Exception e2) {
                    e = e2;
                }
                try {
                    PublicKey publicKey = KeyFactory.getInstance(keyAlgorithm).generatePublic(new X509EncodedKeySpec(publicKeyBytes));
                    try {
                        Signature sig = Signature.getInstance(jcaSignatureAlgorithm);
                        sig.initVerify(publicKey);
                        if (jcaSignatureAlgorithmParams != null) {
                            try {
                                sig.setParameter(jcaSignatureAlgorithmParams);
                            } catch (InvalidAlgorithmParameterException | InvalidKeyException | SignatureException e3) {
                                e = e3;
                                result.addError(ApkVerifier.Issue.V3_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            }
                        }
                        try {
                            signedData.position(0);
                            sig.update(signedData);
                            byte[] sigBytes2 = signature2.signature;
                            if (!sig.verify(sigBytes2)) {
                                result.addError(ApkVerifier.Issue.V3_SIG_DID_NOT_VERIFY, signatureAlgorithm2);
                                return;
                            }
                            try {
                                ByteBuffer signatures2 = signatures;
                                result.verifiedSignatures.put(signatureAlgorithm2, sigBytes2);
                                this.mContentDigestsToVerify.add(signatureAlgorithm2.getContentDigestAlgorithm());
                                it = it2;
                                signedDataBytes2 = signedDataBytes;
                                signatures = signatures2;
                            } catch (InvalidAlgorithmParameterException e4) {
                                e = e4;
                                result.addError(ApkVerifier.Issue.V3_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            } catch (InvalidKeyException e5) {
                                e = e5;
                                result.addError(ApkVerifier.Issue.V3_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            } catch (SignatureException e6) {
                                e = e6;
                                result.addError(ApkVerifier.Issue.V3_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            }
                        } catch (InvalidAlgorithmParameterException | InvalidKeyException | SignatureException e7) {
                            e = e7;
                        }
                    } catch (InvalidAlgorithmParameterException | InvalidKeyException | SignatureException e8) {
                        e = e8;
                    }
                } catch (Exception e9) {
                    e = e9;
                    result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_PUBLIC_KEY, e);
                    return;
                }
            }
            signedData.position(0);
            ByteBuffer digests2 = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            ByteBuffer certificates = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            int signedMinSdkVersion = signedData.getInt();
            if (signedMinSdkVersion != parsedMinSdkVersion) {
                result.addError(ApkVerifier.Issue.V3_MIN_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD, Integer.valueOf(parsedMinSdkVersion), Integer.valueOf(signedMinSdkVersion));
            }
            int signedMaxSdkVersion = signedData.getInt();
            if (signedMaxSdkVersion != parsedMaxSdkVersion) {
                result.addError(ApkVerifier.Issue.V3_MAX_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD, Integer.valueOf(parsedMaxSdkVersion), Integer.valueOf(signedMaxSdkVersion));
            }
            ByteBuffer additionalAttributes = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            int certificateIndex = -1;
            while (certificates.hasRemaining()) {
                certificateIndex++;
                ByteBuffer signedData2 = signedData;
                byte[] encodedCert = ApkSigningBlockUtils.readLengthPrefixedByteArray(certificates);
                int parsedMinSdkVersion2 = parsedMinSdkVersion;
                try {
                    X509Certificate certificate = X509CertificateUtils.generateCertificate(encodedCert, certFactory);
                    result.certs.add(new GuaranteedEncodedFormX509Certificate(certificate, encodedCert));
                    signedData = signedData2;
                    parsedMinSdkVersion = parsedMinSdkVersion2;
                } catch (CertificateException e10) {
                    result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_CERTIFICATE, Integer.valueOf(certificateIndex), Integer.valueOf(certificateIndex + 1), e10);
                    return;
                }
            }
            if (result.certs.isEmpty()) {
                result.addError(ApkVerifier.Issue.V3_SIG_NO_CERTIFICATES, new Object[0]);
                return;
            }
            X509Certificate mainCertificate2 = result.certs.get(0);
            try {
                byte[] certificatePublicKeyBytes2 = ApkSigningBlockUtils.encodePublicKey(mainCertificate2.getPublicKey());
                certificatePublicKeyBytes = certificatePublicKeyBytes2;
            } catch (InvalidKeyException e11) {
                System.out.println("Caught an exception encoding the public key: " + e11);
                e11.printStackTrace();
                certificatePublicKeyBytes = mainCertificate2.getPublicKey().getEncoded();
            }
            if (!Arrays.equals(publicKeyBytes, certificatePublicKeyBytes)) {
                result.addError(ApkVerifier.Issue.V3_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD, ApkSigningBlockUtils.toHex(certificatePublicKeyBytes), ApkSigningBlockUtils.toHex(publicKeyBytes));
                return;
            }
            int digestCount2 = 0;
            while (digests2.hasRemaining()) {
                digestCount2++;
                try {
                    ByteBuffer digest = ApkSigningBlockUtils.getLengthPrefixedSlice(digests2);
                    sigAlgorithmId = digest.getInt();
                    digestBytes = ApkSigningBlockUtils.readLengthPrefixedByteArray(digest);
                    mainCertificate = mainCertificate2;
                    try {
                        digests = digests2;
                    } catch (ApkFormatException | BufferUnderflowException e12) {
                    }
                } catch (ApkFormatException | BufferUnderflowException e13) {
                }
                try {
                    result.contentDigests.add(new ApkSigningBlockUtils.Result.SignerInfo.ContentDigest(sigAlgorithmId, digestBytes));
                    mainCertificate2 = mainCertificate;
                    digests2 = digests;
                } catch (ApkFormatException e14) {
                    result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_DIGEST, Integer.valueOf(digestCount2));
                    return;
                } catch (BufferUnderflowException e15) {
                    result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_DIGEST, Integer.valueOf(digestCount2));
                    return;
                }
            }
            List<Integer> sigAlgsFromSignaturesRecord = new ArrayList<>(result.signatures.size());
            Iterator<ApkSigningBlockUtils.Result.SignerInfo.Signature> it3 = result.signatures.iterator();
            while (it3.hasNext()) {
                sigAlgsFromSignaturesRecord.add(Integer.valueOf(it3.next().getAlgorithmId()));
            }
            List<Integer> sigAlgsFromDigestsRecord = new ArrayList<>(result.contentDigests.size());
            for (Iterator<ApkSigningBlockUtils.Result.SignerInfo.ContentDigest> it4 = result.contentDigests.iterator(); it4.hasNext(); it4 = it4) {
                sigAlgsFromDigestsRecord.add(Integer.valueOf(it4.next().getSignatureAlgorithmId()));
            }
            if (!sigAlgsFromSignaturesRecord.equals(sigAlgsFromDigestsRecord)) {
                result.addError(ApkVerifier.Issue.V3_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS, sigAlgsFromSignaturesRecord, sigAlgsFromDigestsRecord);
                return;
            }
            int additionalAttributeCount = 0;
            boolean rotationAttrFound2 = false;
            while (additionalAttributes.hasRemaining()) {
                int additionalAttributeCount2 = additionalAttributeCount + 1;
                try {
                    ByteBuffer attribute = ApkSigningBlockUtils.getLengthPrefixedSlice(additionalAttributes);
                    int id = attribute.getInt();
                    byte[] value = ByteBufferUtils.toByteArray(attribute);
                    List<Integer> sigAlgsFromSignaturesRecord2 = sigAlgsFromSignaturesRecord;
                    try {
                        List<Integer> sigAlgsFromDigestsRecord2 = sigAlgsFromDigestsRecord;
                        byte[] certificatePublicKeyBytes3 = certificatePublicKeyBytes;
                        try {
                            result.additionalAttributes.add(new ApkSigningBlockUtils.Result.SignerInfo.AdditionalAttribute(id, value));
                            if (id == 1000370060) {
                                try {
                                    result.signingCertificateLineage = SigningCertificateLineage.readFromV3AttributeValue(value);
                                    digestCount = digestCount2;
                                } catch (IllegalArgumentException e16) {
                                    e = e16;
                                    digestCount = digestCount2;
                                } catch (SecurityException e17) {
                                    e = e17;
                                    digestCount = digestCount2;
                                } catch (Exception e18) {
                                    e = e18;
                                    digestCount = digestCount2;
                                }
                                try {
                                    try {
                                        SigningCertificateLineage subLineage = result.signingCertificateLineage.getSubLineage(result.certs.get(0));
                                        if (result.signingCertificateLineage.size() != subLineage.size()) {
                                            result.addError(ApkVerifier.Issue.V3_SIG_POR_CERT_MISMATCH, new Object[0]);
                                        }
                                    } catch (ApkFormatException e19) {
                                        result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE, Integer.valueOf(additionalAttributeCount2));
                                        return;
                                    } catch (BufferUnderflowException e20) {
                                        result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE, Integer.valueOf(additionalAttributeCount2));
                                        return;
                                    }
                                } catch (IllegalArgumentException e21) {
                                    e = e21;
                                    result.addError(ApkVerifier.Issue.V3_SIG_POR_CERT_MISMATCH, new Object[0]);
                                    additionalAttributeCount = additionalAttributeCount2;
                                    certificatePublicKeyBytes = certificatePublicKeyBytes3;
                                    digestCount2 = digestCount;
                                    sigAlgsFromSignaturesRecord = sigAlgsFromSignaturesRecord2;
                                    sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                                } catch (SecurityException e22) {
                                    e = e22;
                                    result.addError(ApkVerifier.Issue.V3_SIG_POR_DID_NOT_VERIFY, new Object[0]);
                                    additionalAttributeCount = additionalAttributeCount2;
                                    certificatePublicKeyBytes = certificatePublicKeyBytes3;
                                    digestCount2 = digestCount;
                                    sigAlgsFromSignaturesRecord = sigAlgsFromSignaturesRecord2;
                                    sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                                } catch (Exception e23) {
                                    e = e23;
                                    result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_LINEAGE, new Object[0]);
                                    additionalAttributeCount = additionalAttributeCount2;
                                    certificatePublicKeyBytes = certificatePublicKeyBytes3;
                                    digestCount2 = digestCount;
                                    sigAlgsFromSignaturesRecord = sigAlgsFromSignaturesRecord2;
                                    sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                                }
                            } else {
                                digestCount = digestCount2;
                                if (id == 1436519170) {
                                    try {
                                        if (this.mMaxSdkVersion < 33 || !this.mFullVerification) {
                                            rotationAttrFound = true;
                                        } else {
                                            int attrRotationMinSdkVersion = ByteBuffer.wrap(value).order(ByteOrder.LITTLE_ENDIAN).getInt();
                                            if (!this.mOptionalRotationMinSdkVersion.isPresent()) {
                                                rotationAttrFound = true;
                                                result.addError(ApkVerifier.Issue.V31_BLOCK_MISSING, Integer.valueOf(attrRotationMinSdkVersion));
                                            } else {
                                                int rotationMinSdkVersion = this.mOptionalRotationMinSdkVersion.getAsInt();
                                                if (attrRotationMinSdkVersion == rotationMinSdkVersion) {
                                                    rotationAttrFound = true;
                                                } else {
                                                    rotationAttrFound = true;
                                                    try {
                                                        result.addError(ApkVerifier.Issue.V31_ROTATION_MIN_SDK_MISMATCH, Integer.valueOf(attrRotationMinSdkVersion), Integer.valueOf(rotationMinSdkVersion));
                                                    } catch (ApkFormatException | BufferUnderflowException e24) {
                                                        result.addError(ApkVerifier.Issue.V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE, Integer.valueOf(additionalAttributeCount2));
                                                        return;
                                                    }
                                                }
                                            }
                                        }
                                        rotationAttrFound2 = rotationAttrFound;
                                    } catch (ApkFormatException | BufferUnderflowException e25) {
                                    }
                                } else if (id == -1029262406) {
                                    if (this.mBlockId != 462663009) {
                                        result.addWarning(ApkVerifier.Issue.V31_ROTATION_TARGETS_DEV_RELEASE_ATTR_ON_V3_SIGNER, new Object[0]);
                                    }
                                } else {
                                    result.addWarning(ApkVerifier.Issue.V3_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE, Integer.valueOf(id));
                                }
                            }
                            additionalAttributeCount = additionalAttributeCount2;
                            certificatePublicKeyBytes = certificatePublicKeyBytes3;
                            digestCount2 = digestCount;
                            sigAlgsFromSignaturesRecord = sigAlgsFromSignaturesRecord2;
                            sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                        } catch (ApkFormatException | BufferUnderflowException e26) {
                        }
                    } catch (ApkFormatException | BufferUnderflowException e27) {
                    }
                } catch (ApkFormatException | BufferUnderflowException e28) {
                }
            }
            if (this.mFullVerification && this.mOptionalRotationMinSdkVersion.isPresent() && !rotationAttrFound2) {
                result.addWarning(ApkVerifier.Issue.V31_ROTATION_MIN_SDK_ATTR_MISSING, Integer.valueOf(this.mOptionalRotationMinSdkVersion.getAsInt()));
            }
        } catch (ApkSigningBlockUtils.NoSupportedSignaturesException e29) {
            result.addError(ApkVerifier.Issue.V3_SIG_NO_SUPPORTED_SIGNATURES, new Object[0]);
        }
    }

    public static class Builder {
        private DataSource mApk;
        private ByteBuffer mApkSignatureSchemeV3Block;
        private Set<ContentDigestAlgorithm> mContentDigestsToVerify;
        private int mMaxSdkVersion;
        private int mMinSdkVersion;
        private ApkSigningBlockUtils.Result mResult;
        private ApkUtils.ZipSections mZipSections;
        private RunnablesExecutor mExecutor = RunnablesExecutor.SINGLE_THREADED;
        private int mBlockId = -262969152;
        private boolean mFullVerification = true;
        private OptionalInt mOptionalRotationMinSdkVersion = OptionalInt.empty();

        public Builder(DataSource apk, ApkUtils.ZipSections zipSections, int minSdkVersion, int maxSdkVersion) {
            this.mApk = apk;
            this.mZipSections = zipSections;
            this.mMinSdkVersion = minSdkVersion;
            this.mMaxSdkVersion = maxSdkVersion;
        }

        public Builder(ByteBuffer apkSignatureSchemeV3Block) {
            this.mApkSignatureSchemeV3Block = apkSignatureSchemeV3Block;
        }

        public Builder setRunnablesExecutor(RunnablesExecutor executor) {
            this.mExecutor = executor;
            return this;
        }

        public Builder setBlockId(int blockId) {
            this.mBlockId = blockId;
            return this;
        }

        public Builder setRotationMinSdkVersion(int rotationMinSdkVersion) {
            this.mOptionalRotationMinSdkVersion = OptionalInt.of(rotationMinSdkVersion);
            return this;
        }

        public Builder setResult(ApkSigningBlockUtils.Result result) {
            this.mResult = result;
            return this;
        }

        public Builder setContentDigestsToVerify(Set<ContentDigestAlgorithm> contentDigestsToVerify) {
            this.mContentDigestsToVerify = contentDigestsToVerify;
            return this;
        }

        public Builder setFullVerification(boolean fullVerification) {
            this.mFullVerification = fullVerification;
            return this;
        }

        public V3SchemeVerifier build() {
            int sigSchemeVersion;
            switch (this.mBlockId) {
                case -262969152:
                    sigSchemeVersion = 3;
                    this.mMinSdkVersion = Math.max(this.mMinSdkVersion, 28);
                    break;
                case 462663009:
                    sigSchemeVersion = 31;
                    this.mMinSdkVersion = this.mMaxSdkVersion;
                    break;
                default:
                    throw new IllegalArgumentException(String.format("Unsupported APK Signature Scheme V3 block ID: 0x%08x", Integer.valueOf(this.mBlockId)));
            }
            if (this.mResult == null) {
                this.mResult = new ApkSigningBlockUtils.Result(sigSchemeVersion);
            }
            if (this.mContentDigestsToVerify == null) {
                this.mContentDigestsToVerify = new HashSet(1);
            }
            V3SchemeVerifier verifier = new V3SchemeVerifier(this.mExecutor, this.mApk, this.mZipSections, this.mContentDigestsToVerify, this.mResult, this.mMinSdkVersion, this.mMaxSdkVersion, this.mBlockId, this.mOptionalRotationMinSdkVersion, this.mFullVerification);
            if (this.mApkSignatureSchemeV3Block != null) {
                verifier.mApkSignatureSchemeV3Block = this.mApkSignatureSchemeV3Block;
            }
            return verifier;
        }
    }
}
