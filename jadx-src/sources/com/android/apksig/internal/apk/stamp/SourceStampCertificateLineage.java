package com.android.apksig.internal.apk.stamp;

import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.internal.apk.ApkSigningBlockUtilsLite;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.security.GeneralSecurityException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.AlgorithmParameterSpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;

/* loaded from: classes.dex */
public class SourceStampCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;

    public static List<SigningCertificateNode> readSigningCertificateLineage(ByteBuffer inputBytes) throws IOException {
        CertificateException e;
        GeneralSecurityException e2;
        Exception e3;
        int version;
        X509Certificate lastCert;
        List<SigningCertificateNode> result = new ArrayList<>();
        int nodeCount = 0;
        if (inputBytes == null || !inputBytes.hasRemaining()) {
            return null;
        }
        ApkSigningBlockUtilsLite.checkByteOrderLittleEndian(inputBytes);
        try {
            CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
            X509Certificate lastCert2 = null;
            int lastSigAlgorithmId = 0;
            try {
                int version2 = inputBytes.getInt();
                try {
                    if (version2 != 1) {
                        throw new IllegalArgumentException("Encoded SigningCertificateLineage has a version different than any of which we are aware");
                    }
                    HashSet<X509Certificate> certHistorySet = new HashSet<>();
                    while (inputBytes.hasRemaining()) {
                        try {
                            nodeCount++;
                            ByteBuffer nodeBytes = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(inputBytes);
                            ByteBuffer signedData = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(nodeBytes);
                            int flags = nodeBytes.getInt();
                            int sigAlgorithmId = nodeBytes.getInt();
                            SignatureAlgorithm sigAlgorithm = SignatureAlgorithm.findById(lastSigAlgorithmId);
                            byte[] signature = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(nodeBytes);
                            if (lastCert2 != null) {
                                try {
                                    String jcaSignatureAlgorithm = sigAlgorithm.getJcaSignatureAlgorithmAndParams().getFirst();
                                    AlgorithmParameterSpec jcaSignatureAlgorithmParams = sigAlgorithm.getJcaSignatureAlgorithmAndParams().getSecond();
                                    PublicKey publicKey = lastCert2.getPublicKey();
                                    Signature sig = Signature.getInstance(jcaSignatureAlgorithm);
                                    version = version2;
                                    sig.initVerify(publicKey);
                                    if (jcaSignatureAlgorithmParams != null) {
                                        sig.setParameter(jcaSignatureAlgorithmParams);
                                    }
                                    sig.update(signedData);
                                    if (!sig.verify(signature)) {
                                        throw new SecurityException("Unable to verify signature of certificate #" + nodeCount + " using " + jcaSignatureAlgorithm + " when verifying SourceStampCertificateLineage object");
                                    }
                                } catch (ApkFormatException e4) {
                                    e = e4;
                                    e3 = e;
                                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                } catch (BufferUnderflowException e5) {
                                    e = e5;
                                    e3 = e;
                                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                } catch (InvalidAlgorithmParameterException e6) {
                                    e2 = e6;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (InvalidKeyException e7) {
                                    e2 = e7;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (NoSuchAlgorithmException e8) {
                                    e2 = e8;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (SignatureException e9) {
                                    e2 = e9;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (CertificateException e10) {
                                    e = e10;
                                    throw new SecurityException("Failed to decode certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e);
                                }
                            } else {
                                version = version2;
                            }
                            signedData.rewind();
                            byte[] encodedCert = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(signedData);
                            int signedSigAlgorithm = signedData.getInt();
                            if (lastCert2 == null) {
                                lastCert = lastCert2;
                            } else if (lastSigAlgorithmId == signedSigAlgorithm) {
                                lastCert = lastCert2;
                            } else {
                                try {
                                    try {
                                        throw new SecurityException("Signing algorithm ID mismatch for certificate #" + nodeBytes + " when verifying SourceStampCertificateLineage object");
                                    } catch (ApkFormatException e11) {
                                        e = e11;
                                        e3 = e;
                                        throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                    } catch (BufferUnderflowException e12) {
                                        e = e12;
                                        e3 = e;
                                        throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                    } catch (InvalidAlgorithmParameterException e13) {
                                        e2 = e13;
                                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                    } catch (InvalidKeyException e14) {
                                        e2 = e14;
                                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                    } catch (NoSuchAlgorithmException e15) {
                                        e2 = e15;
                                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                    } catch (SignatureException e16) {
                                        e2 = e16;
                                        throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                    } catch (CertificateException e17) {
                                        e = e17;
                                        throw new SecurityException("Failed to decode certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e);
                                    }
                                } catch (ApkFormatException e18) {
                                    e = e18;
                                    e3 = e;
                                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                } catch (BufferUnderflowException e19) {
                                    e = e19;
                                    e3 = e;
                                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                                } catch (InvalidAlgorithmParameterException e20) {
                                    e = e20;
                                    e2 = e;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (InvalidKeyException e21) {
                                    e = e21;
                                    e2 = e;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (NoSuchAlgorithmException e22) {
                                    e = e22;
                                    e2 = e;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (SignatureException e23) {
                                    e = e23;
                                    e2 = e;
                                    throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                                } catch (CertificateException e24) {
                                    e = e24;
                                }
                            }
                            try {
                                X509Certificate lastCert3 = (X509Certificate) certFactory.generateCertificate(new ByteArrayInputStream(encodedCert));
                                lastCert2 = new GuaranteedEncodedFormX509Certificate(lastCert3, encodedCert);
                                if (certHistorySet.contains(lastCert2)) {
                                    throw new SecurityException("Encountered duplicate entries in SigningCertificateLineage at certificate #" + nodeCount + ".  All signing certificates should be unique");
                                }
                                certHistorySet.add(lastCert2);
                                lastSigAlgorithmId = sigAlgorithmId;
                                CertificateFactory certFactory2 = certFactory;
                                result.add(new SigningCertificateNode(lastCert2, SignatureAlgorithm.findById(signedSigAlgorithm), SignatureAlgorithm.findById(sigAlgorithmId), signature, flags));
                                version2 = version;
                                certFactory = certFactory2;
                            } catch (ApkFormatException e25) {
                                e3 = e25;
                                throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                            } catch (BufferUnderflowException e26) {
                                e3 = e26;
                                throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                            } catch (InvalidAlgorithmParameterException e27) {
                                e2 = e27;
                                throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                            } catch (InvalidKeyException e28) {
                                e2 = e28;
                                throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                            } catch (NoSuchAlgorithmException e29) {
                                e2 = e29;
                                throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                            } catch (SignatureException e30) {
                                e2 = e30;
                                throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                            } catch (CertificateException e31) {
                                e = e31;
                                throw new SecurityException("Failed to decode certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e);
                            }
                        } catch (ApkFormatException e32) {
                            e = e32;
                            e3 = e;
                            throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                        } catch (BufferUnderflowException e33) {
                            e = e33;
                            e3 = e;
                            throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                        } catch (InvalidAlgorithmParameterException e34) {
                            e = e34;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                        } catch (InvalidKeyException e35) {
                            e = e35;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                        } catch (NoSuchAlgorithmException e36) {
                            e = e36;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                        } catch (SignatureException e37) {
                            e = e37;
                            e2 = e;
                            throw new SecurityException("Failed to verify signature over signed data for certificate #" + nodeCount + " when parsing SourceStampCertificateLineage object", e2);
                        } catch (CertificateException e38) {
                            e = e38;
                        }
                    }
                    return result;
                } catch (ApkFormatException e39) {
                    e = e39;
                    e3 = e;
                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                } catch (BufferUnderflowException e40) {
                    e = e40;
                    e3 = e;
                    throw new IOException("Failed to parse SourceStampCertificateLineage object", e3);
                } catch (InvalidAlgorithmParameterException e41) {
                    e2 = e41;
                } catch (InvalidKeyException e42) {
                    e2 = e42;
                } catch (NoSuchAlgorithmException e43) {
                    e2 = e43;
                } catch (SignatureException e44) {
                    e2 = e44;
                } catch (CertificateException e45) {
                    e = e45;
                }
            } catch (ApkFormatException e46) {
                e3 = e46;
            } catch (BufferUnderflowException e47) {
                e3 = e47;
            } catch (InvalidAlgorithmParameterException e48) {
                e2 = e48;
            } catch (InvalidKeyException e49) {
                e2 = e49;
            } catch (NoSuchAlgorithmException e50) {
                e2 = e50;
            } catch (SignatureException e51) {
                e2 = e51;
            } catch (CertificateException e52) {
                e = e52;
            }
        } catch (CertificateException e53) {
            throw new IllegalStateException("Failed to obtain X.509 CertificateFactory", e53);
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
            int result = (1 * 31) + (this.signingCert == null ? 0 : this.signingCert.hashCode());
            return (((((((result * 31) + (this.parentSigAlgorithm == null ? 0 : this.parentSigAlgorithm.hashCode())) * 31) + (this.sigAlgorithm != null ? this.sigAlgorithm.hashCode() : 0)) * 31) + Arrays.hashCode(this.signature)) * 31) + this.flags;
        }
    }
}
