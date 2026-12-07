package org.mozilla.javascript;

import com.mimax.ai.engine.LogoBin;
import java.io.IOException;
import java.io.Reader;
import java.math.BigInteger;
import org.mozilla.classfile.ByteCode;
import org.mozilla.javascript.Token;

/* loaded from: classes.dex */
class TokenStream {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final char BYTE_ORDER_MARK = 65279;
    private static final int EOF_CHAR = -1;
    private static final char NUMERIC_SEPARATOR = '_';
    private static final int REPORT_NUMBER_FORMAT_ERROR = -2;
    private BigInteger bigInt;
    Token.CommentType commentType;
    int cursor;
    private boolean dirtyLine;
    private boolean isBinary;
    private boolean isHex;
    private boolean isOctal;
    private boolean isOldOctal;
    int lineno;
    private double number;
    private Parser parser;
    private int quoteChar;
    String regExpFlags;
    private char[] sourceBuffer;
    int sourceCursor;
    private int sourceEnd;
    private Reader sourceReader;
    private String sourceString;
    private int stringBufferTop;
    int tokenBeg;
    int tokenEnd;
    private int ungetCursor;
    private boolean xmlIsAttribute;
    private boolean xmlIsTagContent;
    private int xmlOpenTagsCount;
    private StringBuilder rawString = new StringBuilder();
    private String string = "";
    private char[] stringBuffer = new char[128];
    private ObjToIntMap allStrings = new ObjToIntMap(50);
    private final int[] ungetBuffer = new int[3];
    private boolean hitEOF = false;
    private int lineStart = 0;
    private int lineEndChar = -1;
    private String commentPrefix = "";
    private int commentCursor = -1;

    TokenStream(Parser parser, Reader sourceReader, String sourceString, int lineno) {
        this.parser = parser;
        this.lineno = lineno;
        if (sourceReader != null) {
            if (sourceString != null) {
                Kit.codeBug();
            }
            this.sourceReader = sourceReader;
            this.sourceBuffer = new char[LogoBin.HEADER_SIZE];
            this.sourceEnd = 0;
        } else {
            if (sourceString == null) {
                Kit.codeBug();
            }
            this.sourceString = sourceString;
            this.sourceEnd = sourceString.length();
        }
        this.cursor = 0;
        this.sourceCursor = 0;
    }

    String tokenToString(int token) {
        return "";
    }

    static boolean isKeyword(String s, int version, boolean isStrict) {
        return stringToKeyword(s, version, isStrict) != 0;
    }

    private static int stringToKeyword(String name, int version, boolean isStrict) {
        if (version < 200) {
            return stringToKeywordForJS(name);
        }
        return stringToKeywordForES(name, isStrict);
    }

