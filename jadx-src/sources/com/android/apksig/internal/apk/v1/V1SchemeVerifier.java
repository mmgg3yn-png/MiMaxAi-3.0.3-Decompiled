package com.android.apksig.internal.apk.v1;

import com.android.apksig.ApkVerifier;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.asn1.Asn1BerParser;
import com.android.apksig.internal.asn1.Asn1Class;
import com.android.apksig.internal.asn1.Asn1DecodingException;
import com.android.apksig.internal.asn1.Asn1Field;
import com.android.apksig.internal.asn1.Asn1OpaqueObject;
import com.android.apksig.internal.asn1.Asn1Type;
import com.android.apksig.internal.jar.ManifestParser;
import com.android.apksig.internal.oid.OidConstants;
import com.android.apksig.internal.pkcs7.AlgorithmIdentifier;
import com.android.apksig.internal.pkcs7.Attribute;
import com.android.apksig.internal.pkcs7.ContentInfo;
import com.android.apksig.internal.pkcs7.Pkcs7Constants;
import com.android.apksig.internal.pkcs7.Pkcs7DecodingException;
import com.android.apksig.internal.pkcs7.SignedData;
import com.android.apksig.internal.pkcs7.SignerInfo;
import com.android.apksig.internal.util.ByteBufferUtils;
import com.android.apksig.internal.util.InclusiveIntRange;
import com.android.apksig.internal.util.Pair;
import com.android.apksig.internal.x509.Certificate;
import com.android.apksig.internal.zip.CentralDirectoryRecord;
import com.android.apksig.internal.zip.LocalFileRecord;
import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSinks;
import com.android.apksig.util.DataSource;
import com.android.apksig.zip.ZipFormatException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.Principal;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Base64;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.StringTokenizer;
import java.util.jar.Attributes;

/* loaded from: classes.dex */
public abstract class V1SchemeVerifier {
    private static final Map<String, Integer> MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST;
    private static final String[] JB_MR2_AND_NEWER_DIGEST_ALGS = {"SHA-512", "SHA-384", "SHA-256", "SHA-1"};
    private static final Map<String, String> UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL = new HashMap(8);

    @Asn1Class(type = Asn1Type.CHOICE)
    public static class ObjectIdentifierChoice {

        @Asn1Field(type = Asn1Type.OBJECT_IDENTIFIER)
        public String value;
    }

    @Asn1Class(type = Asn1Type.CHOICE)
    public static class OctetStringChoice {

        @Asn1Field(type = Asn1Type.OCTET_STRING)
        public byte[] value;
    }

    private V1SchemeVerifier() {
    }

    public static Result verify(DataSource apk, ApkUtils.ZipSections apkSections, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds, int minSdkVersion, int maxSdkVersion) throws IOException, ApkFormatException, NoSuchAlgorithmException {
        if (minSdkVersion > maxSdkVersion) {
            throw new IllegalArgumentException("minSdkVersion (" + minSdkVersion + ") > maxSdkVersion (" + maxSdkVersion + ")");
        }
        Result result = new Result();
        List<CentralDirectoryRecord> cdRecords = parseZipCentralDirectory(apk, apkSections);
        Set<String> cdEntryNames = checkForDuplicateEntries(cdRecords, result);
        if (result.containsErrors()) {
            return result;
        }
        Signers.verify(apk, apkSections.getZipCentralDirectoryOffset(), cdRecords, cdEntryNames, supportedApkSigSchemeNames, foundApkSigSchemeIds, minSdkVersion, maxSdkVersion, result);
        return result;
    }

    private static Set<String> checkForDuplicateEntries(List<CentralDirectoryRecord> cdRecords, Result result) {
        Set<String> cdEntryNames = new HashSet<>(cdRecords.size());
        Set<String> duplicateCdEntryNames = null;
        for (CentralDirectoryRecord cdRecord : cdRecords) {
            String entryName = cdRecord.getName();
            if (!cdEntryNames.add(entryName)) {
                if (duplicateCdEntryNames == null) {
                    duplicateCdEntryNames = new HashSet<>();
                }
                if (duplicateCdEntryNames.add(entryName)) {
                    result.addError(ApkVerifier.Issue.JAR_SIG_DUPLICATE_ZIP_ENTRY, entryName);
                }
            }
        }
        return cdEntryNames;
    }

    public static Pair<ManifestParser.Section, Map<String, ManifestParser.Section>> parseManifest(byte[] manifestBytes, Set<String> cdEntryNames, Result result) {
        ManifestParser manifest = new ManifestParser(manifestBytes);
        ManifestParser.Section manifestMainSection = manifest.readSection();
        List<ManifestParser.Section> manifestIndividualSections = manifest.readAllSections();
        Map<String, ManifestParser.Section> entryNameToManifestSection = new HashMap<>(manifestIndividualSections.size());
        int manifestSectionNumber = 0;
        for (ManifestParser.Section manifestSection : manifestIndividualSections) {
            manifestSectionNumber++;
            String entryName = manifestSection.getName();
            if (entryName != null) {
                if (entryNameToManifestSection.put(entryName, manifestSection) == null) {
                    if (!cdEntryNames.contains(entryName)) {
                        result.addError(ApkVerifier.Issue.JAR_SIG_MISSING_ZIP_ENTRY_REFERENCED_IN_MANIFEST, entryName);
                    }
                } else {
                    result.addError(ApkVerifier.Issue.JAR_SIG_DUPLICATE_MANIFEST_SECTION, entryName);
                }
            } else {
                result.addError(ApkVerifier.Issue.JAR_SIG_UNNNAMED_MANIFEST_SECTION, Integer.valueOf(manifestSectionNumber));
            }
        }
        return Pair.of(manifestMainSection, entryNameToManifestSection);
    }

