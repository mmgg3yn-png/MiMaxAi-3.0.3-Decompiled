package org.mozilla.javascript;

import java.io.Serializable;
import org.mozilla.classfile.ByteCode;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.xml.XMLLib;

/* loaded from: classes.dex */
public class NativeGlobal implements Serializable, IdFunctionCall {
    private static final Object FTAG = "Global";
    private static final int INVALID_UTF8 = Integer.MAX_VALUE;
    private static final int Id_decodeURI = 1;
    private static final int Id_decodeURIComponent = 2;
    private static final int Id_encodeURI = 3;
    private static final int Id_encodeURIComponent = 4;
    private static final int Id_escape = 5;
    private static final int Id_eval = 6;
    private static final int Id_isFinite = 7;
    private static final int Id_isNaN = 8;
    private static final int Id_isXMLName = 9;
    private static final int Id_new_CommonError = 14;
    private static final int Id_parseFloat = 10;
    private static final int Id_parseInt = 11;
    private static final int Id_unescape = 12;
    private static final int Id_uneval = 13;
    private static final int LAST_SCOPE_FUNCTION_ID = 13;
    private static final String URI_DECODE_RESERVED = ";/?:@&=+$,#";
    static final long serialVersionUID = 6080442165748707530L;

    public static void init(Context cx, Scriptable scope, boolean sealed) {
        int i;
        int arity;
        String name;
        NativeGlobal obj = new NativeGlobal();
        for (int id = 1; id <= 13; id++) {
            switch (id) {
                case 1:
                    arity = 1;
                    name = "decodeURI";
                    break;
                case 2:
                    arity = 1;
                    name = "decodeURIComponent";
                    break;
                case 3:
                    arity = 1;
                    name = "encodeURI";
                    break;
                case 4:
                    arity = 1;
                    name = "encodeURIComponent";
                    break;
                case 5:
                    arity = 1;
                    name = "escape";
                    break;
                case 6:
                    arity = 1;
                    name = "eval";
                    break;
                case 7:
                    arity = 1;
                    name = "isFinite";
                    break;
                case 8:
                    arity = 1;
                    name = "isNaN";
                    break;
                case 9:
                    arity = 1;
                    name = "isXMLName";
                    break;
                case 10:
                    arity = 1;
                    name = "parseFloat";
                    break;
                case 11:
                    arity = 2;
                    name = "parseInt";
                    break;
                case 12:
                    arity = 1;
                    name = "unescape";
                    break;
                case 13:
                    arity = 1;
                    name = "uneval";
                    break;
                default:
                    throw Kit.codeBug();
            }
            IdFunctionObject f = new IdFunctionObject(obj, FTAG, id, name, arity, scope);
            if (sealed) {
                f.sealObject();
            }
            f.exportAsScopeProperty();
        }
        ScriptableObject.defineProperty(scope, "NaN", ScriptRuntime.NaNobj, 7);
        ScriptableObject.defineProperty(scope, "Infinity", ScriptRuntime.wrapNumber(Double.POSITIVE_INFINITY), 7);
        ScriptableObject.defineProperty(scope, "undefined", Undefined.instance, 7);
        int i2 = 2;
        ScriptableObject.defineProperty(scope, "globalThis", scope, 2);
        Scriptable nativeError = ScriptableObject.ensureScriptable(ScriptableObject.getProperty(scope, "Error"));
        Scriptable nativeErrorProto = ScriptableObject.ensureScriptable(ScriptableObject.getProperty(nativeError, "prototype"));
        TopLevel.NativeErrors[] values = TopLevel.NativeErrors.values();
        int length = values.length;
        int i3 = 0;
        while (i3 < length) {
            TopLevel.NativeErrors error = values[i3];
            if (error == TopLevel.NativeErrors.Error) {
                i = i2;
            } else {
                String name2 = error.name();
                ScriptableObject scriptableObject = (ScriptableObject) ScriptRuntime.newBuiltinObject(cx, scope, TopLevel.Builtins.Error, ScriptRuntime.emptyArgs);
                scriptableObject.defineProperty("name", name2, i2);
                scriptableObject.defineProperty("message", "", i2);
                IdFunctionObject idFunctionObject = new IdFunctionObject(obj, FTAG, 14, name2, 1, scope);
                idFunctionObject.markAsConstructor(scriptableObject);
                idFunctionObject.setPrototype(nativeError);
                scriptableObject.put("constructor", scriptableObject, idFunctionObject);
                i = 2;
                scriptableObject.setAttributes("constructor", 2);
                scriptableObject.setPrototype(nativeErrorProto);
                if (sealed) {
                    scriptableObject.sealObject();
                    idFunctionObject.sealObject();
                }
                idFunctionObject.setAttributes("name", 3);
                idFunctionObject.setAttributes("length", 3);
                idFunctionObject.exportAsScopeProperty();
            }
            i3++;
            i2 = i;
        }
    }

