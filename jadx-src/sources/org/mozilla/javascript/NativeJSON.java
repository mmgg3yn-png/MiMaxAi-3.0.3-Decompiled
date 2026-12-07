package org.mozilla.javascript;

import java.lang.reflect.Array;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.Map;
import java.util.Stack;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.json.JsonParser;
import org.mozilla.javascript.xml.XMLObject;

/* loaded from: classes.dex */
public final class NativeJSON extends ScriptableObject {
    private static final String JSON_TAG = "JSON";
    private static final int MAX_STRINGIFY_GAP_LENGTH = 10;
    private static final long serialVersionUID = -4567599697595654984L;

    static void init(Scriptable scope, boolean sealed) {
        NativeJSON json = new NativeJSON();
        json.setPrototype(getObjectPrototype(scope));
        json.setParentScope(scope);
        json.defineProperty(scope, "parse", 2, new Callable() { // from class: org.mozilla.javascript.NativeJSON$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object parse;
                parse = NativeJSON.parse(context, scriptable, scriptable2, objArr);
                return parse;
            }
        }, 2, 3);
        json.defineProperty(scope, "stringify", 3, new Callable() { // from class: org.mozilla.javascript.NativeJSON$$ExternalSyntheticLambda1
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object stringify;
                stringify = NativeJSON.stringify(context, scriptable, scriptable2, objArr);
                return stringify;
            }
        }, 2, 3);
        json.defineProperty("toSource", JSON_TAG, 7);
        json.defineProperty(SymbolKey.TO_STRING_TAG, JSON_TAG, 3);
        ScriptableObject.defineProperty(scope, JSON_TAG, json, 2);
        if (sealed) {
            json.sealObject();
        }
    }

    private NativeJSON() {
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return JSON_TAG;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object parse(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        String jtext = ScriptRuntime.toString(args, 0);
        Object reviver = null;
        if (args.length > 1) {
            reviver = args[1];
        }
        if (reviver instanceof Callable) {
            return parse(cx, scope, jtext, (Callable) reviver);
        }
        return parse(cx, scope, jtext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object stringify(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object value = Undefined.instance;
        Object replacer = null;
        Object space = null;
        if (args.length > 0) {
            value = args[0];
            if (args.length > 1) {
                replacer = args[1];
                if (args.length > 2) {
                    space = args[2];
                }
            }
        }
        return stringify(cx, scope, value, replacer, space);
    }

    private static Object parse(Context cx, Scriptable scope, String jtext) {
        try {
            return new JsonParser(cx, scope).parseValue(jtext);
        } catch (JsonParser.ParseException ex) {
            throw ScriptRuntime.constructError("SyntaxError", ex.getMessage());
        }
    }

    public static Object parse(Context cx, Scriptable scope, String jtext, Callable reviver) {
        Object unfiltered = parse(cx, scope, jtext);
        Scriptable root = cx.newObject(scope);
        root.put("", root, unfiltered);
        return walk(cx, scope, reviver, root, "");
    }

    private static Object walk(Context cx, Scriptable scope, Callable reviver, Scriptable holder, Object name) {
        Object property;
        if (name instanceof Number) {
            property = holder.get(((Number) name).intValue(), holder);
        } else {
            property = holder.get((String) name, holder);
        }
        if (property instanceof Scriptable) {
            Scriptable val = (Scriptable) property;
            if (val instanceof NativeArray) {
                long len = ((NativeArray) val).getLength();
                for (long i = 0; i < len; i++) {
                    if (i > 2147483647L) {
                        String id = Long.toString(i);
                        Object newElement = walk(cx, scope, reviver, val, id);
                        if (newElement == Undefined.instance) {
                            val.delete(id);
                        } else {
                            val.put(id, val, newElement);
                        }
                    } else {
                        int idx = (int) i;
                        Object newElement2 = walk(cx, scope, reviver, val, Integer.valueOf(idx));
                        if (newElement2 == Undefined.instance) {
                            val.delete(idx);
                        } else {
                            val.put(idx, val, newElement2);
                        }
                    }
                }
            } else {
                Object[] keys = val.getIds();
                for (Object p : keys) {
                    Object newElement3 = walk(cx, scope, reviver, val, p);
                    if (newElement3 == Undefined.instance) {
                        if (p instanceof Number) {
                            val.delete(((Number) p).intValue());
                        } else {
                            val.delete((String) p);
                        }
                    } else if (p instanceof Number) {
                        val.put(((Number) p).intValue(), val, newElement3);
                    } else {
                        val.put((String) p, val, newElement3);
                    }
                }
            }
        }
        return reviver.call(cx, scope, holder, new Object[]{name, property});
    }

    private static String repeat(char c, int count) {
        char[] chars = new char[count];
        Arrays.fill(chars, c);
        return new String(chars);
    }

    private static class StringifyState {
        Context cx;
        String gap;
        String indent;
        Object[] propertyList;
        Callable replacer;
        Scriptable scope;
        Stack<Object> stack = new Stack<>();

        StringifyState(Context cx, Scriptable scope, String indent, String gap, Callable replacer, Object[] propertyList) {
            this.cx = cx;
            this.scope = scope;
            this.indent = indent;
            this.gap = gap;
            this.replacer = replacer;
            this.propertyList = propertyList;
        }
    }

    public static Object stringify(Context cx, Scriptable scope, Object value, Object replacer, Object space) {
        Object[] propertyList;
        Callable replacerFunction;
        Object space2;
        String gap;
        String gap2 = "";
        if (replacer instanceof Callable) {
            Callable replacerFunction2 = (Callable) replacer;
            propertyList = null;
            replacerFunction = replacerFunction2;
        } else if (!(replacer instanceof NativeArray)) {
            propertyList = null;
            replacerFunction = null;
        } else {
            LinkedHashSet<Object> propertySet = new LinkedHashSet<>();
            NativeArray nativeArray = (NativeArray) replacer;
            Iterator<Integer> it = nativeArray.getIndexIds().iterator();
            while (it.hasNext()) {
                int i = it.next().intValue();
                Object v = nativeArray.get(i, nativeArray);
                if (v instanceof String) {
                    propertySet.add(v);
                } else if ((v instanceof Number) || (v instanceof NativeString) || (v instanceof NativeNumber)) {
                    propertySet.add(ScriptRuntime.toString(v));
                }
            }
            Object[] propertyList2 = new Object[propertySet.size()];
            int i2 = 0;
            Iterator<Object> it2 = propertySet.iterator();
            while (it2.hasNext()) {
                Object prop = it2.next();
                ScriptRuntime.StringIdOrIndex idOrIndex = ScriptRuntime.toStringIdOrIndex(prop);
                int i3 = i2 + 1;
                propertyList2[i2] = idOrIndex.stringId == null ? Integer.valueOf(idOrIndex.index) : idOrIndex.stringId;
                i2 = i3;
            }
            propertyList = propertyList2;
            replacerFunction = null;
        }
        if (space instanceof NativeNumber) {
            space2 = Double.valueOf(ScriptRuntime.toNumber(space));
        } else if (!(space instanceof NativeString)) {
            space2 = space;
        } else {
            space2 = ScriptRuntime.toString(space);
        }
        if (space2 instanceof Number) {
            int gapLength = Math.min(10, (int) ScriptRuntime.toInteger(space2));
            gap2 = gapLength > 0 ? repeat(' ', gapLength) : "";
        } else if (space2 instanceof String) {
            String gap3 = (String) space2;
            if (gap3.length() <= 10) {
                gap = gap3;
            } else {
                gap = gap3.substring(0, 10);
            }
            StringifyState state = new StringifyState(cx, scope, "", gap, replacerFunction, propertyList);
            ScriptableObject wrapper = new NativeObject();
            wrapper.setParentScope(scope);
            wrapper.setPrototype(ScriptableObject.getObjectPrototype(scope));
            wrapper.defineProperty("", value, 0);
            return str("", wrapper, state);
        }
        gap = gap2;
        StringifyState state2 = new StringifyState(cx, scope, "", gap, replacerFunction, propertyList);
        ScriptableObject wrapper2 = new NativeObject();
        wrapper2.setParentScope(scope);
        wrapper2.setPrototype(ScriptableObject.getObjectPrototype(scope));
        wrapper2.defineProperty("", value, 0);
        return str("", wrapper2, state2);
    }

    private static Object str(Object key, Scriptable holder, StringifyState state) {
        Object value;
        Object unwrappedJavaValue = null;
        String keyString = null;
        int keyInt = 0;
        if (key instanceof String) {
            keyString = (String) key;
            value = getProperty(holder, keyString);
        } else {
            keyInt = ((Number) key).intValue();
            value = getProperty(holder, keyInt);
        }
        if ((value instanceof Scriptable) && hasProperty((Scriptable) value, "toJSON")) {
            Object toJSON = getProperty((Scriptable) value, "toJSON");
            if (toJSON instanceof Callable) {
                value = callMethod(state.cx, (Scriptable) value, "toJSON", new Object[]{keyString == null ? Integer.toString(keyInt) : keyString});
            }
        } else if (value instanceof BigInteger) {
            Scriptable bigInt = ScriptRuntime.toObject(state.cx, state.scope, value);
            if (hasProperty(bigInt, "toJSON")) {
                Object toJSON2 = getProperty(bigInt, "toJSON");
                if (toJSON2 instanceof Callable) {
                    value = callMethod(state.cx, bigInt, "toJSON", new Object[]{keyString == null ? Integer.toString(keyInt) : keyString});
                }
            }
        }
        if (state.replacer != null) {
            value = state.replacer.call(state.cx, state.scope, holder, new Object[]{key, value});
        }
        if (ScriptRuntime.isSymbol(value)) {
            return Undefined.instance;
        }
        if (value instanceof NativeNumber) {
            value = Double.valueOf(ScriptRuntime.toNumber(value));
        } else if (value instanceof NativeString) {
            value = ScriptRuntime.toString(value);
        } else if (value instanceof NativeBoolean) {
            value = ((NativeBoolean) value).getDefaultValue(ScriptRuntime.BooleanClass);
        } else if (state.cx.getLanguageVersion() >= 200 && (value instanceof NativeBigInt)) {
            value = ((NativeBigInt) value).getDefaultValue(ScriptRuntime.BigIntegerClass);
        } else if (value instanceof NativeJavaObject) {
            unwrappedJavaValue = ((NativeJavaObject) value).unwrap();
            if (!(unwrappedJavaValue instanceof Map) && !(unwrappedJavaValue instanceof Collection) && !unwrappedJavaValue.getClass().isArray()) {
                value = unwrappedJavaValue;
            } else {
                unwrappedJavaValue = null;
            }
        } else if (value instanceof XMLObject) {
            value = value.toString();
        }
        if (value == null) {
            return "null";
        }
        if (value.equals(Boolean.TRUE)) {
            return "true";
        }
        if (value.equals(Boolean.FALSE)) {
            return "false";
        }
        if (value instanceof CharSequence) {
            return quote(value.toString());
        }
        if (value instanceof Number) {
            if (value instanceof BigInteger) {
                throw ScriptRuntime.typeErrorById("msg.json.cant.serialize", "BigInt");
            }
            double d = ((Number) value).doubleValue();
            if (Double.isNaN(d) || d == Double.POSITIVE_INFINITY || d == Double.NEGATIVE_INFINITY) {
                return "null";
            }
            return ScriptRuntime.toString(value);
        }
        if (unwrappedJavaValue != null) {
            return javaToJSON(value, state);
        }
        if ((value instanceof Scriptable) && !(value instanceof Callable)) {
            if (isObjectArrayLike(value)) {
                return ja((Scriptable) value, state);
            }
            return jo((Scriptable) value, state);
        }
        return Undefined.instance;
    }

    private static String join(Collection<Object> objs, String delimiter) {
        if (objs == null || objs.isEmpty()) {
            return "";
        }
        Iterator<Object> iter = objs.iterator();
        if (!iter.hasNext()) {
            return "";
        }
        StringBuilder builder = new StringBuilder(iter.next().toString());
        while (iter.hasNext()) {
            builder.append(delimiter).append(iter.next());
        }
        return builder.toString();
    }

    private static String jo(Scriptable value, StringifyState state) {
        Object[] k;
        String separator;
        String key;
        int attributes;
        Object trackValue = value;
        Object unwrapped = null;
        if (value instanceof Wrapper) {
            Object unwrap = ((Wrapper) value).unwrap();
            unwrapped = unwrap;
            trackValue = unwrap;
        }
        if (state.stack.search(trackValue) != -1) {
            throw ScriptRuntime.typeErrorById("msg.cyclic.value", trackValue.getClass().getName());
        }
        state.stack.push(trackValue);
        if (unwrapped instanceof Map) {
            Map<?, ?> map = (Map) unwrapped;
            Scriptable nObj = state.cx.newObject(state.scope);
            for (Map.Entry<?, ?> entry : map.entrySet()) {
                if (!(entry.getKey() instanceof Symbol)) {
                    Object wrappedValue = Context.javaToJS(entry.getValue(), state.scope, state.cx);
                    if (entry.getKey() instanceof String) {
                        key = (String) entry.getKey();
                        attributes = 5;
                    } else {
                        key = entry.getKey().toString();
                        attributes = 0;
                    }
                    try {
                        ScriptableObject.defineProperty(nObj, key, wrappedValue, attributes);
                    } catch (EcmaError e) {
                    }
                }
            }
            value = nObj;
        }
        String stepback = state.indent;
        state.indent += state.gap;
        if (state.propertyList != null) {
            k = state.propertyList;
        } else {
            k = value.getIds();
        }
        Collection<Object> partial = new LinkedList<>();
        for (Object p : k) {
            Object strP = str(p, value, state);
            if (strP != Undefined.instance) {
                String member = quote(p.toString()) + ":";
                if (state.gap.length() > 0) {
                    member = member + " ";
                }
                partial.add(member + strP);
            }
        }
        if (partial.isEmpty()) {
            separator = "{}";
        } else {
            String finalValue = state.gap;
            if (finalValue.length() == 0) {
                separator = '{' + join(partial, ",") + '}';
            } else {
                String separator2 = ",\n" + state.indent;
                String properties = join(partial, separator2);
                separator = "{\n" + state.indent + properties + '\n' + stepback + '}';
            }
        }
        state.stack.pop();
        state.indent = stepback;
        return separator;
    }

    private static String ja(Scriptable value, StringifyState state) {
        String separator;
        Object strP;
        Object trackValue = value;
        Object unwrapped = null;
        if (value instanceof Wrapper) {
            Object unwrap = ((Wrapper) value).unwrap();
            unwrapped = unwrap;
            trackValue = unwrap;
        }
        if (state.stack.search(trackValue) != -1) {
            throw ScriptRuntime.typeErrorById("msg.cyclic.value", trackValue.getClass().getName());
        }
        state.stack.push(trackValue);
        String stepback = state.indent;
        state.indent += state.gap;
        Collection<Object> partial = new LinkedList<>();
        if (unwrapped != null) {
            Object[] elements = null;
            if (unwrapped.getClass().isArray()) {
                int length = Array.getLength(unwrapped);
                elements = new Object[length];
                for (int i = 0; i < length; i++) {
                    elements[i] = Context.javaToJS(Array.get(unwrapped, i), state.scope, state.cx);
                }
            } else if (unwrapped instanceof Collection) {
                Collection<?> collection = (Collection) unwrapped;
                elements = new Object[collection.size()];
                int i2 = 0;
                for (Object o : collection) {
                    elements[i2] = Context.javaToJS(o, state.scope, state.cx);
                    i2++;
                }
            }
            if (elements != null) {
                value = state.cx.newArray(state.scope, elements);
            }
        }
        long len = ((NativeArray) value).getLength();
        for (long index = 0; index < len; index++) {
            if (index > 2147483647L) {
                strP = str(Long.toString(index), value, state);
            } else {
                strP = str(Integer.valueOf((int) index), value, state);
            }
            if (strP == Undefined.instance) {
                partial.add("null");
            } else {
                partial.add(strP);
            }
        }
        if (partial.isEmpty()) {
            separator = "[]";
        } else {
            String finalValue = state.gap;
            if (finalValue.length() == 0) {
                separator = '[' + join(partial, ",") + ']';
            } else {
                String separator2 = ",\n" + state.indent;
                String properties = join(partial, separator2);
                separator = "[\n" + state.indent + properties + '\n' + stepback + ']';
            }
        }
        state.stack.pop();
        state.indent = stepback;
        return separator;
    }

    private static String quote(String string) {
        StringBuilder product = new StringBuilder(string.length() + 2);
        product.append('\"');
        int length = string.length();
        for (int i = 0; i < length; i++) {
            char c = string.charAt(i);
            switch (c) {
                case '\b':
                    product.append("\\b");
                    break;
                case '\t':
                    product.append("\\t");
                    break;
                case '\n':
                    product.append("\\n");
                    break;
                case '\f':
                    product.append("\\f");
                    break;
                case '\r':
                    product.append("\\r");
                    break;
                case '\"':
                    product.append("\\\"");
                    break;
                case '\\':
                    product.append("\\\\");
                    break;
                default:
                    if (c < ' ') {
                        product.append("\\u");
                        String hex = String.format("%04x", Integer.valueOf(c));
                        product.append(hex);
                        break;
                    } else {
                        product.append(c);
                        break;
                    }
            }
        }
        product.append('\"');
        return product.toString();
    }

    private static Object javaToJSON(Object value, StringifyState state) {
        Object value2 = Context.javaToJS(state.cx.getJavaToJSONConverter().apply(value), state.scope, state.cx);
        ScriptableObject wrapper = new NativeObject();
        wrapper.setParentScope(state.scope);
        wrapper.setPrototype(ScriptableObject.getObjectPrototype(state.scope));
        wrapper.defineProperty("", value2, 0);
        return str("", wrapper, state);
    }

    private static boolean isObjectArrayLike(Object o) {
        if (o instanceof NativeArray) {
            return true;
        }
        if (!(o instanceof NativeJavaObject)) {
            return false;
        }
        Object unwrapped = ((NativeJavaObject) o).unwrap();
        return (unwrapped instanceof Collection) || unwrapped.getClass().isArray();
    }
}