    private static class Signers {
        private Signers() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static void verify(DataSource apk, long cdStartOffset, List<CentralDirectoryRecord> cdRecords, Set<String> cdEntryNames, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds, int minSdkVersion, int maxSdkVersion, Result result) throws ApkFormatException, IOException, NoSuchAlgorithmException {
            String str;
            Map<String, CentralDirectoryRecord> sigFileEntries = new HashMap<>(1);
            List<CentralDirectoryRecord> sigBlockEntries = new ArrayList<>(1);
            Iterator<CentralDirectoryRecord> it = cdRecords.iterator();
            CentralDirectoryRecord manifestEntry = null;
            while (true) {
                str = ".SF";
                if (!it.hasNext()) {
                    break;
                }
                CentralDirectoryRecord cdRecord = it.next();
                String entryName = cdRecord.getName();
                if (entryName.startsWith("META-INF/")) {
                    if (manifestEntry == null && "META-INF/MANIFEST.MF".equals(entryName)) {
                        manifestEntry = cdRecord;
                    } else if (entryName.endsWith(".SF")) {
                        sigFileEntries.put(entryName, cdRecord);
                    } else if (entryName.endsWith(".RSA") || entryName.endsWith(".DSA") || entryName.endsWith(".EC")) {
                        sigBlockEntries.add(cdRecord);
                    }
                }
            }
            if (manifestEntry != null) {
                try {
                    byte[] manifestBytes = LocalFileRecord.getUncompressedData(apk, manifestEntry, cdStartOffset);
                    Pair<ManifestParser.Section, Map<String, ManifestParser.Section>> manifestSections = V1SchemeVerifier.parseManifest(manifestBytes, cdEntryNames, result);
                    if (result.containsErrors()) {
                        return;
                    }
                    ManifestParser.Section manifestMainSection = manifestSections.getFirst();
                    Map<String, ManifestParser.Section> entryNameToManifestSection = manifestSections.getSecond();
                    List<Signer> signers = new ArrayList<>(sigBlockEntries.size());
                    Iterator<CentralDirectoryRecord> it2 = sigBlockEntries.iterator();
                    while (it2.hasNext()) {
                        CentralDirectoryRecord sigBlockEntry = it2.next();
                        String sigBlockEntryName = sigBlockEntry.getName();
                        int extensionDelimiterIndex = sigBlockEntryName.lastIndexOf(46);
                        Iterator<CentralDirectoryRecord> it3 = it2;
                        if (extensionDelimiterIndex == -1) {
                            throw new RuntimeException("Signature block file name does not contain extension: " + sigBlockEntryName);
                        }
                        String sigFileEntryName = sigBlockEntryName.substring(0, extensionDelimiterIndex) + str;
                        CentralDirectoryRecord sigFileEntry = sigFileEntries.get(sigFileEntryName);
                        if (sigFileEntry != null) {
                            String signerName = sigBlockEntryName.substring("META-INF/".length());
                            Result.SignerInfo signerInfo = new Result.SignerInfo(signerName, sigBlockEntryName, sigFileEntry.getName());
                            signers.add(new Signer(signerName, sigBlockEntry, sigFileEntry, signerInfo));
                            it2 = it3;
                            str = str;
                        } else {
                            result.addWarning(ApkVerifier.Issue.JAR_SIG_MISSING_FILE, sigBlockEntryName, sigFileEntryName);
                            it2 = it3;
                        }
                    }
                    if (!signers.isEmpty()) {
                        for (Signer signer : signers) {
                            List<Signer> signers2 = signers;
                            signer.verifySigBlockAgainstSigFile(apk, cdStartOffset, minSdkVersion, maxSdkVersion);
                            if (signer.getResult().containsErrors()) {
                                result.signers.add(signer.getResult());
                            }
                            signers = signers2;
                        }
                        List<Signer> signers3 = signers;
                        if (result.containsErrors()) {
                            return;
                        }
                        List<Signer> remainingSigners = new ArrayList<>(signers3.size());
                        for (Signer signer2 : signers3) {
                            signer2.verifySigFileAgainstManifest(manifestBytes, manifestMainSection, entryNameToManifestSection, supportedApkSigSchemeNames, foundApkSigSchemeIds, minSdkVersion, maxSdkVersion);
                            if (signer2.isIgnored()) {
                                result.ignoredSigners.add(signer2.getResult());
                            } else if (signer2.getResult().containsErrors()) {
                                result.signers.add(signer2.getResult());
                            } else {
                                remainingSigners.add(signer2);
                            }
                        }
                        if (result.containsErrors()) {
                            return;
                        }
                        if (!remainingSigners.isEmpty()) {
                            Set<Signer> apkSigners = V1SchemeVerifier.verifyJarEntriesAgainstManifestAndSigners(apk, cdStartOffset, cdRecords, entryNameToManifestSection, remainingSigners, minSdkVersion, maxSdkVersion, result);
                            if (result.containsErrors()) {
                                return;
                            }
                            Set<String> signatureEntryNames = new HashSet<>((result.signers.size() * 2) + 1);
                            signatureEntryNames.add(manifestEntry.getName());
                            for (Signer signer3 : apkSigners) {
                                signatureEntryNames.add(signer3.getSignatureBlockEntryName());
                                signatureEntryNames.add(signer3.getSignatureFileEntryName());
                            }
                            Iterator<CentralDirectoryRecord> it4 = cdRecords.iterator();
                            while (it4.hasNext()) {
                                String entryName2 = it4.next().getName();
                                if (entryName2.startsWith("META-INF/") && !entryName2.endsWith("/") && !signatureEntryNames.contains(entryName2)) {
                                    result.addWarning(ApkVerifier.Issue.JAR_SIG_UNPROTECTED_ZIP_ENTRY, entryName2);
                                }
                            }
                            for (Signer signer4 : remainingSigners) {
                                if (apkSigners.contains(signer4)) {
                                    result.signers.add(signer4.getResult());
                                } else {
                                    result.ignoredSigners.add(signer4.getResult());
                                }
                            }
                            result.verified = true;
                            return;
                        }
                        result.addError(ApkVerifier.Issue.JAR_SIG_NO_SIGNATURES, new Object[0]);
                        return;
                    }
                    result.addError(ApkVerifier.Issue.JAR_SIG_NO_SIGNATURES, new Object[0]);
                    return;
                } catch (ZipFormatException e) {
                    throw new ApkFormatException("Malformed ZIP entry: " + manifestEntry.getName(), e);
                }
            }
            result.addError(ApkVerifier.Issue.JAR_SIG_NO_MANIFEST, new Object[0]);
        }
    }

    static class Signer {
        private boolean mIgnored;
        private final String mName;
        private final Result.SignerInfo mResult;
        private byte[] mSigFileBytes;
        private Set<String> mSigFileEntryNames;
        private final CentralDirectoryRecord mSignatureBlockEntry;
        private final CentralDirectoryRecord mSignatureFileEntry;

        private Signer(String name, CentralDirectoryRecord sigBlockEntry, CentralDirectoryRecord sigFileEntry, Result.SignerInfo result) {
            this.mName = name;
            this.mResult = result;
            this.mSignatureBlockEntry = sigBlockEntry;
            this.mSignatureFileEntry = sigFileEntry;
        }

        public String getName() {
            return this.mName;
        }

        public String getSignatureFileEntryName() {
            return this.mSignatureFileEntry.getName();
        }

        public String getSignatureBlockEntryName() {
            return this.mSignatureBlockEntry.getName();
        }

        void setIgnored() {
            this.mIgnored = true;
        }

        public boolean isIgnored() {
            return this.mIgnored;
        }

        public Set<String> getSigFileEntryNames() {
            return this.mSigFileEntryNames;
        }

        public Result.SignerInfo getResult() {
            return this.mResult;
        }

