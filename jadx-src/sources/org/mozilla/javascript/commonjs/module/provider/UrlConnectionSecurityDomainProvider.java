package org.mozilla.javascript.commonjs.module.provider;

import java.net.URLConnection;

/* loaded from: classes.dex */
public interface UrlConnectionSecurityDomainProvider {
    Object getSecurityDomain(URLConnection uRLConnection);
}
