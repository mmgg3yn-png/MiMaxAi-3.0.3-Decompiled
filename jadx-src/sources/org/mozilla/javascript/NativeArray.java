package org.mozilla.javascript;

import java.io.Serializable;
import java.lang.reflect.Array;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.regexp.NativeRegExp;
import org.mozilla.javascript.xml.XMLObject;

/* loaded from: classes.dex */
public class NativeArray extends IdScriptableObject implements List {
    private static final int ConstructorId_concat = -13;
    private static final int ConstructorId_every = -17;
    private static final int ConstructorId_filter = -18;
    private static final int ConstructorId_find = -22;
    private static final int ConstructorId_findIndex = -23;
    private static final int ConstructorId_forEach = -19;
    private static final int ConstructorId_from = -28;
    private static final int ConstructorId_indexOf = -15;
    private static final int ConstructorId_isArray = -26;
    private static final int ConstructorId_join = -5;
    private static final int ConstructorId_lastIndexOf = -16;
    private static final int ConstructorId_map = -20;
    private static final int ConstructorId_of = -27;
    private static final int ConstructorId_pop = -9;
    private static final int ConstructorId_push = -8;
    private static final int ConstructorId_reduce = -24;
    private static final int ConstructorId_reduceRight = -25;
    private static final int ConstructorId_reverse = -6;
    private static final int ConstructorId_shift = -10;
    private static final int ConstructorId_slice = -14;
    private static final int ConstructorId_some = -21;
    private static final int ConstructorId_sort = -7;
    private static final int ConstructorId_splice = -12;
    private static final int ConstructorId_unshift = -11;
    private static final int DEFAULT_INITIAL_CAPACITY = 10;
    private static final double GROW_FACTOR = 1.5d;
    private static final int Id_at = 32;
    private static final int Id_concat = 13;
    private static final int Id_constructor = 1;
    private static final int Id_copyWithin = 31;
    private static final int Id_entries = 29;
    private static final int Id_every = 17;
    private static final int Id_fill = 26;
    private static final int Id_filter = 18;
    private static final int Id_find = 22;
    private static final int Id_findIndex = 23;
    private static final int Id_flat = 33;
    private static final int Id_flatMap = 34;
    private static final int Id_forEach = 19;
    private static final int Id_includes = 30;
    private static final int Id_indexOf = 15;
    private static final int Id_join = 5;
    private static final int Id_keys = 27;
    private static final int Id_lastIndexOf = 16;
    private static final int Id_length = 1;
    private static final int Id_map = 20;
    private static final int Id_pop = 9;
    private static final int Id_push = 8;
    private static final int Id_reduce = 24;
    private static final int Id_reduceRight = 25;
    private static final int Id_reverse = 6;
    private static final int Id_shift = 10;
    private static final int Id_slice = 14;
    private static final int Id_some = 21;
    private static final int Id_sort = 7;
    private static final int Id_splice = 12;
    private static final int Id_toLocaleString = 3;
    private static final int Id_toSource = 4;
    private static final int Id_toString = 2;
    private static final int Id_unshift = 11;
    private static final int Id_values = 28;
    private static final int MAX_INSTANCE_ID = 1;
    private static final int MAX_PRE_GROW_SIZE = 1431655764;
    private static final int MAX_PROTOTYPE_ID = 34;
    private static final long serialVersionUID = 7331366857676127338L;
    private Object[] dense;
    private boolean denseOnly;
    private long length;
    private int lengthAttr;
    private transient int modCount;
    private static final Object ARRAY_TAG = "Array";
    private static final Long NEGATIVE_ONE = -1L;
    private static final Comparator<Object> STRING_COMPARATOR = new StringLikeComparator();
    private static final Comparator<Object> DEFAULT_COMPARATOR = new ElementComparator();
    private static int maximumInitialCapacity = 10000;

    static void init(Context cx, Scriptable scope, boolean sealed) {
        NativeArray obj = new NativeArray(0L);
        IdFunctionObject constructor = obj.exportAsJSClass(34, scope, sealed);
        ScriptRuntimeES6.addSymbolSpecies(cx, scope, constructor);
    }

    static int getMaximumInitialCapacity() {
        return maximumInitialCapacity;
    }

    static void setMaximumInitialCapacity(int maximumInitialCapacity2) {
        maximumInitialCapacity = maximumInitialCapacity2;
    }

    public NativeArray(long lengthArg) {
        this.lengthAttr = 6;
        this.denseOnly = lengthArg <= ((long) maximumInitialCapacity);
        if (this.denseOnly) {
            int intLength = (int) lengthArg;
            this.dense = new Object[intLength < 10 ? 10 : intLength];
            Arrays.fill(this.dense, Scriptable.NOT_FOUND);
        }
        this.length = lengthArg;
    }

