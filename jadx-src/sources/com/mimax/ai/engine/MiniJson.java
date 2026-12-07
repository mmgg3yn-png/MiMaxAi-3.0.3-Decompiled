package com.mimax.ai.engine;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes3.dex */
public final class MiniJson {
    private int i;
    private final String s;

    private MiniJson(String s) {
        this.s = s;
    }

    public static Object parse(String text) throws IOException {
        MiniJson p = new MiniJson(text);
        p.ws();
        Object v = p.value();
        p.ws();
        if (p.i != text.length()) {
            throw p.err("نص زائد بعد JSON");
        }
        return v;
    }

    IOException err(String m) {
        return new IOException("JSON غير صالح: " + m + " عند " + this.i);
    }

    void ws() {
        while (this.i < this.s.length() && Character.isWhitespace(this.s.charAt(this.i))) {
            this.i++;
        }
    }

    Object value() throws IOException {
        if (this.i >= this.s.length()) {
            throw err("نهاية مفاجئة");
        }
        char c = this.s.charAt(this.i);
        if (c == '{') {
            return obj();
        }
        if (c == '[') {
            return arr();
        }
        if (c == '\"') {
            return str();
        }
        if (this.s.startsWith("true", this.i)) {
            this.i += 4;
            return Boolean.TRUE;
        }
        if (this.s.startsWith("false", this.i)) {
            this.i += 5;
            return Boolean.FALSE;
        }
        if (this.s.startsWith("null", this.i)) {
            this.i += 4;
            return null;
        }
        int st = this.i;
        while (this.i < this.s.length() && "+-0123456789.eE".indexOf(this.s.charAt(this.i)) >= 0) {
            this.i++;
        }
        if (st == this.i) {
            throw err("قيمة غير متوقعة");
        }
        try {
            return Double.valueOf(this.s.substring(st, this.i));
        } catch (NumberFormatException e) {
            throw err("رقم غير صالح");
        }
    }

    Map<String, Object> obj() throws IOException {
        char c;
        Map<String, Object> m = new LinkedHashMap<>();
        this.i++;
        ws();
        if (this.i < this.s.length() && this.s.charAt(this.i) == '}') {
            this.i++;
            return m;
        }
        do {
            ws();
            if (this.i >= this.s.length() || this.s.charAt(this.i) != '\"') {
                throw err("مفتاح متوقع");
            }
            String k = str();
            ws();
            if (this.i >= this.s.length() || this.s.charAt(this.i) != ':') {
                throw err("':' متوقعة");
            }
            this.i++;
            ws();
            m.put(k, value());
            ws();
            if (this.i >= this.s.length()) {
                throw err("نهاية مفاجئة");
            }
            String str = this.s;
            int i = this.i;
            this.i = i + 1;
            c = str.charAt(i);
            if (c == '}') {
                return m;
            }
        } while (c == ',');
        throw err("',' أو '}' متوقعة");
    }

    List<Object> arr() throws IOException {
        char c;
        List<Object> l = new ArrayList<>();
        this.i++;
        ws();
        if (this.i < this.s.length() && this.s.charAt(this.i) == ']') {
            this.i++;
            return l;
        }
        do {
            ws();
            l.add(value());
            ws();
            if (this.i >= this.s.length()) {
                throw err("نهاية مفاجئة");
            }
            String str = this.s;
            int i = this.i;
            this.i = i + 1;
            c = str.charAt(i);
            if (c == ']') {
                return l;
            }
        } while (c == ',');
        throw err("',' أو ']' متوقعة");
    }

    String str() throws IOException {
        StringBuilder b = new StringBuilder();
        this.i++;
        while (this.i < this.s.length()) {
            String str = this.s;
            int i = this.i;
            this.i = i + 1;
            char c = str.charAt(i);
            if (c == '\"') {
                return b.toString();
            }
            if (c != '\\') {
                b.append(c);
            } else if (this.i < this.s.length()) {
                String str2 = this.s;
                int i2 = this.i;
                this.i = i2 + 1;
                char e = str2.charAt(i2);
                switch (e) {
                    case 'b':
                        b.append('\b');
                        break;
                    case 'f':
                        b.append('\f');
                        break;
                    case 'n':
                        b.append('\n');
                        break;
                    case 'r':
                        b.append('\r');
                        break;
                    case 't':
                        b.append('\t');
                        break;
                    case 'u':
                        if (this.i + 4 > this.s.length()) {
                            throw err("\\u ناقصة");
                        }
                        try {
                            b.append((char) Integer.parseInt(this.s.substring(this.i, this.i + 4), 16));
                            this.i += 4;
                            break;
                        } catch (NumberFormatException e2) {
                            throw err("\\u غير صالحة");
                        }
                    default:
                        b.append(e);
                        break;
                }
            } else {
                throw err("نص غير منتهٍ");
            }
        }
        throw err("نص غير منتهٍ");
    }

    public static Map<String, Object> map(Object o) {
        if (o instanceof Map) {
            return (Map) o;
        }
        return null;
    }

    public static List<Object> list(Object o) {
        if (o instanceof List) {
            return (List) o;
        }
        return null;
    }

    public static String str(Object o) {
        if (o instanceof String) {
            return (String) o;
        }
        if (o == null) {
            return null;
        }
        return String.valueOf(o);
    }

    public static String str(Map<String, Object> m, String k) {
        if (m == null) {
            return null;
        }
        return str(m.get(k));
    }

    public static long num(Object o, long def) {
        return o instanceof Double ? ((Double) o).longValue() : def;
    }
}
