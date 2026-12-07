package com.android.apksig.internal.util;

import java.security.cert.CertificateEncodingException;
import java.security.cert.X509Certificate;
import java.util.Arrays;

/* loaded from: classes.dex */
public class GuaranteedEncodedFormX509Certificate extends DelegatingX509Certificate {
    private static final long serialVersionUID = 1;
    private final byte[] mEncodedForm;
    private int mHash;

    public GuaranteedEncodedFormX509Certificate(X509Certificate wrapped, byte[] encodedForm) {
        super(wrapped);
        this.mHash = -1;
        this.mEncodedForm = encodedForm != null ? (byte[]) encodedForm.clone() : null;
    }

    @Override // com.android.apksig.internal.util.DelegatingX509Certificate, java.security.cert.Certificate
    public byte[] getEncoded() throws CertificateEncodingException {
        if (this.mEncodedForm != null) {
            return (byte[]) this.mEncodedForm.clone();
        }
        return null;
    }

    @Override // java.security.cert.Certificate
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof X509Certificate)) {
            return false;
        }
        try {
            byte[] a = getEncoded();
            byte[] b = ((X509Certificate) o).getEncoded();
            return Arrays.equals(a, b);
        } catch (CertificateEncodingException e) {
            return false;
        }
    }

    @Override // java.security.cert.Certificate
    public int hashCode() {
        if (this.mHash == -1) {
            try {
                this.mHash = Arrays.hashCode(getEncoded());
            } catch (CertificateEncodingException e) {
                this.mHash = 0;
            }
        }
        return this.mHash;
    }
}
