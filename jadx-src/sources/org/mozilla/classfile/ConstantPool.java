package org.mozilla.classfile;

import org.mozilla.classfile.ClassFileWriter;
import org.mozilla.javascript.ObjToIntMap;
import org.mozilla.javascript.UintMap;

/* loaded from: classes.dex */
final class ConstantPool {
    static final byte CONSTANT_Class = 7;
    static final byte CONSTANT_Double = 6;
    static final byte CONSTANT_Fieldref = 9;
    static final byte CONSTANT_Float = 4;
    static final byte CONSTANT_Integer = 3;
    static final byte CONSTANT_InterfaceMethodref = 11;
    static final byte CONSTANT_InvokeDynamic = 18;
    static final byte CONSTANT_Long = 5;
    static final byte CONSTANT_MethodHandle = 15;
    static final byte CONSTANT_MethodType = 16;
    static final byte CONSTANT_Methodref = 10;
    static final byte CONSTANT_NameAndType = 12;
    static final byte CONSTANT_String = 8;
    static final byte CONSTANT_Utf8 = 1;
    private static final int ConstantPoolSize = 256;
    private static final int MAX_UTF_ENCODING_SIZE = 65535;
    private ClassFileWriter cfw;
    private UintMap itsStringConstHash = new UintMap();
    private ObjToIntMap itsUtf8Hash = new ObjToIntMap();
    private ObjToIntMap itsFieldRefHash = new ObjToIntMap();
    private ObjToIntMap itsMethodRefHash = new ObjToIntMap();
    private ObjToIntMap itsClassHash = new ObjToIntMap();
    private ObjToIntMap itsConstantHash = new ObjToIntMap();
    private UintMap itsConstantData = new UintMap();
    private UintMap itsPoolTypes = new UintMap();
    private int itsTopIndex = 1;
    private byte[] itsPool = new byte[ConstantPoolSize];
    private int itsTop = 0;

    ConstantPool(ClassFileWriter cfw) {
        this.cfw = cfw;
    }

    int write(byte[] data, int offset) {
        int offset2 = ClassFileWriter.putInt16((short) this.itsTopIndex, data, offset);
        System.arraycopy(this.itsPool, 0, data, offset2, this.itsTop);
        return offset2 + this.itsTop;
    }

    int getWriteSize() {
        return this.itsTop + 2;
    }

    int addConstant(int k) {
        ensure(5);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 3;
        this.itsTop = ClassFileWriter.putInt32(k, this.itsPool, this.itsTop);
        this.itsPoolTypes.put(this.itsTopIndex, 3);
        int i2 = this.itsTopIndex;
        this.itsTopIndex = i2 + 1;
        return (short) i2;
    }

    int addConstant(long k) {
        ensure(9);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 5;
        this.itsTop = ClassFileWriter.putInt64(k, this.itsPool, this.itsTop);
        int index = this.itsTopIndex;
        this.itsTopIndex += 2;
        this.itsPoolTypes.put(index, 5);
        return index;
    }

    int addConstant(float k) {
        ensure(5);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 4;
        int bits = Float.floatToIntBits(k);
        this.itsTop = ClassFileWriter.putInt32(bits, this.itsPool, this.itsTop);
        this.itsPoolTypes.put(this.itsTopIndex, 4);
        int i2 = this.itsTopIndex;
        this.itsTopIndex = i2 + 1;
        return i2;
    }

    int addConstant(double k) {
        ensure(9);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 6;
        long bits = Double.doubleToLongBits(k);
        this.itsTop = ClassFileWriter.putInt64(bits, this.itsPool, this.itsTop);
        int index = this.itsTopIndex;
        this.itsTopIndex += 2;
        this.itsPoolTypes.put(index, 6);
        return index;
    }