    public NativeArray(Object[] array) {
        this.lengthAttr = 6;
        this.denseOnly = true;
        this.dense = array;
        this.length = array.length;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Array";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int getMaxInstanceId() {
        return 1;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdAttributes(int id, int attr) {
        if (id == 1) {
            this.lengthAttr = attr;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findInstanceIdInfo(String s) {
        if (s.equals("length")) {
            return instanceIdInfo(this.lengthAttr, 1);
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
            return ScriptRuntime.wrapNumber(this.length);
        }
        return super.getInstanceIdValue(id);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdValue(int id, Object value) {
        if (id == 1) {
            setLength(value);
        } else {
            super.setInstanceIdValue(id, value);
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_join, "join", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_reverse, "reverse", 0);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_sort, "sort", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_push, "push", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_pop, "pop", 0);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_shift, "shift", 0);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_unshift, "unshift", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_splice, "splice", 2);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_concat, "concat", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_slice, "slice", 2);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_indexOf, "indexOf", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_lastIndexOf, "lastIndexOf", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_every, "every", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_filter, "filter", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_forEach, "forEach", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_map, "map", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_some, "some", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_find, "find", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_findIndex, "findIndex", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_reduce, "reduce", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_reduceRight, "reduceRight", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_isArray, "isArray", 1);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_of, "of", 0);
        addIdFunctionProperty(ctor, ARRAY_TAG, ConstructorId_from, "from", 1);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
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
                arity = 1;
                s = "join";
                break;
            case 6:
                arity = 0;
                s = "reverse";
                break;
            case 7:
                arity = 1;
                s = "sort";
                break;
            case 8:
                arity = 1;
                s = "push";
                break;
            case 9:
                arity = 0;
                s = "pop";
                break;
            case 10:
                arity = 0;
                s = "shift";
                break;
            case 11:
                arity = 1;
                s = "unshift";
                break;
            case 12:
                arity = 2;
                s = "splice";
                break;
            case 13:
                arity = 1;
                s = "concat";
                break;
            case 14:
                arity = 2;
                s = "slice";
                break;
            case 15:
                arity = 1;
                s = "indexOf";
                break;
            case 16:
                arity = 1;
                s = "lastIndexOf";
                break;
            case 17:
                arity = 1;
                s = "every";
                break;
            case 18:
                arity = 1;
                s = "filter";
                break;
            case 19:
                arity = 1;
                s = "forEach";
                break;
            case 20:
                arity = 1;
                s = "map";
                break;
            case 21:
                arity = 1;
                s = "some";
                break;
            case 22:
                arity = 1;
                s = "find";
                break;
            case 23:
                arity = 1;
                s = "findIndex";
                break;
            case 24:
                arity = 1;
                s = "reduce";
                break;
            case 25:
                arity = 1;
                s = "reduceRight";
                break;
            case 26:
                arity = 1;
                s = "fill";
                break;
            case 27:
                arity = 0;
                s = "keys";
                break;
            case 28:
                arity = 0;
                s = "values";
                break;
            case 29:
                arity = 0;
                s = "entries";
                break;
            case 30:
                arity = 1;
                s = "includes";
                break;
            case 31:
                arity = 2;
                s = "copyWithin";
                break;
            case 32:
                arity = 1;
                s = "at";
                break;
            case 33:
                arity = 0;
                s = "flat";
                break;
            case 34:
                arity = 1;
                s = "flatMap";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(ARRAY_TAG, id, s, (String) null, arity);
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Failed to find switch 'out' block (already processed)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.calcSwitchOut(SwitchRegionMaker.java:202)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:61)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeEndlessLoop(LoopRegionMaker.java:281)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:64)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:100)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public java.lang.Object execIdCall(org.mozilla.javascript.IdFunctionObject r6, org.mozilla.javascript.Context r7, org.mozilla.javascript.Scriptable r8, org.mozilla.javascript.Scriptable r9, java.lang.Object[] r10) {
        /*
            Method dump skipped, instructions count: 404
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeArray.execIdCall(org.mozilla.javascript.IdFunctionObject, org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, org.mozilla.javascript.Scriptable, java.lang.Object[]):java.lang.Object");
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public void setPrototype(Scriptable p) {
        super.setPrototype(p);
        if (!(p instanceof NativeArray)) {
            setDenseOnly(false);
        }
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public Object get(int index, Scriptable start) {
        return (this.denseOnly || !isGetterOrSetter(null, index, false)) ? (this.dense == null || index < 0 || index >= this.dense.length) ? super.get(index, start) : this.dense[index] : super.get(index, start);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public boolean has(int index, Scriptable start) {
        if (!this.denseOnly && isGetterOrSetter(null, index, false)) {
            return super.has(index, start);
        }
        if (this.dense == null || index < 0 || index >= this.dense.length) {
            return super.has(index, start);
        }
        return this.dense[index] != NOT_FOUND;
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.SymbolScriptable
    public boolean has(Symbol key, Scriptable start) {
        if (SymbolKey.ITERATOR.equals(key)) {
            return super.has("values", start);
        }
        return super.has(key, start);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.SymbolScriptable
    public Object get(Symbol key, Scriptable start) {
        if (SymbolKey.ITERATOR.equals(key)) {
            return super.get("values", start);
        }
        return super.get(key, start);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.SymbolScriptable
    public void put(Symbol key, Scriptable start, Object value) {
        if (SymbolKey.ITERATOR.equals(key)) {
            super.put("values", start, value);
        }
        super.put(key, start, value);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.SymbolScriptable
    public void delete(Symbol key) {
        if (SymbolKey.ITERATOR.equals(key)) {
            super.delete("values");
        }
        super.delete(key);
    }

    private static long toArrayIndex(Object id) {
        if (id instanceof String) {
            return toArrayIndex((String) id);
        }
        if (id instanceof Number) {
            return toArrayIndex(((Number) id).doubleValue());
        }
        return -1L;
    }

    private static long toArrayIndex(String id) {
        long index = toArrayIndex(ScriptRuntime.toNumber(id));
        if (Long.toString(index).equals(id)) {
            return index;
        }
        return -1L;
    }

    private static long toArrayIndex(double d) {
        if (!Double.isNaN(d)) {
            long index = ScriptRuntime.toUint32(d);
            if (index == d && index != 4294967295L) {
                return index;
            }
            return -1L;
        }
        return -1L;
    }

    private static int toDenseIndex(Object id) {
        long index = toArrayIndex(id);
        if (0 > index || index >= 2147483647L) {
            return -1;
        }
        return (int) index;
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public void put(String id, Scriptable start, Object value) {
        super.put(id, start, value);
        if (start == this) {
            long index = toArrayIndex(id);
            if (index >= this.length) {
                this.length = 1 + index;
                this.modCount++;
                this.denseOnly = false;
            }
        }
    }

    private boolean ensureCapacity(int capacity) {
        if (capacity > this.dense.length) {
            if (capacity > MAX_PRE_GROW_SIZE) {
                this.denseOnly = false;
                return false;
            }
            Object[] newDense = new Object[Math.max(capacity, (int) (this.dense.length * GROW_FACTOR))];
            System.arraycopy(this.dense, 0, newDense, 0, this.dense.length);
            Arrays.fill(newDense, this.dense.length, newDense.length, Scriptable.NOT_FOUND);
            this.dense = newDense;
            return true;
        }
        return true;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public void put(int index, Scriptable start, Object value) {
        if (start == this && !isSealed() && this.dense != null && index >= 0 && (this.denseOnly || !isGetterOrSetter(null, index, true))) {
            if (!isExtensible() && this.length <= index) {
                return;
            }
            if (index < this.dense.length) {
                this.dense[index] = value;
                if (this.length <= index) {
                    this.length = index + 1;
                    this.modCount++;
                    return;
                }
                return;
            }
            if (this.denseOnly && index < this.dense.length * GROW_FACTOR && ensureCapacity(index + 1)) {
                this.dense[index] = value;
                this.length = index + 1;
                this.modCount++;
                return;
            }
            this.denseOnly = false;
        }
        super.put(index, start, value);
        if (start == this && (this.lengthAttr & 1) == 0 && this.length <= index) {
            this.length = index + 1;
            this.modCount++;
        }
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public void delete(int index) {
        if (this.dense != null && index >= 0 && index < this.dense.length && !isSealed() && (this.denseOnly || !isGetterOrSetter(null, index, true))) {
            this.dense[index] = NOT_FOUND;
        } else {
            super.delete(index);
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject
    public Object[] getIds(boolean nonEnumerable, boolean getSymbols) {
        Object[] superIds = super.getIds(nonEnumerable, getSymbols);
        if (this.dense == null) {
            return superIds;
        }
        int N = this.dense.length;
        long currentLength = this.length;
        if (N > currentLength) {
            N = (int) currentLength;
        }
        if (N == 0) {
            return superIds;
        }
        int superLength = superIds.length;
        Object[] ids = new Object[N + superLength];
        int presentCount = 0;
        for (int i = 0; i != N; i++) {
            if (this.dense[i] != NOT_FOUND) {
                ids[presentCount] = Integer.valueOf(i);
                presentCount++;
            }
        }
        if (presentCount != N) {
            Object[] tmp = new Object[presentCount + superLength];
            System.arraycopy(ids, 0, tmp, 0, presentCount);
            ids = tmp;
        }
        System.arraycopy(superIds, 0, ids, presentCount, superLength);
        return ids;
    }

    public List<Integer> getIndexIds() {
        Object[] ids = getIds();
        List<Integer> indices = new ArrayList<>(ids.length);
        for (Object id : ids) {
            int int32Id = ScriptRuntime.toInt32(id);
            if (int32Id >= 0 && ScriptRuntime.toString(int32Id).equals(ScriptRuntime.toString(id))) {
                indices.add(Integer.valueOf(int32Id));
            }
        }
        return indices;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public Object getDefaultValue(Class<?> hint) {
        if (hint == ScriptRuntime.NumberClass) {
            Context cx = Context.getContext();
            if (cx.getLanguageVersion() == 120) {
                return Long.valueOf(this.length);
            }
        }
        return super.getDefaultValue(hint);
    }

    private ScriptableObject defaultIndexPropertyDescriptor(Object value) {
        Scriptable scope = getParentScope();
        if (scope == null) {
            scope = this;
        }
        ScriptableObject desc = new NativeObject();
        ScriptRuntime.setBuiltinProtoAndParent(desc, scope, TopLevel.Builtins.Object);
        desc.defineProperty(ES6Iterator.VALUE_PROPERTY, value, 0);
        desc.defineProperty("writable", Boolean.TRUE, 0);
        desc.defineProperty("enumerable", Boolean.TRUE, 0);
        desc.defineProperty("configurable", Boolean.TRUE, 0);
        return desc;
    }

    @Override // org.mozilla.javascript.ScriptableObject
    public int getAttributes(int index) {
        if (this.dense != null && index >= 0 && index < this.dense.length && this.dense[index] != NOT_FOUND) {
            return 0;
        }
        return super.getAttributes(index);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject
    protected ScriptableObject getOwnPropertyDescriptor(Context cx, Object id) {
        int index;
        if (this.dense != null && (index = toDenseIndex(id)) >= 0 && index < this.dense.length && this.dense[index] != NOT_FOUND) {
            Object value = this.dense[index];
            return defaultIndexPropertyDescriptor(value);
        }
        return super.getOwnPropertyDescriptor(cx, id);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.ScriptableObject
    protected void defineOwnProperty(Context cx, Object id, ScriptableObject desc, boolean checkValid) {
        long index = toArrayIndex(id);
        if (index >= this.length) {
            this.length = 1 + index;
            this.modCount++;
        }
        if (index != -1 && this.dense != null) {
            Object[] values = this.dense;
            this.dense = null;
            this.denseOnly = false;
            for (int i = 0; i < values.length; i++) {
                if (values[i] != NOT_FOUND) {
                    if (!isExtensible()) {
                        setAttributes(i, 0);
                    }
                    put(i, this, values[i]);
                }
            }
        }
        super.defineOwnProperty(cx, id, desc, checkValid);
        if ("length".equals(id)) {
            this.lengthAttr = getAttributes("length");
        }
    }

    private static Object jsConstructor(Context cx, Scriptable scope, Object[] args) {
        if (args.length == 0) {
            return new NativeArray(0L);
        }
        if (cx.getLanguageVersion() == 120) {
            return new NativeArray(args);
        }
        Object arg0 = args[0];
        if (args.length > 1 || !(arg0 instanceof Number)) {
            return new NativeArray(args);
        }
        long len = ScriptRuntime.toUint32(arg0);
        if (len != ((Number) arg0).doubleValue()) {
            String msg = ScriptRuntime.getMessageById("msg.arraylength.bad", new Object[0]);
            throw ScriptRuntime.rangeError(msg);
        }
        return new NativeArray(len);
    }

    private static Scriptable callConstructorOrCreateArray(Context cx, Scriptable scope, Scriptable arg, long length, boolean lengthAlways) {
        Scriptable result = null;
        if (arg instanceof Function) {
            try {
                Object[] args = (lengthAlways || length > 0) ? new Object[]{Long.valueOf(length)} : ScriptRuntime.emptyArgs;
                result = ((Function) arg).construct(cx, scope, args);
            } catch (EcmaError ee) {
                if (!"TypeError".equals(ee.getName())) {
                    throw ee;
                }
            }
        }
        if (result == null) {
            return cx.newArray(scope, length > 2147483647L ? 0 : (int) length);
        }
        return result;
    }

    private static Object js_from(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable thisArg;
        Function mapFn;
        Scriptable items = ScriptRuntime.toObject(scope, args.length >= 1 ? args[0] : Undefined.instance);
        Object mapArg = args.length >= 2 ? args[1] : Undefined.instance;
        Scriptable thisArg2 = Undefined.SCRIPTABLE_UNDEFINED;
        boolean mapping = true ^ Undefined.isUndefined(mapArg);
        if (!mapping) {
            thisArg = thisArg2;
            mapFn = null;
        } else {
            if (!(mapArg instanceof Function)) {
                throw ScriptRuntime.typeErrorById("msg.map.function.not", new Object[0]);
            }
            Function mapFn2 = (Function) mapArg;
            if (args.length < 3) {
                thisArg = thisArg2;
                mapFn = mapFn2;
            } else {
                thisArg = ensureScriptable(args[2]);
                mapFn = mapFn2;
            }
        }
        Object iteratorProp = ScriptableObject.getProperty(items, SymbolKey.ITERATOR);
        if (!(items instanceof NativeArray) && iteratorProp != Scriptable.NOT_FOUND && !Undefined.isUndefined(iteratorProp)) {
            Object iterator = ScriptRuntime.callIterator(items, cx, scope);
            if (!Undefined.isUndefined(iterator)) {
                Scriptable result = callConstructorOrCreateArray(cx, scope, thisObj, 0L, false);
                long k = 0;
                IteratorLikeIterable it = new IteratorLikeIterable(cx, scope, iterator);
                try {
                    Iterator<Object> it2 = it.iterator();
                    while (it2.hasNext()) {
                        Object temp = it2.next();
                        if (mapping) {
                            temp = mapFn.call(cx, scope, thisArg, new Object[]{temp, Long.valueOf(k)});
                        }
                        defineElem(cx, result, k, temp);
                        k++;
                    }
                    it.close();
                    setLengthProperty(cx, result, k);
                    return result;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        try {
                            it.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                            throw th2;
                        }
                    }
                }
            }
        }
        long length = getLengthProperty(cx, items);
        long length2 = length;
        Scriptable result2 = callConstructorOrCreateArray(cx, scope, thisObj, length, true);
        long k2 = 0;
        while (true) {
            long length3 = length2;
            if (k2 < length3) {
                Object temp2 = getElem(cx, items, k2);
                if (mapping) {
                    temp2 = mapFn.call(cx, scope, thisArg, new Object[]{temp2, Long.valueOf(k2)});
                }
                defineElem(cx, result2, k2, temp2);
                k2++;
                length2 = length3;
            } else {
                setLengthProperty(cx, result2, length3);
                return result2;
            }
        }
    }

    private static Object js_of(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable result = callConstructorOrCreateArray(cx, scope, thisObj, args.length, true);
        if (cx.getLanguageVersion() >= 200 && (result instanceof ScriptableObject)) {
            ScriptableObject buildDataDescriptor = ScriptableObject.buildDataDescriptor(result, null, 0);
            for (int i = 0; i < args.length; i++) {
                buildDataDescriptor.put(ES6Iterator.VALUE_PROPERTY, buildDataDescriptor, args[i]);
                ((ScriptableObject) result).defineOwnProperty(cx, Integer.valueOf(i), buildDataDescriptor);
            }
        } else {
            for (int i2 = 0; i2 < args.length; i2++) {
                defineElem(cx, result, i2, args[i2]);
            }
        }
        int i3 = args.length;
        setLengthProperty(cx, result, i3);
        return result;
    }

    public long getLength() {
        return this.length;
    }

    @Deprecated
    public long jsGet_length() {
        return getLength();
    }

    void setDenseOnly(boolean denseOnly) {
        if (denseOnly && !this.denseOnly) {
            throw new IllegalArgumentException();
        }
        this.denseOnly = denseOnly;
    }

    private void setLength(Object val) {
        if ((this.lengthAttr & 1) != 0) {
            return;
        }
        double d = ScriptRuntime.toNumber(val);
        long longVal = ScriptRuntime.toUint32(d);
        if (longVal != d) {
            String msg = ScriptRuntime.getMessageById("msg.arraylength.bad", new Object[0]);
            throw ScriptRuntime.rangeError(msg);
        }
        if (this.denseOnly) {
            if (longVal < this.length) {
                Arrays.fill(this.dense, (int) longVal, this.dense.length, NOT_FOUND);
                this.length = longVal;
                this.modCount++;
                return;
            } else {
                if (longVal < 1431655764 && longVal < this.length * GROW_FACTOR && ensureCapacity((int) longVal)) {
                    this.length = longVal;
                    this.modCount++;
                    return;
                }
                this.denseOnly = false;
            }
        }
        if (longVal < this.length) {
            if (this.length - longVal > 4096) {
                Object[] e = getIds();
                for (Object id : e) {
                    if (id instanceof String) {
                        String strId = (String) id;
                        if (toArrayIndex(strId) >= longVal) {
                            delete(strId);
                        }
                    } else {
                        int index = ((Integer) id).intValue();
                        if (index >= longVal) {
                            delete(index);
                        }
                    }
                }
            } else {
                for (long i = longVal; i < this.length; i++) {
                    deleteElem(this, i);
                }
            }
        }
        this.length = longVal;
        this.modCount++;
    }

    static long getLengthProperty(Context cx, Scriptable obj) {
        if (obj instanceof NativeString) {
            return ((NativeString) obj).getLength();
        }
        if (obj instanceof NativeArray) {
            return ((NativeArray) obj).getLength();
        }
        if (obj instanceof XMLObject) {
            Callable lengthFunc = (Callable) obj.get("length", obj);
            return ((Number) lengthFunc.call(cx, obj, obj, ScriptRuntime.emptyArgs)).longValue();
        }
        Object len = ScriptableObject.getProperty(obj, "length");
        if (len == Scriptable.NOT_FOUND) {
            return 0L;
        }
        double doubleLen = ScriptRuntime.toNumber(len);
        if (doubleLen > 9.007199254740991E15d) {
            return 9007199254740991L;
        }
        if (doubleLen < 0.0d) {
            return 0L;
        }
        return (long) doubleLen;
    }

    private static Object setLengthProperty(Context cx, Scriptable target, long length) {
        Object len = ScriptRuntime.wrapNumber(length);
        ScriptableObject.putProperty(target, "length", len);
        return len;
    }

    private static void deleteElem(Scriptable target, long index) {
        int i = (int) index;
        if (i == index) {
            target.delete(i);
        } else {
            target.delete(Long.toString(index));
        }
    }

    private static Object getElem(Context cx, Scriptable target, long index) {
        Object elem = getRawElem(target, index);
        return elem != Scriptable.NOT_FOUND ? elem : Undefined.instance;
    }

    private static Object getRawElem(Scriptable target, long index) {
        if (index > 2147483647L) {
            return ScriptableObject.getProperty(target, Long.toString(index));
        }
        return ScriptableObject.getProperty(target, (int) index);
    }

    private static void defineElem(Context cx, Scriptable target, long index, Object value) {
        if (index > 2147483647L) {
            String id = Long.toString(index);
            target.put(id, target, value);
        } else {
            target.put((int) index, target, value);
        }
    }

    private static void defineElemOrThrow(Context cx, Scriptable target, long index, Object value) {
        if (index > 9.007199254740991E15d) {
            throw ScriptRuntime.typeErrorById("msg.arraylength.too.big", String.valueOf(index));
        }
        defineElem(cx, target, index, value);
    }

    private static void setElem(Context cx, Scriptable target, long index, Object value) {
        if (index > 2147483647L) {
            String id = Long.toString(index);
            ScriptableObject.putProperty(target, id, value);
        } else {
            ScriptableObject.putProperty(target, (int) index, value);
        }
    }

    private static void setRawElem(Context cx, Scriptable target, long index, Object value) {
        if (value == NOT_FOUND) {
            deleteElem(target, index);
        } else {
            setElem(cx, target, index, value);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x005f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String toStringHelper(org.mozilla.javascript.Context r17, org.mozilla.javascript.Scriptable r18, org.mozilla.javascript.Scriptable r19, boolean r20, boolean r21) {
        /*
            Method dump skipped, instructions count: 238
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeArray.toStringHelper(org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, org.mozilla.javascript.Scriptable, boolean, boolean):java.lang.String");
    }

    private static Function getCallbackArg(Context cx, Object callbackArg) {
        if (!(callbackArg instanceof Function)) {
            throw ScriptRuntime.notFunctionError(callbackArg);
        }
        if (cx.getLanguageVersion() >= 200 && (callbackArg instanceof NativeRegExp)) {
            throw ScriptRuntime.notFunctionError(callbackArg);
        }
        Function f = (Function) callbackArg;
        return f;
    }

    private static String js_join(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        String separator;
        Object temp;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long llength = getLengthProperty(cx, o);
        int length = (int) llength;
        if (llength != length) {
            throw Context.reportRuntimeErrorById("msg.arraylength.too.big", String.valueOf(llength));
        }
        if (args.length < 1 || args[0] == Undefined.instance) {
            separator = ",";
        } else {
            separator = ScriptRuntime.toString(args[0]);
        }
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < length; i++) {
                    if (i != 0) {
                        sb.append(separator);
                    }
                    if (i < na.dense.length && (temp = na.dense[i]) != null && temp != Undefined.instance && temp != Scriptable.NOT_FOUND) {
                        sb.append(ScriptRuntime.toString(temp));
                    }
                }
                return sb.toString();
            }
        }
        if (length == 0) {
            return "";
        }
        String[] buf = new String[length];
        int total_size = 0;
        for (int i2 = 0; i2 != length; i2++) {
            Object temp2 = getElem(cx, o, i2);
            if (temp2 != null && temp2 != Undefined.instance) {
                String str = ScriptRuntime.toString(temp2);
                total_size += str.length();
                buf[i2] = str;
            }
        }
        int i3 = length - 1;
        StringBuilder sb2 = new StringBuilder(total_size + (i3 * separator.length()));
        for (int i4 = 0; i4 != length; i4++) {
            if (i4 != 0) {
                sb2.append(separator);
            }
            String str2 = buf[i4];
            if (str2 != null) {
                sb2.append(str2);
            }
        }
        return sb2.toString();
    }

    private static Scriptable js_reverse(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                int i = 0;
                for (int j = ((int) na.length) - 1; i < j; j--) {
                    Object temp = na.dense[i];
                    na.dense[i] = na.dense[j];
                    na.dense[j] = temp;
                    i++;
                }
                return o;
            }
        }
        long len = getLengthProperty(cx, o);
        long half = len / 2;
        for (long i2 = 0; i2 < half; i2++) {
            long j2 = (len - i2) - 1;
            Object temp1 = getRawElem(o, i2);
            Object temp2 = getRawElem(o, j2);
            setRawElem(cx, o, i2, temp2);
            setRawElem(cx, o, j2, temp1);
        }
        return o;
    }

    private static Scriptable js_sort(final Context cx, final Scriptable scope, Scriptable thisObj, Object[] args) {
        Comparator<Object> comparator;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (args.length > 0 && Undefined.instance != args[0]) {
            final Callable jsCompareFunction = ScriptRuntime.getValueFunctionAndThis(args[0], cx);
            final Scriptable funThis = ScriptRuntime.lastStoredScriptable(cx);
            final Object[] cmpBuf = new Object[2];
            comparator = new ElementComparator(new Comparator<Object>() { // from class: org.mozilla.javascript.NativeArray.1
                @Override // java.util.Comparator
                public int compare(Object x, Object y) {
                    cmpBuf[0] = x;
                    cmpBuf[1] = y;
                    Object ret = jsCompareFunction.call(cx, scope, funThis, cmpBuf);
                    double d = ScriptRuntime.toNumber(ret);
                    int cmp = Double.compare(d, 0.0d);
                    if (cmp < 0) {
                        return -1;
                    }
                    return cmp > 0 ? 1 : 0;
                }
            });
        } else {
            comparator = DEFAULT_COMPARATOR;
        }
        long llength = getLengthProperty(cx, o);
        int length = (int) llength;
        if (llength != length) {
            throw Context.reportRuntimeErrorById("msg.arraylength.too.big", String.valueOf(llength));
        }
        Object[] working = new Object[length];
        for (int i = 0; i != length; i++) {
            working[i] = getRawElem(o, i);
        }
        Sorting.get().hybridSort(working, comparator);
        for (int i2 = 0; i2 < length; i2++) {
            setRawElem(cx, o, i2, working[i2]);
        }
        return o;
    }

    private static Object js_push(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly && na.ensureCapacity(((int) na.length) + args.length)) {
                for (Object arg : args) {
                    Object[] objArr = na.dense;
                    long j = na.length;
                    na.length = 1 + j;
                    objArr[(int) j] = arg;
                    na.modCount++;
                }
                return ScriptRuntime.wrapNumber(na.length);
            }
        }
        long length = getLengthProperty(cx, o);
        for (int i = 0; i < args.length; i++) {
            setElem(cx, o, i + length, args[i]);
        }
        int i2 = args.length;
        Object lengthObj = setLengthProperty(cx, o, length + i2);
        if (cx.getLanguageVersion() == 120) {
            return args.length == 0 ? Undefined.instance : args[args.length - 1];
        }
        return lengthObj;
    }

    private static Object js_pop(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object result;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly && na.length > 0) {
                na.length--;
                na.modCount++;
                Object result2 = na.dense[(int) na.length];
                na.dense[(int) na.length] = NOT_FOUND;
                return result2;
            }
        }
        long length = getLengthProperty(cx, o);
        if (length > 0) {
            length--;
            result = getElem(cx, o, length);
            deleteElem(o, length);
        } else {
            result = Undefined.instance;
        }
        setLengthProperty(cx, o, length);
        return result;
    }

    private static Object js_shift(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object result;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly && na.length > 0) {
                na.length--;
                na.modCount++;
                Object result2 = na.dense[0];
                System.arraycopy(na.dense, 1, na.dense, 0, (int) na.length);
                na.dense[(int) na.length] = NOT_FOUND;
                return result2 == NOT_FOUND ? Undefined.instance : result2;
            }
        }
        long length = getLengthProperty(cx, o);
        if (length > 0) {
            length--;
            result = getElem(cx, o, 0L);
            if (length > 0) {
                for (long i = 1; i <= length; i++) {
                    Object temp = getRawElem(o, i);
                    setRawElem(cx, o, i - 1, temp);
                }
            }
            deleteElem(o, length);
        } else {
            result = Undefined.instance;
        }
        setLengthProperty(cx, o, length);
        return result;
    }

    private static Object js_unshift(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly && na.ensureCapacity(((int) na.length) + args.length)) {
                System.arraycopy(na.dense, 0, na.dense, args.length, (int) na.length);
                System.arraycopy(args, 0, na.dense, 0, args.length);
                na.length += args.length;
                na.modCount++;
                return ScriptRuntime.wrapNumber(na.length);
            }
        }
        long length = getLengthProperty(cx, o);
        int argc = args.length;
        if (argc > 0) {
            if (argc + length > 9.007199254740991E15d) {
                throw ScriptRuntime.typeErrorById("msg.arraylength.too.big", Long.valueOf(argc + length));
            }
            if (length > 0) {
                for (long last = length - 1; last >= 0; last--) {
                    Object temp = getRawElem(o, last);
                    setRawElem(cx, o, argc + last, temp);
                }
            }
            for (int i = 0; i < args.length; i++) {
                setElem(cx, o, i, args[i]);
            }
        }
        return setLengthProperty(cx, o, length + argc);
    }

    private static Object js_splice(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long actualDeleteCount;
        long actualDeleteCount2;
        NativeArray na;
        Scriptable o;
        Object result;
        Object result2;
        int argc;
        Object[] objArr;
        long delta;
        long length;
        long begin;
        Scriptable o2;
        long length2;
        Scriptable o3;
        NativeArray na2;
        Scriptable o4 = ScriptRuntime.toObject(cx, scope, thisObj);
        NativeArray na3 = null;
        boolean denseMode = false;
        if (o4 instanceof NativeArray) {
            na3 = (NativeArray) o4;
            denseMode = na3.denseOnly;
        }
        Scriptable scope2 = getTopLevelScope(scope);
        int argc2 = args.length;
        if (argc2 == 0) {
            return cx.newArray(scope2, 0);
        }
        long length3 = getLengthProperty(cx, o4);
        long begin2 = toSliceIndex(ScriptRuntime.toInteger(args[0]), length3);
        int argc3 = argc2 - 1;
        if (args.length == 1) {
            actualDeleteCount2 = length3 - begin2;
        } else {
            double dcount = ScriptRuntime.toInteger(args[1]);
            if (dcount < 0.0d) {
                actualDeleteCount = 0;
            } else if (dcount > length3 - begin2) {
                actualDeleteCount = length3 - begin2;
            } else {
                actualDeleteCount = (long) dcount;
            }
            argc3--;
            actualDeleteCount2 = actualDeleteCount;
        }
        long actualDeleteCount3 = begin2 + actualDeleteCount2;
        long delta2 = argc3 - actualDeleteCount2;
        Scriptable scope3 = scope2;
        int argc4 = argc3;
        if (length3 + delta2 > 9.007199254740991E15d) {
            throw ScriptRuntime.typeErrorById("msg.arraylength.too.big", Long.valueOf(length3 + delta2));
        }
        if (actualDeleteCount2 > 2147483647L) {
            String msg = ScriptRuntime.getMessageById("msg.arraylength.bad", new Object[0]);
            throw ScriptRuntime.rangeError(msg);
        }
        if (actualDeleteCount2 == 0) {
            na = na3;
            o = o4;
            if (cx.getLanguageVersion() != 120) {
                result = cx.newArray(scope3, 0);
            } else {
                result = Undefined.instance;
            }
        } else if (actualDeleteCount2 == 1 && cx.getLanguageVersion() == 120) {
            result = getElem(cx, o4, begin2);
            na = na3;
            o = o4;
        } else if (!denseMode) {
            Scriptable resultArray = cx.newArray(scope3, 0);
            long last = begin2;
            while (last != actualDeleteCount3) {
                Object temp = getRawElem(o4, last);
                if (temp == NOT_FOUND) {
                    o3 = o4;
                    na2 = na3;
                } else {
                    o3 = o4;
                    na2 = na3;
                    setElem(cx, resultArray, last - begin2, temp);
                }
                last++;
                o4 = o3;
                na3 = na2;
            }
            o = o4;
            na = na3;
            setLengthProperty(cx, resultArray, actualDeleteCount3 - begin2);
            result = resultArray;
        } else {
            int intLen = (int) (actualDeleteCount3 - begin2);
            Object[] copy = new Object[intLen];
            System.arraycopy(na3.dense, (int) begin2, copy, 0, intLen);
            result = cx.newArray(scope3, copy);
            o = o4;
            na = na3;
        }
        if (!denseMode || length3 + delta2 >= 2147483647L) {
            result2 = result;
            argc = argc4;
            objArr = args;
            delta = delta2;
            length = length3;
        } else {
            NativeArray na4 = na;
            if (na4.ensureCapacity((int) (length3 + delta2))) {
                Object result3 = result;
                System.arraycopy(na4.dense, (int) actualDeleteCount3, na4.dense, (int) (argc4 + begin2), (int) (length3 - actualDeleteCount3));
                if (argc4 > 0) {
                    System.arraycopy(args, 2, na4.dense, (int) begin2, argc4);
                }
                if (delta2 < 0) {
                    length2 = length3;
                    Arrays.fill(na4.dense, (int) (length3 + delta2), (int) length2, NOT_FOUND);
                } else {
                    length2 = length3;
                }
                na4.length = length2 + delta2;
                na4.modCount++;
                return result3;
            }
            result2 = result;
            delta = delta2;
            length = length3;
            argc = argc4;
            objArr = args;
        }
        if (delta > 0) {
            long last2 = length - 1;
            while (last2 >= actualDeleteCount3) {
                Scriptable o5 = o;
                Object temp2 = getRawElem(o5, last2);
                setRawElem(cx, o5, last2 + delta, temp2);
                last2--;
                scope3 = scope3;
                begin2 = begin2;
            }
            begin = begin2;
            o2 = o;
        } else {
            begin = begin2;
            o2 = o;
            if (delta < 0) {
                for (long last3 = actualDeleteCount3; last3 < length; last3++) {
                    Object temp3 = getRawElem(o2, last3);
                    setRawElem(cx, o2, last3 + delta, temp3);
                }
                for (long k = length - 1; k >= length + delta; k--) {
                    deleteElem(o2, k);
                }
            }
        }
        int argoffset = objArr.length - argc;
        for (int i = 0; i < argc; i++) {
            setElem(cx, o2, begin + i, objArr[i + argoffset]);
        }
        setLengthProperty(cx, o2, length + delta);
        return result2;
    }

    private static boolean isConcatSpreadable(Context cx, Scriptable scope, Object val) {
        Object spreadable;
        if ((val instanceof Scriptable) && (spreadable = ScriptableObject.getProperty((Scriptable) val, SymbolKey.IS_CONCAT_SPREADABLE)) != Scriptable.NOT_FOUND && !Undefined.isUndefined(spreadable)) {
            return ScriptRuntime.toBoolean(spreadable);
        }
        if (cx.getLanguageVersion() < 200) {
            Function ctor = ScriptRuntime.getExistingCtor(cx, scope, "Array");
            if (ScriptRuntime.instanceOf(val, ctor, cx)) {
                return true;
            }
        }
        return js_isArray(val);
    }

    private static long concatSpreadArg(Context cx, Scriptable result, Scriptable arg, long offset) {
        long srclen = getLengthProperty(cx, arg);
        long newlen = srclen + offset;
        if (newlen > 9.007199254740991E15d) {
            throw ScriptRuntime.typeErrorById("msg.arraylength.too.big", Long.valueOf(newlen));
        }
        if (newlen <= 2147483647L && (result instanceof NativeArray)) {
            NativeArray denseResult = (NativeArray) result;
            if (denseResult.denseOnly && (arg instanceof NativeArray)) {
                NativeArray denseArg = (NativeArray) arg;
                if (denseArg.denseOnly) {
                    denseResult.ensureCapacity((int) newlen);
                    System.arraycopy(denseArg.dense, 0, denseResult.dense, (int) offset, (int) srclen);
                    return newlen;
                }
            }
        }
        long dstpos = offset;
        long srcpos = 0;
        while (srcpos < srclen) {
            Object temp = getRawElem(arg, srcpos);
            if (temp != Scriptable.NOT_FOUND) {
                defineElem(cx, result, dstpos, temp);
            }
            srcpos++;
            dstpos++;
        }
        return newlen;
    }

    private static long doConcat(Context cx, Scriptable scope, Scriptable result, Object arg, long offset) {
        if (isConcatSpreadable(cx, scope, arg)) {
            return concatSpreadArg(cx, result, (Scriptable) arg, offset);
        }
        defineElem(cx, result, offset, arg);
        return 1 + offset;
    }

    private static Scriptable js_concat(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        Scriptable scope2 = getTopLevelScope(scope);
        Scriptable result = cx.newArray(scope2, 0);
        long length = doConcat(cx, scope2, result, o, 0L);
        long length2 = length;
        for (Object arg : args) {
            length2 = doConcat(cx, scope2, result, arg, length2);
        }
        setLengthProperty(cx, result, length2);
        return result;
    }

    private static Scriptable js_slice(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long begin;
        long end;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long len = getLengthProperty(cx, o);
        if (args.length == 0) {
            begin = 0;
            end = len;
        } else {
            begin = toSliceIndex(ScriptRuntime.toInteger(args[0]), len);
            if (args.length == 1 || args[1] == Undefined.instance) {
                end = len;
            } else {
                end = toSliceIndex(ScriptRuntime.toInteger(args[1]), len);
            }
        }
        if (end - begin <= 2147483647L) {
            Scriptable result = cx.newArray(scope, 0);
            for (long slot = begin; slot < end; slot++) {
                Object temp = getRawElem(o, slot);
                if (temp != NOT_FOUND) {
                    defineElem(cx, result, slot - begin, temp);
                }
            }
            setLengthProperty(cx, result, Math.max(0L, end - begin));
            return result;
        }
        String msg = ScriptRuntime.getMessageById("msg.arraylength.bad", new Object[0]);
        throw ScriptRuntime.rangeError(msg);
    }

    private static long toSliceIndex(double value, long length) {
        if (value < 0.0d) {
            if (length + value < 0.0d) {
                return 0L;
            }
            long result = (long) (length + value);
            return result;
        }
        if (value > length) {
            return length;
        }
        long result2 = (long) value;
        return result2;
    }

    private static Object js_indexOf(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long start;
        Object compareTo = args.length > 0 ? args[0] : Undefined.instance;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long length = getLengthProperty(cx, o);
        if (args.length < 2) {
            start = 0;
        } else {
            start = (long) ScriptRuntime.toInteger(args[1]);
            if (start < 0) {
                start += length;
                if (start < 0) {
                    start = 0;
                }
            }
            if (start > length - 1) {
                return NEGATIVE_ONE;
            }
        }
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                Scriptable proto = na.getPrototype();
                for (int i = (int) start; i < length; i++) {
                    Object val = na.dense[i];
                    if (val == NOT_FOUND && proto != null) {
                        val = ScriptableObject.getProperty(proto, i);
                    }
                    if (val != NOT_FOUND && ScriptRuntime.shallowEq(val, compareTo)) {
                        return Long.valueOf(i);
                    }
                }
                return NEGATIVE_ONE;
            }
        }
        for (long i2 = start; i2 < length; i2++) {
            Object val2 = getRawElem(o, i2);
            if (val2 != NOT_FOUND && ScriptRuntime.shallowEq(val2, compareTo)) {
                return Long.valueOf(i2);
            }
        }
        return NEGATIVE_ONE;
    }

    private static Object js_lastIndexOf(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long start;
        Object compareTo = args.length > 0 ? args[0] : Undefined.instance;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long length = getLengthProperty(cx, o);
        if (args.length >= 2) {
            start = (long) ScriptRuntime.toInteger(args[1]);
            if (start >= length) {
                start = length - 1;
            } else if (start < 0) {
                start += length;
            }
            if (start < 0) {
                return NEGATIVE_ONE;
            }
        } else {
            start = length - 1;
        }
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                Scriptable proto = na.getPrototype();
                for (int i = (int) start; i >= 0; i--) {
                    Object val = na.dense[i];
                    if (val == NOT_FOUND && proto != null) {
                        val = ScriptableObject.getProperty(proto, i);
                    }
                    if (val != NOT_FOUND && ScriptRuntime.shallowEq(val, compareTo)) {
                        return Long.valueOf(i);
                    }
                }
                return NEGATIVE_ONE;
            }
        }
        for (long i2 = start; i2 >= 0; i2--) {
            Object val2 = getRawElem(o, i2);
            if (val2 != NOT_FOUND && ScriptRuntime.shallowEq(val2, compareTo)) {
                return Long.valueOf(i2);
            }
        }
        return NEGATIVE_ONE;
    }

    private static Boolean js_includes(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long k;
        Object compareTo = args.length > 0 ? args[0] : Undefined.instance;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long len = ScriptRuntime.toLength(new Object[]{getProperty(thisObj, "length")}, 0);
        if (len == 0) {
            return Boolean.FALSE;
        }
        if (args.length < 2) {
            k = 0;
        } else {
            long k2 = (long) ScriptRuntime.toInteger(args[1]);
            if (k2 >= 0) {
                k = k2;
            } else {
                long k3 = k2 + len;
                k = k3 < 0 ? 0L : k3;
            }
            if (k > len - 1) {
                return Boolean.FALSE;
            }
        }
        if (o instanceof NativeArray) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                Scriptable proto = na.getPrototype();
                for (int i = (int) k; i < len; i++) {
                    Object elementK = na.dense[i];
                    if (elementK == NOT_FOUND && proto != null) {
                        elementK = ScriptableObject.getProperty(proto, i);
                    }
                    if (elementK == NOT_FOUND) {
                        elementK = Undefined.instance;
                    }
                    if (ScriptRuntime.sameZero(elementK, compareTo)) {
                        return Boolean.TRUE;
                    }
                }
                return Boolean.FALSE;
            }
        }
        while (k < len) {
            Object elementK2 = getRawElem(o, k);
            if (elementK2 == NOT_FOUND) {
                elementK2 = Undefined.instance;
            }
            if (!ScriptRuntime.sameZero(elementK2, compareTo)) {
                k++;
            } else {
                return Boolean.TRUE;
            }
        }
        return Boolean.FALSE;
    }

    private static Object js_fill(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long k;
        long fin;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long len = getLengthProperty(cx, o);
        long relativeStart = 0;
        if (args.length >= 2) {
            relativeStart = (long) ScriptRuntime.toInteger(args[1]);
        }
        if (relativeStart < 0) {
            k = Math.max(len + relativeStart, 0L);
        } else {
            k = Math.min(relativeStart, len);
        }
        long relativeEnd = len;
        if (args.length >= 3 && !Undefined.isUndefined(args[2])) {
            relativeEnd = (long) ScriptRuntime.toInteger(args[2]);
        }
        if (relativeEnd < 0) {
            fin = Math.max(len + relativeEnd, 0L);
        } else {
            fin = Math.min(relativeEnd, len);
        }
        Object value = args.length > 0 ? args[0] : Undefined.instance;
        for (long i = k; i < fin; i++) {
            setRawElem(cx, thisObj, i, value);
        }
        return thisObj;
    }

    private static Object js_copyWithin(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        long to;
        long relativeEnd;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long len = getLengthProperty(cx, o);
        Object targetArg = args.length >= 1 ? args[0] : Undefined.instance;
        long relativeTarget = (long) ScriptRuntime.toInteger(targetArg);
        if (relativeTarget < 0) {
            to = Math.max(len + relativeTarget, 0L);
        } else {
            to = Math.min(relativeTarget, len);
        }
        Object startArg = args.length >= 2 ? args[1] : Undefined.instance;
        long relativeStart = (long) ScriptRuntime.toInteger(startArg);
        long from = relativeStart < 0 ? Math.max(len + relativeStart, 0L) : Math.min(relativeStart, len);
        if (args.length >= 3 && !Undefined.isUndefined(args[2])) {
            relativeEnd = (long) ScriptRuntime.toInteger(args[2]);
        } else {
            relativeEnd = len;
        }
        long fin = relativeEnd < 0 ? Math.max(len + relativeEnd, 0L) : Math.min(relativeEnd, len);
        long relativeEnd2 = len - to;
        long count = Math.min(fin - from, relativeEnd2);
        int direction = 1;
        if (from < to && to < from + count) {
            direction = -1;
            from = (from + count) - 1;
            to = (to + count) - 1;
        }
        if ((o instanceof NativeArray) && count <= 2147483647L) {
            NativeArray na = (NativeArray) o;
            if (na.denseOnly) {
                while (count > 0) {
                    na.dense[(int) to] = na.dense[(int) from];
                    from += direction;
                    to += direction;
                    count--;
                    len = len;
                }
                return thisObj;
            }
        }
        while (count > 0) {
            Object temp = getRawElem(o, from);
            if (temp == Scriptable.NOT_FOUND || Undefined.isUndefined(temp)) {
                deleteElem(o, to);
            } else {
                setElem(cx, o, to, temp);
            }
            from += direction;
            to += direction;
            count--;
        }
        return thisObj;
    }

    private static Object js_at(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long len = getLengthProperty(cx, o);
        long relativeIndex = 0;
        if (args.length >= 1) {
            relativeIndex = (long) ScriptRuntime.toInteger(args[0]);
        }
        long k = relativeIndex >= 0 ? relativeIndex : len + relativeIndex;
        if (k < 0 || k >= len) {
            return Undefined.instance;
        }
        return getElem(cx, thisObj, k);
    }

    private static Object js_flat(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double depth;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        if (args.length < 1 || Undefined.isUndefined(args[0])) {
            depth = 1.0d;
        } else {
            depth = ScriptRuntime.toInteger(args[0]);
        }
        return flat(cx, scope, o, depth);
    }

    private static Scriptable flat(Context cx, Scriptable scope, Scriptable source, double depth) {
        long j;
        Scriptable scriptable = scope;
        long length = getLengthProperty(cx, source);
        Scriptable result = cx.newArray(scriptable, 0);
        long j2 = 0;
        long i = 0;
        while (i < length) {
            Object elem = getRawElem(source, i);
            if (elem == Scriptable.NOT_FOUND) {
                j = 1;
            } else if (depth >= 1.0d && js_isArray(elem)) {
                Scriptable arr = flat(cx, scriptable, (Scriptable) elem, depth - 1.0d);
                long arrLength = getLengthProperty(cx, arr);
                long k = 0;
                while (k < arrLength) {
                    Object temp = getRawElem(arr, k);
                    defineElemOrThrow(cx, result, j2, temp);
                    k++;
                    j2++;
                }
                j = 1;
            } else {
                j = 1;
                defineElemOrThrow(cx, result, j2, elem);
                j2++;
            }
            i += j;
            scriptable = scope;
        }
        setLengthProperty(cx, result, j2);
        return result;
    }

    private static Object js_flatMap(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable thisArg;
        Scriptable o;
        Object callbackArg;
        Function f;
        Scriptable o2 = ScriptRuntime.toObject(cx, scope, thisObj);
        Object callbackArg2 = args.length > 0 ? args[0] : Undefined.instance;
        Function f2 = getCallbackArg(cx, callbackArg2);
        Scriptable parent = ScriptableObject.getTopLevelScope(f2);
        if (args.length >= 2 && args[1] != null && args[1] != Undefined.instance) {
            thisArg = ScriptRuntime.toObject(cx, scope, args[1]);
        } else {
            thisArg = parent;
        }
        long length = getLengthProperty(cx, o2);
        Scriptable result = cx.newArray(scope, 0);
        long j = 0;
        long i = 0;
        while (i < length) {
            Object elem = getRawElem(o2, i);
            if (elem == Scriptable.NOT_FOUND) {
                o = o2;
                callbackArg = callbackArg2;
                f = f2;
            } else {
                Object[] innerArgs = {elem, Long.valueOf(i), o2};
                Object mapCall = f2.call(cx, parent, thisArg, innerArgs);
                if (!js_isArray(mapCall)) {
                    o = o2;
                    callbackArg = callbackArg2;
                    f = f2;
                    defineElemOrThrow(cx, result, j, mapCall);
                    j++;
                } else {
                    Scriptable arr = (Scriptable) mapCall;
                    long arrLength = getLengthProperty(cx, arr);
                    o = o2;
                    callbackArg = callbackArg2;
                    long k = 0;
                    while (k < arrLength) {
                        Function f3 = f2;
                        Object temp = getRawElem(arr, k);
                        defineElemOrThrow(cx, result, j, temp);
                        k++;
                        f2 = f3;
                        j++;
                    }
                    f = f2;
                }
            }
            i++;
            o2 = o;
            callbackArg2 = callbackArg;
            f2 = f;
        }
        setLengthProperty(cx, result, j);
        return result;
    }

    private static Object iterativeMethod(Context cx, IdFunctionObject idFunctionObject, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable thisArg;
        Object callbackArg;
        Function f;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        int id = Math.abs(idFunctionObject.methodId());
        if (22 == id || 23 == id) {
            ScriptRuntimeES6.requireObjectCoercible(cx, o, idFunctionObject);
        }
        long length = getLengthProperty(cx, o);
        if (id == 20 && length > 2147483647L) {
            String msg = ScriptRuntime.getMessageById("msg.arraylength.bad", new Object[0]);
            throw ScriptRuntime.rangeError(msg);
        }
        Object callbackArg2 = args.length > 0 ? args[0] : Undefined.instance;
        Function f2 = getCallbackArg(cx, callbackArg2);
        Scriptable parent = ScriptableObject.getTopLevelScope(f2);
        if (args.length >= 2 && args[1] != null && args[1] != Undefined.instance) {
            thisArg = ScriptRuntime.toObject(cx, scope, args[1]);
        } else {
            thisArg = parent;
        }
        Scriptable array = null;
        if (id == 18 || id == 20) {
            int resultLength = id == 20 ? (int) length : 0;
            array = cx.newArray(scope, resultLength);
        }
        long j = 0;
        long i = 0;
        while (i < length) {
            Object[] innerArgs = new Object[3];
            Object elem = getRawElem(o, i);
            long length2 = length;
            if (elem == Scriptable.NOT_FOUND) {
                if (id != 22 && id != 23) {
                    callbackArg = callbackArg2;
                    f = f2;
                    i++;
                    callbackArg2 = callbackArg;
                    length = length2;
                    f2 = f;
                }
                elem = Undefined.instance;
            }
            innerArgs[0] = elem;
            innerArgs[1] = Long.valueOf(i);
            innerArgs[2] = o;
            Object result = f2.call(cx, parent, thisArg, innerArgs);
            switch (id) {
                case 17:
                    callbackArg = callbackArg2;
                    f = f2;
                    if (!ScriptRuntime.toBoolean(result)) {
                        return Boolean.FALSE;
                    }
                    break;
                case 18:
                    callbackArg = callbackArg2;
                    f = f2;
                    if (!ScriptRuntime.toBoolean(result)) {
                        break;
                    } else {
                        defineElem(cx, array, j, innerArgs[0]);
                        j++;
                        break;
                    }
                case 19:
                    callbackArg = callbackArg2;
                    f = f2;
                    break;
                case 20:
                    callbackArg = callbackArg2;
                    f = f2;
                    defineElem(cx, array, i, result);
                    break;
                case 21:
                    callbackArg = callbackArg2;
                    f = f2;
                    if (!ScriptRuntime.toBoolean(result)) {
                        break;
                    } else {
                        return Boolean.TRUE;
                    }
                case 22:
                    callbackArg = callbackArg2;
                    f = f2;
                    if (!ScriptRuntime.toBoolean(result)) {
                        break;
                    } else {
                        return elem;
                    }
                case 23:
                    if (!ScriptRuntime.toBoolean(result)) {
                        callbackArg = callbackArg2;
                        f = f2;
                        break;
                    } else {
                        return ScriptRuntime.wrapNumber(i);
                    }
                default:
                    callbackArg = callbackArg2;
                    f = f2;
                    break;
            }
            i++;
            callbackArg2 = callbackArg;
            length = length2;
            f2 = f;
        }
        switch (id) {
            case 17:
                return Boolean.TRUE;
            case 18:
            case 20:
                return array;
            case 19:
            case 22:
            default:
                return Undefined.instance;
            case 21:
                return Boolean.FALSE;
            case 23:
                return ScriptRuntime.wrapNumber(-1.0d);
        }
    }

    private static Object reduceMethod(Context cx, int id, Scriptable scope, Scriptable thisObj, Object[] args) {
        Function f;
        Scriptable o = ScriptRuntime.toObject(cx, scope, thisObj);
        long length = getLengthProperty(cx, o);
        Object callbackArg = args.length > 0 ? args[0] : Undefined.instance;
        if (callbackArg == null || !(callbackArg instanceof Function)) {
            throw ScriptRuntime.notFunctionError(callbackArg);
        }
        Function f2 = (Function) callbackArg;
        Scriptable parent = ScriptableObject.getTopLevelScope(f2);
        boolean movingLeft = id == 24;
        Object value = args.length > 1 ? args[1] : Scriptable.NOT_FOUND;
        long i = 0;
        while (i < length) {
            long index = movingLeft ? i : (length - 1) - i;
            Function f3 = f2;
            Object elem = getRawElem(o, index);
            if (elem == Scriptable.NOT_FOUND) {
                f = f3;
            } else if (value == Scriptable.NOT_FOUND) {
                value = elem;
                f = f3;
            } else {
                Object value2 = Long.valueOf(index);
                Object[] innerArgs = {value, elem, value2, o};
                f = f3;
                value = f.call(cx, parent, parent, innerArgs);
            }
            i++;
            f2 = f;
        }
        if (value == Scriptable.NOT_FOUND) {
            throw ScriptRuntime.typeErrorById("msg.empty.array.reduce", new Object[0]);
        }
        return value;
    }

    private static boolean js_isArray(Object o) {
        if (!(o instanceof Scriptable)) {
            return false;
        }
        return "Array".equals(((Scriptable) o).getClassName());
    }

    @Override // java.util.List, java.util.Collection
    public boolean contains(Object o) {
        return indexOf(o) > -1;
    }

    @Override // java.util.List, java.util.Collection
    public Object[] toArray() {
        return toArray(ScriptRuntime.emptyArgs);
    }

    @Override // java.util.List, java.util.Collection
    public Object[] toArray(Object[] a) {
        int len = size();
        Object[] array = a.length >= len ? a : (Object[]) Array.newInstance(a.getClass().getComponentType(), len);
        for (int i = 0; i < len; i++) {
            array[i] = get(i);
        }
        return array;
    }

    @Override // java.util.List, java.util.Collection
    public boolean containsAll(Collection c) {
        for (Object aC : c) {
            if (!contains(aC)) {
                return false;
            }
        }
        return true;
    }

    @Override // org.mozilla.javascript.ScriptableObject, java.util.List, java.util.Collection
    public int size() {
        long longLen = this.length;
        if (longLen > 2147483647L) {
            throw new IllegalStateException("list.length (" + this.length + ") exceeds Integer.MAX_VALUE");
        }
        return (int) longLen;
    }

    @Override // org.mozilla.javascript.ScriptableObject, java.util.List, java.util.Collection
    public boolean isEmpty() {
        return this.length == 0;
    }

    public Object get(long index) {
        if (index < 0 || index >= this.length) {
            throw new IndexOutOfBoundsException();
        }
        Object value = getRawElem(this, index);
        if (value == Scriptable.NOT_FOUND || value == Undefined.instance) {
            return null;
        }
        if (value instanceof Wrapper) {
            return ((Wrapper) value).unwrap();
        }
        return value;
    }

    @Override // java.util.List
    public Object get(int index) {
        return get(index);
    }

    @Override // java.util.List
    public int indexOf(Object o) {
        int len = size();
        if (o == null) {
            for (int i = 0; i < len; i++) {
                if (get(i) == null) {
                    return i;
                }
            }
            return -1;
        }
        for (int i2 = 0; i2 < len; i2++) {
            if (o.equals(get(i2))) {
                return i2;
            }
        }
        return -1;
    }

    @Override // java.util.List
    public int lastIndexOf(Object o) {
        int len = size();
        if (o == null) {
            for (int i = len - 1; i >= 0; i--) {
                if (get(i) == null) {
                    return i;
                }
            }
            return -1;
        }
        for (int i2 = len - 1; i2 >= 0; i2--) {
            if (o.equals(get(i2))) {
                return i2;
            }
        }
        return -1;
    }

    @Override // java.util.List, java.util.Collection, java.lang.Iterable
    public Iterator iterator() {
        return listIterator(0);
    }

    @Override // java.util.List
    public ListIterator listIterator() {
        return listIterator(0);
    }

    @Override // java.util.List
    public ListIterator listIterator(final int start) {
        final int len = size();
        if (start < 0 || start > len) {
            throw new IndexOutOfBoundsException("Index: " + start);
        }
        return new ListIterator() { // from class: org.mozilla.javascript.NativeArray.2
            int cursor;
            int modCount;

            {
                this.cursor = start;
                this.modCount = NativeArray.this.modCount;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public boolean hasNext() {
                return this.cursor < len;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public Object next() {
                NativeArray.this.checkModCount(this.modCount);
                if (this.cursor == len) {
                    throw new NoSuchElementException();
                }
                NativeArray nativeArray = NativeArray.this;
                int i = this.cursor;
                this.cursor = i + 1;
                return nativeArray.get(i);
            }

            @Override // java.util.ListIterator
            public boolean hasPrevious() {
                return this.cursor > 0;
            }

            @Override // java.util.ListIterator
            public Object previous() {
                NativeArray.this.checkModCount(this.modCount);
                if (this.cursor == 0) {
                    throw new NoSuchElementException();
                }
                NativeArray nativeArray = NativeArray.this;
                int i = this.cursor - 1;
                this.cursor = i;
                return nativeArray.get(i);
            }

            @Override // java.util.ListIterator
            public int nextIndex() {
                return this.cursor;
            }

            @Override // java.util.ListIterator
            public int previousIndex() {
                return this.cursor - 1;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }

            @Override // java.util.ListIterator
            public void add(Object o) {
                throw new UnsupportedOperationException();
            }

            @Override // java.util.ListIterator
            public void set(Object o) {
                throw new UnsupportedOperationException();
            }
        };
    }

    @Override // java.util.List, java.util.Collection
    public boolean add(Object o) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean remove(Object o) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean addAll(Collection c) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean removeAll(Collection c) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean retainAll(Collection c) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public void add(int index, Object element) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public boolean addAll(int index, Collection c) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public Object set(int index, Object element) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public Object remove(int index) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public List subList(final int fromIndex, final int toIndex) {
        if (fromIndex < 0) {
            throw new IndexOutOfBoundsException("fromIndex = " + fromIndex);
        }
        if (toIndex > size()) {
            throw new IndexOutOfBoundsException("toIndex = " + toIndex);
        }
        if (fromIndex > toIndex) {
            throw new IllegalArgumentException("fromIndex(" + fromIndex + ") > toIndex(" + toIndex + ")");
        }
        return new AbstractList() { // from class: org.mozilla.javascript.NativeArray.3
            private int modCount;

            {
                this.modCount = NativeArray.this.modCount;
            }

            @Override // java.util.AbstractList, java.util.List
            public Object get(int index) {
                NativeArray.this.checkModCount(this.modCount);
                return NativeArray.this.get(fromIndex + index);
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public int size() {
                NativeArray.this.checkModCount(this.modCount);
                return toIndex - fromIndex;
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkModCount(int modCount) {
        if (this.modCount != modCount) {
            throw new ConcurrentModificationException();
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (SymbolKey.ITERATOR.equals(k)) {
            return 28;
        }
        return 0;
    }

    public static final class StringLikeComparator implements Comparator<Object>, Serializable {
        private static final long serialVersionUID = 5299017659728190979L;

        @Override // java.util.Comparator
        public int compare(Object x, Object y) {
            String a = ScriptRuntime.toString(x);
            String b = ScriptRuntime.toString(y);
            return a.compareTo(b);
        }
    }

    public static final class ElementComparator implements Comparator<Object>, Serializable {
        private static final long serialVersionUID = -1189948017688708858L;
        private final Comparator<Object> child;

        public ElementComparator() {
            this.child = NativeArray.STRING_COMPARATOR;
        }

        public ElementComparator(Comparator<Object> c) {
            this.child = c;
        }

        @Override // java.util.Comparator
        public int compare(Object x, Object y) {
            if (x == Undefined.instance) {
                if (y == Undefined.instance) {
                    return 0;
                }
                return y == Scriptable.NOT_FOUND ? -1 : 1;
            }
            if (x == Scriptable.NOT_FOUND) {
                return y == Scriptable.NOT_FOUND ? 0 : 1;
            }
            if (y == Scriptable.NOT_FOUND || y == Undefined.instance) {
                return -1;
            }
            return this.child.compare(x, y);
        }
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
            case -1591573360:
                if (s.equals("entries")) {
                    c = 28;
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
            case -1354795244:
                if (s.equals("concat")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -1274492040:
                if (s.equals("filter")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case -934873754:
                if (s.equals("reduce")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case -895859076:
                if (s.equals("splice")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case -823812830:
                if (s.equals("values")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case -807660480:
                if (s.equals("copyWithin")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case -778842333:
                if (s.equals("flatMap")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case -678635926:
                if (s.equals("forEach")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case -467511597:
                if (s.equals("lastIndexOf")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case -277637751:
                if (s.equals("unshift")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 3123:
                if (s.equals("at")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case 107868:
                if (s.equals("map")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 111185:
                if (s.equals("pop")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 3143043:
                if (s.equals("fill")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 3143097:
                if (s.equals("find")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case 3145593:
                if (s.equals("flat")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 3267882:
                if (s.equals("join")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3288564:
                if (s.equals("keys")) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 3452698:
                if (s.equals("push")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 3536116:
                if (s.equals("some")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 3536286:
                if (s.equals("sort")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 90259659:
                if (s.equals("includes")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 96891675:
                if (s.equals("every")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case 109407362:
                if (s.equals("shift")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 109526418:
                if (s.equals("slice")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 409595545:
                if (s.equals("findIndex")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 965561430:
                if (s.equals("reduceRight")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 1099846370:
                if (s.equals("reverse")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 1943291465:
                if (s.equals("indexOf")) {
                    c = 14;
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
            default:
                return 0;
        }
    }
}
