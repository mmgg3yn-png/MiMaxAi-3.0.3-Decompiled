package org.mozilla.javascript.regexp;

import org.mozilla.javascript.Context;
import org.mozilla.javascript.Function;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.RegExpProxy;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;
import org.mozilla.javascript.Undefined;

/* loaded from: classes.dex */
public class RegExpImpl implements RegExpProxy {
    protected String input;
    protected SubString lastMatch;
    protected SubString lastParen;
    protected SubString leftContext;
    protected boolean multiline;
    protected SubString[] parens;
    protected SubString rightContext;

    @Override // org.mozilla.javascript.RegExpProxy
    public boolean isRegExp(Scriptable obj) {
        return obj instanceof NativeRegExp;
    }

    @Override // org.mozilla.javascript.RegExpProxy
    public Object compileRegExp(Context cx, String source, String flags) {
        return NativeRegExp.compileRE(cx, source, flags, false);
    }

    @Override // org.mozilla.javascript.RegExpProxy
    public Scriptable wrapRegExp(Context cx, Scriptable scope, Object compiled) {
        return NativeRegExpInstantiator.withLanguageVersionScopeCompiled(cx.getLanguageVersion(), scope, (RECompiled) compiled);
    }

    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16, types: [org.mozilla.javascript.regexp.SubString, org.mozilla.javascript.regexp.SubString[]] */
    /* JADX WARN: Type inference failed for: r0v22 */
    @Override // org.mozilla.javascript.RegExpProxy
    public Object action(Context cx, Scriptable scope, Scriptable thisObj, Object[] args, int actionType) {
        int optarg;
        boolean useRE;
        NativeRegExp re;
        String search;
        String repstr;
        Function lambda;
        int optarg2;
        GlobData data = new GlobData();
        data.mode = actionType;
        data.str = ScriptRuntime.toString(thisObj);
        switch (actionType) {
            case 1:
                if (cx.getLanguageVersion() >= 160) {
                    optarg = Integer.MAX_VALUE;
                } else {
                    optarg = 1;
                }
                NativeRegExp re2 = createRegExp(cx, scope, args, optarg, false);
                Object rval = matchOrReplace(cx, scope, thisObj, args, this, data, re2);
                return data.arrayobj == null ? rval : data.arrayobj;
            case 2:
            case 3:
                boolean useRE2 = args.length > 0 && (args[0] instanceof NativeRegExp);
                if (cx.getLanguageVersion() >= 160) {
                    useRE = useRE2;
                } else {
                    useRE = useRE2 | (args.length > 2);
                }
                if (useRE) {
                    NativeRegExp re3 = createRegExp(cx, scope, args, 2, true);
                    if (3 == actionType && (re3.getFlags() & 1) == 0) {
                        throw ScriptRuntime.typeError("replaceAll must be called with a global RegExp");
                    }
                    re = re3;
                    search = null;
                } else {
                    Object arg0 = args.length < 1 ? Undefined.instance : args[0];
                    String search2 = ScriptRuntime.toString(arg0);
                    re = null;
                    search = search2;
                }
                Object arg1 = args.length < 2 ? Undefined.instance : args[1];
                if ((arg1 instanceof Function) && (cx.getLanguageVersion() < 200 || !(arg1 instanceof NativeRegExp))) {
                    Function lambda2 = (Function) arg1;
                    repstr = null;
                    lambda = lambda2;
                } else {
                    String repstr2 = ScriptRuntime.toString(arg1);
                    repstr = repstr2;
                    lambda = null;
                }
                data.lambda = lambda;
                data.repstr = repstr;
                int i = -1;
                data.dollar = repstr == null ? -1 : repstr.indexOf(36);
                ?? r0 = 0;
                data.charBuf = null;
                data.leftIndex = 0;
                if (useRE) {
                    Object result = matchOrReplace(cx, scope, thisObj, args, this, data, re);
                    if (data.charBuf == null) {
                        if (data.global || result == null || !Boolean.TRUE.equals(result)) {
                            return data.str;
                        }
                        SubString lc = this.leftContext;
                        replace_glob(data, cx, scope, this, lc.index, lc.length);
                    }
                } else {
                    String str = data.str;
                    int strLen = str.length();
                    int searchLen = search.length();
                    int index = -1;
                    int lastIndex = 0;
                    while (true) {
                        if (search.isEmpty()) {
                            if (index == i) {
                                index = 0;
                            } else {
                                index = lastIndex < strLen ? lastIndex + 1 : i;
                            }
                        } else {
                            index = str.indexOf(search, lastIndex);
                        }
                        if (index == i) {
                            if (data.charBuf == null) {
                                return str;
                            }
                        } else {
                            this.parens = r0;
                            this.lastParen = r0;
                            this.leftContext = new SubString(str, 0, index);
                            this.lastMatch = new SubString(str, index, searchLen);
                            int strLen2 = strLen;
                            this.rightContext = new SubString(str, index + searchLen, (strLen - index) - searchLen);
                            int searchLen2 = searchLen;
                            String str2 = str;
                            String search3 = search;
                            replace_glob(data, cx, scope, this, lastIndex, index - lastIndex);
                            lastIndex = index + searchLen2;
                            if (actionType == 3) {
                                r0 = 0;
                                i = -1;
                                strLen = strLen2;
                                searchLen = searchLen2;
                                str = str2;
                                search = search3;
                            }
                        }
                    }
                }
                SubString rc = this.rightContext;
                data.charBuf.append((CharSequence) rc.str, rc.index, rc.index + rc.length);
                return data.charBuf.toString();
            case 4:
                if (cx.getLanguageVersion() >= 160) {
                    optarg2 = Integer.MAX_VALUE;
                } else {
                    optarg2 = 1;
                }
                NativeRegExp re4 = createRegExp(cx, scope, args, optarg2, false);
                return matchOrReplace(cx, scope, thisObj, args, this, data, re4);
            default:
                throw Kit.codeBug();
        }
    }