    int addConstant(String k) {
        int utf8Index = MAX_UTF_ENCODING_SIZE & addUtf8(k);
        int theIndex = this.itsStringConstHash.getInt(utf8Index, -1);
        if (theIndex == -1) {
            int i = this.itsTopIndex;
            this.itsTopIndex = i + 1;
            theIndex = i;
            ensure(3);
            byte[] bArr = this.itsPool;
            int i2 = this.itsTop;
            this.itsTop = i2 + 1;
            bArr[i2] = 8;
            this.itsTop = ClassFileWriter.putInt16(utf8Index, this.itsPool, this.itsTop);
            this.itsStringConstHash.put(utf8Index, theIndex);
        }
        this.itsPoolTypes.put(theIndex, 8);
        return theIndex;
    }

    int addConstant(Object obj) {
        if ((obj instanceof Integer) || (obj instanceof Byte) || (obj instanceof Short)) {
            return addConstant(((Number) obj).intValue());
        }
        if (obj instanceof Character) {
            return addConstant((int) ((Character) obj).charValue());
        }
        if (obj instanceof Boolean) {
            return addConstant(((Boolean) obj).booleanValue() ? 1 : 0);
        }
        if (obj instanceof Float) {
            return addConstant(((Float) obj).floatValue());
        }
        if (obj instanceof Long) {
            return addConstant(((Long) obj).longValue());
        }
        if (obj instanceof Double) {
            return addConstant(((Double) obj).doubleValue());
        }
        if (obj instanceof String) {
            return addConstant((String) obj);
        }
        if (obj instanceof ClassFileWriter.MHandle) {
            return addMethodHandle((ClassFileWriter.MHandle) obj);
        }
        throw new IllegalArgumentException("value " + obj);
    }

    boolean isUnderUtfEncodingLimit(String s) {
        int strLen = s.length();
        if (strLen * 3 <= MAX_UTF_ENCODING_SIZE) {
            return true;
        }
        return strLen <= MAX_UTF_ENCODING_SIZE && strLen == getUtfEncodingLimit(s, 0, strLen);
    }

    int getUtfEncodingLimit(String s, int start, int end) {
        if ((end - start) * 3 <= MAX_UTF_ENCODING_SIZE) {
            return end;
        }
        int limit = MAX_UTF_ENCODING_SIZE;
        for (int i = start; i != end; i++) {
            int c = s.charAt(i);
            if (c != 0 && c <= 127) {
                limit--;
            } else if (c < 2047) {
                limit -= 2;
            } else {
                limit -= 3;
            }
            if (limit < 0) {
                return i;
            }
        }
        return end;
    }

    short addUtf8(String k) {
        boolean tooBigString;
        int theIndex = this.itsUtf8Hash.get(k, -1);
        if (theIndex == -1) {
            int strLen = k.length();
            if (strLen > MAX_UTF_ENCODING_SIZE) {
                tooBigString = true;
            } else {
                ensure((strLen * 3) + 3);
                int top = this.itsTop;
                this.itsPool[top] = 1;
                int top2 = top + 1 + 2;
                char[] chars = this.cfw.getCharBuffer(strLen);
                k.getChars(0, strLen, chars, 0);
                for (int i = 0; i != strLen; i++) {
                    char c = chars[i];
                    if (c != 0 && c <= 127) {
                        this.itsPool[top2] = (byte) c;
                        top2++;
                    } else if (c > 2047) {
                        int top3 = top2 + 1;
                        this.itsPool[top2] = (byte) ((c >> '\f') | 224);
                        int top4 = top3 + 1;
                        this.itsPool[top3] = (byte) (((c >> 6) & 63) | 128);
                        this.itsPool[top4] = (byte) ((c & '?') | 128);
                        top2 = top4 + 1;
                    } else {
                        int top5 = top2 + 1;
                        this.itsPool[top2] = (byte) ((c >> 6) | ByteCode.CHECKCAST);
                        this.itsPool[top5] = (byte) ((c & '?') | 128);
                        top2 = top5 + 1;
                    }
                }
                int i2 = this.itsTop;
                int utfLen = top2 - ((i2 + 1) + 2);
                if (utfLen <= MAX_UTF_ENCODING_SIZE) {
                    this.itsPool[this.itsTop + 1] = (byte) (utfLen >>> 8);
                    this.itsPool[this.itsTop + 2] = (byte) utfLen;
                    this.itsTop = top2;
                    int i3 = this.itsTopIndex;
                    this.itsTopIndex = i3 + 1;
                    theIndex = i3;
                    this.itsUtf8Hash.put(k, theIndex);
                    tooBigString = false;
                } else {
                    tooBigString = true;
                }
            }
            if (tooBigString) {
                throw new IllegalArgumentException("Too big string");
            }
        }
        setConstantData(theIndex, k);
        this.itsPoolTypes.put(theIndex, 1);
        return (short) theIndex;
    }

