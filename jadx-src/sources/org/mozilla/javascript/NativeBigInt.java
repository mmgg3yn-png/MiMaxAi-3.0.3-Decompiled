package org.mozilla.javascript;

import java.math.BigInteger;
import java.util.Arrays;

/* loaded from: classes.dex */
final class NativeBigInt extends IdScriptableObject {
    private static final Object BIG_INT_TAG = "BigInt";
    private static final int ConstructorId_asIntN = -1;
    private static final int ConstructorId_asUintN = -2;
    private static final int Id_constructor = 1;
    private static final int Id_toLocaleString = 3;
    private static final int Id_toSource = 4;
    private static final int Id_toString = 2;
    private static final int Id_valueOf = 5;
    private static final int MAX_PROTOTYPE_ID = 6;
    private static final int SymbolId_toStringTag = 6;
    private static final long serialVersionUID = 1335609231306775449L;
    private BigInteger bigIntValue;

    static void init(Scriptable scope, boolean sealed) {
        NativeBigInt obj = new NativeBigInt(BigInteger.ZERO);
        obj.exportAsJSClass(6, scope, sealed);
    }

    NativeBigInt(BigInteger bigInt) {
        this.bigIntValue = bigInt;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "BigInt";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        addIdFunctionProperty(ctor, BIG_INT_TAG, -1, "asIntN", 2);
        addIdFunctionProperty(ctor, BIG_INT_TAG, ConstructorId_asUintN, "asUintN", 2);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        if (id == 6) {
            initPrototypeValue(6, SymbolKey.TO_STRING_TAG, getClassName(), 3);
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
                s = "toLocaleString";
                break;
            case 4:
                arity = 0;
                s = "toSource";
                break;
            case 5:
                arity = 0;
                s = "valueOf";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(BIG_INT_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        int base;
        if (!f.hasTag(BIG_INT_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        if (id == 1) {
            if (thisObj == null) {
                throw ScriptRuntime.typeErrorById("msg.not.ctor", BIG_INT_TAG);
            }
            if (args.length >= 1) {
                BigInteger val = ScriptRuntime.toBigInt(args[0]);
                return val;
            }
            BigInteger val2 = BigInteger.ZERO;
            return val2;
        }
        if (id < 1) {
            return execConstructorCall(id, args);
        }
        BigInteger value = ((NativeBigInt) ensureType(thisObj, NativeBigInt.class, f)).bigIntValue;
        switch (id) {
            case 2:
            case 3:
                if (args.length == 0 || args[0] == Undefined.instance) {
                    base = 10;
                } else {
                    base = ScriptRuntime.toInt32(args[0]);
                }
                return ScriptRuntime.bigIntToString(value, base);
            case 4:
                return "(new BigInt(" + ScriptRuntime.toString(value) + "))";
            case 5:
                return value;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    private static Object execConstructorCall(int id, Object[] args) {
        switch (id) {
            case ConstructorId_asUintN /* -2 */:
            case -1:
                int bits = ScriptRuntime.toIndex(args.length < 1 ? Undefined.instance : args[0]);
                BigInteger bigInt = ScriptRuntime.toBigInt(args.length < 2 ? Undefined.instance : args[1]);
                if (bits == 0) {
                    return BigInteger.ZERO;
                }
                byte[] bytes = bigInt.toByteArray();
                int newBytesLen = (bits / 8) + 1;
                if (newBytesLen > bytes.length) {
                    return bigInt;
                }
                byte[] newBytes = Arrays.copyOfRange(bytes, bytes.length - newBytesLen, bytes.length);
                int mod = bits % 8;
                switch (id) {
                    case ConstructorId_asUintN /* -2 */:
                        newBytes[0] = (byte) (newBytes[0] & ((1 << mod) - 1));
                        break;
                    case -1:
                        if (mod == 0) {
                            newBytes[0] = newBytes[1] >= 0 ? (byte) 0 : (byte) -1;
                            break;
                        } else if ((newBytes[0] & (1 << (mod - 1))) != 0) {
                            newBytes[0] = (byte) (newBytes[0] | ((-1) << mod));
                            break;
                        } else {
                            newBytes[0] = (byte) (newBytes[0] & ((1 << mod) - 1));
                            break;
                        }
                }
                return new BigInteger(newBytes);
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    public String toString() {
        return ScriptRuntime.bigIntToString(this.bigIntValue, 10);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (SymbolKey.TO_STRING_TAG.equals(k)) {
            return 6;
        }
        return 0;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -2020003546:
                if (s.equals("toLocaleString")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -1781441930:
                if (s.equals("toSource")) {
                    c = 3;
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
            case 231605032:
                if (s.equals("valueOf")) {
                    c = 4;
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
            default:
                return 0;
        }
    }
}