    private static NativeRegExp createRegExp(Context cx, Scriptable scope, Object[] args, int optarg, boolean forceFlat) {
        String opt;
        Scriptable topScope = ScriptableObject.getTopLevelScope(scope);
        if (args.length == 0 || args[0] == Undefined.instance) {
            RECompiled compiled = NativeRegExp.compileRE(cx, "", "", false);
            NativeRegExp re = NativeRegExpInstantiator.withLanguageVersionScopeCompiled(cx.getLanguageVersion(), topScope, compiled);
            return re;
        }
        if (args[0] instanceof NativeRegExp) {
            NativeRegExp re2 = (NativeRegExp) args[0];
            return re2;
        }
        String src = ScriptRuntime.toString(args[0]);
        if (optarg < args.length) {
            args[0] = src;
            opt = ScriptRuntime.toString(args[optarg]);
        } else {
            opt = null;
        }
        RECompiled compiled2 = NativeRegExp.compileRE(cx, src, opt, forceFlat);
        NativeRegExp re3 = NativeRegExpInstantiator.withLanguageVersionScopeCompiled(cx.getLanguageVersion(), topScope, compiled2);
        return re3;
    }

    private static Object matchOrReplace(Context cx, Scriptable scope, Scriptable thisObj, Object[] args, RegExpImpl reImpl, GlobData data, NativeRegExp re) {
        String str = data.str;
        data.global = (re.getFlags() & 1) != 0;
        int[] indexp = {0};
        if (data.mode == 4) {
            Object result = re.executeRegExp(cx, scope, reImpl, str, indexp, 0);
            if (result != null && result.equals(Boolean.TRUE)) {
                Object result2 = Integer.valueOf(reImpl.leftContext.length);
                return result2;
            }
            return -1;
        }
        if (data.global) {
            re.lastIndex = ScriptRuntime.zeroObj;
            Object result3 = null;
            int count = 0;
            while (indexp[0] <= str.length()) {
                Object result4 = re.executeRegExp(cx, scope, reImpl, str, indexp, 0);
                if (result4 != null && result4.equals(Boolean.TRUE)) {
                    if (data.mode == 1) {
                        match_glob(data, cx, scope, count, reImpl);
                    } else {
                        if (data.mode != 2 && data.mode != 3) {
                            Kit.codeBug();
                        }
                        SubString lastMatch = reImpl.lastMatch;
                        int leftIndex = data.leftIndex;
                        int leftlen = lastMatch.index - leftIndex;
                        data.leftIndex = lastMatch.index + lastMatch.length;
                        replace_glob(data, cx, scope, reImpl, leftIndex, leftlen);
                    }
                    if (reImpl.lastMatch.length == 0) {
                        if (indexp[0] != str.length()) {
                            indexp[0] = indexp[0] + 1;
                        }
                    }
                    count++;
                    result3 = result4;
                }
                return result4;
            }
            return result3;
        }
        Object result5 = re.executeRegExp(cx, scope, reImpl, str, indexp, data.mode == 2 ? 0 : 1);
        return result5;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x005b, code lost:
    
        r0 = r14.parens;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x005d, code lost:
    
        if (r0 != null) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x005f, code lost:
    
        r0 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0064, code lost:
    
        r23[0] = new java.lang.String[r0];
        r3 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0069, code lost:
    
        if (r3 >= r0) goto L30;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x006b, code lost:
    
        r4 = getParenSubString(r3);
        r23[0][r3] = r4.toString();
        r3 = r3 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x007a, code lost:
    
        return r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0061, code lost:
    
        r0 = r14.parens.length;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0056, code lost:
    
        r2 = r1 - r21[0];
     */
    @Override // org.mozilla.javascript.RegExpProxy
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int find_split(org.mozilla.javascript.Context r15, org.mozilla.javascript.Scriptable r16, java.lang.String r17, java.lang.String r18, org.mozilla.javascript.Scriptable r19, int[] r20, int[] r21, boolean[] r22, java.lang.String[][] r23) {
        /*
            r14 = this;
            r7 = r14
            r8 = 0
            r0 = r20[r8]
            int r9 = r17.length()
            int r10 = r15.getLanguageVersion()
            r11 = r19
            org.mozilla.javascript.regexp.NativeRegExp r11 = (org.mozilla.javascript.regexp.NativeRegExp) r11
            r12 = r0
        L11:
            r13 = r20[r8]
            r20[r8] = r12
            r6 = 0
            r0 = r11
            r1 = r15
            r2 = r16
            r3 = r14
            r4 = r17
            r5 = r20
            java.lang.Object r0 = r0.executeRegExp(r1, r2, r3, r4, r5, r6)
            java.lang.Boolean r1 = java.lang.Boolean.TRUE
            boolean r1 = r1.equals(r0)
            r2 = 1
            if (r1 != 0) goto L33
            r20[r8] = r13
            r21[r8] = r2
            r22[r8] = r8
            return r9
        L33:
            r1 = r20[r8]
            r20[r8] = r13
            r22[r8] = r2
            org.mozilla.javascript.regexp.SubString r3 = r7.lastMatch
            int r4 = r3.length
            r21[r8] = r4
            r4 = r21[r8]
            if (r4 != 0) goto L56
            r4 = r20[r8]
            if (r1 != r4) goto L56
            if (r1 != r9) goto L53
            r4 = 120(0x78, float:1.68E-43)
            if (r10 != r4) goto L51
            r21[r8] = r2
            r2 = r1
            goto L5b
        L51:
            r2 = -1
            goto L5b
        L53:
            int r12 = r1 + 1
            goto L11
        L56:
            r2 = r21[r8]
            int r2 = r1 - r2
        L5b:
            org.mozilla.javascript.regexp.SubString[] r0 = r7.parens
            if (r0 != 0) goto L61
            r0 = r8
            goto L64
        L61:
            org.mozilla.javascript.regexp.SubString[] r0 = r7.parens
            int r0 = r0.length
        L64:
            java.lang.String[] r3 = new java.lang.String[r0]
            r23[r8] = r3
            r3 = 0
        L69:
            if (r3 >= r0) goto L7a
            org.mozilla.javascript.regexp.SubString r4 = r14.getParenSubString(r3)
            r5 = r23[r8]
            java.lang.String r6 = r4.toString()
            r5[r3] = r6
            int r3 = r3 + 1
            goto L69
        L7a:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.RegExpImpl.find_split(org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, java.lang.String, java.lang.String, org.mozilla.javascript.Scriptable, int[], int[], boolean[], java.lang.String[][]):int");
    }

    SubString getParenSubString(int i) {
        SubString parsub;
        if (this.parens != null && i < this.parens.length && (parsub = this.parens[i]) != null) {
            return parsub;
        }
        return new SubString();
    }

    private static void match_glob(GlobData mdata, Context cx, Scriptable scope, int count, RegExpImpl reImpl) {
        if (mdata.arrayobj == null) {
            mdata.arrayobj = cx.newArray(scope, 0);
        }
        SubString matchsub = reImpl.lastMatch;
        String matchstr = matchsub.toString();
        mdata.arrayobj.put(count, mdata.arrayobj, matchstr);
    }

    /* JADX WARN: Finally extract failed */
    private static void replace_glob(GlobData rdata, Context cx, Scriptable scope, RegExpImpl reImpl, int leftIndex, int leftlen) {
        String lambdaStr;
        int replen;
        int dp;
        if (rdata.lambda != null) {
            SubString[] parens = reImpl.parens;
            int parenCount = parens == null ? 0 : parens.length;
            Object[] args = new Object[parenCount + 3];
            args[0] = reImpl.lastMatch.toString();
            for (int i = 0; i < parenCount; i++) {
                SubString sub = parens[i];
                if (sub != null) {
                    args[i + 1] = sub.toString();
                } else {
                    args[i + 1] = Undefined.instance;
                }
            }
            int i2 = parenCount + 1;
            args[i2] = Integer.valueOf(reImpl.leftContext.length);
            args[parenCount + 2] = rdata.str;
            if (reImpl != ScriptRuntime.getRegExpProxy(cx)) {
                Kit.codeBug();
            }
            RegExpImpl re2 = new RegExpImpl();
            re2.multiline = reImpl.multiline;
            re2.input = reImpl.input;
            ScriptRuntime.setRegExpProxy(cx, re2);
            try {
                Scriptable parent = ScriptableObject.getTopLevelScope(scope);
                Object result = rdata.lambda.call(cx, parent, parent, args);
                lambdaStr = ScriptRuntime.toString(result);
                ScriptRuntime.setRegExpProxy(cx, reImpl);
                replen = lambdaStr.length();
            } catch (Throwable th) {
                ScriptRuntime.setRegExpProxy(cx, reImpl);
                throw th;
            }
        } else {
            lambdaStr = null;
            replen = rdata.repstr.length();
            if (rdata.dollar >= 0) {
                int[] skip = new int[1];
                int dp2 = rdata.dollar;
                do {
                    SubString sub2 = interpretDollar(cx, reImpl, rdata.repstr, dp2, skip);
                    if (sub2 != null) {
                        replen += sub2.length - skip[0];
                        dp = dp2 + skip[0];
                    } else {
                        dp = dp2 + 1;
                    }
                    dp2 = rdata.repstr.indexOf(36, dp);
                } while (dp2 >= 0);
            }
        }
        int growth = leftlen + replen + reImpl.rightContext.length;
        StringBuilder charBuf = rdata.charBuf;
        if (charBuf == null) {
            charBuf = new StringBuilder(growth);
            rdata.charBuf = charBuf;
        } else {
            charBuf.ensureCapacity(rdata.charBuf.length() + growth);
        }
        charBuf.append((CharSequence) reImpl.leftContext.str, leftIndex, leftIndex + leftlen);
        if (rdata.lambda != null) {
            charBuf.append(lambdaStr);
        } else {
            do_replace(rdata, cx, reImpl);
        }
    }

    private static SubString interpretDollar(Context cx, RegExpImpl res, String da, int dp, int[] skip) {
        int daL;
        int num;
        int cp;
        int tmp;
        int tmp2;
        if (da.charAt(dp) != '$') {
            Kit.codeBug();
        }
        int version = cx.getLanguageVersion();
        if ((version != 0 && version <= 140 && dp > 0 && da.charAt(dp - 1) == '\\') || dp + 1 >= (daL = da.length())) {
            return null;
        }
        char dc = da.charAt(dp + 1);
        if (NativeRegExp.isDigit(dc)) {
            if (version != 0 && version <= 140) {
                if (dc != '0') {
                    num = 0;
                    cp = dp;
                    while (true) {
                        cp++;
                        if (cp >= daL) {
                            break;
                        }
                        char dc2 = da.charAt(cp);
                        if (!NativeRegExp.isDigit(dc2) || (tmp2 = (num * 10) + (dc2 - '0')) < num) {
                            break;
                        }
                        num = tmp2;
                    }
                } else {
                    return null;
                }
            } else {
                int parenCount = res.parens == null ? 0 : res.parens.length;
                int num2 = dc - '0';
                if (num2 > parenCount) {
                    return null;
                }
                int cp2 = dp + 2;
                if (dp + 2 < daL) {
                    char dc3 = da.charAt(dp + 2);
                    if (NativeRegExp.isDigit(dc3) && (tmp = (num2 * 10) + (dc3 - '0')) <= parenCount) {
                        cp2++;
                        num2 = tmp;
                    }
                }
                if (num2 == 0) {
                    return null;
                }
                num = num2;
                cp = cp2;
            }
            skip[0] = cp - dp;
            return res.getParenSubString(num - 1);
        }
        skip[0] = 2;
        switch (dc) {
            case '$':
                break;
            case '&':
                break;
            case '\'':
                break;
            case '+':
                break;
            case '`':
                if (version == 120) {
                    res.leftContext.index = 0;
                    res.leftContext.length = res.lastMatch.index;
                }
                break;
        }
        return null;
    }

    private static void do_replace(GlobData rdata, Context cx, RegExpImpl regExpImpl) {
        int dp;
        StringBuilder charBuf = rdata.charBuf;
        int cp = 0;
        String da = rdata.repstr;
        int dp2 = rdata.dollar;
        if (dp2 != -1) {
            int[] skip = new int[1];
            do {
                int i = dp2 - cp;
                charBuf.append((CharSequence) da, cp, dp2);
                cp = dp2;
                SubString sub = interpretDollar(cx, regExpImpl, da, dp2, skip);
                if (sub != null) {
                    int len = sub.length;
                    if (len > 0) {
                        charBuf.append(sub.str, sub.index, sub.index + len);
                    }
                    cp += skip[0];
                    dp = dp2 + skip[0];
                } else {
                    dp = dp2 + 1;
                }
                dp2 = da.indexOf(36, dp);
            } while (dp2 >= 0);
        }
        int daL = da.length();
        if (daL > cp) {
            charBuf.append((CharSequence) da, cp, daL);
        }
    }

    @Override // org.mozilla.javascript.RegExpProxy
    public Object js_split(Context cx, Scriptable scope, String target, Object[] args) {
        long limit;
        Scriptable result;
        Scriptable re;
        RegExpProxy reProxy;
        String separator;
        Scriptable result2;
        int size;
        String substr;
        int num;
        Scriptable result3 = cx.newArray(scope, 0);
        boolean limited = args.length > 1 && args[1] != Undefined.instance;
        if (!limited) {
            limit = 0;
        } else {
            long limit2 = ScriptRuntime.toUint32(args[1]);
            if (limit2 == 0) {
                return result3;
            }
            if (limit2 <= target.length()) {
                limit = limit2;
            } else {
                long limit3 = target.length() + 1;
                limit = limit3;
            }
        }
        if (args.length < 1) {
            result = result3;
        } else {
            if (args[0] != Undefined.instance) {
                int[] matchlen = new int[1];
                if (!(args[0] instanceof Scriptable)) {
                    re = null;
                    reProxy = null;
                } else {
                    RegExpProxy reProxy2 = ScriptRuntime.getRegExpProxy(cx);
                    if (reProxy2 != null) {
                        Scriptable test = (Scriptable) args[0];
                        if (reProxy2.isRegExp(test)) {
                            re = test;
                            reProxy = reProxy2;
                        }
                    }
                    re = null;
                    reProxy = reProxy2;
                }
                if (re != null) {
                    separator = null;
                } else {
                    String separator2 = ScriptRuntime.toString(args[0]);
                    matchlen[0] = separator2.length();
                    separator = separator2;
                }
                int[] ip = {0};
                boolean[] matched = {false};
                String[][] parens = {null};
                int version = cx.getLanguageVersion();
                int len = 0;
                while (true) {
                    int len2 = len;
                    int version2 = version;
                    int[] matchlen2 = matchlen;
                    result2 = result3;
                    int match = find_split(cx, scope, target, separator, version, reProxy, re, ip, matchlen, matched, parens);
                    if (match < 0 || ((limited && len2 >= limit) || match > target.length())) {
                        break;
                    }
                    if (target.length() == 0) {
                        substr = target;
                        size = 0;
                    } else {
                        size = 0;
                        substr = target.substring(ip[0], match);
                    }
                    result2.put(len2, result2, substr);
                    len = len2 + 1;
                    if (re == null || !matched[size]) {
                        num = size;
                    } else {
                        int size2 = parens[size].length;
                        for (int num2 = 0; num2 < size2 && (!limited || len < limit); num2++) {
                            result2.put(len, result2, parens[0][num2]);
                            len++;
                        }
                        num = 0;
                        matched[0] = false;
                    }
                    ip[num] = matchlen2[num] + match;
                    if (version2 < 130 && version2 != 0 && !limited && ip[num] == target.length()) {
                        break;
                    }
                    version = version2;
                    result3 = result2;
                    matchlen = matchlen2;
                }
                return result2;
            }
            result = result3;
        }
        result.put(0, result, target);
        return result;
    }

    private static int find_split(Context cx, Scriptable scope, String target, String separator, int version, RegExpProxy reProxy, Scriptable re, int[] ip, int[] matchlen, boolean[] matched, String[][] parensp) {
        int i;
        int i2 = ip[0];
        int length = target.length();
        if (version == 120 && re == null && separator.length() == 1 && separator.charAt(0) == ' ') {
            if (i2 == 0) {
                while (i2 < length && Character.isWhitespace(target.charAt(i2))) {
                    i2++;
                }
                ip[0] = i2;
            }
            if (i2 == length) {
                return -1;
            }
            while (i2 < length && !Character.isWhitespace(target.charAt(i2))) {
                i2++;
            }
            int j = i2;
            while (j < length && Character.isWhitespace(target.charAt(j))) {
                j++;
            }
            matchlen[0] = j - i2;
            return i2;
        }
        if (i2 > length) {
            return -1;
        }
        if (re != null) {
            return reProxy.find_split(cx, scope, target, separator, re, ip, matchlen, matched, parensp);
        }
        if (version != 0 && version < 130 && length == 0) {
            return -1;
        }
        if (separator.length() == 0) {
            if (version == 120) {
                if (i2 == length) {
                    matchlen[0] = 1;
                    return i2;
                }
                return i2 + 1;
            }
            if (i2 == length) {
                return -1;
            }
            return i2 + 1;
        }
        if (ip[0] < length && (i = target.indexOf(separator, ip[0])) != -1) {
            return i;
        }
        return length;
    }
}
