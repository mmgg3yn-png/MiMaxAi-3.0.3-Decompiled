package org.mozilla.javascript;

import java.math.BigInteger;

/* loaded from: classes.dex */
public class Decompiler {
    public static final int CASE_GAP_PROP = 3;
    private static final int FUNCTION_END = 175;
    public static final int INDENT_GAP_PROP = 2;
    public static final int INITIAL_INDENT_PROP = 1;
    public static final int ONLY_BODY_FLAG = 1;
    public static final int TO_SOURCE_FLAG = 2;
    private static final boolean printSource = false;
    private char[] sourceBuffer = new char[128];
    private int sourceTop;

    String getEncodedSource() {
        return sourceToString(0);
    }

    int getCurrentOffset() {
        return this.sourceTop;
    }

    int markFunctionStart(int functionType, boolean isGenerator) {
        int savedOffset = getCurrentOffset();
        if (functionType != 4) {
            addToken(113);
            if (isGenerator) {
                addToken(23);
            }
            append((char) functionType);
        }
        return savedOffset;
    }

    @Deprecated
    int markFunctionStart(int functionType) {
        return markFunctionStart(functionType, false);
    }

    int markFunctionEnd(int functionStart) {
        int offset = getCurrentOffset();
        append((char) 175);
        return offset;
    }

    void addToken(int token) {
        if (token < 0 || token > 174) {
            throw new IllegalArgumentException();
        }
        append((char) token);
    }

    void addEOL(int token) {
        if (token < 0 || token > 174) {
            throw new IllegalArgumentException();
        }
        append((char) token);
        append((char) 1);
    }

    void addName(String str) {
        addToken(39);
        appendString(str);
    }

    void addString(String str) {
        addToken(41);
        appendString(str);
    }

    void addTemplateLiteral(String str) {
        addToken(171);
        appendString(str);
    }

    void addRegexp(String regexp, String flags) {
        addToken(48);
        appendString('/' + regexp + '/' + flags);
    }

    void addNumber(double n) {
        addToken(40);
        long lbits = (long) n;
        if (lbits != n) {
            long lbits2 = Double.doubleToLongBits(n);
            append('D');
            append((char) (lbits2 >> 48));
            append((char) (lbits2 >> 32));
            append((char) (lbits2 >> 16));
            append((char) lbits2);
            return;
        }
        if (lbits < 0) {
            Kit.codeBug();
        }
        if (lbits <= 65535) {
            append('S');
            append((char) lbits);
            return;
        }
        append('J');
        append((char) (lbits >> 48));
        append((char) (lbits >> 32));
        append((char) (lbits >> 16));
        append((char) lbits);
    }

    void addBigInt(BigInteger n) {
        addToken(83);
        appendString(n.toString());
    }

    private void appendString(String str) {
        int L = str.length();
        int lengthEncodingSize = 1;
        if (L >= 32768) {
            lengthEncodingSize = 2;
        }
        int nextTop = this.sourceTop + lengthEncodingSize + L;
        if (nextTop > this.sourceBuffer.length) {
            increaseSourceCapacity(nextTop);
        }
        if (L >= 32768) {
            this.sourceBuffer[this.sourceTop] = (char) (32768 | (L >>> 16));
            this.sourceTop++;
        }
        this.sourceBuffer[this.sourceTop] = (char) L;
        this.sourceTop++;
        str.getChars(0, L, this.sourceBuffer, this.sourceTop);
        this.sourceTop = nextTop;
    }

    private void append(char c) {
        if (this.sourceTop == this.sourceBuffer.length) {
            increaseSourceCapacity(this.sourceTop + 1);
        }
        this.sourceBuffer[this.sourceTop] = c;
        this.sourceTop++;
    }

    private void increaseSourceCapacity(int minimalCapacity) {
        if (minimalCapacity <= this.sourceBuffer.length) {
            Kit.codeBug();
        }
        int newCapacity = this.sourceBuffer.length * 2;
        if (newCapacity < minimalCapacity) {
            newCapacity = minimalCapacity;
        }
        char[] tmp = new char[newCapacity];
        System.arraycopy(this.sourceBuffer, 0, tmp, 0, this.sourceTop);
        this.sourceBuffer = tmp;
    }

    private String sourceToString(int offset) {
        if (offset < 0 || this.sourceTop < offset) {
            Kit.codeBug();
        }
        return new String(this.sourceBuffer, offset, this.sourceTop - offset);
    }

    /* JADX WARN: Removed duplicated region for block: B:290:0x0455 A[LOOP:2: B:289:0x0453->B:290:0x0455, LOOP_END] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String decompile(java.lang.String r19, int r20, org.mozilla.javascript.UintMap r21) {
        /*
            Method dump skipped, instructions count: 1548
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Decompiler.decompile(java.lang.String, int, org.mozilla.javascript.UintMap):java.lang.String");
    }

    private static int getNext(String source, int length, int i) {
        if (i + 1 < length) {
            return source.charAt(i + 1);
        }
        return 0;
    }

    private static int getSourceStringEnd(String source, int offset) {
        return printSourceString(source, offset, false, null);
    }

    private static int printSourceString(String source, int offset, boolean asQuotedString, StringBuilder sb) {
        int length = source.charAt(offset);
        int offset2 = offset + 1;
        if ((32768 & length) != 0) {
            length = ((length & 32767) << 16) | source.charAt(offset2);
            offset2++;
        }
        if (sb != null) {
            String str = source.substring(offset2, offset2 + length);
            if (!asQuotedString) {
                sb.append(str);
            } else {
                sb.append('\"');
                sb.append(ScriptRuntime.escapeString(str));
                sb.append('\"');
            }
        }
        return offset2 + length;
    }

    private static int printSourceNumber(String source, int offset, StringBuilder sb) {
        int offset2;
        double number = 0.0d;
        char type = source.charAt(offset);
        int offset3 = offset + 1;
        if (type == 'S') {
            if (sb != null) {
                number = source.charAt(offset3);
            }
            offset2 = offset3 + 1;
        } else if (type == 'J' || type == 'D') {
            if (sb != null) {
                long lbits = (source.charAt(offset3) << 48) | (source.charAt(offset3 + 1) << 32) | (source.charAt(offset3 + 2) << 16) | source.charAt(offset3 + 3);
                if (type == 'J') {
                    number = lbits;
                } else {
                    number = Double.longBitsToDouble(lbits);
                }
            }
            offset2 = offset3 + 4;
        } else {
            throw new RuntimeException();
        }
        if (sb != null) {
            sb.append(ScriptRuntime.numberToString(number, 10));
        }
        return offset2;
    }

    private static int printSourceBigInt(String source, int offset, StringBuilder sb) {
        int length = source.charAt(offset);
        int offset2 = offset + 1;
        if ((32768 & length) != 0) {
            length = ((length & 32767) << 16) | source.charAt(offset2);
            offset2++;
        }
        if (sb != null) {
            String str = source.substring(offset2, offset2 + length);
            sb.append(str);
            sb.append('n');
        }
        return offset2 + length;
    }
}