    @Override // org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        boolean result;
        if (f.hasTag(FTAG)) {
            int methodId = f.methodId();
            switch (methodId) {
                case 1:
                case 2:
                    String str = ScriptRuntime.toString(args, 0);
                    return decode(str, methodId == 1);
                case 3:
                case 4:
                    String str2 = ScriptRuntime.toString(args, 0);
                    return encode(str2, methodId == 3);
                case 5:
                    return js_escape(args);
                case 6:
                    return js_eval(cx, scope, args);
                case 7:
                    if (args.length < 1) {
                        return Boolean.FALSE;
                    }
                    return NativeNumber.isFinite(args[0]);
                case 8:
                    if (args.length < 1) {
                        result = true;
                    } else {
                        double d = ScriptRuntime.toNumber(args[0]);
                        result = Double.isNaN(d);
                    }
                    return ScriptRuntime.wrapBoolean(result);
                case 9:
                    Object name = args.length == 0 ? Undefined.instance : args[0];
                    XMLLib xmlLib = XMLLib.extractFromScope(scope);
                    return ScriptRuntime.wrapBoolean(xmlLib.isXMLName(cx, name));
                case 10:
                    return js_parseFloat(args);
                case 11:
                    return js_parseInt(cx, args);
                case 12:
                    Object value = js_unescape(args);
                    return value;
                case 13:
                    Object value2 = args.length != 0 ? args[0] : Undefined.instance;
                    return ScriptRuntime.uneval(cx, scope, value2);
                case 14:
                    return NativeError.make(cx, scope, f, args);
            }
        }
        throw f.unknown();
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x002e, code lost:
    
