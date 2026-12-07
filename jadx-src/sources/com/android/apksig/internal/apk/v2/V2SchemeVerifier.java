package com.android.apksig.internal.apk.v2;

import com.android.apksig.ApkVerifier;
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
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public abstract class V2SchemeVerifier {
    private V2SchemeVerifier() {
    }

    public static ApkSigningBlockUtils.Result verify(RunnablesExecutor executor, DataSource apk, ApkUtils.ZipSections zipSections, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundSigSchemeIds, int minSdkVersion, int maxSdkVersion) throws IOException, ApkFormatException, NoSuchAlgorithmException, ApkSigningBlockUtils.SignatureNotFoundException {
        ApkSigningBlockUtils.Result result = new ApkSigningBlockUtils.Result(2);
        SignatureInfo signatureInfo = ApkSigningBlockUtils.findSignature(apk, zipSections, 1896449818, result);
        DataSource beforeApkSigningBlock = apk.slice(0L, signatureInfo.apkSigningBlockOffset);
        DataSource centralDir = apk.slice(signatureInfo.centralDirOffset, signatureInfo.eocdOffset - signatureInfo.centralDirOffset);
        ByteBuffer eocd = signatureInfo.eocd;
        verify(executor, beforeApkSigningBlock, signatureInfo.signatureBlock, centralDir, eocd, supportedApkSigSchemeNames, foundSigSchemeIds, minSdkVersion, maxSdkVersion, result);
        return result;
    }

    private static void verify(RunnablesExecutor executor, DataSource beforeApkSigningBlock, ByteBuffer apkSignatureSchemeV2Block, DataSource centralDir, ByteBuffer eocd, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundSigSchemeIds, int minSdkVersion, int maxSdkVersion, ApkSigningBlockUtils.Result result) throws IOException, NoSuchAlgorithmException {
        Set<ContentDigestAlgorithm> contentDigestsToVerify = new HashSet<>(1);
        parseSigners(apkSignatureSchemeV2Block, contentDigestsToVerify, supportedApkSigSchemeNames, foundSigSchemeIds, minSdkVersion, maxSdkVersion, result);
        if (result.containsErrors()) {
            return;
        }
        ApkSigningBlockUtils.verifyIntegrity(executor, beforeApkSigningBlock, centralDir, eocd, contentDigestsToVerify, result);
        if (!result.containsErrors()) {
            result.verified = true;
        }
    }

    public static void parseSigners(ByteBuffer apkSignatureSchemeV2Block, Set<ContentDigestAlgorithm> contentDigestsToVerify, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds, int minSdkVersion, int maxSdkVersion, ApkSigningBlockUtils.Result result) throws NoSuchAlgorithmException {
        try {
            ByteBuffer signers = ApkSigningBlockUtils.getLengthPrefixedSlice(apkSignatureSchemeV2Block);
            if (!signers.hasRemaining()) {
                result.addError(ApkVerifier.Issue.V2_SIG_NO_SIGNERS, new Object[0]);
                return;
            }
            try {
                CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
                int signerCount = 0;
                while (signers.hasRemaining()) {
                    int signerIndex = signerCount;
                    int signerCount2 = signerCount + 1;
                    ApkSigningBlockUtils.Result.SignerInfo signerInfo = new ApkSigningBlockUtils.Result.SignerInfo();
                    signerInfo.index = signerIndex;
                    result.signers.add(signerInfo);
                    try {
                        ByteBuffer signer = ApkSigningBlockUtils.getLengthPrefixedSlice(signers);
                        parseSigner(signer, certFactory, signerInfo, contentDigestsToVerify, supportedApkSigSchemeNames, foundApkSigSchemeIds, minSdkVersion, maxSdkVersion);
                        signerCount = signerCount2;
                    } catch (ApkFormatException | BufferUnderflowException e) {
                        signerInfo.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_SIGNER, new Object[0]);
                        return;
                    }
                }
            } catch (CertificateException e2) {
                throw new RuntimeException("Failed to obtain X.509 CertificateFactory", e2);
            }
        } catch (ApkFormatException e3) {
            result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_SIGNERS, new Object[0]);
        }
    }

    private static void parseSigner(ByteBuffer signerBlock, CertificateFactory certFactory, ApkSigningBlockUtils.Result.SignerInfo result, Set<ContentDigestAlgorithm> contentDigestsToVerify, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds, int minSdkVersion, int maxSdkVersion) throws ApkFormatException, NoSuchAlgorithmException {
        byte[] certificatePublicKeyBytes;
        int additionalAttributeCount;
        Set<Integer> supportedExpectedApkSigSchemeIds;
        List<ApkSigningBlockUtils.SupportedSignature> supportedSignatures;
        int sigAlgorithmId;
        byte[] digestBytes;
        X509Certificate mainCertificate;
        ByteBuffer digests;
        ByteBuffer signedData = ApkSigningBlockUtils.getLengthPrefixedSlice(signerBlock);
        byte[] signedDataBytes = new byte[signedData.remaining()];
        signedData.get(signedDataBytes);
        signedData.flip();
        result.signedData = signedDataBytes;
        ByteBuffer signatures = ApkSigningBlockUtils.getLengthPrefixedSlice(signerBlock);
        byte[] publicKeyBytes = ApkSigningBlockUtils.readLengthPrefixedByteArray(signerBlock);
        List<ApkSigningBlockUtils.SupportedSignature> supportedSignatures2 = new ArrayList<>(1);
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
                    result.addWarning(ApkVerifier.Issue.V2_SIG_UNKNOWN_SIG_ALGORITHM, Integer.valueOf(sigAlgorithmId2));
                } else {
                    supportedSignatures2.add(new ApkSigningBlockUtils.SupportedSignature(signatureAlgorithm, sigBytes));
                }
            } catch (ApkFormatException | BufferUnderflowException e) {
                result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_SIGNATURE, Integer.valueOf(signatureCount));
                return;
            }
        }
        if (result.signatures.isEmpty()) {
            result.addError(ApkVerifier.Issue.V2_SIG_NO_SIGNATURES, new Object[0]);
            return;
        }
        try {
            List<ApkSigningBlockUtils.SupportedSignature> signaturesToVerify = ApkSigningBlockUtils.getSignaturesToVerify(supportedSignatures2, minSdkVersion, maxSdkVersion);
            Iterator<ApkSigningBlockUtils.SupportedSignature> it = signaturesToVerify.iterator();
            while (it.hasNext()) {
                ApkSigningBlockUtils.SupportedSignature signature2 = it.next();
                SignatureAlgorithm signatureAlgorithm2 = signature2.algorithm;
                String jcaSignatureAlgorithm = signatureAlgorithm2.getJcaSignatureAlgorithmAndParams().getFirst();
                AlgorithmParameterSpec jcaSignatureAlgorithmParams = signatureAlgorithm2.getJcaSignatureAlgorithmAndParams().getSecond();
                String keyAlgorithm = signatureAlgorithm2.getJcaKeyAlgorithm();
                try {
                    Iterator<ApkSigningBlockUtils.SupportedSignature> it2 = it;
                    PublicKey publicKey = KeyFactory.getInstance(keyAlgorithm).generatePublic(new X509EncodedKeySpec(publicKeyBytes));
                    try {
                        Signature sig = Signature.getInstance(jcaSignatureAlgorithm);
                        sig.initVerify(publicKey);
                        if (jcaSignatureAlgorithmParams != null) {
                            try {
                                sig.setParameter(jcaSignatureAlgorithmParams);
                            } catch (InvalidAlgorithmParameterException e2) {
                                e = e2;
                                result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            } catch (InvalidKeyException e3) {
                                e = e3;
                                result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            } catch (SignatureException e4) {
                                e = e4;
                                result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                return;
                            }
                        }
                        byte[] signedDataBytes2 = signedDataBytes;
                        try {
                            signedData.position(0);
                            sig.update(signedData);
                            byte[] sigBytes2 = signature2.signature;
                            if (!sig.verify(sigBytes2)) {
                                result.addError(ApkVerifier.Issue.V2_SIG_DID_NOT_VERIFY, signatureAlgorithm2);
                                return;
                            }
                            try {
                                ByteBuffer signatures2 = signatures;
                                result.verifiedSignatures.put(signatureAlgorithm2, sigBytes2);
                                try {
                                    contentDigestsToVerify.add(signatureAlgorithm2.getContentDigestAlgorithm());
                                    it = it2;
                                    signedDataBytes = signedDataBytes2;
                                    signatures = signatures2;
                                } catch (InvalidAlgorithmParameterException e5) {
                                    e = e5;
                                    result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                    return;
                                } catch (InvalidKeyException e6) {
                                    e = e6;
                                    result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                    return;
                                } catch (SignatureException e7) {
                                    e = e7;
                                    result.addError(ApkVerifier.Issue.V2_SIG_VERIFY_EXCEPTION, signatureAlgorithm2, e);
                                    return;
                                }
                            } catch (InvalidAlgorithmParameterException e8) {
                                e = e8;
                            } catch (InvalidKeyException e9) {
                                e = e9;
                            } catch (SignatureException e10) {
                                e = e10;
                            }
                        } catch (InvalidAlgorithmParameterException | InvalidKeyException | SignatureException e11) {
                            e = e11;
                        }
                    } catch (InvalidAlgorithmParameterException | InvalidKeyException | SignatureException e12) {
                        e = e12;
                    }
                } catch (Exception e13) {
                    result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_PUBLIC_KEY, e13);
                    return;
                }
            }
            signedData.position(0);
            ByteBuffer digests2 = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            ByteBuffer certificates = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            ByteBuffer additionalAttributes = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
            int certificateIndex = -1;
            while (certificates.hasRemaining()) {
                certificateIndex++;
                byte[] encodedCert = ApkSigningBlockUtils.readLengthPrefixedByteArray(certificates);
                try {
                    X509Certificate certificate = X509CertificateUtils.generateCertificate(encodedCert, certFactory);
                    result.certs.add(new GuaranteedEncodedFormX509Certificate(certificate, encodedCert));
                } catch (CertificateException e14) {
                    result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_CERTIFICATE, Integer.valueOf(certificateIndex), Integer.valueOf(certificateIndex + 1), e14);
                    return;
                }
            }
            if (result.certs.isEmpty()) {
                result.addError(ApkVerifier.Issue.V2_SIG_NO_CERTIFICATES, new Object[0]);
                return;
            }
            X509Certificate mainCertificate2 = result.certs.get(0);
            try {
                byte[] certificatePublicKeyBytes2 = ApkSigningBlockUtils.encodePublicKey(mainCertificate2.getPublicKey());
                certificatePublicKeyBytes = certificatePublicKeyBytes2;
            } catch (InvalidKeyException e15) {
                System.out.println("Caught an exception encoding the public key: " + e15);
                e15.printStackTrace();
                certificatePublicKeyBytes = mainCertificate2.getPublicKey().getEncoded();
            }
            if (!Arrays.equals(publicKeyBytes, certificatePublicKeyBytes)) {
                result.addError(ApkVerifier.Issue.V2_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD, ApkSigningBlockUtils.toHex(certificatePublicKeyBytes), ApkSigningBlockUtils.toHex(publicKeyBytes));
                return;
            }
            int digestCount = 0;
            while (digests2.hasRemaining()) {
                digestCount++;
                try {
                    ByteBuffer digest = ApkSigningBlockUtils.getLengthPrefixedSlice(digests2);
                    sigAlgorithmId = digest.getInt();
                    digestBytes = ApkSigningBlockUtils.readLengthPrefixedByteArray(digest);
                    mainCertificate = mainCertificate2;
                    try {
                        digests = digests2;
                    } catch (ApkFormatException | BufferUnderflowException e16) {
                    }
                } catch (ApkFormatException | BufferUnderflowException e17) {
                }
                try {
                    result.contentDigests.add(new ApkSigningBlockUtils.Result.SignerInfo.ContentDigest(sigAlgorithmId, digestBytes));
                    mainCertificate2 = mainCertificate;
                    digests2 = digests;
                } catch (ApkFormatException e18) {
                    result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_DIGEST, Integer.valueOf(digestCount));
                    return;
                } catch (BufferUnderflowException e19) {
                    result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_DIGEST, Integer.valueOf(digestCount));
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
                result.addError(ApkVerifier.Issue.V2_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS, sigAlgsFromSignaturesRecord, sigAlgsFromDigestsRecord);
                return;
            }
            Set<Integer> supportedApkSigSchemeIds = supportedApkSigSchemeNames.keySet();
            Set<Integer> supportedExpectedApkSigSchemeIds2 = new HashSet<>(1);
            int additionalAttributeCount2 = 0;
            while (additionalAttributes.hasRemaining()) {
                int additionalAttributeCount3 = additionalAttributeCount2 + 1;
                try {
                    ByteBuffer attribute = ApkSigningBlockUtils.getLengthPrefixedSlice(additionalAttributes);
                    int id = attribute.getInt();
                    byte[] value = ByteBufferUtils.toByteArray(attribute);
                    List<Integer> sigAlgsFromDigestsRecord2 = sigAlgsFromDigestsRecord;
                    try {
                        byte[] certificatePublicKeyBytes3 = certificatePublicKeyBytes;
                        byte[] publicKeyBytes2 = publicKeyBytes;
                        try {
                            result.additionalAttributes.add(new ApkSigningBlockUtils.Result.SignerInfo.AdditionalAttribute(id, value));
                            switch (id) {
                                case V2SchemeConstants.STRIPPING_PROTECTION_ATTR_ID /* -1091571699 */:
                                    int foundId = ByteBuffer.wrap(value).order(ByteOrder.LITTLE_ENDIAN).getInt();
                                    if (supportedApkSigSchemeIds.contains(Integer.valueOf(foundId))) {
                                        try {
                                            supportedExpectedApkSigSchemeIds2.add(Integer.valueOf(foundId));
                                            supportedSignatures = supportedSignatures2;
                                            continue;
                                        } catch (ApkFormatException | BufferUnderflowException e20) {
                                            break;
                                        }
                                    } else {
                                        supportedSignatures = supportedSignatures2;
                                        result.addWarning(ApkVerifier.Issue.V2_SIG_UNKNOWN_APK_SIG_SCHEME_ID, Integer.valueOf(result.index), Integer.valueOf(foundId));
                                    }
                                    additionalAttributeCount2 = additionalAttributeCount3;
                                    publicKeyBytes = publicKeyBytes2;
                                    sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                                    certificatePublicKeyBytes = certificatePublicKeyBytes3;
                                    supportedSignatures2 = supportedSignatures;
                                default:
                                    supportedSignatures = supportedSignatures2;
                                    try {
                                        result.addWarning(ApkVerifier.Issue.V2_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE, Integer.valueOf(id));
                                        continue;
                                        additionalAttributeCount2 = additionalAttributeCount3;
                                        publicKeyBytes = publicKeyBytes2;
                                        sigAlgsFromDigestsRecord = sigAlgsFromDigestsRecord2;
                                        certificatePublicKeyBytes = certificatePublicKeyBytes3;
                                        supportedSignatures2 = supportedSignatures;
                                    } catch (ApkFormatException e21) {
                                        break;
                                    } catch (BufferUnderflowException e22) {
                                        break;
                                    }
                            }
                        } catch (ApkFormatException | BufferUnderflowException e23) {
                        }
                    } catch (ApkFormatException | BufferUnderflowException e24) {
                    }
                } catch (ApkFormatException | BufferUnderflowException e25) {
                }
                result.addError(ApkVerifier.Issue.V2_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE, Integer.valueOf(additionalAttributeCount3));
                return;
            }
            Iterator<Integer> it5 = supportedExpectedApkSigSchemeIds2.iterator();
            while (it5.hasNext()) {
                int id2 = it5.next().intValue();
                if (foundApkSigSchemeIds.contains(Integer.valueOf(id2))) {
                    additionalAttributeCount = additionalAttributeCount2;
                    supportedExpectedApkSigSchemeIds = supportedExpectedApkSigSchemeIds2;
                } else {
                    supportedExpectedApkSigSchemeIds = supportedExpectedApkSigSchemeIds2;
                    String apkSigSchemeName = supportedApkSigSchemeNames.get(Integer.valueOf(id2));
                    additionalAttributeCount = additionalAttributeCount2;
                    result.addError(ApkVerifier.Issue.V2_SIG_MISSING_APK_SIG_REFERENCED, Integer.valueOf(result.index), apkSigSchemeName);
                }
                supportedExpectedApkSigSchemeIds2 = supportedExpectedApkSigSchemeIds;
                additionalAttributeCount2 = additionalAttributeCount;
            }
        } catch (ApkSigningBlockUtils.NoSupportedSignaturesException e26) {
            result.addError(ApkVerifier.Issue.V2_SIG_NO_SUPPORTED_SIGNATURES, e26);
        }
    }
}
