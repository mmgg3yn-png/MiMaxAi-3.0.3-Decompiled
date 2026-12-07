package org.mozilla.javascript.regexp;

import org.mozilla.javascript.BaseFunction;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.Undefined;

/* loaded from: classes.dex */
class NativeRegExpCtor extends BaseFunction {
    private static final int DOLLAR_ID_BASE = 12;
    private static final int Id_AMPERSAND = 6;
    private static final int Id_BACK_QUOTE = 10;
    private static final int Id_DOLLAR_1 = 13;
    private static final int Id_DOLLAR_2 = 14;
    private static final int Id_DOLLAR_3 = 15;
    private static final int Id_DOLLAR_4 = 16;
    private static final int Id_DOLLAR_5 = 17;
    private static final int Id_DOLLAR_6 = 18;
    private static final int Id_DOLLAR_7 = 19;
    private static final int Id_DOLLAR_8 = 20;
    private static final int Id_DOLLAR_9 = 21;
    private static final int Id_PLUS = 8;
    private static final int Id_QUOTE = 12;
    private static final int Id_STAR = 2;
    private static final int Id_UNDERSCORE = 4;
    private static final int Id_input = 3;
    private static final int Id_lastMatch = 5;
    private static final int Id_lastParen = 7;
    private static final int Id_leftContext = 9;
    private static final int Id_multiline = 1;
    private static final int Id_rightContext = 11;
    private static final int MAX_INSTANCE_ID = 21;
    private static final long serialVersionUID = -5733330028285400526L;
    private int multilineAttr = 4;
    private int starAttr = 4;
    private int inputAttr = 4;
    private int underscoreAttr = 4;

    NativeRegExpCtor() {
    }

