package com.android.apksig.internal.apk.v3;

import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import com.android.apksig.internal.util.X509CertificateUtils;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.GeneralSecurityException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.security.spec.AlgorithmParameterSpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;

/* loaded from: classes.dex */
public class V3SigningCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;

    public static List<SigningCertificateNode> readSigningCertificateLineage(ByteBuffer inputBytes) throws IOException {
        CertificateException e;
        GeneralSecurityException e2;
        Exception e3;
        int flags;
        int sigAlgorithmId;
        byte[] signature;
        int version;
        byte[] encodedCert;
        int signedSigAlgorithm;
        X509Certificate lastCert;
        X509Certificate lastCert2;
        List<SigningCertificateNode> result = new ArrayList<>();
        int nodeCount = 0;
        if (inputBytes == null || !inputBytes.hasRemaining()) {
            return null;
        }
        ApkSigningBlockUtils.checkByteOrderLittleEndian(inputBytes);
        X509Certificate lastCert3 = null;
        int lastSigAlgorithmId = 0;
        try {
            int version2 = inputBytes.getInt();
            if (version2 != 1) {
                throw new IllegalArgumentException("Encoded SigningCertificateLineage has a version different than any of which we are aware");
            }
            HashSet<X509Certificate> certHistorySet = new HashSet<>();
            while (inputBytes.hasRemaining()) {
                try {
                    nodeCount++;
                    ByteBuffer nodeBytes = ApkSigningBlockUtils.getLengthPrefixedSlice(inputBytes);
                    ByteBuffer signedData = ApkSigningBlockUtils.getLengthPrefixedSlice(nodeBytes);
                    flags = nodeBytes.getInt();
                    sigAlgorithmId = nodeBytes.getInt();
                    SignatureAlgorithm sigAlgorithm = SignatureAlgorithm.findById(lastSigAlgorithmId);
                    signature = ApkSigningBlockUtils.readLengthPrefixedByteArray(nodeBytes);
                    if (lastCert3 != null) {
                        String jcaSignatureAlgorithm = sigAlgorithm.getJcaSignatureAlgorithmAndParams().getFirst();
                        AlgorithmParameterSpec jcaSignatureAlgorithmParams = sigAlgorithm.getJcaSignatureAlgorithmAndParams().getSecond();
                        PublicKey publicKey = lastCert3.getPublicKey();
                        Signature sig = Signature.getInstance(jcaSignatureAlgorithm);
                        version = version2;
                        sig.initVerify(publicKey);
                        if (jcaSignatureAlgorithmParams != null) {
                            sig.setParameter(jcaSignatureAlgorithmParams);
                        }
                        sig.update(signedData);
                        if (!sig.verify(signature)) {
                            throw new SecurityException("Unable to verify signature of certificate #" + nodeCount + " using " + jcaSignatureAlgorithm + " when verifying V3SigningCertificateLineage object");
                        }
                    } else {
                        version = version2;
                    }
                    signedData.rewind();
                    encodedCert = ApkSigningBlockUtils.readLengthPrefixedByteArray(signedData);
                    signedSigAlgorithm = signedData.getInt();
                    if (lastCert3 == null) {
                        lastCert = lastCert3;
                    } else {
                        if (lastSigAlgorithmId != signedSigAlgorithm) {
                            lastCert = lastCert3;
                            throw new SecurityException("Signing algorithm ID mismatch for certificate #" + nodeBytes + " when verifying V3SigningCertificateLineage object");
                        }
                        lastCert = lastCert3;
                    }
                } catch (ApkFormatException e4) {
                    e = e4;
                    e3 = e;
                    throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                } catch (BufferUnderflowException e5) {
                    e = e5;
                    e3 = e;
                    throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                } catch (InvalidAlgorithmParameterException e6) {
                    e = e6;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (InvalidKeyException e7) {
                    e = e7;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (NoSuchAlgorithmException e8) {
                    e = e8;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (SignatureException e9) {
                    e = e9;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (CertificateException e10) {
                    e = e10;
                }
                try {
                    X509Certificate lastCert4 = X509CertificateUtils.generateCertificate(encodedCert);
                    X509Certificate lastCert5 = new GuaranteedEncodedFormX509Certificate(lastCert4, encodedCert);
                    try {
                        if (certHistorySet.contains(lastCert5)) {
                            lastCert2 = lastCert5;
                            throw new SecurityException("Encountered duplicate entries in SigningCertificateLineage at certificate #" + nodeCount + ".  All signing certificates should be unique");
                        }
                        certHistorySet.add(lastCert5);
                        lastSigAlgorithmId = sigAlgorithmId;
                        lastCert2 = lastCert5;
                        try {
                            result.add(new SigningCertificateNode(lastCert5, SignatureAlgorithm.findById(signedSigAlgorithm), SignatureAlgorithm.findById(sigAlgorithmId), signature, flags));
                            version2 = version;
                            lastCert3 = lastCert2;
                        } catch (ApkFormatException e11) {
                            e = e11;
                            e3 = e;
                            throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                        } catch (BufferUnderflowException e12) {
                            e = e12;
                            e3 = e;
                            throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                        } catch (InvalidAlgorithmParameterException e13) {
                            e = e13;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                        } catch (InvalidKeyException e14) {
                            e = e14;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                        } catch (NoSuchAlgorithmException e15) {
                            e = e15;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                        } catch (SignatureException e16) {
                            e = e16;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                        } catch (CertificateException e17) {
                            e = e17;
                            throw new SecurityException("Failed to decode certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e);
                        }
                    } catch (ApkFormatException e18) {
                        e = e18;
                        e3 = e;
                        throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                    } catch (BufferUnderflowException e19) {
                        e = e19;
                        e3 = e;
                        throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                    } catch (InvalidAlgorithmParameterException e20) {
                        e = e20;
                        e2 = e;
                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                    } catch (InvalidKeyException e21) {
                        e = e21;
                        e2 = e;
                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                    } catch (NoSuchAlgorithmException e22) {
                        e = e22;
                        e2 = e;
                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                    } catch (SignatureException e23) {
                        e = e23;
                        e2 = e;
                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                    } catch (CertificateException e24) {
                        e = e24;
                    }
                } catch (ApkFormatException e25) {
                    e = e25;
                    e3 = e;
                    throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                } catch (BufferUnderflowException e26) {
                    e = e26;
                    e3 = e;
                    throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
                } catch (InvalidAlgorithmParameterException e27) {
                    e = e27;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (InvalidKeyException e28) {
                    e = e28;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (NoSuchAlgorithmException e29) {
                    e = e29;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (SignatureException e30) {
                    e = e30;
                    e2 = e;
                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
                } catch (CertificateException e31) {
                    e = e31;
                }
            }
            return result;
        } catch (ApkFormatException e32) {
            e = e32;
            e3 = e;
            throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
        } catch (BufferUnderflowException e33) {
            e = e33;
            e3 = e;
            throw new IOException("Failed to parse V3SigningCertificateLineage object", e3);
        } catch (InvalidAlgorithmParameterException e34) {
            e = e34;
            e2 = e;
            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
        } catch (InvalidKeyException e35) {
            e = e35;
            e2 = e;
            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
        } catch (NoSuchAlgorithmException e36) {
            e = e36;
            e2 = e;
            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
        } catch (SignatureException e37) {
            e = e37;
            e2 = e;
            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing V3SigningCertificateLineage object", e2);
        } catch (CertificateException e38) {
            e = e38;
        }
    }

    public static byte[] encodeSigningCertificateLineage(List<SigningCertificateNode> signingCertificateLineage) {
        List<byte[]> nodes = new ArrayList<>();
        for (SigningCertificateNode node : signingCertificateLineage) {
            nodes.add(encodeSigningCertificateNode(node));
        }
        byte[] encodedSigningCertificateLineage = ApkSigningBlockUtils.encodeAsSequenceOfLengthPrefixedElements(nodes);
        int payloadSize = encodedSigningCertificateLineage.length + 4;
        ByteBuffer encodedWithVersion = ByteBuffer.allocate(payloadSize);
        encodedWithVersion.order(ByteOrder.LITTLE_ENDIAN);
        encodedWithVersion.putInt(1);
        encodedWithVersion.put(encodedSigningCertificateLineage);
        return encodedWithVersion.array();
    }

    public static byte[] encodeSigningCertificateNode(SigningCertificateNode node) {
        int parentSigAlgorithmId = 0;
        if (node.parentSigAlgorithm != null) {
            parentSigAlgorithmId = node.parentSigAlgorithm.getId();
        }
        int sigAlgorithmId = 0;
        if (node.sigAlgorithm != null) {
            sigAlgorithmId = node.sigAlgorithm.getId();
        }
        byte[] prefixedSignedData = encodeSignedData(node.signingCert, parentSigAlgorithmId);
        byte[] prefixedSignature = ApkSigningBlockUtils.encodeAsLengthPrefixedElement(node.signature);
        int payloadSize = prefixedSignedData.length + 4 + 4 + prefixedSignature.length;
        ByteBuffer result = ByteBuffer.allocate(payloadSize);
        result.order(ByteOrder.LITTLE_ENDIAN);
        result.put(prefixedSignedData);
        result.putInt(node.flags);
        result.putInt(sigAlgorithmId);
        result.put(prefixedSignature);
        return result.array();
    }

    public static byte[] encodeSignedData(X509Certificate certificate, int flags) {
        try {
            byte[] prefixedCertificate = ApkSigningBlockUtils.encodeAsLengthPrefixedElement(certificate.getEncoded());
            int payloadSize = prefixedCertificate.length + 4;
            ByteBuffer result = ByteBuffer.allocate(payloadSize);
            result.order(ByteOrder.LITTLE_ENDIAN);
            result.put(prefixedCertificate);
            result.putInt(flags);
            return ApkSigningBlockUtils.encodeAsLengthPrefixedElement(result.array());
        } catch (CertificateEncodingException e) {
            throw new RuntimeException("Failed to encode V3SigningCertificateLineage certificate", e);
        }
    }

    public static class SigningCertificateNode {
        public int flags;
        public final SignatureAlgorithm parentSigAlgorithm;
        public SignatureAlgorithm sigAlgorithm;
        public final byte[] signature;
        public final X509Certificate signingCert;

        public SigningCertificateNode(X509Certificate signingCert, SignatureAlgorithm parentSigAlgorithm, SignatureAlgorithm sigAlgorithm, byte[] signature, int flags) {
            this.signingCert = signingCert;
            this.parentSigAlgorithm = parentSigAlgorithm;
            this.sigAlgorithm = sigAlgorithm;
            this.signature = signature;
            this.flags = flags;
        }

        public boolean equals(Object o) {
            if (this == o) {
                return true;
            }
            if (!(o instanceof SigningCertificateNode)) {
                return false;
            }
            SigningCertificateNode that = (SigningCertificateNode) o;
            return this.signingCert.equals(that.signingCert) && this.parentSigAlgorithm == that.parentSigAlgorithm && this.sigAlgorithm == that.sigAlgorithm && Arrays.equals(this.signature, that.signature) && this.flags == that.flags;
        }

        public int hashCode() {
            int result = Objects.hash(this.signingCert, this.parentSigAlgorithm, this.sigAlgorithm, Integer.valueOf(this.flags));
            return (result * 31) + Arrays.hashCode(this.signature);
        }
    }
}
