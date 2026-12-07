package org.mozilla.javascript;

import java.beans.BeanDescriptor;
import java.beans.BeanInfo;
import java.beans.IntrospectionException;
import java.beans.Introspector;
import java.beans.PropertyDescriptor;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.function.UnaryOperator;

/* loaded from: classes.dex */
public class JavaToJSONConverters {
    public static final UnaryOperator<Object> STRING = new UnaryOperator() { // from class: org.mozilla.javascript.JavaToJSONConverters$$ExternalSyntheticLambda0
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            Object obj2;
            obj2 = obj.toString();
            return obj2;
        }
    };
    public static final UnaryOperator<Object> UNDEFINED = new UnaryOperator() { // from class: org.mozilla.javascript.JavaToJSONConverters$$ExternalSyntheticLambda1
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            Object obj2;
            obj2 = Undefined.instance;
            return obj2;
        }
    };
    public static final UnaryOperator<Object> EMPTY_OBJECT = new UnaryOperator() { // from class: org.mozilla.javascript.JavaToJSONConverters$$ExternalSyntheticLambda2
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            Object obj2;
            obj2 = Collections.EMPTY_MAP;
            return obj2;
        }
    };
    public static final UnaryOperator<Object> THROW_TYPE_ERROR = new UnaryOperator() { // from class: org.mozilla.javascript.JavaToJSONConverters$$ExternalSyntheticLambda3
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            return JavaToJSONConverters.lambda$static$3(obj);
        }
    };
    public static final UnaryOperator<Object> BEAN = new UnaryOperator() { // from class: org.mozilla.javascript.JavaToJSONConverters$$ExternalSyntheticLambda4
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            return JavaToJSONConverters.lambda$static$4(obj);
        }
    };

    private JavaToJSONConverters() {
    }

    static /* synthetic */ Object lambda$static$3(Object o) {
        throw ScriptRuntime.typeErrorById("msg.json.cant.serialize", o.getClass().getName());
    }

    static /* synthetic */ Object lambda$static$4(Object value) {
        try {
            BeanInfo beanInfo = Introspector.getBeanInfo(value.getClass(), Object.class);
            LinkedHashMap<String, Object> properties = new LinkedHashMap<>();
            for (PropertyDescriptor descriptor : beanInfo.getPropertyDescriptors()) {
                if (descriptor.getReadMethod() != null) {
                    try {
                        Object propValue = descriptor.getReadMethod().invoke(value, new Object[0]);
                        properties.put(descriptor.getName(), propValue);
                    } catch (Exception e) {
                    }
                }
            }
            if (properties.size() == 0) {
                return null;
            }
            LinkedHashMap<String, Object> obj = new LinkedHashMap<>();
            BeanDescriptor beanDescriptor = beanInfo.getBeanDescriptor();
            obj.put("beanClass", beanDescriptor.getBeanClass().getName());
            obj.put("properties", properties);
            return obj;
        } catch (IntrospectionException e2) {
            return null;
        }
    }
}