    @Override // org.mozilla.javascript.BaseFunction
    public String getFunctionName() {
        return "RegExp";
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getLength() {
        return 2;
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getArity() {
        return 2;
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (args.length > 0 && (args[0] instanceof NativeRegExp) && (args.length == 1 || args[1] == Undefined.instance)) {
            return args[0];
        }
        return construct(cx, scope, args);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Constructable
    public Scriptable construct(Context cx, Scriptable scope, Object[] args) {
        NativeRegExp re = NativeRegExpInstantiator.withLanguageVersion(cx.getLanguageVersion());
        re.compile(cx, scope, args);
        ScriptRuntime.setBuiltinProtoAndParent(re, scope, TopLevel.Builtins.RegExp);
        return re;
    }

    private static RegExpImpl getImpl() {
        Context cx = Context.getCurrentContext();
        return (RegExpImpl) ScriptRuntime.getRegExpProxy(cx);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected int getMaxInstanceId() {
        return super.getMaxInstanceId() + 21;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected int findInstanceIdInfo(String s) {
        char c;
        int id;
        int attr;
        switch (s.hashCode()) {
            case -1304775693:
                if (s.equals("rightContext")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case -1206239059:
                if (s.equals("multiline")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -223254616:
                if (s.equals("leftContext")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 1154:
                if (s.equals("$&")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 1155:
                if (s.equals("$'")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 1158:
                if (s.equals("$*")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 1159:
                if (s.equals("$+")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 1165:
                if (s.equals("$1")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 1166:
                if (s.equals("$2")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 1167:
                if (s.equals("$3")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 1168:
                if (s.equals("$4")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 1169:
                if (s.equals("$5")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case 1170:
                if (s.equals("$6")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 1171:
                if (s.equals("$7")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 1172:
                if (s.equals("$8")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 1173:
                if (s.equals("$9")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 1211:
                if (s.equals("$_")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 1212:
                if (s.equals("$`")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 100358090:
                if (s.equals("input")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 1996129487:
                if (s.equals("lastMatch")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 1998898196:
                if (s.equals("lastParen")) {
                    c = 6;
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
                id = 1;
                break;
            case 1:
                id = 2;
                break;
            case 2:
                id = 3;
                break;
            case 3:
                id = 4;
                break;
            case 4:
                id = 5;
                break;
            case 5:
                id = 6;
                break;
            case 6:
                id = 7;
                break;
            case 7:
                id = 8;
                break;
            case '\b':
                id = 9;
                break;
            case '\t':
                id = 10;
                break;
            case '\n':
                id = 11;
                break;
            case 11:
                id = 12;
                break;
            case '\f':
                id = 13;
                break;
            case '\r':
                id = 14;
                break;
            case 14:
                id = 15;
                break;
            case 15:
                id = 16;
                break;
            case 16:
                id = 17;
                break;
            case 17:
                id = 18;
                break;
            case 18:
                id = 19;
                break;
            case 19:
                id = 20;
                break;
            case 20:
                id = 21;
                break;
            default:
                id = 0;
                break;
        }
        if (id == 0) {
            return super.findInstanceIdInfo(s);
        }
        switch (id) {
            case 1:
                attr = this.multilineAttr;
                break;
            case 2:
                attr = this.starAttr;
                break;
            case 3:
                attr = this.inputAttr;
                break;
            case 4:
                attr = this.underscoreAttr;
                break;
            default:
                attr = 5;
                break;
        }
        return instanceIdInfo(attr, super.getMaxInstanceId() + id);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected String getInstanceIdName(int id) {
        int shifted = id - super.getMaxInstanceId();
        if (1 <= shifted && shifted <= 21) {
            switch (shifted) {
                case 1:
                    return "multiline";
                case 2:
                    return "$*";
                case 3:
                    return "input";
                case 4:
                    return "$_";
                case 5:
                    return "lastMatch";
                case 6:
                    return "$&";
                case 7:
                    return "lastParen";
                case 8:
                    return "$+";
                case 9:
                    return "leftContext";
                case 10:
                    return "$`";
                case 11:
                    return "rightContext";
                case 12:
                    return "$'";
                default:
                    int substring_number = (shifted - 12) - 1;
                    char[] buf = {'$', (char) (substring_number + 49)};
                    return new String(buf);
            }
        }
        return super.getInstanceIdName(id);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected Object getInstanceIdValue(int id) {
        Object stringResult;
        int shifted = id - super.getMaxInstanceId();
        if (1 <= shifted && shifted <= 21) {
            RegExpImpl impl = getImpl();
            switch (shifted) {
                case 1:
                case 2:
                    return ScriptRuntime.wrapBoolean(impl.multiline);
                case 3:
                case 4:
                    stringResult = impl.input;
                    break;
                case 5:
                case 6:
                    stringResult = impl.lastMatch;
                    break;
                case 7:
                case 8:
                    stringResult = impl.lastParen;
                    break;
                case 9:
                case 10:
                    stringResult = impl.leftContext;
                    break;
                case 11:
                case 12:
                    stringResult = impl.rightContext;
                    break;
                default:
                    int substring_number = (shifted - 12) - 1;
                    stringResult = impl.getParenSubString(substring_number);
                    break;
            }
            return stringResult == null ? "" : stringResult.toString();
        }
        Object stringResult2 = super.getInstanceIdValue(id);
        return stringResult2;
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdValue(int id, Object value) {
        int shifted = id - super.getMaxInstanceId();
        switch (shifted) {
            case 1:
            case 2:
                getImpl().multiline = ScriptRuntime.toBoolean(value);
                break;
            case 3:
            case 4:
                getImpl().input = ScriptRuntime.toString(value);
                break;
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
                break;
            default:
                int substring_number = (shifted - 12) - 1;
                if (substring_number < 0 || substring_number > 8) {
                    super.setInstanceIdValue(id, value);
                    break;
                }
                break;
        }
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdAttributes(int id, int attr) {
        int shifted = id - super.getMaxInstanceId();
        switch (shifted) {
            case 1:
                this.multilineAttr = attr;
                break;
            case 2:
                this.starAttr = attr;
                break;
            case 3:
                this.inputAttr = attr;
                break;
            case 4:
                this.underscoreAttr = attr;
                break;
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
                break;
            default:
                int substring_number = (shifted - 12) - 1;
                if (substring_number < 0 || substring_number > 8) {
                    super.setInstanceIdAttributes(id, attr);
                    break;
                }
                break;
        }
    }
}