        public void verifySigBlockAgainstSigFile(DataSource apk, long cdStartOffset, int minSdkVersion, int maxSdkVersion) throws IOException, ApkFormatException, NoSuchAlgorithmException {
            List<SignerInfo> unverifiedSignerInfosToTry;
            List<X509Certificate> signedDataCertificates;
            try {
                byte[] sigBlockBytes = LocalFileRecord.getUncompressedData(apk, this.mSignatureBlockEntry, cdStartOffset);
                try {
                    this.mSigFileBytes = LocalFileRecord.getUncompressedData(apk, this.mSignatureFileEntry, cdStartOffset);
                    try {
                        ContentInfo contentInfo = (ContentInfo) Asn1BerParser.parse(ByteBuffer.wrap(sigBlockBytes), ContentInfo.class);
                        if (Pkcs7Constants.OID_SIGNED_DATA.equals(contentInfo.contentType)) {
                            SignedData signedData = (SignedData) Asn1BerParser.parse(contentInfo.content.getEncoded(), SignedData.class);
                            if (!signedData.signerInfos.isEmpty()) {
                                if (minSdkVersion < 24) {
                                    unverifiedSignerInfosToTry = Collections.singletonList(signedData.signerInfos.get(0));
                                } else {
                                    List<SignerInfo> unverifiedSignerInfosToTry2 = signedData.signerInfos;
                                    unverifiedSignerInfosToTry = unverifiedSignerInfosToTry2;
                                }
                                List<X509Certificate> signedDataCertificates2 = null;
                                SignerInfo firstVerifiedSignerInfo = null;
                                X509Certificate firstVerifiedSignerInfoSigningCertificate = null;
                                for (SignerInfo unverifiedSignerInfo : unverifiedSignerInfosToTry) {
                                    if (signedDataCertificates2 != null) {
                                        signedDataCertificates = signedDataCertificates2;
                                    } else {
                                        try {
                                            List<X509Certificate> signedDataCertificates3 = Certificate.parseCertificates(signedData.certificates);
                                            signedDataCertificates = signedDataCertificates3;
                                        } catch (CertificateException e) {
                                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_PARSE_EXCEPTION, this.mSignatureBlockEntry.getName(), e);
                                            return;
                                        }
                                    }
                                    try {
                                        X509Certificate firstVerifiedSignerInfoSigningCertificate2 = firstVerifiedSignerInfoSigningCertificate;
                                        try {
                                            X509Certificate signingCertificate = verifySignerInfoAgainstSigFile(signedData, signedDataCertificates, unverifiedSignerInfo, this.mSigFileBytes, minSdkVersion, maxSdkVersion);
                                            if (this.mResult.containsErrors()) {
                                                return;
                                            }
                                            if (signingCertificate != null && firstVerifiedSignerInfo == null) {
                                                firstVerifiedSignerInfo = unverifiedSignerInfo;
                                                firstVerifiedSignerInfoSigningCertificate = signingCertificate;
                                            } else {
                                                firstVerifiedSignerInfoSigningCertificate = firstVerifiedSignerInfoSigningCertificate2;
                                            }
                                            signedDataCertificates2 = signedDataCertificates;
                                        } catch (Pkcs7DecodingException e2) {
                                            e = e2;
                                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_PARSE_EXCEPTION, this.mSignatureBlockEntry.getName(), e);
                                            return;
                                        } catch (InvalidKeyException e3) {
                                            e = e3;
                                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_VERIFY_EXCEPTION, this.mSignatureBlockEntry.getName(), this.mSignatureFileEntry.getName(), e);
                                            return;
                                        } catch (SignatureException e4) {
                                            e = e4;
                                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_VERIFY_EXCEPTION, this.mSignatureBlockEntry.getName(), this.mSignatureFileEntry.getName(), e);
                                            return;
                                        }
                                    } catch (Pkcs7DecodingException e5) {
                                        e = e5;
                                    } catch (InvalidKeyException e6) {
                                        e = e6;
                                        this.mResult.addError(ApkVerifier.Issue.JAR_SIG_VERIFY_EXCEPTION, this.mSignatureBlockEntry.getName(), this.mSignatureFileEntry.getName(), e);
                                        return;
                                    } catch (SignatureException e7) {
                                        e = e7;
                                        this.mResult.addError(ApkVerifier.Issue.JAR_SIG_VERIFY_EXCEPTION, this.mSignatureBlockEntry.getName(), this.mSignatureFileEntry.getName(), e);
                                        return;
                                    }
                                }
                                X509Certificate firstVerifiedSignerInfoSigningCertificate3 = firstVerifiedSignerInfoSigningCertificate;
                                if (firstVerifiedSignerInfo != null) {
                                    List<X509Certificate> signingCertChain = getCertificateChain(signedDataCertificates2, firstVerifiedSignerInfoSigningCertificate3);
                                    this.mResult.certChain.clear();
                                    this.mResult.certChain.addAll(signingCertChain);
                                    return;
                                }
                                this.mResult.addError(ApkVerifier.Issue.JAR_SIG_DID_NOT_VERIFY, this.mSignatureBlockEntry.getName(), this.mSignatureFileEntry.getName());
                                return;
                            }
                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_NO_SIGNERS, this.mSignatureBlockEntry.getName());
                            return;
                        }
                        try {
                            throw new Asn1DecodingException("Unsupported ContentInfo.contentType: " + contentInfo.contentType);
                        } catch (Asn1DecodingException e8) {
                            e = e8;
                            e.printStackTrace();
                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_PARSE_EXCEPTION, this.mSignatureBlockEntry.getName(), e);
                        }
                    } catch (Asn1DecodingException e9) {
                        e = e9;
                    }
                } catch (ZipFormatException e10) {
                    throw new ApkFormatException("Malformed ZIP entry: " + this.mSignatureFileEntry.getName(), e10);
                }
            } catch (ZipFormatException e11) {
                throw new ApkFormatException("Malformed ZIP entry: " + this.mSignatureBlockEntry.getName(), e11);
            }
        }

        private X509Certificate verifySignerInfoAgainstSigFile(SignedData signedData, Collection<X509Certificate> signedDataCertificates, SignerInfo signerInfo, byte[] signatureFile, int minSdkVersion, int maxSdkVersion) throws Pkcs7DecodingException, NoSuchAlgorithmException, InvalidKeyException, SignatureException {
            String signatureAlgorithmUserFriendly;
            String digestAlgorithmOid = signerInfo.digestAlgorithm.algorithm;
            String signatureAlgorithmOid = signerInfo.signatureAlgorithm.algorithm;
            InclusiveIntRange desiredApiLevels = InclusiveIntRange.fromTo(minSdkVersion, maxSdkVersion);
            List<InclusiveIntRange> apiLevelsWhereDigestAndSigAlgorithmSupported = OidConstants.getSigAlgSupportedApiLevels(digestAlgorithmOid, signatureAlgorithmOid);
            List<InclusiveIntRange> apiLevelsWhereDigestAlgorithmNotSupported = desiredApiLevels.getValuesNotIn(apiLevelsWhereDigestAndSigAlgorithmSupported);
            if (!apiLevelsWhereDigestAlgorithmNotSupported.isEmpty()) {
                String digestAlgorithmUserFriendly = OidConstants.OidToUserFriendlyNameMapper.getUserFriendlyNameForOid(digestAlgorithmOid);
                if (digestAlgorithmUserFriendly == null) {
                    digestAlgorithmUserFriendly = digestAlgorithmOid;
                }
                String signatureAlgorithmUserFriendly2 = OidConstants.OidToUserFriendlyNameMapper.getUserFriendlyNameForOid(signatureAlgorithmOid);
                if (signatureAlgorithmUserFriendly2 != null) {
                    signatureAlgorithmUserFriendly = signatureAlgorithmUserFriendly2;
                } else {
                    signatureAlgorithmUserFriendly = signatureAlgorithmOid;
                }
                StringBuilder apiLevelsUserFriendly = new StringBuilder();
                for (InclusiveIntRange range : apiLevelsWhereDigestAlgorithmNotSupported) {
                    if (apiLevelsUserFriendly.length() > 0) {
                        apiLevelsUserFriendly.append(", ");
                    }
                    if (range.getMin() == range.getMax()) {
                        apiLevelsUserFriendly.append(String.valueOf(range.getMin()));
                    } else if (range.getMax() == Integer.MAX_VALUE) {
                        apiLevelsUserFriendly.append(range.getMin() + "+");
                    } else {
                        apiLevelsUserFriendly.append(range.getMin() + "-" + range.getMax());
                    }
                }
                this.mResult.addError(ApkVerifier.Issue.JAR_SIG_UNSUPPORTED_SIG_ALG, this.mSignatureBlockEntry.getName(), digestAlgorithmOid, signatureAlgorithmOid, apiLevelsUserFriendly.toString(), digestAlgorithmUserFriendly, signatureAlgorithmUserFriendly);
                return null;
            }
            X509Certificate signingCertificate = Certificate.findCertificate(signedDataCertificates, signerInfo.sid);
            if (signingCertificate == null) {
                throw new SignatureException("Signing certificate referenced in SignerInfo not found in SignedData");
            }
            if (signingCertificate.hasUnsupportedCriticalExtension()) {
                throw new SignatureException("Signing certificate has unsupported critical extensions");
            }
            boolean[] keyUsageExtension = signingCertificate.getKeyUsage();
            if (keyUsageExtension != null) {
                boolean nonRepudiation = false;
                boolean digitalSignature = keyUsageExtension.length >= 1 && keyUsageExtension[0];
                if (keyUsageExtension.length >= 2 && keyUsageExtension[1]) {
                    nonRepudiation = true;
                }
                if (!digitalSignature && !nonRepudiation) {
                    throw new SignatureException("Signing certificate not authorized for use in digital signatures: keyUsage extension missing digitalSignature and nonRepudiation");
                }
            }
            String jcaSignatureAlgorithm = AlgorithmIdentifier.getJcaSignatureAlgorithm(digestAlgorithmOid, signatureAlgorithmOid);
            Signature s = Signature.getInstance(jcaSignatureAlgorithm);
            PublicKey publicKey = signingCertificate.getPublicKey();
            try {
                s.initVerify(publicKey);
            } catch (InvalidKeyException e) {
                try {
                    byte[] encodedPublicKey = ApkSigningBlockUtils.encodePublicKey(publicKey);
                    PublicKey publicKey2 = KeyFactory.getInstance(publicKey.getAlgorithm()).generatePublic(new X509EncodedKeySpec(encodedPublicKey));
                    s = Signature.getInstance(jcaSignatureAlgorithm);
                    s.initVerify(publicKey2);
                } catch (InvalidKeySpecException e2) {
                    throw e;
                }
            }
            if (signerInfo.signedAttrs != null) {
                if (minSdkVersion < 19) {
                    throw new SignatureException("APKs with Signed Attributes broken on platforms with API Level < 19");
                }
                try {
                    List<Attribute> signedAttributes = Asn1BerParser.parseImplicitSetOf(signerInfo.signedAttrs.getEncoded(), Attribute.class);
                    SignedAttributes signedAttrs = new SignedAttributes(signedAttributes);
                    if (maxSdkVersion >= 24) {
                        String contentType = signedAttrs.getSingleObjectIdentifierValue(Pkcs7Constants.OID_CONTENT_TYPE);
                        if (contentType == null) {
                            throw new SignatureException("No Content Type in signed attributes");
                        }
                        if (!contentType.equals(signedData.encapContentInfo.contentType)) {
                            return null;
                        }
                    }
                    byte[] expectedSignatureFileDigest = signedAttrs.getSingleOctetStringValue(Pkcs7Constants.OID_MESSAGE_DIGEST);
                    if (expectedSignatureFileDigest == null) {
                        throw new SignatureException("No content digest in signed attributes");
                    }
                    byte[] actualSignatureFileDigest = MessageDigest.getInstance(AlgorithmIdentifier.getJcaDigestAlgorithm(digestAlgorithmOid)).digest(signatureFile);
                    if (!Arrays.equals(expectedSignatureFileDigest, actualSignatureFileDigest)) {
                        return null;
                    }
                    ByteBuffer signedAttrsOriginalEncoding = signerInfo.signedAttrs.getEncoded();
                    s.update((byte) 49);
                    signedAttrsOriginalEncoding.position(1);
                    s.update(signedAttrsOriginalEncoding);
                } catch (Asn1DecodingException e3) {
                    throw new SignatureException("Failed to parse signed attributes", e3);
                }
            } else {
                s.update(signatureFile);
            }
            byte[] sigBytes = ByteBufferUtils.toByteArray(signerInfo.signature.slice());
            if (!s.verify(sigBytes)) {
                return null;
            }
            return signingCertificate;
        }

        public static List<X509Certificate> getCertificateChain(List<X509Certificate> certs, X509Certificate leaf) {
            List<X509Certificate> unusedCerts = new ArrayList<>(certs);
            List<X509Certificate> result = new ArrayList<>(1);
            result.add(leaf);
            unusedCerts.remove(leaf);
            X509Certificate root = leaf;
            while (!root.getSubjectDN().equals(root.getIssuerDN())) {
                Principal targetDn = root.getIssuerDN();
                boolean issuerFound = false;
                int i = 0;
                while (true) {
                    if (i >= unusedCerts.size()) {
                        break;
                    }
                    X509Certificate unusedCert = unusedCerts.get(i);
                    if (!targetDn.equals(unusedCert.getSubjectDN())) {
                        i++;
                    } else {
                        issuerFound = true;
                        unusedCerts.remove(i);
                        result.add(unusedCert);
                        root = unusedCert;
                        break;
                    }
                }
                if (!issuerFound) {
                    break;
                }
            }
            return result;
        }

        public void verifySigFileAgainstManifest(byte[] manifestBytes, ManifestParser.Section manifestMainSection, Map<String, ManifestParser.Section> entryNameToManifestSection, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds, int minSdkVersion, int maxSdkVersion) throws NoSuchAlgorithmException {
            boolean createdBySigntool;
            ManifestParser sf;
            Set<String> sfEntryNames;
            ManifestParser sf2 = new ManifestParser(this.mSigFileBytes);
            ManifestParser.Section sfMainSection = sf2.readSection();
            if (sfMainSection.getAttributeValue(Attributes.Name.SIGNATURE_VERSION) != null) {
                if (maxSdkVersion >= 24) {
                    checkForStrippedApkSignatures(sfMainSection, supportedApkSigSchemeNames, foundApkSigSchemeIds);
                    if (this.mResult.containsErrors()) {
                        return;
                    }
                }
                String createdBy = sfMainSection.getAttributeValue("Created-By");
                if (createdBy == null) {
                    createdBySigntool = false;
                } else {
                    boolean createdBySigntool2 = createdBy.indexOf("signtool") != -1;
                    createdBySigntool = createdBySigntool2;
                }
                boolean manifestDigestVerified = verifyManifestDigest(sfMainSection, createdBySigntool, manifestBytes, minSdkVersion, maxSdkVersion);
                if (!createdBySigntool) {
                    verifyManifestMainSectionDigest(sfMainSection, manifestMainSection, manifestBytes, minSdkVersion, maxSdkVersion);
                }
                if (this.mResult.containsErrors()) {
                    return;
                }
                List<ManifestParser.Section> sfSections = sf2.readAllSections();
                Set<String> sfEntryNames2 = new HashSet<>(sfSections.size());
                int sfSectionNumber = 0;
                for (ManifestParser.Section sfSection : sfSections) {
                    int sfSectionNumber2 = sfSectionNumber + 1;
                    String entryName = sfSection.getName();
                    if (entryName != null) {
                        if (sfEntryNames2.add(entryName)) {
                            if (manifestDigestVerified) {
                                sf = sf2;
                                sfEntryNames = sfEntryNames2;
                            } else {
                                ManifestParser.Section manifestSection = entryNameToManifestSection.get(entryName);
                                if (manifestSection != null) {
                                    sf = sf2;
                                    sfEntryNames = sfEntryNames2;
                                    verifyManifestIndividualSectionDigest(sfSection, createdBySigntool, manifestSection, manifestBytes, minSdkVersion, maxSdkVersion);
                                } else {
                                    this.mResult.addError(ApkVerifier.Issue.JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_SIG_FILE, entryName, this.mSignatureFileEntry.getName());
                                    setIgnored();
                                    sf = sf2;
                                    sfEntryNames = sfEntryNames2;
                                }
                            }
                            sfEntryNames2 = sfEntryNames;
                            sfSectionNumber = sfSectionNumber2;
                            sf2 = sf;
                        } else {
                            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_DUPLICATE_SIG_FILE_SECTION, this.mSignatureFileEntry.getName(), entryName);
                            setIgnored();
                            return;
                        }
                    } else {
                        this.mResult.addError(ApkVerifier.Issue.JAR_SIG_UNNNAMED_SIG_FILE_SECTION, this.mSignatureFileEntry.getName(), Integer.valueOf(sfSectionNumber2));
                        setIgnored();
                        return;
                    }
                }
                this.mSigFileEntryNames = sfEntryNames2;
                return;
            }
            this.mResult.addError(ApkVerifier.Issue.JAR_SIG_MISSING_VERSION_ATTR_IN_SIG_FILE, this.mSignatureFileEntry.getName());
            setIgnored();
        }

        private boolean verifyManifestDigest(ManifestParser.Section sfMainSection, boolean createdBySigntool, byte[] manifestBytes, int minSdkVersion, int maxSdkVersion) throws NoSuchAlgorithmException {
            Collection<NamedDigest> expectedDigests;
            Signer signer = this;
            Collection<NamedDigest> expectedDigests2 = V1SchemeVerifier.getDigestsToVerify(sfMainSection, createdBySigntool ? "-Digest" : "-Digest-Manifest", minSdkVersion, maxSdkVersion);
            boolean digestFound = !expectedDigests2.isEmpty();
            if (digestFound) {
                boolean verified = true;
                for (NamedDigest expectedDigest : expectedDigests2) {
                    String jcaDigestAlgorithm = expectedDigest.jcaDigestAlgorithm;
                    byte[] actual = V1SchemeVerifier.digest(jcaDigestAlgorithm, manifestBytes);
                    byte[] expected = expectedDigest.digest;
                    if (Arrays.equals(expected, actual)) {
                        expectedDigests = expectedDigests2;
                    } else {
                        expectedDigests = expectedDigests2;
                        signer.mResult.addWarning(ApkVerifier.Issue.JAR_SIG_ZIP_ENTRY_DIGEST_DID_NOT_VERIFY, "META-INF/MANIFEST.MF", jcaDigestAlgorithm, signer.mSignatureFileEntry.getName(), Base64.getEncoder().encodeToString(actual), Base64.getEncoder().encodeToString(expected));
                        verified = false;
                    }
                    signer = this;
                    expectedDigests2 = expectedDigests;
                }
                return verified;
            }
            signer.mResult.addWarning(ApkVerifier.Issue.JAR_SIG_NO_MANIFEST_DIGEST_IN_SIG_FILE, signer.mSignatureFileEntry.getName());
            return false;
        }

        private void verifyManifestMainSectionDigest(ManifestParser.Section sfMainSection, ManifestParser.Section manifestMainSection, byte[] manifestBytes, int minSdkVersion, int maxSdkVersion) throws NoSuchAlgorithmException {
            Collection<NamedDigest> expectedDigests = V1SchemeVerifier.getDigestsToVerify(sfMainSection, "-Digest-Manifest-Main-Attributes", minSdkVersion, maxSdkVersion);
            if (expectedDigests.isEmpty()) {
                return;
            }
            for (NamedDigest expectedDigest : expectedDigests) {
                String jcaDigestAlgorithm = expectedDigest.jcaDigestAlgorithm;
                byte[] actual = V1SchemeVerifier.digest(jcaDigestAlgorithm, manifestBytes, manifestMainSection.getStartOffset(), manifestMainSection.getSizeBytes());
                byte[] expected = expectedDigest.digest;
                if (!Arrays.equals(expected, actual)) {
                    this.mResult.addError(ApkVerifier.Issue.JAR_SIG_MANIFEST_MAIN_SECTION_DIGEST_DID_NOT_VERIFY, jcaDigestAlgorithm, this.mSignatureFileEntry.getName(), Base64.getEncoder().encodeToString(actual), Base64.getEncoder().encodeToString(expected));
                }
            }
        }

        private void verifyManifestIndividualSectionDigest(ManifestParser.Section sfIndividualSection, boolean createdBySigntool, ManifestParser.Section manifestIndividualSection, byte[] manifestBytes, int minSdkVersion, int maxSdkVersion) throws NoSuchAlgorithmException {
            Collection<NamedDigest> expectedDigests;
            Signer signer = this;
            byte[] bArr = manifestBytes;
            String entryName = sfIndividualSection.getName();
            Collection<NamedDigest> expectedDigests2 = V1SchemeVerifier.getDigestsToVerify(sfIndividualSection, "-Digest", minSdkVersion, maxSdkVersion);
            if (!expectedDigests2.isEmpty()) {
                int sectionStartIndex = manifestIndividualSection.getStartOffset();
                int sectionSizeBytes = manifestIndividualSection.getSizeBytes();
                if (createdBySigntool) {
                    int sectionEndIndex = sectionStartIndex + sectionSizeBytes;
                    if (bArr[sectionEndIndex - 1] == 10 && bArr[sectionEndIndex - 2] == 10) {
                        sectionSizeBytes--;
                    }
                }
                for (NamedDigest expectedDigest : expectedDigests2) {
                    String jcaDigestAlgorithm = expectedDigest.jcaDigestAlgorithm;
                    byte[] actual = V1SchemeVerifier.digest(jcaDigestAlgorithm, bArr, sectionStartIndex, sectionSizeBytes);
                    byte[] expected = expectedDigest.digest;
                    if (Arrays.equals(expected, actual)) {
                        expectedDigests = expectedDigests2;
                    } else {
                        expectedDigests = expectedDigests2;
                        signer.mResult.addError(ApkVerifier.Issue.JAR_SIG_MANIFEST_SECTION_DIGEST_DID_NOT_VERIFY, entryName, jcaDigestAlgorithm, signer.mSignatureFileEntry.getName(), Base64.getEncoder().encodeToString(actual), Base64.getEncoder().encodeToString(expected));
                    }
                    signer = this;
                    bArr = manifestBytes;
                    expectedDigests2 = expectedDigests;
                }
                return;
            }
            signer.mResult.addError(ApkVerifier.Issue.JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_SIG_FILE, entryName, signer.mSignatureFileEntry.getName());
        }

        private void checkForStrippedApkSignatures(ManifestParser.Section sfMainSection, Map<Integer, String> supportedApkSigSchemeNames, Set<Integer> foundApkSigSchemeIds) {
            String signedWithApkSchemes = sfMainSection.getAttributeValue(V1SchemeConstants.SF_ATTRIBUTE_NAME_ANDROID_APK_SIGNED_NAME_STR);
            if (signedWithApkSchemes == null) {
                if (foundApkSigSchemeIds.isEmpty()) {
                    return;
                }
                this.mResult.addWarning(ApkVerifier.Issue.JAR_SIG_NO_APK_SIG_STRIP_PROTECTION, this.mSignatureFileEntry.getName());
                return;
            }
            if (supportedApkSigSchemeNames.isEmpty()) {
                return;
            }
            Set<Integer> supportedApkSigSchemeIds = supportedApkSigSchemeNames.keySet();
            Set<Integer> supportedExpectedApkSigSchemeIds = new HashSet<>(1);
            StringTokenizer tokenizer = new StringTokenizer(signedWithApkSchemes, ",");
            while (tokenizer.hasMoreTokens()) {
                String idText = tokenizer.nextToken().trim();
                if (!idText.isEmpty()) {
                    try {
                        int id = Integer.parseInt(idText);
                        if (supportedApkSigSchemeIds.contains(Integer.valueOf(id))) {
                            supportedExpectedApkSigSchemeIds.add(Integer.valueOf(id));
                        } else {
                            this.mResult.addWarning(ApkVerifier.Issue.JAR_SIG_UNKNOWN_APK_SIG_SCHEME_ID, this.mSignatureFileEntry.getName(), Integer.valueOf(id));
                        }
                    } catch (Exception e) {
                    }
                }
            }
            Iterator<Integer> it = supportedExpectedApkSigSchemeIds.iterator();
            while (it.hasNext()) {
                int id2 = it.next().intValue();
                if (!foundApkSigSchemeIds.contains(Integer.valueOf(id2))) {
                    String apkSigSchemeName = supportedApkSigSchemeNames.get(Integer.valueOf(id2));
                    this.mResult.addError(ApkVerifier.Issue.JAR_SIG_MISSING_APK_SIG_REFERENCED, this.mSignatureFileEntry.getName(), Integer.valueOf(id2), apkSigSchemeName);
                }
            }
        }
    }

    public static Collection<NamedDigest> getDigestsToVerify(ManifestParser.Section section, String digestAttrSuffix, int minSdkVersion, int maxSdkVersion) {
        String alg;
        Base64.Decoder base64Decoder = Base64.getDecoder();
        List<NamedDigest> result = new ArrayList<>(1);
        if (minSdkVersion < 18) {
            String algs = section.getAttributeValue("Digest-Algorithms");
            if (algs == null) {
                algs = "SHA SHA1";
            }
            StringTokenizer tokens = new StringTokenizer(algs);
            while (true) {
                if (!tokens.hasMoreTokens()) {
                    break;
                }
                String alg2 = tokens.nextToken();
                String attrName = alg2 + digestAttrSuffix;
                String digestBase64 = section.getAttributeValue(attrName);
                if (digestBase64 != null && (alg = getCanonicalJcaMessageDigestAlgorithm(alg2)) != null && getMinSdkVersionFromWhichSupportedInManifestOrSignatureFile(alg) <= minSdkVersion) {
                    result.add(new NamedDigest(alg, base64Decoder.decode(digestBase64)));
                    break;
                }
            }
            if (result.isEmpty()) {
                return result;
            }
        }
        if (maxSdkVersion >= 18) {
            String[] strArr = JB_MR2_AND_NEWER_DIGEST_ALGS;
            int length = strArr.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                String alg3 = strArr[i];
                String attrName2 = getJarDigestAttributeName(alg3, digestAttrSuffix);
                String digestBase642 = section.getAttributeValue(attrName2);
                if (digestBase642 == null) {
                    i++;
                } else {
                    byte[] digest = base64Decoder.decode(digestBase642);
                    byte[] digestInResult = getDigest(result, alg3);
                    if (digestInResult == null || !Arrays.equals(digestInResult, digest)) {
                        result.add(new NamedDigest(alg3, digest));
                    }
                }
            }
        }
        return result;
    }

    static {
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("MD5", "MD5");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA", "SHA-1");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA1", "SHA-1");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA-1", "SHA-1");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA-256", "SHA-256");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA-384", "SHA-384");
        UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.put("SHA-512", "SHA-512");
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST = new HashMap(5);
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.put("MD5", 0);
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.put("SHA-1", 0);
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.put("SHA-256", 0);
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.put("SHA-384", 9);
        MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.put("SHA-512", 9);
    }

    private static String getCanonicalJcaMessageDigestAlgorithm(String algorithm) {
        return UPPER_CASE_JCA_DIGEST_ALG_TO_CANONICAL.get(algorithm.toUpperCase(Locale.US));
    }

    public static int getMinSdkVersionFromWhichSupportedInManifestOrSignatureFile(String jcaAlgorithmName) {
        Integer result = MIN_SDK_VESION_FROM_WHICH_DIGEST_SUPPORTED_IN_MANIFEST.get(jcaAlgorithmName.toUpperCase(Locale.US));
        if (result != null) {
            return result.intValue();
        }
        return Integer.MAX_VALUE;
    }

    private static String getJarDigestAttributeName(String jcaDigestAlgorithm, String attrNameSuffix) {
        if ("SHA-1".equalsIgnoreCase(jcaDigestAlgorithm)) {
            return "SHA1" + attrNameSuffix;
        }
        return jcaDigestAlgorithm + attrNameSuffix;
    }

    private static byte[] getDigest(Collection<NamedDigest> digests, String jcaDigestAlgorithm) {
        for (NamedDigest digest : digests) {
            if (digest.jcaDigestAlgorithm.equalsIgnoreCase(jcaDigestAlgorithm)) {
                return digest.digest;
            }
        }
        return null;
    }

    public static List<CentralDirectoryRecord> parseZipCentralDirectory(DataSource apk, ApkUtils.ZipSections apkSections) throws IOException, ApkFormatException {
        return ZipUtils.parseZipCentralDirectory(apk, apkSections);
    }

    private static boolean isJarEntryDigestNeededInManifest(String entryName) {
        if (entryName.startsWith("META-INF/")) {
            return false;
        }
        return !entryName.endsWith("/");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Set<Signer> verifyJarEntriesAgainstManifestAndSigners(DataSource apk, long cdOffsetInApk, Collection<CentralDirectoryRecord> cdRecords, Map<String, ManifestParser.Section> entryNameToManifestSection, List<Signer> signers, int minSdkVersion, int maxSdkVersion, Result result) throws ApkFormatException, IOException, NoSuchAlgorithmException {
        String firstSignedEntryName;
        List<Signer> firstSignedEntrySigners;
        List<CentralDirectoryRecord> cdRecordsSortedByLocalFileHeaderOffset;
        List<Signer> firstSignedEntrySigners2;
        Iterator<CentralDirectoryRecord> it;
        Iterator<CentralDirectoryRecord> it2;
        CentralDirectoryRecord cdRecord;
        List<CentralDirectoryRecord> cdRecordsSortedByLocalFileHeaderOffset2 = new ArrayList<>(cdRecords);
        Collections.sort(cdRecordsSortedByLocalFileHeaderOffset2, CentralDirectoryRecord.BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR);
        List<Signer> firstSignedEntrySigners3 = null;
        String firstSignedEntryName2 = null;
        Iterator<CentralDirectoryRecord> it3 = cdRecordsSortedByLocalFileHeaderOffset2.iterator();
        while (it3.hasNext()) {
            CentralDirectoryRecord cdRecord2 = it3.next();
            String entryName = cdRecord2.getName();
            if (isJarEntryDigestNeededInManifest(entryName)) {
                ManifestParser.Section manifestSection = entryNameToManifestSection.get(entryName);
                if (manifestSection != null) {
                    List<Signer> entrySigners = new ArrayList<>(signers.size());
                    for (Signer signer : signers) {
                        if (signer.getSigFileEntryNames().contains(entryName)) {
                            entrySigners.add(signer);
                        }
                    }
                    if (!entrySigners.isEmpty()) {
                        if (firstSignedEntrySigners3 == null) {
                            firstSignedEntryName = entryName;
                            firstSignedEntrySigners = entrySigners;
                        } else if (entrySigners.equals(firstSignedEntrySigners3)) {
                            firstSignedEntryName = firstSignedEntryName2;
                            firstSignedEntrySigners = firstSignedEntrySigners3;
                        } else {
                            result.addError(ApkVerifier.Issue.JAR_SIG_ZIP_ENTRY_SIGNERS_MISMATCH, firstSignedEntryName2, getSignerNames(firstSignedEntrySigners3), entryName, getSignerNames(entrySigners));
                        }
                        List<NamedDigest> expectedDigests = new ArrayList<>(getDigestsToVerify(manifestSection, "-Digest", minSdkVersion, maxSdkVersion));
                        if (!expectedDigests.isEmpty()) {
                            MessageDigest[] mds = new MessageDigest[expectedDigests.size()];
                            for (int i = 0; i < expectedDigests.size(); i++) {
                                mds[i] = getMessageDigest(expectedDigests.get(i).jcaDigestAlgorithm);
                            }
                            try {
                                cdRecordsSortedByLocalFileHeaderOffset = cdRecordsSortedByLocalFileHeaderOffset2;
                                firstSignedEntrySigners2 = firstSignedEntrySigners;
                            } catch (ZipFormatException e) {
                                e = e;
                            } catch (IOException e2) {
                                e = e2;
                            }
                            try {
                                LocalFileRecord.outputUncompressedData(apk, cdRecord2, cdOffsetInApk, DataSinks.asDataSink(mds));
                                int i2 = 0;
                                while (i2 < expectedDigests.size()) {
                                    NamedDigest expectedDigest = expectedDigests.get(i2);
                                    byte[] actualDigest = mds[i2].digest();
                                    if (Arrays.equals(expectedDigest.digest, actualDigest)) {
                                        it2 = it3;
                                        cdRecord = cdRecord2;
                                    } else {
                                        it2 = it3;
                                        cdRecord = cdRecord2;
                                        result.addError(ApkVerifier.Issue.JAR_SIG_ZIP_ENTRY_DIGEST_DID_NOT_VERIFY, entryName, expectedDigest.jcaDigestAlgorithm, "META-INF/MANIFEST.MF", Base64.getEncoder().encodeToString(actualDigest), Base64.getEncoder().encodeToString(expectedDigest.digest));
                                    }
                                    i2++;
                                    it3 = it2;
                                    cdRecord2 = cdRecord;
                                }
                                it = it3;
                            } catch (ZipFormatException e3) {
                                e = e3;
                                throw new ApkFormatException("Malformed ZIP entry: " + entryName, e);
                            } catch (IOException e4) {
                                e = e4;
                                throw new IOException("Failed to read entry: " + entryName, e);
                            }
                        } else {
                            result.addError(ApkVerifier.Issue.JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_MANIFEST, entryName);
                            cdRecordsSortedByLocalFileHeaderOffset = cdRecordsSortedByLocalFileHeaderOffset2;
                            firstSignedEntrySigners2 = firstSignedEntrySigners;
                            it = it3;
                        }
                        firstSignedEntryName2 = firstSignedEntryName;
                        cdRecordsSortedByLocalFileHeaderOffset2 = cdRecordsSortedByLocalFileHeaderOffset;
                        firstSignedEntrySigners3 = firstSignedEntrySigners2;
                        it3 = it;
                    } else {
                        result.addError(ApkVerifier.Issue.JAR_SIG_ZIP_ENTRY_NOT_SIGNED, entryName);
                    }
                } else {
                    result.addError(ApkVerifier.Issue.JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_MANIFEST, entryName);
                }
            }
        }
        if (firstSignedEntrySigners3 != null) {
            return new HashSet(firstSignedEntrySigners3);
        }
        result.addError(ApkVerifier.Issue.JAR_SIG_NO_SIGNED_ZIP_ENTRIES, new Object[0]);
        return Collections.emptySet();
    }

    private static List<String> getSignerNames(List<Signer> signers) {
        if (signers.isEmpty()) {
            return Collections.emptyList();
        }
        List<String> result = new ArrayList<>(signers.size());
        for (Signer signer : signers) {
            result.add(signer.getName());
        }
        return result;
    }

    private static MessageDigest getMessageDigest(String algorithm) throws NoSuchAlgorithmException {
        return MessageDigest.getInstance(algorithm);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte[] digest(String algorithm, byte[] data, int offset, int length) throws NoSuchAlgorithmException {
        MessageDigest md = getMessageDigest(algorithm);
        md.update(data, offset, length);
        return md.digest();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte[] digest(String algorithm, byte[] data) throws NoSuchAlgorithmException {
        return getMessageDigest(algorithm).digest(data);
    }

    public static class NamedDigest {
        public final byte[] digest;
        public final String jcaDigestAlgorithm;

        private NamedDigest(String jcaDigestAlgorithm, byte[] digest) {
            this.jcaDigestAlgorithm = jcaDigestAlgorithm;
            this.digest = digest;
        }
    }

    public static class Result {
        public boolean verified;
        public final List<SignerInfo> signers = new ArrayList();
        public final List<SignerInfo> ignoredSigners = new ArrayList();
        private final List<ApkVerifier.IssueWithParams> mWarnings = new ArrayList();
        private final List<ApkVerifier.IssueWithParams> mErrors = new ArrayList();

        /* JADX INFO: Access modifiers changed from: private */
        public boolean containsErrors() {
            if (!this.mErrors.isEmpty()) {
                return true;
            }
            for (SignerInfo signer : this.signers) {
                if (signer.containsErrors()) {
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addError(ApkVerifier.Issue msg, Object... parameters) {
            this.mErrors.add(new ApkVerifier.IssueWithParams(msg, parameters));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void addWarning(ApkVerifier.Issue msg, Object... parameters) {
            this.mWarnings.add(new ApkVerifier.IssueWithParams(msg, parameters));
        }

        public List<ApkVerifier.IssueWithParams> getErrors() {
            return this.mErrors;
        }

        public List<ApkVerifier.IssueWithParams> getWarnings() {
            return this.mWarnings;
        }

        public static class SignerInfo {
            public final List<X509Certificate> certChain;
            private final List<ApkVerifier.IssueWithParams> mErrors;
            private final List<ApkVerifier.IssueWithParams> mWarnings;
            public final String name;
            public final String signatureBlockFileName;
            public final String signatureFileName;

            private SignerInfo(String name, String signatureBlockFileName, String signatureFileName) {
                this.certChain = new ArrayList();
                this.mWarnings = new ArrayList();
                this.mErrors = new ArrayList();
                this.name = name;
                this.signatureBlockFileName = signatureBlockFileName;
                this.signatureFileName = signatureFileName;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public boolean containsErrors() {
                return !this.mErrors.isEmpty();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public void addError(ApkVerifier.Issue msg, Object... parameters) {
                this.mErrors.add(new ApkVerifier.IssueWithParams(msg, parameters));
            }

            /* JADX INFO: Access modifiers changed from: private */
            public void addWarning(ApkVerifier.Issue msg, Object... parameters) {
                this.mWarnings.add(new ApkVerifier.IssueWithParams(msg, parameters));
            }

            public List<ApkVerifier.IssueWithParams> getErrors() {
                return this.mErrors;
            }

            public List<ApkVerifier.IssueWithParams> getWarnings() {
                return this.mWarnings;
            }
        }
    }

    private static class SignedAttributes {
        private Map<String, List<Asn1OpaqueObject>> mAttrs;

        public SignedAttributes(Collection<Attribute> attrs) throws Pkcs7DecodingException {
            Map<String, List<Asn1OpaqueObject>> result = new HashMap<>(attrs.size());
            for (Attribute attr : attrs) {
                if (result.put(attr.attrType, attr.attrValues) != null) {
                    throw new Pkcs7DecodingException("Duplicate signed attribute: " + attr.attrType);
                }
            }
            this.mAttrs = result;
        }

        private Asn1OpaqueObject getSingleValue(String attrOid) throws Pkcs7DecodingException {
            List<Asn1OpaqueObject> values = this.mAttrs.get(attrOid);
            if (values == null || values.isEmpty()) {
                return null;
            }
            if (values.size() > 1) {
                throw new Pkcs7DecodingException("Attribute " + attrOid + " has multiple values");
            }
            return values.get(0);
        }

        public String getSingleObjectIdentifierValue(String attrOid) throws Pkcs7DecodingException {
            Asn1OpaqueObject value = getSingleValue(attrOid);
            if (value == null) {
                return null;
            }
            try {
                return ((ObjectIdentifierChoice) Asn1BerParser.parse(value.getEncoded(), ObjectIdentifierChoice.class)).value;
            } catch (Asn1DecodingException e) {
                throw new Pkcs7DecodingException("Failed to decode OBJECT IDENTIFIER", e);
            }
        }

        public byte[] getSingleOctetStringValue(String attrOid) throws Pkcs7DecodingException {
            Asn1OpaqueObject value = getSingleValue(attrOid);
            if (value == null) {
                return null;
            }
            try {
                return ((OctetStringChoice) Asn1BerParser.parse(value.getEncoded(), OctetStringChoice.class)).value;
            } catch (Asn1DecodingException e) {
                throw new Pkcs7DecodingException("Failed to decode OBJECT IDENTIFIER", e);
            }
        }
    }
}
