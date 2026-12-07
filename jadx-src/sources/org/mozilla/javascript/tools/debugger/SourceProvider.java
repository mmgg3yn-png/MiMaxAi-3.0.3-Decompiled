package org.mozilla.javascript.tools.debugger;

import org.mozilla.javascript.debug.DebuggableScript;

/* loaded from: classes.dex */
public interface SourceProvider {
    String getSource(DebuggableScript debuggableScript);
}