        if (r0 != false) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.lang.Object js_parseInt(org.mozilla.javascript.Context r12, java.lang.Object[] r13) {
        /*
            r0 = 0
            java.lang.String r1 = org.mozilla.javascript.ScriptRuntime.toString(r13, r0)
            r2 = 1
            int r3 = org.mozilla.javascript.ScriptRuntime.toInt32(r13, r2)
            int r4 = r1.length()
            if (r4 != 0) goto L13
            java.lang.Double r0 = org.mozilla.javascript.ScriptRuntime.NaNobj
            return r0
        L13:
            r5 = 0
            r6 = 0
        L15:
            char r7 = r1.charAt(r6)
            boolean r8 = org.mozilla.javascript.ScriptRuntime.isStrWhiteSpaceChar(r7)
            if (r8 != 0) goto L20
            goto L24
        L20:
            int r6 = r6 + 1
            if (r6 < r4) goto L15
        L24:
            r8 = 43
            if (r7 == r8) goto L30
            r8 = 45
            if (r7 != r8) goto L2d
            r0 = r2
        L2d:
            r5 = r0
            if (r0 == 0) goto L32
        L30:
            int r6 = r6 + 1
        L32:
            r0 = -1
            r8 = 88
            r9 = 120(0x78, float:1.68E-43)
            r10 = 48
            if (r3 != 0) goto L3d
            r3 = -1
            goto L5f
        L3d:
            r11 = 2
            if (r3 < r11) goto La0
            r11 = 36
            if (r3 <= r11) goto L45
            goto La0
        L45:
            r11 = 16
            if (r3 != r11) goto L5f
            int r11 = r4 - r6
            if (r11 <= r2) goto L5f
            char r11 = r1.charAt(r6)
            if (r11 != r10) goto L5f
            int r11 = r6 + 1
            char r7 = r1.charAt(r11)
            if (r7 == r9) goto L5d
            if (r7 != r8) goto L5f
        L5d:
            int r6 = r6 + 2
        L5f:
            r11 = -1
            if (r3 != r11) goto L92
            r3 = 10
            int r11 = r4 - r6
            if (r11 <= r2) goto L92
            char r2 = r1.charAt(r6)
            if (r2 != r10) goto L92
            int r2 = r6 + 1
            char r7 = r1.charAt(r2)
            if (r7 == r9) goto L8e
            if (r7 != r8) goto L79
            goto L8e
        L79:
            if (r10 > r7) goto L92
            r2 = 57
            if (r7 > r2) goto L92
            if (r12 == 0) goto L89
            int r2 = r12.getLanguageVersion()
            r8 = 150(0x96, float:2.1E-43)
            if (r2 >= r8) goto L92
        L89:
            r3 = 8
            int r6 = r6 + 1
            goto L92
        L8e:
            r3 = 16
            int r6 = r6 + 2
        L92:
            double r8 = org.mozilla.javascript.ScriptRuntime.stringPrefixToNumber(r1, r6, r3)
            if (r5 == 0) goto L9a
            double r10 = -r8
            goto L9b
        L9a:
            r10 = r8
        L9b:
            java.lang.Number r2 = org.mozilla.javascript.ScriptRuntime.wrapNumber(r10)
            return r2
        La0:
            java.lang.Double r2 = org.mozilla.javascript.ScriptRuntime.NaNobj
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeGlobal.js_parseInt(org.mozilla.javascript.Context, java.lang.Object[]):java.lang.Object");
    }

    static Object js_parseFloat(Object[] args) {
        double d;
        if (args.length < 1) {
            return ScriptRuntime.NaNobj;
        }
        String s = ScriptRuntime.toString(args[0]);
        int len = s.length();
        for (int start = 0; start != len; start++) {
            char c = s.charAt(start);
            if (!ScriptRuntime.isStrWhiteSpaceChar(c)) {
                int i = start;
                if (c == '+' || c == '-') {
                    i++;
                    if (i == len) {
                        return ScriptRuntime.NaNobj;
                    }
                    c = s.charAt(i);
                }
                if (c == 'I') {
                    if (i + 8 <= len && s.regionMatches(i, "Infinity", 0, 8)) {
                        if (s.charAt(start) == '-') {
                            d = Double.NEGATIVE_INFINITY;
                        } else {
                            d = Double.POSITIVE_INFINITY;
                        }
                        return ScriptRuntime.wrapNumber(d);
                    }
                    return ScriptRuntime.NaNobj;
                }
                int decimal = -1;
                int exponent = -1;
                boolean exponentValid = false;
                while (true) {
                    if (i < len) {
                        switch (s.charAt(i)) {
                            case '+':
                            case '-':
                                if (exponent == i - 1) {
                                    if (i == len - 1) {
                                        i--;
                                        break;
                                    } else {
                                        i++;
                                    }
                                } else {
                                    break;
                                }
                            case '.':
                                if (decimal != -1) {
                                    break;
                                } else {
                                    decimal = i;
                                    i++;
                                }
                            case '0':
                            case '1':
                            case '2':
                            case '3':
                            case '4':
                            case '5':
                            case '6':
                            case '7':
                            case '8':
                            case '9':
                                if (exponent != -1) {
                                    exponentValid = true;
                                } else {
                                    continue;
                                }
                                i++;
                            case 'E':
                            case 'e':
                                if (exponent == -1 && i != len - 1) {
                                    exponent = i;
                                    i++;
                                }
                                break;
                        }
                    }
                }
                if (exponent != -1 && !exponentValid) {
                    i = exponent;
                }
                try {
                    return Double.valueOf(s.substring(start, i));
                } catch (NumberFormatException e) {
                    return ScriptRuntime.NaNobj;
                }
            }
        }
        return ScriptRuntime.NaNobj;
    }

    /* JADX WARN: Code restructure failed: missing block: B:8:0x0022, code lost:
    
        if ((r5 & (-8)) == 0) goto L13;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.Object js_escape(java.lang.Object[] r14) {
        /*
            Method dump skipped, instructions count: 209
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeGlobal.js_escape(java.lang.Object[]):java.lang.Object");
    }

    private static Object js_unescape(Object[] args) {
        int start;
        int end;
        String s = ScriptRuntime.toString(args, 0);
        int firstEscapePos = s.indexOf(37);
        if (firstEscapePos >= 0) {
            int L = s.length();
            char[] buf = s.toCharArray();
            int destination = firstEscapePos;
            int k = firstEscapePos;
            while (k != L) {
                char c = buf[k];
                k++;
                if (c == '%' && k != L) {
                    if (buf[k] == 'u') {
                        start = k + 1;
                        end = k + 5;
                    } else {
                        start = k;
                        end = k + 2;
                    }
                    if (end <= L) {
                        int x = 0;
                        for (int i = start; i != end; i++) {
                            x = Kit.xDigitToInt(buf[i], x);
                        }
                        if (x >= 0) {
                            c = (char) x;
                            k = end;
                        }
                    }
                }
                buf[destination] = c;
                destination++;
            }
            return new String(buf, 0, destination);
        }
        return s;
    }

    private static Object js_eval(Context cx, Scriptable scope, Object[] args) {
        Scriptable global = ScriptableObject.getTopLevelScope(scope);
        return ScriptRuntime.evalSpecial(cx, global, global, args, "eval code", 1);
    }

    static boolean isEvalFunction(Object functionObj) {
        if (functionObj instanceof IdFunctionObject) {
            IdFunctionObject function = (IdFunctionObject) functionObj;
            if (function.hasTag(FTAG) && function.methodId() == 6) {
                return true;
            }
            return false;
        }
        return false;
    }

    @Deprecated
    public static EcmaError constructError(Context cx, String error, String message, Scriptable scope) {
        return ScriptRuntime.constructError(error, message);
    }

    @Deprecated
    public static EcmaError constructError(Context cx, String error, String message, Scriptable scope, String sourceName, int lineNumber, int columnNumber, String lineSource) {
        return ScriptRuntime.constructError(error, message, sourceName, lineNumber, lineSource, columnNumber);
    }

    private static String encode(String str, boolean fullUri) {
        int V;
        byte[] utf8buf = null;
        StringBuilder sb = null;
        int k = 0;
        int length = str.length();
        while (k != length) {
            char C = str.charAt(k);
            if (encodeUnescaped(C, fullUri)) {
                if (sb != null) {
                    sb.append(C);
                }
            } else {
                if (sb == null) {
                    sb = new StringBuilder(length + 3);
                    sb.append(str);
                    sb.setLength(k);
                    utf8buf = new byte[6];
                }
                if (56320 <= C && C <= 57343) {
                    throw uriError();
                }
                if (C < 55296 || 56319 < C) {
                    V = C;
                } else {
                    k++;
                    if (k == length) {
                        throw uriError();
                    }
                    char C2 = str.charAt(k);
                    if (56320 > C2 || C2 > 57343) {
                        throw uriError();
                    }
                    V = ((C - 55296) << 10) + (C2 - 56320) + Parser.ARGC_LIMIT;
                }
                int L = oneUcs4ToUtf8Char(utf8buf, V);
                for (int j = 0; j < L; j++) {
                    int d = utf8buf[j] & 255;
                    sb.append('%');
                    sb.append(toHexChar(d >>> 4));
                    sb.append(toHexChar(d & 15));
                }
            }
            k++;
        }
        return sb == null ? str : sb.toString();
    }

    private static char toHexChar(int i) {
        if ((i >> 4) != 0) {
            Kit.codeBug();
        }
        return (char) (i < 10 ? i + 48 : (i - 10) + 65);
    }

    private static int unHex(char c) {
        if ('A' <= c && c <= 'F') {
            return (c - 'A') + 10;
        }
        if ('a' <= c && c <= 'f') {
            return (c - 'a') + 10;
        }
        if ('0' <= c && c <= '9') {
            return c - '0';
        }
        return -1;
    }

    private static int unHex(char c1, char c2) {
        int i1 = unHex(c1);
        int i2 = unHex(c2);
        if (i1 >= 0 && i2 >= 0) {
            return (i1 << 4) | i2;
        }
        return -1;
    }

    private static String decode(String str, boolean fullUri) {
        int utf8Tail;
        int ucs4Char;
        int minUcs4Char;
        char C;
        char[] buf = null;
        int bufTop = 0;
        int k = 0;
        int length = str.length();
        while (k != length) {
            char C2 = str.charAt(k);
            if (C2 != '%') {
                if (buf != null) {
                    buf[bufTop] = C2;
                    bufTop++;
                }
                k++;
            } else {
                if (buf == null) {
                    buf = new char[length];
                    str.getChars(0, k, buf, 0);
                    bufTop = k;
                }
                int start = k;
                if (k + 3 <= length) {
                    int B = unHex(str.charAt(k + 1), str.charAt(k + 2));
                    if (B < 0) {
                        throw uriError();
                    }
                    k += 3;
                    if ((B & 128) == 0) {
                        C = (char) B;
                    } else {
                        if ((B & ByteCode.CHECKCAST) == 128) {
                            throw uriError();
                        }
                        if ((B & 32) == 0) {
                            utf8Tail = 1;
                            ucs4Char = B & 31;
                            minUcs4Char = 128;
                        } else {
                            int utf8Tail2 = B & 16;
                            if (utf8Tail2 == 0) {
                                utf8Tail = 2;
                                ucs4Char = B & 15;
                                minUcs4Char = 2048;
                            } else {
                                int utf8Tail3 = B & 8;
                                if (utf8Tail3 == 0) {
                                    utf8Tail = 3;
                                    ucs4Char = B & 7;
                                    minUcs4Char = Parser.ARGC_LIMIT;
                                } else {
                                    int utf8Tail4 = B & 4;
                                    if (utf8Tail4 == 0) {
                                        utf8Tail = 4;
                                        ucs4Char = B & 3;
                                        minUcs4Char = 2097152;
                                    } else {
                                        int utf8Tail5 = B & 2;
                                        if (utf8Tail5 == 0) {
                                            utf8Tail = 5;
                                            ucs4Char = B & 1;
                                            minUcs4Char = 67108864;
                                        } else {
                                            throw uriError();
                                        }
                                    }
                                }
                            }
                        }
                        if ((utf8Tail * 3) + k > length) {
                            throw uriError();
                        }
                        for (int j = 0; j != utf8Tail; j++) {
                            if (str.charAt(k) == '%') {
                                int B2 = unHex(str.charAt(k + 1), str.charAt(k + 2));
                                if (B2 < 0 || (B2 & ByteCode.CHECKCAST) != 128) {
                                    throw uriError();
                                }
                                ucs4Char = (ucs4Char << 6) | (B2 & 63);
                                k += 3;
                            } else {
                                throw uriError();
                            }
                        }
                        if (ucs4Char < minUcs4Char || (ucs4Char >= 55296 && ucs4Char <= 57343)) {
                            ucs4Char = INVALID_UTF8;
                        } else if (ucs4Char == 65534 || ucs4Char == 65535) {
                            ucs4Char = 65533;
                        }
                        if (ucs4Char >= 65536) {
                            int ucs4Char2 = ucs4Char - Parser.ARGC_LIMIT;
                            if (ucs4Char2 <= 1048575) {
                                char H = (char) ((ucs4Char2 >>> 10) + 55296);
                                C = (char) ((ucs4Char2 & 1023) + 56320);
                                buf[bufTop] = H;
                                bufTop++;
                            } else {
                                throw uriError();
                            }
                        } else {
                            C = (char) ucs4Char;
                        }
                    }
                    if (fullUri && URI_DECODE_RESERVED.indexOf(C) >= 0) {
                        int x = start;
                        while (x != k) {
                            buf[bufTop] = str.charAt(x);
                            x++;
                            bufTop++;
                        }
                    } else {
                        buf[bufTop] = C;
                        bufTop++;
                    }
                } else {
                    throw uriError();
                }
            }
        }
        return buf == null ? str : new String(buf, 0, bufTop);
    }

    private static boolean encodeUnescaped(char c, boolean fullUri) {
        if (('A' > c || c > 'Z') && (('a' > c || c > 'z') && (('0' > c || c > '9') && "-_.!~*'()".indexOf(c) < 0))) {
            return fullUri && URI_DECODE_RESERVED.indexOf(c) >= 0;
        }
        return true;
    }

    private static EcmaError uriError() {
        return ScriptRuntime.constructError("URIError", ScriptRuntime.getMessageById("msg.bad.uri", new Object[0]));
    }

    private static int oneUcs4ToUtf8Char(byte[] utf8Buffer, int ucs4Char) {
        int utf8Length = 1;
        if ((ucs4Char & (-128)) == 0) {
            utf8Buffer[0] = (byte) ucs4Char;
        } else {
            int a = ucs4Char >>> 11;
            utf8Length = 2;
            while (a != 0) {
                a >>>= 5;
                utf8Length++;
            }
            int i = utf8Length;
            while (true) {
                i--;
                if (i <= 0) {
                    break;
                }
                utf8Buffer[i] = (byte) ((ucs4Char & 63) | 128);
                ucs4Char >>>= 6;
            }
            utf8Buffer[0] = (byte) ((256 - (1 << (8 - utf8Length))) + ucs4Char);
        }
        return utf8Length;
    }
}
