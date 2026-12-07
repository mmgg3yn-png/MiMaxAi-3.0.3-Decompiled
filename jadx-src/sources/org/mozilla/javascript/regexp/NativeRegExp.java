package org.mozilla.javascript.regexp;

import org.mozilla.classfile.ByteCode;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.IdFunctionObject;
import org.mozilla.javascript.IdScriptableObject;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.NativeObject;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.ScriptRuntimeES6;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.Symbol;
import org.mozilla.javascript.SymbolKey;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.Undefined;

/* loaded from: classes.dex */
public class NativeRegExp extends IdScriptableObject {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int ANCHOR_BOL = -2;
    private static final int INDEX_LEN = 2;
    private static final int Id_compile = 1;
    private static final int Id_dotAll = 7;
    private static final int Id_exec = 4;
    private static final int Id_flags = 3;
    private static final int Id_global = 4;
    private static final int Id_ignoreCase = 5;
    private static final int Id_lastIndex = 1;
    private static final int Id_multiline = 6;
    private static final int Id_prefix = 6;
    private static final int Id_source = 2;
    private static final int Id_sticky = 8;
    private static final int Id_test = 5;
    private static final int Id_toSource = 3;
    private static final int Id_toString = 2;
    public static final int JSREG_DOTALL = 8;
    public static final int JSREG_FOLD = 2;
    public static final int JSREG_GLOB = 1;
    public static final int JSREG_MULTILINE = 4;
    public static final int JSREG_STICKY = 16;
    public static final int MATCH = 1;
    private static final int MAX_INSTANCE_ID = 8;
    private static final int MAX_PROTOTYPE_ID = 8;
    public static final int PREFIX = 2;
    private static final Object REGEXP_TAG = new Object();
    private static final byte REOP_ALNUM = 9;
    private static final byte REOP_ALT = 31;
    private static final byte REOP_ALTPREREQ = 53;
    private static final byte REOP_ALTPREREQ2 = 55;
    private static final byte REOP_ALTPREREQi = 54;
    private static final byte REOP_ASSERT = 41;
    private static final byte REOP_ASSERTNOTTEST = 44;
    private static final byte REOP_ASSERTTEST = 43;
    private static final byte REOP_ASSERT_NOT = 42;
    private static final byte REOP_BACKREF = 13;
    private static final byte REOP_BOL = 2;
    private static final byte REOP_CLASS = 22;
    private static final byte REOP_DIGIT = 7;
    private static final byte REOP_DOT = 6;
    private static final byte REOP_EMPTY = 1;
    private static final byte REOP_END = 57;
    private static final byte REOP_ENDCHILD = 49;
    private static final byte REOP_EOL = 3;
    private static final byte REOP_FLAT = 14;
    private static final byte REOP_FLAT1 = 15;
    private static final byte REOP_FLAT1i = 17;
    private static final byte REOP_FLATi = 16;
    private static final byte REOP_JUMP = 32;
    private static final byte REOP_LPAREN = 29;
    private static final byte REOP_MINIMALOPT = 47;
    private static final byte REOP_MINIMALPLUS = 46;
    private static final byte REOP_MINIMALQUANT = 48;
    private static final byte REOP_MINIMALREPEAT = 52;
    private static final byte REOP_MINIMALSTAR = 45;
    private static final byte REOP_NCLASS = 23;
    private static final byte REOP_NONALNUM = 10;
    private static final byte REOP_NONDIGIT = 8;
    private static final byte REOP_NONSPACE = 12;
    private static final byte REOP_OPT = 28;
    private static final byte REOP_PLUS = 27;
    private static final byte REOP_QUANT = 25;
    private static final byte REOP_REPEAT = 51;
    private static final byte REOP_RPAREN = 30;
    private static final byte REOP_SIMPLE_END = 23;
    private static final byte REOP_SIMPLE_START = 1;
    private static final byte REOP_SPACE = 11;
    private static final byte REOP_STAR = 26;
    private static final byte REOP_UCFLAT1 = 18;
    private static final byte REOP_UCFLAT1i = 19;
    private static final byte REOP_WBDRY = 4;
    private static final byte REOP_WNONBDRY = 5;
    private static final int SymbolId_match = 7;
    private static final int SymbolId_search = 8;
    public static final int TEST = 0;
    private static final boolean debug = false;
    private static final long serialVersionUID = 4965263491464903264L;
    Object lastIndex = ScriptRuntime.zeroObj;
    private int lastIndexAttr = 6;
    private RECompiled re;

    public static void init(Context cx, Scriptable scope, boolean sealed) {
        NativeRegExp withLanguageVersion = NativeRegExpInstantiator.withLanguageVersion(cx.getLanguageVersion());
        withLanguageVersion.re = compileRE(cx, "", null, false);
        withLanguageVersion.activatePrototypeMap(8);
        withLanguageVersion.setParentScope(scope);
        withLanguageVersion.setPrototype(getObjectPrototype(scope));
        NativeRegExpCtor nativeRegExpCtor = new NativeRegExpCtor();
        withLanguageVersion.defineProperty("constructor", nativeRegExpCtor, 2);
        ScriptRuntime.setFunctionProtoAndParent(nativeRegExpCtor, cx, scope);
        nativeRegExpCtor.setImmunePrototypeProperty(withLanguageVersion);
        if (sealed) {
            withLanguageVersion.sealObject();
            nativeRegExpCtor.sealObject();
        }
        defineProperty(scope, "RegExp", nativeRegExpCtor, 2);
        ScriptRuntimeES6.addSymbolSpecies(cx, scope, nativeRegExpCtor);
    }