    private static int stringToKeywordForJS(String name) {
        char c;
        int id;
        switch (name.hashCode()) {
            case -1888027236:
                if (name.equals("volatile")) {
                    c = '<';
                    break;
                }
                c = 65535;
                break;
            case -1466596076:
                if (name.equals("synchronized")) {
                    c = '7';
                    break;
                }
                c = 65535;
                break;
            case -1335458389:
                if (name.equals("delete")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case -1325958191:
                if (name.equals("double")) {
                    c = '\"';
                    break;
                }
                c = 65535;
                break;
            case -1305664359:
                if (name.equals("extends")) {
                    c = '$';
                    break;
                }
                c = 65535;
                break;
            case -1289153612:
                if (name.equals("export")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case -1184795739:
                if (name.equals("import")) {
                    c = '*';
                    break;
                }
                c = 65535;
                break;
            case -1052618729:
                if (name.equals("native")) {
                    c = '/';
                    break;
                }
                c = 65535;
                break;
            case -977423767:
                if (name.equals("public")) {
                    c = '3';
                    break;
                }
                c = 65535;
                break;
            case -934396624:
                if (name.equals("return")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case -915384400:
                if (name.equals("implements")) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case -892481938:
                if (name.equals("static")) {
                    c = '5';
                    break;
                }
                c = 65535;
                break;
            case -889473228:
                if (name.equals("switch")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case -874432947:
                if (name.equals("throws")) {
                    c = '9';
                    break;
                }
                c = 65535;
                break;
            case -858802543:
                if (name.equals("typeof")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case -853259901:
                if (name.equals("finally")) {
                    c = '&';
                    break;
                }
                c = 65535;
                break;
            case -807062458:
                if (name.equals("package")) {
                    c = '0';
                    break;
                }
                c = 65535;
                break;
            case -608539730:
                if (name.equals("protected")) {
                    c = '2';
                    break;
                }
                c = 65535;
                break;
            case -567202649:
                if (name.equals("continue")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -314497661:
                if (name.equals("private")) {
                    c = '1';
                    break;
                }
                c = 65535;
                break;
            case 3211:
                if (name.equals("do")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 3357:
                if (name.equals("if")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 3365:
                if (name.equals("in")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 101577:
                if (name.equals("for")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 104431:
                if (name.equals("int")) {
                    c = ',';
                    break;
                }
                c = 65535;
                break;
            case 107035:
                if (name.equals("let")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 108960:
                if (name.equals("new")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 115131:
                if (name.equals("try")) {
                    c = ';';
                    break;
                }
                c = 65535;
                break;
            case 116519:
                if (name.equals("var")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case 3039496:
                if (name.equals("byte")) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case 3046192:
                if (name.equals("case")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3052374:
                if (name.equals("char")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case 3116345:
                if (name.equals("else")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 3118337:
                if (name.equals("enum")) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case 3178851:
                if (name.equals("goto")) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case 3327612:
                if (name.equals("long")) {
                    c = '.';
                    break;
                }
                c = 65535;
                break;
            case 3392903:
                if (name.equals("null")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 3559070:
                if (name.equals("this")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 3569038:
                if (name.equals("true")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 3625364:
                if (name.equals("void")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 3649734:
                if (name.equals("with")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 64711720:
                if (name.equals("boolean")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case 94001407:
                if (name.equals("break")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 94432955:
                if (name.equals("catch")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 94742904:
                if (name.equals("class")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case 94844771:
                if (name.equals("const")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 97196323:
                if (name.equals("false")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 97436022:
                if (name.equals("final")) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case 97526364:
                if (name.equals("float")) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            case 109413500:
                if (name.equals("short")) {
                    c = '4';
                    break;
                }
                c = 65535;
                break;
            case 109801339:
                if (name.equals("super")) {
                    c = '6';
                    break;
                }
                c = 65535;
                break;
            case 110339814:
                if (name.equals("throw")) {
                    c = '8';
                    break;
                }
                c = 65535;
                break;
            case 113101617:
                if (name.equals("while")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case 114974605:
                if (name.equals("yield")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 502623545:
                if (name.equals("interface")) {
                    c = '-';
                    break;
                }
                c = 65535;
                break;
            case 547812385:
                if (name.equals("debugger")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case 902025516:
                if (name.equals("instanceof")) {
                    c = '+';
                    break;
                }
                c = 65535;
                break;
            case 1052746378:
                if (name.equals("transient")) {
                    c = ':';
                    break;
                }
                c = 65535;
                break;
            case 1380938712:
                if (name.equals("function")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 1544803905:
                if (name.equals("default")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 1732898850:
                if (name.equals("abstract")) {
                    c = 26;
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
                id = 124;
                break;
            case 1:
                id = 119;
                break;
            case 2:
                id = 125;
                break;
            case 3:
                id = 120;
                break;
            case 4:
                id = 31;
                break;
            case 5:
                id = 122;
                break;
            case 6:
                id = 117;
                break;
            case 7:
                id = 131;
                break;
            case '\b':
                id = 44;
                break;
            case '\t':
                id = 123;
                break;
            case '\n':
                id = 113;
                break;
            case 11:
                id = 116;
                break;
            case '\f':
                id = 52;
                break;
            case '\r':
                id = 157;
                break;
            case 14:
                id = 30;
                break;
            case 15:
                id = 42;
                break;
            case 16:
                id = 4;
                break;
            case 17:
                id = 118;
                break;
            case 18:
                id = 43;
                break;
            case 19:
                id = 45;
                break;
            case 20:
                id = 32;
                break;
            case 21:
                id = 126;
                break;
            case 22:
                id = 130;
                break;
            case 23:
                id = 121;
                break;
            case 24:
                id = 127;
                break;
            case 25:
                id = 73;
                break;
            case 26:
                id = 131;
                break;
            case 27:
                id = 131;
                break;
            case 28:
                id = 131;
                break;
            case 29:
                id = 128;
                break;
            case 30:
                id = 131;
                break;
            case 31:
                id = 131;
                break;
            case ' ':
                id = 158;
                break;
            case '!':
                id = 164;
                break;
            case '\"':
                id = 131;
                break;
            case '#':
                id = 131;
                break;
            case '$':
                id = 131;
                break;
            case '%':
                id = 131;
                break;
            case '&':
                id = 129;
                break;
            case '\'':
                id = 131;
                break;
            case '(':
                id = 131;
                break;
            case ')':
                id = 131;
                break;
            case '*':
                id = 131;
                break;
            case '+':
                id = 53;
                break;
            case ',':
                id = 131;
                break;
            case '-':
                id = 131;
                break;
            case '.':
                id = 131;
                break;
            case '/':
                id = 131;
                break;
            case '0':
                id = 131;
                break;
            case '1':
                id = 131;
                break;
            case '2':
                id = 131;
                break;
            case '3':
                id = 131;
                break;
            case '4':
                id = 131;
                break;
            case '5':
                id = 131;
                break;
            case '6':
                id = 131;
                break;
            case '7':
                id = 131;
                break;
            case '8':
                id = 50;
                break;
            case '9':
                id = 131;
                break;
            case ':':
                id = 131;
                break;
            case ';':
                id = 84;
                break;
            case '<':
                id = 131;
                break;
            default:
                id = 0;
                break;
        }
        if (id == 0) {
            return 0;
        }
        return id & ByteCode.IMPDEP2;
    }

    private static int stringToKeywordForES(String name, boolean isStrict) {
        char c;
        int id;
        switch (name.hashCode()) {
            case -1335458389:
                if (name.equals("delete")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case -1305664359:
                if (name.equals("extends")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -1289153612:
                if (name.equals("export")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case -1184795739:
                if (name.equals("import")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case -977423767:
                if (name.equals("public")) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case -934396624:
                if (name.equals("return")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case -915384400:
                if (name.equals("implements")) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case -892481938:
                if (name.equals("static")) {
                    c = '-';
                    break;
                }
                c = 65535;
                break;
            case -889473228:
                if (name.equals("switch")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case -858802543:
                if (name.equals("typeof")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case -853259901:
                if (name.equals("finally")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case -807062458:
                if (name.equals("package")) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case -608539730:
                if (name.equals("protected")) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            case -567202649:
                if (name.equals("continue")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -314497661:
                if (name.equals("private")) {
                    c = '&';
                    break;
                }
                c = 65535;
                break;
            case 3211:
                if (name.equals("do")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 3357:
                if (name.equals("if")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case 3365:
                if (name.equals("in")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 101577:
                if (name.equals("for")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 107035:
                if (name.equals("let")) {
                    c = ',';
                    break;
                }
                c = 65535;
                break;
            case 108960:
                if (name.equals("new")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 115131:
                if (name.equals("try")) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 116519:
                if (name.equals("var")) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case 3046192:
                if (name.equals("case")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3116345:
                if (name.equals("else")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 3118337:
                if (name.equals("enum")) {
                    c = '\"';
                    break;
                }
                c = 65535;
                break;
            case 3392903:
                if (name.equals("null")) {
                    c = '*';
                    break;
                }
                c = 65535;
                break;
            case 3559070:
                if (name.equals("this")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 3569038:
                if (name.equals("true")) {
                    c = '+';
                    break;
                }
                c = 65535;
                break;
            case 3625364:
                if (name.equals("void")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 3649734:
                if (name.equals("with")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case 93223254:
                if (name.equals("await")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case 94001407:
                if (name.equals("break")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 94432955:
                if (name.equals("catch")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 94742904:
                if (name.equals("class")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 94844771:
                if (name.equals("const")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 97196323:
                if (name.equals("false")) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case 109801339:
                if (name.equals("super")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 110339814:
                if (name.equals("throw")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 113101617:
                if (name.equals("while")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case 114974605:
                if (name.equals("yield")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 502623545:
                if (name.equals("interface")) {
                    c = '$';
                    break;
                }
                c = 65535;
                break;
            case 547812385:
                if (name.equals("debugger")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 902025516:
                if (name.equals("instanceof")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 1380938712:
                if (name.equals("function")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 1544803905:
                if (name.equals("default")) {
                    c = 7;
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
                id = 124;
                break;
            case 1:
                id = 119;
                break;
            case 2:
                id = 128;
                break;
            case 3:
                id = 131;
                break;
            case 4:
                id = 158;
                break;
            case 5:
                id = 125;
                break;
            case 6:
                id = 164;
                break;
            case 7:
                id = 120;
                break;
            case '\b':
                id = 31;
                break;
            case '\t':
                id = 122;
                break;
            case '\n':
                id = 117;
                break;
            case 11:
                id = 131;
                break;
            case '\f':
                id = 131;
                break;
            case '\r':
                id = 129;
                break;
            case 14:
                id = 123;
                break;
            case 15:
                id = 113;
                break;
            case 16:
                id = 116;
                break;
            case 17:
                id = 131;
                break;
            case 18:
                id = 52;
                break;
            case 19:
                id = 53;
                break;
            case 20:
                id = 30;
                break;
            case 21:
                id = 4;
                break;
            case 22:
                id = 131;
                break;
            case 23:
                id = 118;
                break;
            case 24:
                id = 43;
                break;
            case 25:
                id = 50;
                break;
            case 26:
                id = 84;
                break;
            case 27:
                id = 32;
                break;
            case 28:
                id = 126;
                break;
            case 29:
                id = 130;
                break;
            case 30:
                id = 121;
                break;
            case 31:
                id = 127;
                break;
            case ' ':
                id = 73;
                break;
            case '!':
                id = 131;
                break;
            case '\"':
                id = 131;
                break;
            case '#':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case '$':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case '%':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case '&':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case '\'':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case '(':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            case ')':
                id = 44;
                break;
            case '*':
                id = 42;
                break;
            case '+':
                id = 45;
                break;
            case ',':
                id = 157;
                break;
            case '-':
                if (isStrict) {
                    id = 131;
                    break;
                }
                id = 0;
                break;
            default:
                id = 0;
                break;
        }
        if (id == 0) {
            return 0;
        }
        return id & ByteCode.IMPDEP2;
    }

    private static boolean isValidIdentifierName(String str) {
        int i = 0;
        int[] array = str.codePoints().toArray();
        int length = array.length;
        int i2 = 0;
        while (i2 < length) {
            int c = array[i2];
            int i3 = i + 1;
            if (i == 0) {
                if (c != 36 && c != 95 && !Character.isUnicodeIdentifierStart(c)) {
                    return false;
                }
            } else if (c != 36 && c != 8204 && c != 8205 && !Character.isUnicodeIdentifierPart(c)) {
                return false;
            }
            i2++;
            i = i3;
        }
        return true;
    }

    final String getSourceString() {
        return this.sourceString;
    }

    final int getLineno() {
        return this.lineno;
    }

    final String getString() {
        return this.string;
    }

    final char getQuoteChar() {
        return (char) this.quoteChar;
    }

    final double getNumber() {
        return this.number;
    }

    final BigInteger getBigInt() {
        return this.bigInt;
    }

    final boolean isNumericBinary() {
        return this.isBinary;
    }

    final boolean isNumericOldOctal() {
        return this.isOldOctal;
    }

    final boolean isNumericOctal() {
        return this.isOctal;
    }

    final boolean isNumericHex() {
        return this.isHex;
    }

    final boolean eof() {
        return this.hitEOF;
    }

    /* JADX WARN: Code restructure failed: missing block: B:106:0x009d, code lost:
    
        r17.parser.reportError("msg.invalid.escape");
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00fa, code lost:
    
        if (r2 == false) goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0104, code lost:
    
        if (r17.parser.compilerEnv.getLanguageVersion() < 200) goto L82;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0119, code lost:
    
        if (isKeyword(r4, r17.parser.compilerEnv.getLanguageVersion(), r17.parser.inUseStrictDirective()) == false) goto L108;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x011b, code lost:
    
        r4 = convertLastCharToHex(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x017b, code lost:
    
        if (r2 == false) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0185, code lost:
    
        if (r17.parser.compilerEnv.getLanguageVersion() < 200) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x018b, code lost:
    
        if (isValidIdentifierName(r4) != false) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x018d, code lost:
    
        r17.parser.reportError("msg.invalid.escape");
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x0192, code lost:
    
        return -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x0193, code lost:
    
        r17.string = (java.lang.String) r17.allStrings.intern(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x019f, code lost:
    
        return 39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x0120, code lost:
    
        r5 = stringToKeyword(r4, r17.parser.compilerEnv.getLanguageVersion(), r17.parser.inUseStrictDirective());
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x0132, code lost:
    
        if (r5 == 0) goto L108;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0136, code lost:
    
        if (r5 == 157) goto L91;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x013a, code lost:
    
        if (r5 != 73) goto L98;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x0155, code lost:
    
        r17.string = (java.lang.String) r17.allStrings.intern(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x0161, code lost:
    
        if (r5 == 131) goto L101;
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x0163, code lost:
    
        return r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x016c, code lost:
    
        if (r17.parser.compilerEnv.getLanguageVersion() < 200) goto L104;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x016e, code lost:
    
        return r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x0177, code lost:
    
        if (r17.parser.compilerEnv.isReservedKeywordAsIdentifier() != false) goto L108;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x0179, code lost:
    
        return r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x0146, code lost:
    
        if (r17.parser.compilerEnv.getLanguageVersion() >= 170) goto L98;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x014a, code lost:
    
        if (r5 != 157) goto L96;
     */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x014c, code lost:
    
        r6 = "let";
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0151, code lost:
    
        r17.string = r6;
        r5 = 39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x014f, code lost:
    
        r6 = "yield";
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final int getToken() throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1908
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.TokenStream.getToken():int");
    }

    private int readDigits(int base, int c) throws IOException {
        if (isDigit(base, c)) {
            addToString(c);
            int c2 = getChar();
            if (c2 == -1) {
                return -1;
            }
            while (true) {
                if (c2 == 95) {
                    c2 = getChar();
                    if (c2 == 10 || c2 == -1) {
                        return REPORT_NUMBER_FORMAT_ERROR;
                    }
                    if (!isDigit(base, c2)) {
                        ungetChar(c2);
                        return 95;
                    }
                    addToString(95);
                } else if (isDigit(base, c2)) {
                    addToString(c2);
                    c2 = getChar();
                    if (c2 == -1) {
                        return -1;
                    }
                } else {
                    return c2;
                }
            }
        } else {
            return c;
        }
    }

    private static boolean isAlpha(int c) {
        return c <= 90 ? 65 <= c : 97 <= c && c <= 122;
    }

    private static boolean isDigit(int base, int c) {
        return (base == 10 && isDigit(c)) || (base == 16 && isHexDigit(c)) || ((base == 8 && isOctalDigit(c)) || (base == 2 && isDualDigit(c)));
    }

    private static boolean isDualDigit(int c) {
        return 48 == c || c == 49;
    }

    private static boolean isOctalDigit(int c) {
        return 48 <= c && c <= 55;
    }

    private static boolean isDigit(int c) {
        return 48 <= c && c <= 57;
    }

    private static boolean isHexDigit(int c) {
        return (48 <= c && c <= 57) || (97 <= c && c <= 102) || (65 <= c && c <= 70);
    }

    private static boolean isJSSpace(int c) {
        return c <= 127 ? c == 32 || c == 9 || c == 12 || c == 11 : c == 160 || c == 65279 || Character.getType((char) c) == 12;
    }

    private static boolean isJSFormatChar(int c) {
        return c > 127 && Character.getType((char) c) == 16;
    }

    /* JADX WARN: Code restructure failed: missing block: B:56:0x00d2, code lost:
    
        ungetChar(r6);
        r9.tokenEnd = r9.cursor - 1;
        r9.string = new java.lang.String(r9.stringBuffer, 0, r9.stringBufferTop);
        r9.parser.reportError("msg.unterminated.re.lit");
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x00eb, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    void readRegExp(int r10) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 278
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.TokenStream.readRegExp(int):void");
    }

    String readAndClearRegExpFlags() {
        String flags = this.regExpFlags;
        this.regExpFlags = null;
        return flags;
    }

    String getRawString() {
        if (this.rawString.length() == 0) {
            return "";
        }
        return this.rawString.toString();
    }

    private int getTemplateLiteralChar() throws IOException {
        int c = getCharIgnoreLineEnd(false);
        if (c == 10) {
            switch (this.lineEndChar) {
                case 13:
                    if (charAt(this.cursor) == 10) {
                        getCharIgnoreLineEnd(false);
                        break;
                    }
                    break;
                case 8232:
                case 8233:
                    c = this.lineEndChar;
                    break;
            }
            this.lineEndChar = -1;
            this.lineStart = this.sourceCursor - 1;
            this.lineno++;
        }
        this.rawString.append((char) c);
        return c;
    }

    private void ungetTemplateLiteralChar(int c) {
        ungetCharIgnoreLineEnd(c);
        this.rawString.setLength(this.rawString.length() - 1);
    }

    private boolean matchTemplateLiteralChar(int test) throws IOException {
        int c = getTemplateLiteralChar();
        if (c == test) {
            return true;
        }
        ungetTemplateLiteralChar(c);
        return false;
    }

    private int peekTemplateLiteralChar() throws IOException {
        int c = getTemplateLiteralChar();
        ungetTemplateLiteralChar(c);
        return c;
    }

    /* JADX WARN: Code restructure failed: missing block: B:70:0x008b, code lost:
    
        if (r2 < 0) goto L120;
     */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x0090, code lost:
    
        if (r2 <= 1114111) goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x00ab, code lost:
    
        if (r10 == false) goto L128;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x00ad, code lost:
    
        r0 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x00b0, code lost:
    
        r9.parser.reportError("msg.syntax");
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x00b5, code lost:
    
        return -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x0096, code lost:
    
        if (r2 <= 65535) goto L127;
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x0098, code lost:
    
        addToString(java.lang.Character.highSurrogate(r2));
        addToString(java.lang.Character.lowSurrogate(r2));
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x00a8, code lost:
    
        r1 = r2;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    int readTemplateLiteral(boolean r10) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 466
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.TokenStream.readTemplateLiteral(boolean):int");
    }

    boolean isXMLAttribute() {
        return this.xmlIsAttribute;
    }

    int getFirstXMLToken() throws IOException {
        this.xmlOpenTagsCount = 0;
        this.xmlIsAttribute = false;
        this.xmlIsTagContent = false;
        if (!canUngetChar()) {
            return -1;
        }
        ungetChar(60);
        return getNextXMLToken();
    }

    int getNextXMLToken() throws IOException {
        this.tokenBeg = this.cursor;
        this.stringBufferTop = 0;
        int c = getChar();
        while (c != -1) {
            if (this.xmlIsTagContent) {
                switch (c) {
                    case 9:
                    case 10:
                    case 13:
                    case 32:
                        addToString(c);
                        break;
                    case 34:
                    case 39:
                        addToString(c);
                        if (!readQuotedString(c)) {
                            return -1;
                        }
                        break;
                    case 47:
                        addToString(c);
                        if (peekChar() == 62) {
                            int c2 = getChar();
                            addToString(c2);
                            this.xmlIsTagContent = false;
                            this.xmlOpenTagsCount--;
                            break;
                        }
                        break;
                    case 61:
                        addToString(c);
                        this.xmlIsAttribute = true;
                        break;
                    case 62:
                        addToString(c);
                        this.xmlIsTagContent = false;
                        this.xmlIsAttribute = false;
                        break;
                    case 123:
                        ungetChar(c);
                        this.string = getStringFromBuffer();
                        return 149;
                    default:
                        addToString(c);
                        this.xmlIsAttribute = false;
                        break;
                }
                if (!this.xmlIsTagContent && this.xmlOpenTagsCount == 0) {
                    this.string = getStringFromBuffer();
                    return 152;
                }
            } else {
                switch (c) {
                    case 60:
                        addToString(c);
                        int c3 = peekChar();
                        switch (c3) {
                            case 33:
                                int c4 = getChar();
                                addToString(c4);
                                int c5 = peekChar();
                                switch (c5) {
                                    case 45:
                                        int c6 = getChar();
                                        addToString(c6);
                                        int c7 = getChar();
                                        if (c7 == 45) {
                                            addToString(c7);
                                            if (!readXmlComment()) {
                                                return -1;
                                            }
                                            break;
                                        } else {
                                            this.stringBufferTop = 0;
                                            this.string = null;
                                            this.parser.addError("msg.XML.bad.form");
                                            return -1;
                                        }
                                    case 91:
                                        int c8 = getChar();
                                        addToString(c8);
                                        if (getChar() == 67 && getChar() == 68 && getChar() == 65 && getChar() == 84 && getChar() == 65 && getChar() == 91) {
                                            addToString(67);
                                            addToString(68);
                                            addToString(65);
                                            addToString(84);
                                            addToString(65);
                                            addToString(91);
                                            if (!readCDATA()) {
                                                return -1;
                                            }
                                            break;
                                        } else {
                                            this.stringBufferTop = 0;
                                            this.string = null;
                                            this.parser.addError("msg.XML.bad.form");
                                            return -1;
                                        }
                                        break;
                                    default:
                                        if (!readEntity()) {
                                            return -1;
                                        }
                                        break;
                                }
                            case 47:
                                int c9 = getChar();
                                addToString(c9);
                                if (this.xmlOpenTagsCount == 0) {
                                    this.stringBufferTop = 0;
                                    this.string = null;
                                    this.parser.addError("msg.XML.bad.form");
                                    return -1;
                                }
                                this.xmlIsTagContent = true;
                                this.xmlOpenTagsCount--;
                                break;
                            case 63:
                                int c10 = getChar();
                                addToString(c10);
                                if (!readPI()) {
                                    return -1;
                                }
                                break;
                            default:
                                this.xmlIsTagContent = true;
                                this.xmlOpenTagsCount++;
                                break;
                        }
                    case 123:
                        ungetChar(c);
                        this.string = getStringFromBuffer();
                        return 149;
                    default:
                        addToString(c);
                        break;
                }
            }
            c = getChar();
        }
        int c11 = this.cursor;
        this.tokenEnd = c11;
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return -1;
    }

    private boolean readQuotedString(int quote) throws IOException {
        int c = getChar();
        while (c != -1) {
            addToString(c);
            if (c == quote) {
                return true;
            }
            c = getChar();
        }
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return false;
    }

    private boolean readXmlComment() throws IOException {
        int c = getChar();
        while (c != -1) {
            addToString(c);
            if (c == 45 && peekChar() == 45) {
                c = getChar();
                addToString(c);
                if (peekChar() == 62) {
                    int c2 = getChar();
                    addToString(c2);
                    return true;
                }
            } else {
                c = getChar();
            }
        }
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return false;
    }

    private boolean readCDATA() throws IOException {
        int c = getChar();
        while (c != -1) {
            addToString(c);
            if (c == 93 && peekChar() == 93) {
                c = getChar();
                addToString(c);
                if (peekChar() == 62) {
                    int c2 = getChar();
                    addToString(c2);
                    return true;
                }
            } else {
                c = getChar();
            }
        }
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return false;
    }

    private boolean readEntity() throws IOException {
        int declTags = 1;
        int c = getChar();
        while (c != -1) {
            addToString(c);
            switch (c) {
                case 60:
                    declTags++;
                    break;
                case 62:
                    declTags--;
                    if (declTags != 0) {
                        break;
                    } else {
                        return true;
                    }
            }
            c = getChar();
        }
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return false;
    }

    private boolean readPI() throws IOException {
        int c = getChar();
        while (c != -1) {
            addToString(c);
            if (c != 63 || peekChar() != 62) {
                c = getChar();
            } else {
                int c2 = getChar();
                addToString(c2);
                return true;
            }
        }
        this.stringBufferTop = 0;
        this.string = null;
        this.parser.addError("msg.XML.bad.form");
        return false;
    }

    private String getStringFromBuffer() {
        this.tokenEnd = this.cursor;
        return new String(this.stringBuffer, 0, this.stringBufferTop);
    }

    private void addToString(int c) {
        int N = this.stringBufferTop;
        int codePointLen = Character.charCount(c);
        if (N + codePointLen >= this.stringBuffer.length) {
            char[] tmp = new char[this.stringBuffer.length * 2];
            System.arraycopy(this.stringBuffer, 0, tmp, 0, N);
            this.stringBuffer = tmp;
        }
        if (codePointLen == 1) {
            this.stringBuffer[N] = (char) c;
        } else {
            this.stringBuffer[N] = Character.highSurrogate(c);
            this.stringBuffer[N + 1] = Character.lowSurrogate(c);
        }
        this.stringBufferTop = N + codePointLen;
    }

    private boolean canUngetChar() {
        return this.ungetCursor == 0 || this.ungetBuffer[this.ungetCursor - 1] != 10;
    }

    private void ungetChar(int c) {
        if (this.ungetCursor != 0 && this.ungetBuffer[this.ungetCursor - 1] == 10) {
            Kit.codeBug();
        }
        int[] iArr = this.ungetBuffer;
        int i = this.ungetCursor;
        this.ungetCursor = i + 1;
        iArr[i] = c;
        this.cursor--;
    }

    private boolean matchChar(int test) throws IOException {
        int c = getCharIgnoreLineEnd();
        if (c == test) {
            this.tokenEnd = this.cursor;
            return true;
        }
        ungetCharIgnoreLineEnd(c);
        return false;
    }

    private int peekChar() throws IOException {
        int c = getChar();
        ungetChar(c);
        return c;
    }

    private int getChar() throws IOException {
        return getChar(true, false);
    }

    private int getChar(boolean skipFormattingChars) throws IOException {
        return getChar(skipFormattingChars, false);
    }

    /* JADX WARN: Code restructure failed: missing block: B:29:0x0096, code lost:
    
        if (org.mozilla.javascript.ScriptRuntime.isJSLineTerminator(r0) == false) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0098, code lost:
    
        r6.lineEndChar = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x009c, code lost:
    
        return 10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:?, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int getChar(boolean r7, boolean r8) throws java.io.IOException {
        /*
            r6 = this;
            int r0 = r6.ungetCursor
            r1 = 1
            if (r0 == 0) goto L14
            int r0 = r6.cursor
            int r0 = r0 + r1
            r6.cursor = r0
            int[] r0 = r6.ungetBuffer
            int r2 = r6.ungetCursor
            int r2 = r2 - r1
            r6.ungetCursor = r2
            r0 = r0[r2]
            return r0
        L14:
            java.lang.String r0 = r6.sourceString
            r2 = -1
            if (r0 == 0) goto L39
            int r0 = r6.sourceCursor
            int r3 = r6.sourceEnd
            if (r0 != r3) goto L22
            r6.hitEOF = r1
            return r2
        L22:
            int r0 = r6.cursor
            int r0 = r0 + r1
            r6.cursor = r0
            java.lang.String r0 = r6.sourceString
            int r3 = r6.sourceCursor
            int r0 = r0.codePointAt(r3)
            int r3 = r6.sourceCursor
            int r4 = java.lang.Character.charCount(r0)
            int r3 = r3 + r4
            r6.sourceCursor = r3
            goto L57
        L39:
            int r0 = r6.sourceCursor
            int r3 = r6.sourceEnd
            if (r0 != r3) goto L48
            boolean r0 = r6.fillSourceBuffer()
            if (r0 != 0) goto L48
            r6.hitEOF = r1
            return r2
        L48:
            int r0 = r6.cursor
            int r0 = r0 + r1
            r6.cursor = r0
            char[] r0 = r6.sourceBuffer
            int r3 = r6.sourceCursor
            int r4 = r3 + 1
            r6.sourceCursor = r4
            char r0 = r0[r3]
        L57:
            r3 = 13
            r4 = 10
            if (r8 != 0) goto L76
            int r5 = r6.lineEndChar
            if (r5 < 0) goto L76
            int r5 = r6.lineEndChar
            if (r5 != r3) goto L6a
            if (r0 != r4) goto L6a
            r6.lineEndChar = r4
            goto L14
        L6a:
            r6.lineEndChar = r2
            int r2 = r6.sourceCursor
            int r2 = r2 - r1
            r6.lineStart = r2
            int r2 = r6.lineno
            int r2 = r2 + r1
            r6.lineno = r2
        L76:
            r2 = 127(0x7f, float:1.78E-43)
            if (r0 > r2) goto L83
            if (r0 == r4) goto L7e
            if (r0 != r3) goto L9c
        L7e:
            r6.lineEndChar = r0
            r0 = 10
            goto L9c
        L83:
            r2 = 65279(0xfeff, float:9.1475E-41)
            if (r0 != r2) goto L89
            return r0
        L89:
            if (r7 == 0) goto L92
            boolean r2 = isJSFormatChar(r0)
            if (r2 == 0) goto L92
            goto L14
        L92:
            boolean r1 = org.mozilla.javascript.ScriptRuntime.isJSLineTerminator(r0)
            if (r1 == 0) goto L9c
            r6.lineEndChar = r0
            r0 = 10
        L9c:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.TokenStream.getChar(boolean, boolean):int");
    }

    private int getCharIgnoreLineEnd() throws IOException {
        return getChar(true, true);
    }

    private int getCharIgnoreLineEnd(boolean skipFormattingChars) throws IOException {
        return getChar(skipFormattingChars, true);
    }

    private void ungetCharIgnoreLineEnd(int c) {
        int[] iArr = this.ungetBuffer;
        int i = this.ungetCursor;
        this.ungetCursor = i + 1;
        iArr[i] = c;
        this.cursor--;
    }

    private void skipLine() throws IOException {
        int c;
        do {
            c = getChar();
            if (c == -1) {
                break;
            }
        } while (c != 10);
        ungetChar(c);
        this.tokenEnd = this.cursor;
    }

    final int getOffset() {
        int n = this.sourceCursor - this.lineStart;
        if (this.lineEndChar >= 0) {
            return n - 1;
        }
        return n;
    }

    private final int charAt(int index) {
        if (index < 0) {
            return -1;
        }
        if (this.sourceString != null) {
            if (index >= this.sourceEnd) {
                return -1;
            }
            return this.sourceString.charAt(index);
        }
        if (index >= this.sourceEnd) {
            int oldSourceCursor = this.sourceCursor;
            try {
                if (!fillSourceBuffer()) {
                    return -1;
                }
                index -= oldSourceCursor - this.sourceCursor;
            } catch (IOException e) {
                return -1;
            }
        }
        return this.sourceBuffer[index];
    }

    private final String substring(int beginIndex, int endIndex) {
        if (this.sourceString != null) {
            return this.sourceString.substring(beginIndex, endIndex);
        }
        int count = endIndex - beginIndex;
        return new String(this.sourceBuffer, beginIndex, count);
    }

    final String getLine() {
        int lineEnd;
        int lineEnd2 = this.sourceCursor;
        if (this.lineEndChar >= 0) {
            lineEnd = lineEnd2 - 1;
            if (this.lineEndChar == 10 && charAt(lineEnd - 1) == 13) {
                lineEnd--;
            }
        } else {
            int lineLength = lineEnd2 - this.lineStart;
            while (true) {
                int c = charAt(this.lineStart + lineLength);
                if (c == -1 || ScriptRuntime.isJSLineTerminator(c)) {
                    break;
                }
                lineLength++;
            }
            lineEnd = this.lineStart + lineLength;
        }
        int lineLength2 = this.lineStart;
        return substring(lineLength2, lineEnd);
    }

    final String getLine(int position, int[] linep) {
        if (position < 0 || position > this.cursor) {
            throw new AssertionError();
        }
        if (linep.length != 2) {
            throw new AssertionError();
        }
        int delta = (this.cursor + this.ungetCursor) - position;
        int cur = this.sourceCursor;
        if (delta > cur) {
            return null;
        }
        int end = 0;
        int lines = 0;
        while (delta > 0) {
            if (cur <= 0) {
                throw new AssertionError();
            }
            int c = charAt(cur - 1);
            if (ScriptRuntime.isJSLineTerminator(c)) {
                if (c == 10 && charAt(cur + REPORT_NUMBER_FORMAT_ERROR) == 13) {
                    delta--;
                    cur--;
                }
                lines++;
                end = cur - 1;
            }
            delta--;
            cur--;
        }
        int start = 0;
        int offset = 0;
        while (true) {
            if (cur <= 0) {
                break;
            }
            if (!ScriptRuntime.isJSLineTerminator(charAt(cur - 1))) {
                cur--;
                offset++;
            } else {
                start = cur;
                break;
            }
        }
        linep[0] = (this.lineno - lines) + (this.lineEndChar >= 0 ? 1 : 0);
        linep[1] = offset;
        if (lines == 0) {
            return getLine();
        }
        return substring(start, end);
    }

    private boolean fillSourceBuffer() throws IOException {
        if (this.sourceString != null) {
            Kit.codeBug();
        }
        if (this.sourceEnd == this.sourceBuffer.length) {
            if (this.lineStart != 0 && !isMarkingComment()) {
                System.arraycopy(this.sourceBuffer, this.lineStart, this.sourceBuffer, 0, this.sourceEnd - this.lineStart);
                this.sourceEnd -= this.lineStart;
                this.sourceCursor -= this.lineStart;
                this.lineStart = 0;
            } else {
                char[] tmp = new char[this.sourceBuffer.length * 2];
                System.arraycopy(this.sourceBuffer, 0, tmp, 0, this.sourceEnd);
                this.sourceBuffer = tmp;
            }
        }
        int n = this.sourceReader.read(this.sourceBuffer, this.sourceEnd, this.sourceBuffer.length - this.sourceEnd);
        if (n < 0) {
            return false;
        }
        this.sourceEnd += n;
        return true;
    }

    public int getCursor() {
        return this.cursor;
    }

    public int getTokenBeg() {
        return this.tokenBeg;
    }

    public int getTokenEnd() {
        return this.tokenEnd;
    }

    public int getTokenLength() {
        return this.tokenEnd - this.tokenBeg;
    }

    public Token.CommentType getCommentType() {
        return this.commentType;
    }

    private void markCommentStart() {
        markCommentStart("");
    }

    private void markCommentStart(String prefix) {
        if (this.parser.compilerEnv.isRecordingComments() && this.sourceReader != null) {
            this.commentPrefix = prefix;
            this.commentCursor = this.sourceCursor - 1;
        }
    }

    private boolean isMarkingComment() {
        return this.commentCursor != -1;
    }

    final String getAndResetCurrentComment() {
        if (this.sourceString != null) {
            if (isMarkingComment()) {
                Kit.codeBug();
            }
            return this.sourceString.substring(this.tokenBeg, this.tokenEnd);
        }
        if (!isMarkingComment()) {
            Kit.codeBug();
        }
        StringBuilder comment = new StringBuilder(this.commentPrefix);
        comment.append(this.sourceBuffer, this.commentCursor, getTokenLength() - this.commentPrefix.length());
        this.commentCursor = -1;
        return comment.toString();
    }

    private static String convertLastCharToHex(String str) {
        int lastIndex = str.length() - 1;
        StringBuilder buf = new StringBuilder(str.substring(0, lastIndex));
        buf.append("\\u");
        String hexCode = Integer.toHexString(str.charAt(lastIndex));
        for (int i = 0; i < 4 - hexCode.length(); i++) {
            buf.append('0');
        }
        buf.append(hexCode);
        return buf.toString();
    }
}
