package org.mozilla.javascript;

import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.TopLevel;

/* loaded from: classes.dex */
final class NativeString extends IdScriptableObject {
    private static final int ConstructorId_charAt = -5;
    private static final int ConstructorId_charCodeAt = -6;
    private static final int ConstructorId_concat = -14;
    private static final int ConstructorId_equalsIgnoreCase = -30;
    private static final int ConstructorId_fromCharCode = -1;
    private static final int ConstructorId_fromCodePoint = -2;
    private static final int ConstructorId_indexOf = -7;
    private static final int ConstructorId_lastIndexOf = -8;
    private static final int ConstructorId_localeCompare = -35;
    private static final int ConstructorId_match = -31;
    private static final int ConstructorId_raw = -3;
    private static final int ConstructorId_replace = -33;
    private static final int ConstructorId_replaceAll = -34;
    private static final int ConstructorId_search = -32;
    private static final int ConstructorId_slice = -15;
    private static final int ConstructorId_split = -9;
    private static final int ConstructorId_substr = -13;
    private static final int ConstructorId_substring = -10;
    private static final int ConstructorId_toLocaleLowerCase = -36;
    private static final int ConstructorId_toLowerCase = -11;
    private static final int ConstructorId_toUpperCase = -12;
    private static final int Id_anchor = 28;
    private static final int Id_at = 52;
    private static final int Id_big = 21;
    private static final int Id_blink = 22;
    private static final int Id_bold = 16;
    private static final int Id_charAt = 5;
    private static final int Id_charCodeAt = 6;
    private static final int Id_codePointAt = 46;
    private static final int Id_concat = 14;
    private static final int Id_constructor = 1;
    private static final int Id_endsWith = 43;
    private static final int Id_equals = 29;
    private static final int Id_equalsIgnoreCase = 30;
    private static final int Id_fixed = 18;
    private static final int Id_fontcolor = 26;
    private static final int Id_fontsize = 25;
    private static final int Id_includes = 41;
    private static final int Id_indexOf = 7;
    private static final int Id_italics = 17;
    private static final int Id_lastIndexOf = 8;
    private static final int Id_length = 1;
    private static final int Id_link = 27;
    private static final int Id_localeCompare = 35;
    private static final int Id_match = 31;
    private static final int Id_normalize = 44;
    private static final int Id_padEnd = 48;
    private static final int Id_padStart = 47;
    private static final int Id_repeat = 45;
    private static final int Id_replace = 33;
    private static final int Id_replaceAll = 34;
    private static final int Id_search = 32;
    private static final int Id_slice = 15;
    private static final int Id_small = 20;
    private static final int Id_split = 9;
    private static final int Id_startsWith = 42;
    private static final int Id_strike = 19;
    private static final int Id_sub = 24;
    private static final int Id_substr = 13;
    private static final int Id_substring = 10;
    private static final int Id_sup = 23;
    private static final int Id_toLocaleLowerCase = 36;
    private static final int Id_toLocaleUpperCase = 37;
    private static final int Id_toLowerCase = 11;
    private static final int Id_toSource = 3;
    private static final int Id_toString = 2;
    private static final int Id_toUpperCase = 12;
    private static final int Id_trim = 38;
    private static final int Id_trimEnd = 51;
    private static final int Id_trimLeft = 39;
    private static final int Id_trimRight = 40;
    private static final int Id_trimStart = 50;
    private static final int Id_valueOf = 4;
    private static final int MAX_INSTANCE_ID = 1;
    private static final int MAX_PROTOTYPE_ID = 52;
    private static final Object STRING_TAG = "String";
    private static final int SymbolId_iterator = 49;
    private static final long serialVersionUID = 920268368584188687L;
    private CharSequence string;

    static void init(Scriptable scope, boolean sealed) {
        NativeString obj = new NativeString("");
        obj.exportAsJSClass(52, scope, sealed);
    }