    private short addNameAndType(String name, String type) {
        short nameIndex = addUtf8(name);
        short typeIndex = addUtf8(type);
        ensure(5);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 12;
        this.itsTop = ClassFileWriter.putInt16(nameIndex, this.itsPool, this.itsTop);
        this.itsTop = ClassFileWriter.putInt16(typeIndex, this.itsPool, this.itsTop);
        this.itsPoolTypes.put(this.itsTopIndex, 12);
        int i2 = this.itsTopIndex;
        this.itsTopIndex = i2 + 1;
        return (short) i2;
    }

    short addClass(String className) {
        int theIndex = this.itsClassHash.get(className, -1);
        if (theIndex == -1) {
            String slashed = className;
            if (className.indexOf(46) > 0 && (theIndex = this.itsClassHash.get((slashed = ClassFileWriter.getSlashedForm(className)), -1)) != -1) {
                this.itsClassHash.put(className, theIndex);
            }
            if (theIndex == -1) {
                int utf8Index = addUtf8(slashed);
                ensure(3);
                byte[] bArr = this.itsPool;
                int i = this.itsTop;
                this.itsTop = i + 1;
                bArr[i] = 7;
                this.itsTop = ClassFileWriter.putInt16(utf8Index, this.itsPool, this.itsTop);
                int i2 = this.itsTopIndex;
                this.itsTopIndex = i2 + 1;
                theIndex = i2;
                this.itsClassHash.put(slashed, theIndex);
                if (!className.equals(slashed)) {
                    this.itsClassHash.put(className, theIndex);
                }
            }
        }
        setConstantData(theIndex, className);
        this.itsPoolTypes.put(theIndex, 7);
        return (short) theIndex;
    }

    short addFieldRef(String className, String fieldName, String fieldType) {
        FieldOrMethodRef ref = new FieldOrMethodRef(className, fieldName, fieldType);
        int theIndex = this.itsFieldRefHash.get(ref, -1);
        if (theIndex == -1) {
            short ntIndex = addNameAndType(fieldName, fieldType);
            short classIndex = addClass(className);
            ensure(5);
            byte[] bArr = this.itsPool;
            int i = this.itsTop;
            this.itsTop = i + 1;
            bArr[i] = 9;
            this.itsTop = ClassFileWriter.putInt16(classIndex, this.itsPool, this.itsTop);
            this.itsTop = ClassFileWriter.putInt16(ntIndex, this.itsPool, this.itsTop);
            int i2 = this.itsTopIndex;
            this.itsTopIndex = i2 + 1;
            theIndex = i2;
            this.itsFieldRefHash.put(ref, theIndex);
        }
        setConstantData(theIndex, ref);
        this.itsPoolTypes.put(theIndex, 9);
        return (short) theIndex;
    }

    short addMethodRef(String className, String methodName, String methodType) {
        FieldOrMethodRef ref = new FieldOrMethodRef(className, methodName, methodType);
        int theIndex = this.itsMethodRefHash.get(ref, -1);
        if (theIndex == -1) {
            short ntIndex = addNameAndType(methodName, methodType);
            short classIndex = addClass(className);
            ensure(5);
            byte[] bArr = this.itsPool;
            int i = this.itsTop;
            this.itsTop = i + 1;
            bArr[i] = 10;
            this.itsTop = ClassFileWriter.putInt16(classIndex, this.itsPool, this.itsTop);
            this.itsTop = ClassFileWriter.putInt16(ntIndex, this.itsPool, this.itsTop);
            int i2 = this.itsTopIndex;
            this.itsTopIndex = i2 + 1;
            theIndex = i2;
            this.itsMethodRefHash.put(ref, theIndex);
        }
        setConstantData(theIndex, ref);
        this.itsPoolTypes.put(theIndex, 10);
        return (short) theIndex;
    }

