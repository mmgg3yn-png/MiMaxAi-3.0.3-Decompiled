package org.mozilla.javascript;

/* loaded from: classes.dex */
public class AccessorSlot extends Slot {
    private static final long serialVersionUID = 1677840254177335827L;
    transient Getter getter;
    transient Setter setter;

    interface Getter {
        Function asGetterFunction(String str, Scriptable scriptable);

        Object getValue(Scriptable scriptable);
    }

    interface Setter {
        Function asSetterFunction(String str, Scriptable scriptable);

        boolean setValue(Object obj, Scriptable scriptable, Scriptable scriptable2);
    }

    AccessorSlot(Slot oldSlot) {
        super(oldSlot);
    }

    @Override // org.mozilla.javascript.Slot
    boolean isValueSlot() {
        return false;
    }

    @Override // org.mozilla.javascript.Slot
    boolean isSetterSlot() {
        return true;
    }

    @Override // org.mozilla.javascript.Slot
    ScriptableObject getPropertyDescriptor(Context cx, Scriptable scope) {
        ScriptableObject desc = (ScriptableObject) cx.newObject(scope);
        int attr = getAttributes();
        boolean es6 = cx.getLanguageVersion() >= 200;
        if (es6) {
            if (this.getter == null && this.setter == null) {
                desc.defineProperty("writable", Boolean.valueOf((attr & 1) == 0), 0);
            }
        } else {
            desc.setCommonDescriptorProperties(attr, this.getter == null && this.setter == null);
        }
        String fName = this.name == null ? "f" : this.name.toString();
        if (this.getter != null) {
            Function f = this.getter.asGetterFunction(fName, scope);
            desc.defineProperty("get", f == null ? Undefined.instance : f, 0);
        }
        if (this.setter != null) {
            Function f2 = this.setter.asSetterFunction(fName, scope);
            desc.defineProperty("set", f2 == null ? Undefined.instance : f2, 0);
        } else if (es6) {
            desc.defineProperty("set", Undefined.instance, 0);
        }
        if (es6) {
            desc.defineProperty("enumerable", Boolean.valueOf((attr & 2) == 0), 0);
            desc.defineProperty("configurable", Boolean.valueOf((attr & 4) == 0), 0);
        }
        return desc;
    }

    @Override // org.mozilla.javascript.Slot
    public boolean setValue(Object value, Scriptable owner, Scriptable start, boolean isThrow) {
        if (this.setter == null) {
            if (this.getter != null) {
                throwNoSetterException(start, value);
                return true;
            }
            return super.setValue(value, owner, start, isThrow);
        }
        return this.setter.setValue(value, owner, start);
    }

    @Override // org.mozilla.javascript.Slot
    public Object getValue(Scriptable start) {
        if (this.getter != null) {
            return this.getter.getValue(start);
        }
        return super.getValue(start);
    }

    @Override // org.mozilla.javascript.Slot
    Function getSetterFunction(String name, Scriptable scope) {
        if (this.setter == null) {
            return null;
        }
        return this.setter.asSetterFunction(name, scope);
    }

    @Override // org.mozilla.javascript.Slot
    Function getGetterFunction(String name, Scriptable scope) {
        if (this.getter == null) {
            return null;
        }
        return this.getter.asGetterFunction(name, scope);
    }

    static final class MemberBoxGetter implements Getter {
        final MemberBox member;

        MemberBoxGetter(MemberBox member) {
            this.member = member;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Getter
        public Object getValue(Scriptable start) {
            if (this.member.delegateTo == null) {
                return this.member.invoke(start, ScriptRuntime.emptyArgs);
            }
            return this.member.invoke(this.member.delegateTo, new Object[]{start});
        }

        @Override // org.mozilla.javascript.AccessorSlot.Getter
        public Function asGetterFunction(String name, Scriptable scope) {
            return this.member.asGetterFunction(name, scope);
        }
    }

    static final class FunctionGetter implements Getter {
        final Object target;

        FunctionGetter(Object target) {
            this.target = target;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Getter
        public Object getValue(Scriptable start) {
            if (this.target instanceof Function) {
                Function t = (Function) this.target;
                Context cx = Context.getContext();
                return t.call(cx, t.getParentScope(), start, ScriptRuntime.emptyArgs);
            }
            return Undefined.instance;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Getter
        public Function asGetterFunction(String name, Scriptable scope) {
            if (this.target instanceof Function) {
                return (Function) this.target;
            }
            return null;
        }
    }

    static final class MemberBoxSetter implements Setter {
        final MemberBox member;

        MemberBoxSetter(MemberBox member) {
            this.member = member;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Setter
        public boolean setValue(Object value, Scriptable owner, Scriptable start) {
            Context cx = Context.getContext();
            Class<?>[] pTypes = this.member.argTypes;
            Class<?> valueType = pTypes[pTypes.length - 1];
            int tag = FunctionObject.getTypeTag(valueType);
            Object actualArg = FunctionObject.convertArg(cx, start, value, tag);
            if (this.member.delegateTo == null) {
                this.member.invoke(start, new Object[]{actualArg});
            } else {
                this.member.invoke(this.member.delegateTo, new Object[]{start, actualArg});
            }
            return true;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Setter
        public Function asSetterFunction(String name, Scriptable scope) {
            return this.member.asSetterFunction(name, scope);
        }
    }

    static final class FunctionSetter implements Setter {
        final Object target;

        FunctionSetter(Object target) {
            this.target = target;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Setter
        public boolean setValue(Object value, Scriptable owner, Scriptable start) {
            if (this.target instanceof Function) {
                Function t = (Function) this.target;
                Context cx = Context.getContext();
                t.call(cx, t.getParentScope(), start, new Object[]{value});
                return true;
            }
            return true;
        }

        @Override // org.mozilla.javascript.AccessorSlot.Setter
        public Function asSetterFunction(String name, Scriptable scope) {
            if (this.target instanceof Function) {
                return (Function) this.target;
            }
            return null;
        }
    }
}
