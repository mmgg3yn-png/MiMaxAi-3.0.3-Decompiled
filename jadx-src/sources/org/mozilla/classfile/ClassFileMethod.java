package org.mozilla.classfile;

/* loaded from: classes.dex */
final class ClassFileMethod {
    private byte[] itsCodeAttribute;
    private short itsFlags;
    private String itsName;
    private short itsNameIndex;
    private String itsType;
    private short itsTypeIndex;

    ClassFileMethod(String name, short nameIndex, String type, short typeIndex, short flags) {
        this.itsName = name;
        this.itsNameIndex = nameIndex;
        this.itsType = type;
        this.itsTypeIndex = typeIndex;
        this.itsFlags = flags;
    }

    void setCodeAttribute(byte[] codeAttribute) {
        this.itsCodeAttribute = codeAttribute;
    }

    int write(byte[] data, int offset) {
        int offset2 = ClassFileWriter.putInt16(1, data, ClassFileWriter.putInt16(this.itsTypeIndex, data, ClassFileWriter.putInt16(this.itsNameIndex, data, ClassFileWriter.putInt16(this.itsFlags, data, offset))));
        System.arraycopy(this.itsCodeAttribute, 0, data, offset2, this.itsCodeAttribute.length);
        return offset2 + this.itsCodeAttribute.length;
    }

    int getWriteSize() {
        return this.itsCodeAttribute.length + 8;
    }

    String getName() {
        return this.itsName;
    }

    String getType() {
        return this.itsType;
    }

    short getFlags() {
        return this.itsFlags;
    }
}