    short addInterfaceMethodRef(String className, String methodName, String methodType) {
        short ntIndex = addNameAndType(methodName, methodType);
        short classIndex = addClass(className);
        ensure(5);
        byte[] bArr = this.itsPool;
        int i = this.itsTop;
        this.itsTop = i + 1;
        bArr[i] = 11;
        this.itsTop = ClassFileWriter.putInt16(classIndex, this.itsPool, this.itsTop);
        this.itsTop = ClassFileWriter.putInt16(ntIndex, this.itsPool, this.itsTop);
        FieldOrMethodRef r = new FieldOrMethodRef(className, methodName, methodType);
        setConstantData(this.itsTopIndex, r);
        this.itsPoolTypes.put(this.itsTopIndex, 11);
        int i2 = this.itsTopIndex;
        this.itsTopIndex = i2 + 1;
        return (short) i2;
    }

    short addInvokeDynamic(String methodName, String methodType, int bootstrapIndex) {
        ConstantEntry entry = new ConstantEntry(18, bootstrapIndex, methodName, methodType);
        int theIndex = this.itsConstantHash.get(entry, -1);
        if (theIndex == -1) {
            short nameTypeIndex = addNameAndType(methodName, methodType);
            ensure(5);
            byte[] bArr = this.itsPool;
            int i = this.itsTop;
            this.itsTop = i + 1;
            bArr[i] = CONSTANT_InvokeDynamic;
            this.itsTop = ClassFileWriter.putInt16(bootstrapIndex, this.itsPool, this.itsTop);
            this.itsTop = ClassFileWriter.putInt16(nameTypeIndex, this.itsPool, this.itsTop);
            int i2 = this.itsTopIndex;
            this.itsTopIndex = i2 + 1;
            theIndex = i2;
            this.itsConstantHash.put(entry, theIndex);
            setConstantData(theIndex, methodType);
            this.itsPoolTypes.put(theIndex, 18);
        }
        return (short) theIndex;
    }

    short addMethodHandle(ClassFileWriter.MHandle mh) {
        short ref;
        int theIndex = this.itsConstantHash.get(mh, -1);
        if (theIndex == -1) {
            if (mh.tag <= 4) {
                ref = addFieldRef(mh.owner, mh.name, mh.desc);
            } else {
                short ref2 = mh.tag;
                if (ref2 == 9) {
                    ref = addInterfaceMethodRef(mh.owner, mh.name, mh.desc);
                } else {
                    ref = addMethodRef(mh.owner, mh.name, mh.desc);
                }
            }
            ensure(4);
            byte[] bArr = this.itsPool;
            int i = this.itsTop;
            this.itsTop = i + 1;
            bArr[i] = CONSTANT_MethodHandle;
            byte[] bArr2 = this.itsPool;
            int i2 = this.itsTop;
            this.itsTop = i2 + 1;
            bArr2[i2] = mh.tag;
            this.itsTop = ClassFileWriter.putInt16(ref, this.itsPool, this.itsTop);
            int i3 = this.itsTopIndex;
            this.itsTopIndex = i3 + 1;
            theIndex = i3;
            this.itsConstantHash.put(mh, theIndex);
            this.itsPoolTypes.put(theIndex, 15);
        }
        short ref3 = (short) theIndex;
        return ref3;
    }

    Object getConstantData(int index) {
        return this.itsConstantData.getObject(index);
    }

    void setConstantData(int index, Object data) {
        this.itsConstantData.put(index, data);
    }

    byte getConstantType(int index) {
        return (byte) this.itsPoolTypes.getInt(index, 0);
    }

    private void ensure(int howMuch) {
        if (this.itsTop + howMuch > this.itsPool.length) {
            int newCapacity = this.itsPool.length * 2;
            if (this.itsTop + howMuch > newCapacity) {
                newCapacity = this.itsTop + howMuch;
            }
            byte[] tmp = new byte[newCapacity];
            System.arraycopy(this.itsPool, 0, tmp, 0, this.itsTop);
            this.itsPool = tmp;
        }
    }
}