    NativeRegExp(Scriptable scope, RECompiled regexpCompiled) {
        this.re = regexpCompiled;
        setLastIndex(ScriptRuntime.zeroObj);
        ScriptRuntime.setBuiltinProtoAndParent(this, scope, TopLevel.Builtins.RegExp);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "RegExp";
    }

    @Override // org.mozilla.javascript.ScriptableObject
    public String getTypeOf() {
        return "object";
    }

    Scriptable compile(Context cx, Scriptable scope, Object[] args) {
        if (args.length > 0 && (args[0] instanceof NativeRegExp)) {
            if (args.length > 1 && args[1] != Undefined.instance) {
                throw ScriptRuntime.typeErrorById("msg.bad.regexp.compile", new Object[0]);
            }
            NativeRegExp thatObj = (NativeRegExp) args[0];
            this.re = thatObj.re;
            setLastIndex(thatObj.lastIndex);
            return this;
        }
        String s = (args.length == 0 || (args[0] instanceof Undefined)) ? "" : escapeRegExp(args[0]);
        String global = (args.length <= 1 || args[1] == Undefined.instance) ? null : ScriptRuntime.toString(args[1]);
        this.re = compileRE(cx, s, global, false);
        setLastIndex(ScriptRuntime.zeroObj);
        return this;
    }

    public String toString() {
        StringBuilder buf = new StringBuilder();
        buf.append('/');
        if (this.re.source.length != 0) {
            buf.append(this.re.source);
        } else {
            buf.append("(?:)");
        }
        buf.append('/');
        appendFlags(buf);
        return buf.toString();
    }

    private void appendFlags(StringBuilder buf) {
        if ((this.re.flags & 1) != 0) {
            buf.append('g');
        }
        if ((this.re.flags & 2) != 0) {
            buf.append('i');
        }
        if ((this.re.flags & 4) != 0) {
            buf.append('m');
        }
        if ((this.re.flags & 8) != 0) {
            buf.append('s');
        }
        if ((this.re.flags & 16) != 0) {
            buf.append('y');
        }
    }

    NativeRegExp() {
    }

    private static RegExpImpl getImpl(Context cx) {
        return (RegExpImpl) ScriptRuntime.getRegExpProxy(cx);
    }

    private static String escapeRegExp(Object src) {
        String s = ScriptRuntime.toString(src);
        StringBuilder sb = null;
        int start = 0;
        for (int slash = s.indexOf(47); slash > -1; slash = s.indexOf(47, slash + 1)) {
            if (slash == start || s.charAt(slash - 1) != '\\') {
                if (sb == null) {
                    sb = new StringBuilder();
                }
                sb.append((CharSequence) s, start, slash);
                sb.append("\\/");
                start = slash + 1;
            }
        }
        if (sb != null) {
            sb.append((CharSequence) s, start, s.length());
            return sb.toString();
        }
        return s;
    }