    NativeString(CharSequence s) {
        this.string = s;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "String";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int getMaxInstanceId() {
        return 1;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findInstanceIdInfo(String s) {
        if (s.equals("length")) {
            return instanceIdInfo(7, 1);
        }
        return super.findInstanceIdInfo(s);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected String getInstanceIdName(int id) {
        if (id == 1) {
            return "length";
        }
        return super.getInstanceIdName(id);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected Object getInstanceIdValue(int id) {
        if (id == 1) {
            return ScriptRuntime.wrapInt(this.string.length());
        }
        return super.getInstanceIdValue(id);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        addIdFunctionProperty(ctor, STRING_TAG, -1, "fromCharCode", 1);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_fromCodePoint, "fromCodePoint", 1);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_raw, "raw", 1);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_charAt, "charAt", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_charCodeAt, "charCodeAt", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_indexOf, "indexOf", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_lastIndexOf, "lastIndexOf", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_split, "split", 3);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_substring, "substring", 3);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_toLowerCase, "toLowerCase", 1);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_toUpperCase, "toUpperCase", 1);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_substr, "substr", 3);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_concat, "concat", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_slice, "slice", 3);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_equalsIgnoreCase, "equalsIgnoreCase", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_match, "match", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_search, "search", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_replace, "replace", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_replaceAll, "replaceAll", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_localeCompare, "localeCompare", 2);
        addIdFunctionProperty(ctor, STRING_TAG, ConstructorId_toLocaleLowerCase, "toLocaleLowerCase", 1);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        if (id == 49) {
            initPrototypeMethod(STRING_TAG, id, SymbolKey.ITERATOR, "[Symbol.iterator]", 0);
            return;
        }
        switch (id) {
            case 1:
                arity = 1;
                s = "constructor";
                break;
            case 2:
                arity = 0;
                s = "toString";
                break;
            case 3:
                arity = 0;
                s = "toSource";
                break;
            case 4:
                arity = 0;
                s = "valueOf";
                break;
            case 5:
                arity = 1;
                s = "charAt";
                break;
            case 6:
                arity = 1;
                s = "charCodeAt";
                break;
            case 7:
                arity = 1;
                s = "indexOf";
                break;
            case 8:
                arity = 1;
                s = "lastIndexOf";
                break;
            case 9:
                arity = 2;
                s = "split";
                break;
            case 10:
                arity = 2;
                s = "substring";
                break;
            case 11:
                arity = 0;
                s = "toLowerCase";
                break;
            case 12:
                arity = 0;
                s = "toUpperCase";
                break;
            case 13:
                arity = 2;
                s = "substr";
                break;
            case 14:
                arity = 1;
                s = "concat";
                break;
            case 15:
                arity = 2;
                s = "slice";
                break;
            case 16:
                arity = 0;
                s = "bold";
                break;
            case 17:
                arity = 0;
                s = "italics";
                break;
            case 18:
                arity = 0;
                s = "fixed";
                break;
            case 19:
                arity = 0;
                s = "strike";
                break;
            case 20:
                arity = 0;
                s = "small";
                break;
            case 21:
                arity = 0;
                s = "big";
                break;
            case 22:
                arity = 0;
                s = "blink";
                break;
            case 23:
                arity = 0;
                s = "sup";
                break;
            case 24:
                arity = 0;
                s = "sub";
                break;
            case 25:
                arity = 0;
                s = "fontsize";
                break;
            case 26:
                arity = 0;
                s = "fontcolor";
                break;
            case 27:
                arity = 0;
                s = "link";
                break;
            case 28:
                arity = 0;
                s = "anchor";
                break;
            case 29:
                arity = 1;
                s = "equals";
                break;
            case 30:
                arity = 1;
                s = "equalsIgnoreCase";
                break;
            case 31:
                arity = 1;
                s = "match";
                break;
            case 32:
                arity = 1;
                s = "search";
                break;
            case 33:
                arity = 2;
                s = "replace";
                break;
            case 34:
                arity = 2;
                s = "replaceAll";
                break;
            case 35:
                arity = 1;
                s = "localeCompare";
                break;
            case 36:
                arity = 0;
                s = "toLocaleLowerCase";
                break;
            case 37:
                arity = 0;
                s = "toLocaleUpperCase";
                break;
            case 38:
                arity = 0;
                s = "trim";
                break;
            case 39:
                arity = 0;
                s = "trimLeft";
                break;
            case 40:
                arity = 0;
                s = "trimRight";
                break;
            case 41:
                arity = 1;
                s = "includes";
                break;
            case 42:
                arity = 1;
                s = "startsWith";
                break;
            case 43:
                arity = 1;
                s = "endsWith";
                break;
            case 44:
                arity = 0;
                s = "normalize";
                break;
            case 45:
                arity = 1;
                s = "repeat";
                break;
            case 46:
                arity = 1;
                s = "codePointAt";
                break;
            case 47:
                arity = 1;
                s = "padStart";
                break;
            case 48:
                arity = 1;
                s = "padEnd";
                break;
            case 49:
            default:
                throw new IllegalArgumentException(String.valueOf(id));
            case 50:
                arity = 0;
                s = "trimStart";
                break;
            case 51:
                arity = 0;
                s = "trimEnd";
                break;
            case 52:
                arity = 1;
                s = "at";
                break;
        }
        initPrototypeMethod(STRING_TAG, id, s, (String) null, arity);
    }

    /* JADX WARN: Code restructure failed: missing block: B:100:0x0175, code lost:
    
        if (r0 != 47) goto L94;
     */
    /* JADX WARN: Code restructure failed: missing block: B:101:0x0178, code lost:
    
        r5 = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x017d, code lost:
    
        return js_pad(r12, r14, r11, r15, r5);
     */
    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object execIdCall(org.mozilla.javascript.IdFunctionObject r11, org.mozilla.javascript.Context r12, org.mozilla.javascript.Scriptable r13, org.mozilla.javascript.Scriptable r14, java.lang.Object[] r15) {
        /*
            Method dump skipped, instructions count: 1462
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeString.execIdCall(org.mozilla.javascript.IdFunctionObject, org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, org.mozilla.javascript.Scriptable, java.lang.Object[]):java.lang.Object");
    }

    private static NativeString realThis(Scriptable thisObj, IdFunctionObject f) {
        return (NativeString) ensureType(thisObj, NativeString.class, f);
    }

    private static String tagify(Context cx, Scriptable thisObj, IdFunctionObject f, String tag, String attribute, Object[] args) {
        String str = ScriptRuntime.toString(ScriptRuntimeES6.requireObjectCoercible(cx, thisObj, f));
        StringBuilder result = new StringBuilder();
        result.append('<').append(tag);
        if (attribute != null && attribute.length() > 0) {
            String attributeValue = ScriptRuntime.toString(args, 0);
            result.append(' ').append(attribute).append("=\"").append(attributeValue.replace("\"", "&quot;")).append('\"');
        }
        result.append('>').append(str).append("</").append(tag).append('>');
        return result.toString();
    }

    public CharSequence toCharSequence() {
        return this.string;
    }

    public String toString() {
        return this.string instanceof String ? (String) this.string : this.string.toString();
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public Object get(int index, Scriptable start) {
        if (index >= 0 && index < this.string.length()) {
            return String.valueOf(this.string.charAt(index));
        }
        return super.get(index, start);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public void put(int index, Scriptable start, Object value) {
        if (index >= 0 && index < this.string.length()) {
            return;
        }
        super.put(index, start, value);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public boolean has(int index, Scriptable start) {
        if (index >= 0 && index < this.string.length()) {
            return true;
        }
        return super.has(index, start);
    }

    @Override // org.mozilla.javascript.ScriptableObject
    public int getAttributes(int index) {
        if (index >= 0 && index < this.string.length()) {
            if (Context.getContext().getLanguageVersion() >= 200) {
                return 5;
            }
            int attribs = 5 | 2;
            return attribs;
        }
        int attribs2 = super.getAttributes(index);
        return attribs2;
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject
    protected Object[] getIds(boolean nonEnumerable, boolean getSymbols) {
        Context cx = Context.getCurrentContext();
        if (cx != null && cx.getLanguageVersion() >= 200) {
            Object[] sids = super.getIds(nonEnumerable, getSymbols);
            Object[] a = new Object[sids.length + this.string.length()];
            int i = 0;
            while (i < this.string.length()) {
                a[i] = Integer.valueOf(i);
                i++;
            }
            System.arraycopy(sids, 0, a, i, sids.length);
            return a;
        }
        return super.getIds(nonEnumerable, getSymbols);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject
    protected ScriptableObject getOwnPropertyDescriptor(Context cx, Object id) {
        if (!(id instanceof Symbol) && cx != null && cx.getLanguageVersion() >= 200) {
            ScriptRuntime.StringIdOrIndex s = ScriptRuntime.toStringIdOrIndex(id);
            if (s.stringId == null && s.index >= 0 && s.index < this.string.length()) {
                String value = String.valueOf(this.string.charAt(s.index));
                return defaultIndexPropertyDescriptor(value);
            }
        }
        return super.getOwnPropertyDescriptor(cx, id);
    }

    private ScriptableObject defaultIndexPropertyDescriptor(Object value) {
        Scriptable scope = getParentScope();
        if (scope == null) {
            scope = this;
        }
        ScriptableObject desc = new NativeObject();
        ScriptRuntime.setBuiltinProtoAndParent(desc, scope, TopLevel.Builtins.Object);
        desc.defineProperty(ES6Iterator.VALUE_PROPERTY, value, 0);
        desc.defineProperty("writable", Boolean.FALSE, 0);
        desc.defineProperty("enumerable", Boolean.TRUE, 0);
        desc.defineProperty("configurable", Boolean.FALSE, 0);
        return desc;
    }

    private static int js_indexOf(int methodId, String target, Object[] args) {
        String searchStr = ScriptRuntime.toString(args, 0);
        double position = ScriptRuntime.toInteger(args, 1);
        if (methodId != 42 && methodId != 43 && searchStr.length() == 0) {
            return position > ((double) target.length()) ? target.length() : (int) position;
        }
        if (methodId != 42 && methodId != 43 && position > target.length()) {
            return -1;
        }
        if (position < 0.0d) {
            position = 0.0d;
        } else if (position > target.length()) {
            position = target.length();
        } else if (methodId == 43 && (Double.isNaN(position) || position > target.length())) {
            position = target.length();
        }
        if (43 == methodId) {
            if (args.length == 0 || args.length == 1 || (args.length == 2 && args[1] == Undefined.instance)) {
                position = target.length();
            }
            if (target.substring(0, (int) position).endsWith(searchStr)) {
                return 0;
            }
            return -1;
        }
        if (methodId == 42) {
            if (target.startsWith(searchStr, (int) position)) {
                return 0;
            }
            return -1;
        }
        return target.indexOf(searchStr, (int) position);
    }

    private static int js_lastIndexOf(String target, Object[] args) {
        String search = ScriptRuntime.toString(args, 0);
        double end = ScriptRuntime.toNumber(args, 1);
        if (Double.isNaN(end) || end > target.length()) {
            end = target.length();
        } else if (end < 0.0d) {
            end = 0.0d;
        }
        return target.lastIndexOf(search, (int) end);
    }

    private static CharSequence js_substring(Context cx, CharSequence target, Object[] args) {
        double end;
        int length = target.length();
        double start = ScriptRuntime.toInteger(args, 0);
        if (start < 0.0d) {
            start = 0.0d;
        } else if (start > length) {
            start = length;
        }
        if (args.length <= 1 || args[1] == Undefined.instance) {
            end = length;
        } else {
            end = ScriptRuntime.toInteger(args[1]);
            if (end < 0.0d) {
                end = 0.0d;
            } else if (end > length) {
                end = length;
            }
            if (end < start) {
                if (cx.getLanguageVersion() != 120) {
                    double temp = start;
                    start = end;
                    end = temp;
                } else {
                    end = start;
                }
            }
        }
        return target.subSequence((int) start, (int) end);
    }

    int getLength() {
        return this.string.length();
    }

    private static CharSequence js_substr(CharSequence target, Object[] args) {
        if (args.length < 1) {
            return target;
        }
        double begin = ScriptRuntime.toInteger(args[0]);
        int length = target.length();
        if (begin < 0.0d) {
            begin += length;
            if (begin < 0.0d) {
                begin = 0.0d;
            }
        } else if (begin > length) {
            begin = length;
        }
        double end = length;
        if (args.length > 1) {
            Object lengthArg = args[1];
            if (!Undefined.isUndefined(lengthArg)) {
                double end2 = ScriptRuntime.toInteger(lengthArg);
                if (end2 < 0.0d) {
                    end2 = 0.0d;
                }
                end = end2 + begin;
                if (end > length) {
                    end = length;
                }
            }
        }
        return target.subSequence((int) begin, (int) end);
    }

    private static String js_concat(String target, Object[] args) {
        int N = args.length;
        if (N == 0) {
            return target;
        }
        if (N == 1) {
            String arg = ScriptRuntime.toString(args[0]);
            return target.concat(arg);
        }
        int size = target.length();
        String[] argsAsStrings = new String[N];
        for (int i = 0; i != N; i++) {
            String s = ScriptRuntime.toString(args[i]);
            argsAsStrings[i] = s;
            size += s.length();
        }
        StringBuilder result = new StringBuilder(size);
        result.append(target);
        for (int i2 = 0; i2 != N; i2++) {
            result.append(argsAsStrings[i2]);
        }
        return result.toString();
    }

    private static CharSequence js_slice(CharSequence target, Object[] args) {
        double end;
        double begin = args.length < 1 ? 0.0d : ScriptRuntime.toInteger(args[0]);
        int length = target.length();
        if (begin < 0.0d) {
            begin += length;
            if (begin < 0.0d) {
                begin = 0.0d;
            }
        } else if (begin > length) {
            begin = length;
        }
        if (args.length < 2 || args[1] == Undefined.instance) {
            end = length;
        } else {
            end = ScriptRuntime.toInteger(args[1]);
            if (end < 0.0d) {
                end += length;
                if (end < 0.0d) {
                    end = 0.0d;
                }
            } else if (end > length) {
                end = length;
            }
            if (end < begin) {
                end = begin;
            }
        }
        return target.subSequence((int) begin, (int) end);
    }

    private static String js_repeat(Context cx, Scriptable thisObj, IdFunctionObject f, Object[] args) {
        String str = ScriptRuntime.toString(ScriptRuntimeES6.requireObjectCoercible(cx, thisObj, f));
        double cnt = ScriptRuntime.toInteger(args, 0);
        if (cnt < 0.0d || cnt == Double.POSITIVE_INFINITY) {
            throw ScriptRuntime.rangeError("Invalid count value");
        }
        if (cnt == 0.0d || str.length() == 0) {
            return "";
        }
        long size = str.length() * ((long) cnt);
        if (cnt > 2.147483647E9d || size > 2147483647L) {
            throw ScriptRuntime.rangeError("Invalid size or count value");
        }
        StringBuilder sb = new StringBuilder((int) size);
        sb.append(str);
        int i = 1;
        int icnt = (int) cnt;
        while (i <= icnt / 2) {
            sb.append((CharSequence) sb);
            i *= 2;
        }
        if (i < icnt) {
            sb.append(sb.substring(0, str.length() * (icnt - i)));
        }
        return sb.toString();
    }

    private static String js_pad(Context cx, Scriptable thisObj, IdFunctionObject f, Object[] args, boolean atStart) {
        String pad = ScriptRuntime.toString(ScriptRuntimeES6.requireObjectCoercible(cx, thisObj, f));
        long intMaxLength = ScriptRuntime.toLength(args, 0);
        if (intMaxLength <= pad.length()) {
            return pad;
        }
        String filler = " ";
        if (args.length >= 2 && !Undefined.isUndefined(args[1])) {
            filler = ScriptRuntime.toString(args[1]);
            if (filler.length() < 1) {
                return pad;
            }
        }
        int fillLen = (int) (intMaxLength - pad.length());
        StringBuilder concat = new StringBuilder();
        do {
            concat.append(filler);
        } while (concat.length() < fillLen);
        concat.setLength(fillLen);
        if (atStart) {
            return concat.append(pad).toString();
        }
        return concat.insert(0, pad).toString();
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (SymbolKey.ITERATOR.equals(k)) {
            return 49;
        }
        return 0;
    }

    private static CharSequence js_raw(Context cx, Scriptable scope, Object[] args) {
        Object arg0 = args.length > 0 ? args[0] : Undefined.instance;
        Scriptable cooked = ScriptRuntime.toObject(cx, scope, arg0);
        Object rawValue = ScriptRuntime.getObjectProp(cooked, "raw", cx);
        Scriptable raw = ScriptRuntime.toObject(cx, scope, rawValue);
        long rawLength = NativeArray.getLengthProperty(cx, raw);
        if (rawLength > 2147483647L) {
            throw ScriptRuntime.rangeError("raw.length > 2147483647");
        }
        int literalSegments = (int) rawLength;
        if (literalSegments <= 0) {
            return "";
        }
        StringBuilder elements = new StringBuilder();
        int nextIndex = 0;
        while (true) {
            Object next = ScriptRuntime.getObjectIndex(raw, nextIndex, cx);
            String nextSeg = ScriptRuntime.toString(next);
            elements.append(nextSeg);
            nextIndex++;
            if (nextIndex != literalSegments) {
                if (args.length > nextIndex) {
                    Object next2 = args[nextIndex];
                    String nextSub = ScriptRuntime.toString(next2);
                    elements.append(nextSub);
                }
            } else {
                return elements;
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1781441930:
                if (s.equals("toSource")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -1776922004:
                if (s.equals("toString")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -1588406278:
                if (s.equals("constructor")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -1555538761:
                if (s.equals("startsWith")) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case -1536328588:
                if (s.equals("fontcolor")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case -1464939364:
                if (s.equals("toLocaleLowerCase")) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case -1413299531:
                if (s.equals("anchor")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case -1361633751:
                if (s.equals("charAt")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case -1354795244:
                if (s.equals("concat")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case -1305276618:
                if (s.equals("codePointAt")) {
                    c = '-';
                    break;
                }
                c = 65535;
                break;
            case -1295482945:
                if (s.equals("equals")) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case -1233067443:
                if (s.equals("replaceAll")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case -1137582698:
                if (s.equals("toLowerCase")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case -1059745447:
                if (s.equals("trimEnd")) {
                    c = '1';
                    break;
                }
                c = 65535;
                break;
            case -995871928:
                if (s.equals("padEnd")) {
                    c = '/';
                    break;
                }
                c = 65535;
                break;
            case -934531685:
                if (s.equals("repeat")) {
                    c = ',';
                    break;
                }
                c = 65535;
                break;
            case -906336856:
                if (s.equals("search")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case -891985998:
                if (s.equals("strike")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case -891529231:
                if (s.equals("substr")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -726908483:
                if (s.equals("toLocaleUpperCase")) {
                    c = '$';
                    break;
                }
                c = 65535;
                break;
            case -496262374:
                if (s.equals("trimRight")) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            case -495016608:
                if (s.equals("trimStart")) {
                    c = '0';
                    break;
                }
                c = 65535;
                break;
            case -467511597:
                if (s.equals("lastIndexOf")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case -399551817:
                if (s.equals("toUpperCase")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 3123:
                if (s.equals("at")) {
                    c = '2';
                    break;
                }
                c = 65535;
                break;
            case 97536:
                if (s.equals("big")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 114240:
                if (s.equals("sub")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case 114254:
                if (s.equals("sup")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 3029637:
                if (s.equals("bold")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 3321850:
                if (s.equals("link")) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 3568674:
                if (s.equals("trim")) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case 90259659:
                if (s.equals("includes")) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case 93826908:
                if (s.equals("blink")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case 97445748:
                if (s.equals("fixed")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 103668165:
                if (s.equals("match")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case 109526418:
                if (s.equals("slice")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 109548807:
                if (s.equals("small")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 109648666:
                if (s.equals("split")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 231605032:
                if (s.equals("valueOf")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 236609293:
                if (s.equals("normalize")) {
                    c = '+';
                    break;
                }
                c = 65535;
                break;
            case 257797441:
                if (s.equals("equalsIgnoreCase")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 366554320:
                if (s.equals("fontsize")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 397153782:
                if (s.equals("charCodeAt")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 530542161:
                if (s.equals("substring")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 757893007:
                if (s.equals("padStart")) {
                    c = '.';
                    break;
                }
                c = 65535;
                break;
            case 1042795819:
                if (s.equals("localeCompare")) {
                    c = '\"';
                    break;
                }
                c = 65535;
                break;
            case 1094496948:
                if (s.equals("replace")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 1507829577:
                if (s.equals("trimLeft")) {
                    c = '&';
                    break;
                }
                c = 65535;
                break;
            case 1743158238:
                if (s.equals("endsWith")) {
                    c = '*';
                    break;
                }
                c = 65535;
                break;
            case 1943291465:
                if (s.equals("indexOf")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 2112490563:
                if (s.equals("italics")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                return 1;
            case 1:
                return 2;
            case 2:
                return 3;
            case 3:
                return 4;
            case 4:
                return 5;
            case 5:
                return 6;
            case 6:
                return 7;
            case 7:
                return 8;
            case '\b':
                return 9;
            case '\t':
                return 10;
            case '\n':
                return 11;
            case 11:
                return 12;
            case '\f':
                return 13;
            case '\r':
                return 14;
            case 14:
                return 15;
            case 15:
                return 16;
            case 16:
                return 17;
            case 17:
                return 18;
            case 18:
                return 19;
            case 19:
                return 20;
            case 20:
                return 21;
            case 21:
                return 22;
            case 22:
                return 23;
            case 23:
                return 24;
            case 24:
                return 25;
            case 25:
                return 26;
            case 26:
                return 27;
            case 27:
                return 28;
            case 28:
                return 29;
            case 29:
                return 30;
            case 30:
                return 31;
            case 31:
                return 32;
            case ' ':
                return 33;
            case '!':
                return 34;
            case '\"':
                return 35;
            case '#':
                return 36;
            case '$':
                return 37;
            case '%':
                return 38;
            case '&':
                return 39;
            case '\'':
                return 40;
            case '(':
                return 41;
            case ')':
                return 42;
            case '*':
                return 43;
            case '+':
                return 44;
            case ',':
                return 45;
            case '-':
                return 46;
            case '.':
                return 47;
            case '/':
                return 48;
            case '0':
                return 50;
            case '1':
                return 51;
            case '2':
                return 52;
            default:
                return 0;
        }
    }
}