    Object execSub(Context cx, Scriptable scopeObj, Object[] args, int matchType) {
        String str;
        double d;
        RegExpImpl reImpl = getImpl(cx);
        if (args.length == 0) {
            String str2 = reImpl.input;
            if (str2 != null) {
                str = str2;
            } else {
                String str3 = ScriptRuntime.toString(Undefined.instance);
                str = str3;
            }
        } else {
            str = ScriptRuntime.toString(args[0]);
        }
        boolean z = true;
        if ((this.re.flags & 1) == 0 && (this.re.flags & 16) == 0) {
            z = false;
        }
        boolean globalOrSticky = z;
        if (!globalOrSticky) {
            d = 0.0d;
        } else {
            double d2 = ScriptRuntime.toInteger(this.lastIndex);
            if (d2 < 0.0d || str.length() < d2) {
                setLastIndex(ScriptRuntime.zeroObj);
                return null;
            }
            d = d2;
        }
        int[] indexp = {(int) d};
        Object rval = executeRegExp(cx, scopeObj, reImpl, str, indexp, matchType);
        if (globalOrSticky) {
            if (rval == null || rval == Undefined.instance) {
                setLastIndex(ScriptRuntime.zeroObj);
            } else {
                setLastIndex(Double.valueOf(indexp[0]));
            }
        }
        return rval;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0106, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static org.mozilla.javascript.regexp.RECompiled compileRE(org.mozilla.javascript.Context r10, java.lang.String r11, java.lang.String r12, boolean r13) {
        /*
            Method dump skipped, instructions count: 298
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.NativeRegExp.compileRE(org.mozilla.javascript.Context, java.lang.String, java.lang.String, boolean):org.mozilla.javascript.regexp.RECompiled");
    }

    static boolean isDigit(char c) {
        return '0' <= c && c <= '9';
    }

    private static boolean isWord(char c) {
        return ('a' <= c && c <= 'z') || ('A' <= c && c <= 'Z') || isDigit(c) || c == '_';
    }

    private static boolean isControlLetter(char c) {
        return ('a' <= c && c <= 'z') || ('A' <= c && c <= 'Z');
    }

    private static boolean isLineTerm(char c) {
        return ScriptRuntime.isJSLineTerminator(c);
    }

    private static boolean isREWhiteSpace(int c) {
        return ScriptRuntime.isJSWhitespaceOrLineTerminator(c);
    }

    private static char upcase(char ch) {
        if (ch < 128) {
            if ('a' <= ch && ch <= 'z') {
                return (char) (ch - ' ');
            }
            return ch;
        }
        char cu = Character.toUpperCase(ch);
        return cu < 128 ? ch : cu;
    }

    private static char downcase(char ch) {
        if (ch < 128) {
            if ('A' <= ch && ch <= 'Z') {
                return (char) (ch + ' ');
            }
            return ch;
        }
        char cl = Character.toLowerCase(ch);
        return cl < 128 ? ch : cl;
    }

    private static int toASCIIHexDigit(int c) {
        if (c < 48) {
            return -1;
        }
        if (c <= 57) {
            return c - 48;
        }
        int c2 = c | 32;
        if (97 > c2 || c2 > 102) {
            return -1;
        }
        return (c2 - 97) + 10;
    }

    private static boolean parseDisjunction(CompilerState state) {
        if (!parseAlternative(state)) {
            return false;
        }
        char[] source = state.cpbegin;
        int index = state.cp;
        if (index != source.length && source[index] == '|') {
            state.cp++;
            RENode result = new RENode(REOP_ALT);
            result.kid = state.result;
            if (!parseDisjunction(state)) {
                return false;
            }
            result.kid2 = state.result;
            state.result = result;
            if (result.kid.op == 14 && result.kid2.op == 14) {
                result.op = (state.flags & 2) == 0 ? REOP_ALTPREREQ : REOP_ALTPREREQi;
                result.chr = result.kid.chr;
                result.index = result.kid2.chr;
                state.progLength += 13;
            } else if (result.kid.op == 22 && result.kid.index < 256 && result.kid2.op == 14 && (state.flags & 2) == 0) {
                result.op = REOP_ALTPREREQ2;
                result.chr = result.kid2.chr;
                result.index = result.kid.index;
                state.progLength += 13;
            } else if (result.kid.op == 14 && result.kid2.op == 22 && result.kid2.index < 256 && (state.flags & 2) == 0) {
                result.op = REOP_ALTPREREQ2;
                result.chr = result.kid.chr;
                result.index = result.kid2.index;
                state.progLength += 13;
            } else {
                state.progLength += 9;
            }
        }
        return true;
    }

    private static boolean parseAlternative(CompilerState state) {
        RENode headTerm = null;
        RENode tailTerm = null;
        char[] source = state.cpbegin;
        while (state.cp != state.cpend && source[state.cp] != '|' && (state.parenNesting == 0 || source[state.cp] != ')')) {
            if (!parseTerm(state)) {
                return false;
            }
            if (headTerm == null) {
                headTerm = state.result;
                tailTerm = headTerm;
            } else {
                tailTerm.next = state.result;
            }
            while (tailTerm.next != null) {
                tailTerm = tailTerm.next;
            }
        }
        if (headTerm == null) {
            state.result = new RENode((byte) 1);
        } else {
            state.result = headTerm;
        }
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0059 A[LOOP:1: B:48:0x0044->B:52:0x0059, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x0052 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static boolean calculateBitmapSize(org.mozilla.javascript.regexp.CompilerState r16, org.mozilla.javascript.regexp.RENode r17, char[] r18, int r19, int r20) {
        /*
            Method dump skipped, instructions count: 364
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.NativeRegExp.calculateBitmapSize(org.mozilla.javascript.regexp.CompilerState, org.mozilla.javascript.regexp.RENode, char[], int, int):boolean");
    }

    private static void doFlat(CompilerState state, char c) {
        state.result = new RENode(REOP_FLAT);
        state.result.chr = c;
        state.result.length = 1;
        state.result.flatIndex = -1;
        state.progLength += 3;
    }

    private static int getDecimalValue(char c, CompilerState state, int maxValue, String overflowMessageId) {
        boolean overflow = false;
        int start = state.cp;
        char[] src = state.cpbegin;
        int value = c - 48;
        while (state.cp != state.cpend) {
            char c2 = src[state.cp];
            if (!isDigit(c2)) {
                break;
            }
            if (!overflow) {
                int v = (value * 10) + (c2 - '0');
                if (v < maxValue) {
                    value = v;
                } else {
                    overflow = true;
                    value = maxValue;
                }
            }
            state.cp++;
        }
        if (overflow) {
            reportError(overflowMessageId, String.valueOf(src, start, state.cp - start));
        }
        return value;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:30:0x03c5  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x00c5 A[LOOP:0: B:57:0x009f->B:62:0x00c5, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x00b5 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static boolean parseTerm(org.mozilla.javascript.regexp.CompilerState r16) {
        /*
            Method dump skipped, instructions count: 1286
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.NativeRegExp.parseTerm(org.mozilla.javascript.regexp.CompilerState):boolean");
    }

    private static void resolveForwardJump(byte[] array, int from, int pc) {
        if (from > pc) {
            throw Kit.codeBug();
        }
        addIndex(array, from, pc - from);
    }

    private static int getOffset(byte[] array, int pc) {
        return getIndex(array, pc);
    }

    private static int addIndex(byte[] array, int pc, int index) {
        if (index < 0) {
            throw Kit.codeBug();
        }
        if (index > 65535) {
            throw Context.reportRuntimeError("Too complex regexp");
        }
        array[pc] = (byte) (index >> 8);
        array[pc + 1] = (byte) index;
        return pc + 2;
    }

    private static int getIndex(byte[] array, int pc) {
        return ((array[pc] & 255) << 8) | (array[pc + 1] & 255);
    }

    private static int emitREBytecode(CompilerState state, RECompiled re, int pc, RENode t) {
        byte[] program = re.program;
        while (t != null) {
            int pc2 = pc + 1;
            program[pc] = t.op;
            switch (t.op) {
                case 1:
                    pc = pc2 - 1;
                    continue;
                case 13:
                    int pc3 = t.parenIndex;
                    pc = addIndex(program, pc2, pc3);
                    continue;
                case 14:
                    int pc4 = t.flatIndex;
                    if (pc4 != -1) {
                        while (t.next != null && t.next.op == 14 && t.flatIndex + t.length == t.next.flatIndex) {
                            t.length += t.next.length;
                            t.next = t.next.next;
                        }
                    }
                    if (t.flatIndex != -1 && t.length > 1) {
                        if ((state.flags & 2) != 0) {
                            program[pc2 - 1] = REOP_FLATi;
                        } else {
                            program[pc2 - 1] = REOP_FLAT;
                        }
                        int pc5 = addIndex(program, pc2, t.flatIndex);
                        int pc6 = t.length;
                        pc = addIndex(program, pc5, pc6);
                        continue;
                    } else {
                        int pc7 = t.chr;
                        if (pc7 < 256) {
                            if ((state.flags & 2) != 0) {
                                program[pc2 - 1] = REOP_FLAT1i;
                            } else {
                                program[pc2 - 1] = REOP_FLAT1;
                            }
                            pc = pc2 + 1;
                            program[pc2] = (byte) t.chr;
                            break;
                        } else {
                            int pc8 = state.flags;
                            if ((pc8 & 2) != 0) {
                                program[pc2 - 1] = REOP_UCFLAT1i;
                            } else {
                                program[pc2 - 1] = REOP_UCFLAT1;
                            }
                            pc = addIndex(program, pc2, t.chr);
                            break;
                        }
                    }
                case 22:
                    if (!t.sense) {
                        program[pc2 - 1] = 23;
                    }
                    pc = addIndex(program, pc2, t.index);
                    re.classList[t.index] = new RECharSet(t.bmsize, t.startIndex, t.kidlen, t.sense);
                    continue;
                case 25:
                    int pc9 = t.min;
                    if (pc9 == 0 && t.max == -1) {
                        program[pc2 - 1] = t.greedy ? REOP_STAR : REOP_MINIMALSTAR;
                    } else if (t.min == 0 && t.max == 1) {
                        program[pc2 - 1] = t.greedy ? REOP_OPT : REOP_MINIMALOPT;
                    } else if (t.min == 1 && t.max == -1) {
                        program[pc2 - 1] = t.greedy ? REOP_PLUS : REOP_MINIMALPLUS;
                    } else {
                        if (!t.greedy) {
                            program[pc2 - 1] = REOP_MINIMALQUANT;
                        }
                        int pc10 = addIndex(program, pc2, t.min);
                        int pc11 = t.max;
                        pc2 = addIndex(program, pc10, pc11 + 1);
                    }
                    int pc12 = t.parenCount;
                    int pc13 = addIndex(program, pc2, pc12);
                    int pc14 = t.parenIndex;
                    int pc15 = addIndex(program, pc13, pc14);
                    int pc16 = emitREBytecode(state, re, pc15 + 2, t.kid);
                    int pc17 = pc16 + 1;
                    program[pc16] = REOP_ENDCHILD;
                    resolveForwardJump(program, pc15, pc17);
                    pc = pc17;
                    continue;
                case 29:
                    int pc18 = emitREBytecode(state, re, addIndex(program, pc2, t.parenIndex), t.kid);
                    program[pc18] = REOP_RPAREN;
                    pc = addIndex(program, pc18 + 1, t.parenIndex);
                    continue;
                case 31:
                    break;
                case 41:
                    int pc19 = emitREBytecode(state, re, pc2 + 2, t.kid);
                    int pc20 = pc19 + 1;
                    program[pc19] = REOP_ASSERTTEST;
                    resolveForwardJump(program, pc2, pc20);
                    pc = pc20;
                    continue;
                case 42:
                    int pc21 = emitREBytecode(state, re, pc2 + 2, t.kid);
                    int pc22 = pc21 + 1;
                    program[pc21] = REOP_ASSERTNOTTEST;
                    resolveForwardJump(program, pc2, pc22);
                    pc = pc22;
                    continue;
                case 53:
                case 54:
                case 55:
                    boolean ignoreCase = t.op == 54;
                    char c = t.chr;
                    if (ignoreCase) {
                        c = upcase(c);
                    }
                    addIndex(program, pc2, c);
                    int pc23 = pc2 + 2;
                    int i = t.index;
                    if (ignoreCase) {
                        i = upcase((char) i);
                    }
                    addIndex(program, pc23, i);
                    pc2 = pc23 + 2;
                    break;
                default:
                    pc = pc2;
                    continue;
            }
            RENode nextAlt = t.kid2;
            int nextAltFixup = pc2;
            int pc24 = emitREBytecode(state, re, pc2 + 2, t.kid);
            int pc25 = pc24 + 1;
            program[pc24] = REOP_JUMP;
            int pc26 = pc25 + 2;
            resolveForwardJump(program, nextAltFixup, pc26);
            int pc27 = emitREBytecode(state, re, pc26, nextAlt);
            int pc28 = pc27 + 1;
            program[pc27] = REOP_JUMP;
            int pc29 = pc28 + 2;
            resolveForwardJump(program, pc25, pc29);
            resolveForwardJump(program, pc28, pc29);
            pc = pc29;
            t = t.next;
        }
        return pc;
    }

    private static void pushProgState(REGlobalData gData, int min, int max, int cp, REBackTrackData backTrackLastToSave, int continuationOp, int continuationPc) {
        gData.stateStackTop = new REProgState(gData.stateStackTop, min, max, cp, backTrackLastToSave, continuationOp, continuationPc);
    }

    private static REProgState popProgState(REGlobalData gData) {
        REProgState state = gData.stateStackTop;
        gData.stateStackTop = state.previous;
        return state;
    }

    private static void pushBackTrackState(REGlobalData gData, byte op, int pc) {
        REProgState state = gData.stateStackTop;
        gData.backTrackStackTop = new REBackTrackData(gData, op, pc, gData.cp, state.continuationOp, state.continuationPc);
    }

    private static void pushBackTrackState(REGlobalData gData, byte op, int pc, int cp, int continuationOp, int continuationPc) {
        gData.backTrackStackTop = new REBackTrackData(gData, op, pc, cp, continuationOp, continuationPc);
    }

    private static boolean flatNMatcher(REGlobalData gData, int matchChars, int length, String input, int end) {
        if (gData.cp + length > end) {
            return false;
        }
        for (int i = 0; i < length; i++) {
            if (gData.regexp.source[matchChars + i] != input.charAt(gData.cp + i)) {
                return false;
            }
        }
        int i2 = gData.cp;
        gData.cp = i2 + length;
        return true;
    }

    private static boolean flatNIMatcher(REGlobalData gData, int matchChars, int length, String input, int end) {
        if (gData.cp + length > end) {
            return false;
        }
        char[] source = gData.regexp.source;
        for (int i = 0; i < length; i++) {
            char c1 = source[matchChars + i];
            char c2 = input.charAt(gData.cp + i);
            if (c1 != c2 && upcase(c1) != upcase(c2)) {
                return false;
            }
        }
        gData.cp += length;
        return true;
    }

    private static boolean backrefMatcher(REGlobalData gData, int parenIndex, String input, int end) {
        if (gData.parens == null || parenIndex >= gData.parens.length) {
            return false;
        }
        int parenContent = gData.parensIndex(parenIndex);
        if (parenContent == -1) {
            return true;
        }
        int len = gData.parensLength(parenIndex);
        if (gData.cp + len > end) {
            return false;
        }
        if ((gData.regexp.flags & 2) != 0) {
            for (int i = 0; i < len; i++) {
                char c1 = input.charAt(parenContent + i);
                char c2 = input.charAt(gData.cp + i);
                if (c1 != c2 && upcase(c1) != upcase(c2)) {
                    return false;
                }
            }
        } else {
            int i2 = gData.cp;
            if (!input.regionMatches(parenContent, input, i2, len)) {
                return false;
            }
        }
        gData.cp += len;
        return true;
    }

    private static void addCharacterToCharSet(RECharSet cs, char c) {
        int byteIndex = c / '\b';
        if (c >= cs.length) {
            throw ScriptRuntime.constructError("SyntaxError", "invalid range in character class");
        }
        byte[] bArr = cs.bits;
        bArr[byteIndex] = (byte) (bArr[byteIndex] | (1 << (c & 7)));
    }

    private static void addCharacterRangeToCharSet(RECharSet cs, char c1, char c2) {
        int byteIndex1 = c1 / '\b';
        int byteIndex2 = c2 / '\b';
        if (c2 >= cs.length || c1 > c2) {
            throw ScriptRuntime.constructError("SyntaxError", "invalid range in character class");
        }
        char c12 = (char) (c1 & 7);
        char c22 = (char) (c2 & 7);
        if (byteIndex1 == byteIndex2) {
            byte[] bArr = cs.bits;
            bArr[byteIndex1] = (byte) (((ByteCode.IMPDEP2 >> (7 - (c22 - c12))) << c12) | bArr[byteIndex1]);
            return;
        }
        byte[] bArr2 = cs.bits;
        bArr2[byteIndex1] = (byte) (bArr2[byteIndex1] | (ByteCode.IMPDEP2 << c12));
        for (int i = byteIndex1 + 1; i < byteIndex2; i++) {
            cs.bits[i] = -1;
        }
        byte[] bArr3 = cs.bits;
        bArr3[byteIndex2] = (byte) ((ByteCode.IMPDEP2 >> (7 - c22)) | bArr3[byteIndex2]);
    }

    private static void processCharSet(REGlobalData gData, RECharSet charSet) {
        synchronized (charSet) {
            if (!charSet.converted) {
                processCharSetImpl(gData, charSet);
                charSet.converted = true;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:101:0x0192 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:132:0x009a A[LOOP:6: B:128:0x0080->B:132:0x009a, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:133:0x0092 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x01c7 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void processCharSetImpl(org.mozilla.javascript.regexp.REGlobalData r13, org.mozilla.javascript.regexp.RECharSet r14) {
        /*
            Method dump skipped, instructions count: 606
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.NativeRegExp.processCharSetImpl(org.mozilla.javascript.regexp.REGlobalData, org.mozilla.javascript.regexp.RECharSet):void");
    }

    private static boolean classMatcher(REGlobalData gData, RECharSet charSet, char ch) {
        if (!charSet.converted) {
            processCharSet(gData, charSet);
        }
        int byteIndex = ch >> 3;
        boolean z = true;
        if (charSet.length != 0 && ch < charSet.length && (charSet.bits[byteIndex] & (1 << (ch & 7))) != 0) {
            z = false;
        }
        return charSet.sense ^ z;
    }

    private static boolean reopIsSimple(int op) {
        return op >= 1 && op <= 23;
    }

    private static int simpleMatch(REGlobalData gData, String input, int op, byte[] program, int pc, int end, boolean updatecp) {
        char c;
        boolean result = false;
        int startcp = gData.cp;
        switch (op) {
            case 1:
                result = true;
                break;
            case 2:
                if (gData.cp == 0 || (gData.multiline && isLineTerm(input.charAt(gData.cp - 1)))) {
                    result = true;
                    break;
                }
                break;
            case 3:
                if (gData.cp == end || (gData.multiline && isLineTerm(input.charAt(gData.cp)))) {
                    result = true;
                    break;
                }
                break;
            case 4:
                result = (gData.cp == 0 || !isWord(input.charAt(gData.cp - 1))) ^ (gData.cp >= end || !isWord(input.charAt(gData.cp)));
                break;
            case 5:
                boolean z = gData.cp == 0 || !isWord(input.charAt(gData.cp - 1));
                if (gData.cp < end && isWord(input.charAt(gData.cp))) {
                    r2 = true;
                }
                result = z ^ r2;
                break;
            case 6:
                if (gData.cp != end && ((gData.regexp.flags & 8) != 0 || !isLineTerm(input.charAt(gData.cp)))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 7:
                if (gData.cp != end && isDigit(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 8:
                if (gData.cp != end && !isDigit(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 9:
                if (gData.cp != end && isWord(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 10:
                if (gData.cp != end && !isWord(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 11:
                if (gData.cp != end && isREWhiteSpace(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 12:
                int parenIndex = gData.cp;
                if (parenIndex != end && !isREWhiteSpace(input.charAt(gData.cp))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 13:
                int parenIndex2 = getIndex(program, pc);
                pc += 2;
                result = backrefMatcher(gData, parenIndex2, input, end);
                break;
            case 14:
                int offset = getIndex(program, pc);
                int pc2 = pc + 2;
                int length = getIndex(program, pc2);
                pc = pc2 + 2;
                result = flatNMatcher(gData, offset, length, input, end);
                break;
            case 15:
                int offset2 = pc + 1;
                char matchCh = (char) (program[pc] & ByteCode.IMPDEP2);
                if (gData.cp != end && input.charAt(gData.cp) == matchCh) {
                    result = true;
                    gData.cp++;
                    pc = offset2;
                    break;
                } else {
                    pc = offset2;
                    break;
                }
                break;
            case 16:
                int offset3 = getIndex(program, pc);
                int pc3 = pc + 2;
                int length2 = getIndex(program, pc3);
                pc = pc3 + 2;
                result = flatNIMatcher(gData, offset3, length2, input, end);
                break;
            case 17:
                int pc4 = pc + 1;
                char matchCh2 = (char) (program[pc] & ByteCode.IMPDEP2);
                if (gData.cp == end) {
                    pc = pc4;
                    break;
                } else {
                    char c2 = input.charAt(gData.cp);
                    if (matchCh2 == c2 || upcase(matchCh2) == upcase(c2)) {
                        result = true;
                        gData.cp++;
                    }
                    pc = pc4;
                    break;
                }
                break;
            case 18:
                char matchCh3 = (char) getIndex(program, pc);
                pc += 2;
                if (gData.cp != end && input.charAt(gData.cp) == matchCh3) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 19:
                int index = getIndex(program, pc);
                char matchCh4 = (char) index;
                pc += 2;
                if (gData.cp != end && (matchCh4 == (c = input.charAt(gData.cp)) || upcase(matchCh4) == upcase(c))) {
                    result = true;
                    gData.cp++;
                    break;
                }
                break;
            case 20:
            case 21:
            default:
                throw Kit.codeBug();
            case 22:
            case 23:
                int index2 = getIndex(program, pc);
                pc += 2;
                if (gData.cp != end && classMatcher(gData, gData.regexp.classList[index2], input.charAt(gData.cp))) {
                    gData.cp++;
                    result = true;
                    break;
                }
                break;
        }
        if (result) {
            if (!updatecp) {
                gData.cp = startcp;
            }
            return pc;
        }
        gData.cp = startcp;
        return -1;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:144:0x01e0, code lost:
    
        r1 = r8.continuationPc;
        r2 = r8.continuationOp;
        r13 = r13 + 4;
        r13 = r13 + getOffset(r9, r13);
        r12 = false;
        r11 = r1;
        r10 = r2;
     */
    /* JADX WARN: Removed duplicated region for block: B:38:0x03b4  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x03db A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0473  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0486  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static boolean executeREBytecode(org.mozilla.javascript.Context r24, org.mozilla.javascript.regexp.REGlobalData r25, java.lang.String r26, int r27) {
        /*
            Method dump skipped, instructions count: 1304
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.regexp.NativeRegExp.executeREBytecode(org.mozilla.javascript.Context, org.mozilla.javascript.regexp.REGlobalData, java.lang.String, int):boolean");
    }

    private static boolean matchRegExp(Context cx, REGlobalData gData, RECompiled re, String input, int start, int end, boolean multiline) {
        if (re.parenCount != 0) {
            gData.parens = new long[re.parenCount];
        } else {
            gData.parens = null;
        }
        gData.backTrackStackTop = null;
        gData.stateStackTop = null;
        gData.multiline = multiline || (re.flags & 4) != 0;
        gData.regexp = re;
        int anchorCh = gData.regexp.anchorCh;
        int i = start;
        while (i <= end) {
            if (anchorCh >= 0) {
                while (i != end) {
                    char matchCh = input.charAt(i);
                    if (matchCh != anchorCh && ((gData.regexp.flags & 2) == 0 || upcase(matchCh) != upcase((char) anchorCh))) {
                        if ((gData.regexp.flags & 16) != 0) {
                            return false;
                        }
                        i++;
                    }
                }
                return false;
            }
            gData.cp = i;
            gData.skipped = i - start;
            for (int j = 0; j < re.parenCount; j++) {
                gData.parens[j] = -1;
            }
            boolean result = executeREBytecode(cx, gData, input, end);
            gData.backTrackStackTop = null;
            gData.stateStackTop = null;
            if (result) {
                return true;
            }
            if (anchorCh == ANCHOR_BOL && !gData.multiline) {
                gData.skipped = end;
                return false;
            }
            if ((gData.regexp.flags & 16) != 0) {
                return false;
            }
            int i2 = gData.skipped + start;
            i = i2 + 1;
        }
        return false;
    }

    Object executeRegExp(Context cx, Scriptable scope, RegExpImpl res, String str, int[] indexp, int matchType) {
        Object result;
        Scriptable obj;
        NativeRegExp nativeRegExp = this;
        REGlobalData gData = new REGlobalData();
        int start = indexp[0];
        int end = str.length();
        if (start > end) {
            start = end;
        }
        int start2 = start;
        boolean matches = matchRegExp(cx, gData, nativeRegExp.re, str, start2, end, res.multiline);
        if (!matches) {
            if (matchType != 2) {
                return null;
            }
            return Undefined.instance;
        }
        int index = gData.cp;
        indexp[0] = index;
        int matchlen = index - (gData.skipped + start2);
        int index2 = index - matchlen;
        if (matchType == 0) {
            result = Boolean.TRUE;
            obj = null;
        } else {
            result = cx.newArray(scope, 0);
            obj = (Scriptable) result;
            String matchstr = str.substring(index2, index2 + matchlen);
            obj.put(0, obj, matchstr);
        }
        if (nativeRegExp.re.parenCount == 0) {
            res.parens = null;
            res.lastParen = new SubString();
        } else {
            SubString parsub = null;
            res.parens = new SubString[nativeRegExp.re.parenCount];
            int num = 0;
            while (num < nativeRegExp.re.parenCount) {
                int cap_index = gData.parensIndex(num);
                if (cap_index != -1) {
                    int cap_length = gData.parensLength(num);
                    parsub = new SubString(str, cap_index, cap_length);
                    res.parens[num] = parsub;
                    if (matchType != 0) {
                        obj.put(num + 1, obj, parsub.toString());
                    }
                } else if (matchType != 0) {
                    obj.put(num + 1, obj, Undefined.instance);
                }
                num++;
                nativeRegExp = this;
            }
            res.lastParen = parsub;
        }
        if (matchType != 0) {
            obj.put("index", obj, Integer.valueOf(gData.skipped + start2));
            obj.put("input", obj, str);
        }
        if (res.lastMatch == null) {
            res.lastMatch = new SubString();
            res.leftContext = new SubString();
            res.rightContext = new SubString();
        }
        res.lastMatch.str = str;
        res.lastMatch.index = index2;
        res.lastMatch.length = matchlen;
        res.leftContext.str = str;
        if (cx.getLanguageVersion() == 120) {
            res.leftContext.index = start2;
            res.leftContext.length = gData.skipped;
        } else {
            res.leftContext.index = 0;
            res.leftContext.length = gData.skipped + start2;
        }
        res.rightContext.str = str;
        res.rightContext.index = index;
        res.rightContext.length = end - index;
        return result;
    }

    int getFlags() {
        return this.re.flags;
    }

    private static void reportWarning(Context cx, String messageId, String arg) {
        if (cx.hasFeature(11)) {
            String msg = ScriptRuntime.getMessageById(messageId, arg);
            Context.reportWarning(msg);
        }
    }

    private static void reportError(String messageId, String arg) {
        String msg = ScriptRuntime.getMessageById(messageId, arg);
        throw ScriptRuntime.constructError("SyntaxError", msg);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int getMaxInstanceId() {
        return 8;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findInstanceIdInfo(String s) {
        char c;
        int id;
        int attr;
        switch (s.hashCode()) {
            case -1326019688:
                if (s.equals("dotAll")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case -1243020381:
                if (s.equals("global")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -1206239059:
                if (s.equals("multiline")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -896505829:
                if (s.equals("source")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -892259863:
                if (s.equals("sticky")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 97513095:
                if (s.equals("flags")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 880063522:
                if (s.equals("ignoreCase")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 1992807388:
                if (s.equals("lastIndex")) {
                    c = 0;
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
            default:
                id = 0;
                break;
        }
        if (id == 0) {
            return super.findInstanceIdInfo(s);
        }
        switch (id) {
            case 1:
                attr = this.lastIndexAttr;
                break;
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                attr = 7;
                break;
            default:
                throw new IllegalStateException();
        }
        return instanceIdInfo(attr, id);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected String getInstanceIdName(int id) {
        switch (id) {
            case 1:
                return "lastIndex";
            case 2:
                return "source";
            case 3:
                return "flags";
            case 4:
                return "global";
            case 5:
                return "ignoreCase";
            case 6:
                return "multiline";
            case 7:
                return "dotAll";
            case 8:
                return "sticky";
            default:
                return super.getInstanceIdName(id);
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected Object getInstanceIdValue(int id) {
        switch (id) {
            case 1:
                return this.lastIndex;
            case 2:
                return new String(this.re.source);
            case 3:
                StringBuilder buf = new StringBuilder();
                appendFlags(buf);
                return buf.toString();
            case 4:
                return ScriptRuntime.wrapBoolean((this.re.flags & 1) != 0);
            case 5:
                return ScriptRuntime.wrapBoolean((this.re.flags & 2) != 0);
            case 6:
                return ScriptRuntime.wrapBoolean((this.re.flags & 4) != 0);
            case 7:
                return ScriptRuntime.wrapBoolean((this.re.flags & 8) != 0);
            case 8:
                return ScriptRuntime.wrapBoolean((this.re.flags & 16) != 0);
            default:
                return super.getInstanceIdValue(id);
        }
    }

    private void setLastIndex(Object value) {
        if ((this.lastIndexAttr & 1) != 0) {
            throw ScriptRuntime.typeErrorById("msg.modify.readonly", "lastIndex");
        }
        this.lastIndex = value;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdValue(int id, Object value) {
        switch (id) {
            case 1:
                setLastIndex(value);
                break;
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                break;
            default:
                super.setInstanceIdValue(id, value);
                break;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdAttributes(int id, int attr) {
        switch (id) {
            case 1:
                this.lastIndexAttr = attr;
                break;
            default:
                super.setInstanceIdAttributes(id, attr);
                break;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        if (id == 7) {
            initPrototypeMethod(REGEXP_TAG, id, SymbolKey.MATCH, "[Symbol.match]", 1);
            return;
        }
        if (id == 8) {
            initPrototypeMethod(REGEXP_TAG, id, SymbolKey.SEARCH, "[Symbol.search]", 1);
            return;
        }
        switch (id) {
            case 1:
                arity = 2;
                s = "compile";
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
                arity = 1;
                s = "exec";
                break;
            case 5:
                arity = 1;
                s = "test";
                break;
            case 6:
                arity = 1;
                s = "prefix";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(REGEXP_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(REGEXP_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case 1:
                return realThis(thisObj, f).compile(cx, scope, args);
            case 2:
                if (thisObj != scope && (thisObj instanceof NativeObject)) {
                    Object sourceObj = thisObj.get("source", thisObj);
                    String source = sourceObj.equals(NOT_FOUND) ? "undefined" : escapeRegExp(sourceObj);
                    Object flagsObj = thisObj.get("flags", thisObj);
                    String flags = flagsObj.equals(NOT_FOUND) ? "undefined" : flagsObj.toString();
                    return "/" + source + "/" + flags;
                }
                return realThis(thisObj, f).toString();
            case 3:
                return realThis(thisObj, f).toString();
            case 4:
                return realThis(thisObj, f).execSub(cx, scope, args, 1);
            case 5:
                Object x = realThis(thisObj, f).execSub(cx, scope, args, 0);
                return Boolean.TRUE.equals(x) ? Boolean.TRUE : Boolean.FALSE;
            case 6:
                return realThis(thisObj, f).execSub(cx, scope, args, 2);
            case 7:
                return realThis(thisObj, f).execSub(cx, scope, args, 1);
            case 8:
                Scriptable scriptable = (Scriptable) realThis(thisObj, f).execSub(cx, scope, args, 1);
                if (scriptable == null) {
                    return -1;
                }
                return scriptable.get("index", scriptable);
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    private static NativeRegExp realThis(Scriptable thisObj, IdFunctionObject f) {
        return (NativeRegExp) ensureType(thisObj, NativeRegExp.class, f);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (SymbolKey.MATCH.equals(k)) {
            return 7;
        }
        if (SymbolKey.SEARCH.equals(k)) {
            return 8;
        }
        return 0;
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
            case -980110702:
                if (s.equals("prefix")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 3127441:
                if (s.equals("exec")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3556498:
                if (s.equals("test")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 950491699:
                if (s.equals("compile")) {
                    c = 0;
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
            default:
                return 0;
        }
    }
}
