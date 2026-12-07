package org.mozilla.javascript;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.lang.reflect.InvocationTargetException;
import java.util.Map;

/* loaded from: classes.dex */
public class Kit {
    public static Class<?> classOrNull(String className) {
        try {
            return Class.forName(className);
        } catch (ClassNotFoundException | IllegalArgumentException | LinkageError | SecurityException e) {
            return null;
        }
    }

    public static Class<?> classOrNull(ClassLoader loader, String className) {
        try {
            return loader.loadClass(className);
        } catch (ClassNotFoundException | IllegalArgumentException | LinkageError | SecurityException e) {
            return null;
        }
    }

    static Object newInstanceOrNull(Class<?> cl) {
        try {
            return cl.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (IllegalAccessException | InstantiationException | LinkageError | NoSuchMethodException | SecurityException | InvocationTargetException e) {
            return null;
        }
    }

    static boolean testIfCanLoadRhinoClasses(ClassLoader loader) {
        Class<?> testClass = ScriptRuntime.ContextFactoryClass;
        Class<?> x = classOrNull(loader, testClass.getName());
        if (x != testClass) {
            return false;
        }
        return true;
    }

    public static int xDigitToInt(int c, int accumulator) {
        int c2;
        if (c <= 57) {
            c2 = c - 48;
            if (c2 < 0) {
                return -1;
            }
        } else if (c <= 70) {
            if (65 <= c) {
                c2 = c - 55;
            } else {
                return -1;
            }
        } else if (c <= 102 && 97 <= c) {
            c2 = c - 87;
        } else {
            return -1;
        }
        return (accumulator << 4) | c2;
    }

    public static Object addListener(Object bag, Object listener) {
        if (listener == null) {
            throw new IllegalArgumentException();
        }
        if (listener instanceof Object[]) {
            throw new IllegalArgumentException();
        }
        if (bag == null) {
            return listener;
        }
        if (!(bag instanceof Object[])) {
            return new Object[]{bag, listener};
        }
        Object[] array = (Object[]) bag;
        int L = array.length;
        if (L < 2) {
            throw new IllegalArgumentException();
        }
        Object[] tmp = new Object[L + 1];
        System.arraycopy(array, 0, tmp, 0, L);
        tmp[L] = listener;
        return tmp;
    }

    public static Object removeListener(Object bag, Object listener) {
        if (listener == null) {
            throw new IllegalArgumentException();
        }
        if (listener instanceof Object[]) {
            throw new IllegalArgumentException();
        }
        if (bag == listener) {
            return null;
        }
        if (bag instanceof Object[]) {
            Object[] array = (Object[]) bag;
            int L = array.length;
            if (L >= 2) {
                if (L == 2) {
                    if (array[1] == listener) {
                        return array[0];
                    }
                    if (array[0] == listener) {
                        return array[1];
                    }
                    return bag;
                }
                int i = L;
                do {
                    i--;
                    if (array[i] == listener) {
                        Object[] tmp = new Object[L - 1];
                        System.arraycopy(array, 0, tmp, 0, i);
                        System.arraycopy(array, i + 1, tmp, i, L - (i + 1));
                        return tmp;
                    }
                } while (i != 0);
                return bag;
            }
            throw new IllegalArgumentException();
        }
        return bag;
    }

    public static Object getListener(Object bag, int index) {
        if (index == 0) {
            if (bag == null) {
                return null;
            }
            if (!(bag instanceof Object[])) {
                return bag;
            }
            Object[] array = (Object[]) bag;
            if (array.length < 2) {
                throw new IllegalArgumentException();
            }
            return array[0];
        }
        if (index == 1) {
            if (!(bag instanceof Object[])) {
                if (bag != null) {
                    return null;
                }
                throw new IllegalArgumentException();
            }
            return ((Object[]) bag)[1];
        }
        Object[] array2 = (Object[]) bag;
        int L = array2.length;
        if (L < 2) {
            throw new IllegalArgumentException();
        }
        if (index == L) {
            return null;
        }
        return array2[index];
    }

    static Object initHash(Map<Object, Object> h, Object key, Object initialValue) {
        synchronized (h) {
            Object current = h.get(key);
            if (current == null) {
                h.put(key, initialValue);
            } else {
                initialValue = current;
            }
        }
        return initialValue;
    }

    private static final class ComplexKey {
        private int hash;
        private Object key1;
        private Object key2;

        ComplexKey(Object key1, Object key2) {
            this.key1 = key1;
            this.key2 = key2;
        }

        public boolean equals(Object anotherObj) {
            if (!(anotherObj instanceof ComplexKey)) {
                return false;
            }
            ComplexKey another = (ComplexKey) anotherObj;
            return this.key1.equals(another.key1) && this.key2.equals(another.key2);
        }

        public int hashCode() {
            if (this.hash == 0) {
                this.hash = this.key1.hashCode() ^ this.key2.hashCode();
            }
            return this.hash;
        }
    }

    public static Object makeHashKeyFromPair(Object key1, Object key2) {
        if (key1 == null) {
            throw new IllegalArgumentException();
        }
        if (key2 == null) {
            throw new IllegalArgumentException();
        }
        return new ComplexKey(key1, key2);
    }

    public static String readReader(Reader reader) throws IOException {
        BufferedReader in = new BufferedReader(reader);
        try {
            char[] cbuf = new char[1024];
            StringBuilder sb = new StringBuilder(1024);
            while (true) {
                int bytes_read = in.read(cbuf, 0, 1024);
                if (bytes_read != -1) {
                    sb.append(cbuf, 0, bytes_read);
                } else {
                    String sb2 = sb.toString();
                    in.close();
                    return sb2;
                }
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                try {
                    in.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th2;
            }
        }
    }

    public static byte[] readStream(InputStream is, int initialBufferCapacity) throws IOException {
        if (initialBufferCapacity <= 0) {
            throw new IllegalArgumentException("Bad initialBufferCapacity: " + initialBufferCapacity);
        }
        byte[] buffer = new byte[initialBufferCapacity];
        int cursor = 0;
        while (true) {
            int n = is.read(buffer, cursor, buffer.length - cursor);
            if (n >= 0) {
                cursor += n;
                if (cursor == buffer.length) {
                    int readahead = -1;
                    if (cursor == initialBufferCapacity && (readahead = is.read()) < 0) {
                        return buffer;
                    }
                    byte[] tmp = new byte[buffer.length * 2];
                    System.arraycopy(buffer, 0, tmp, 0, cursor);
                    buffer = tmp;
                    if (readahead != -1) {
                        buffer[cursor] = (byte) readahead;
                        cursor++;
                    }
                }
            } else {
                if (cursor != buffer.length) {
                    byte[] tmp2 = new byte[cursor];
                    System.arraycopy(buffer, 0, tmp2, 0, cursor);
                    return tmp2;
                }
                return buffer;
            }
        }
    }

    public static RuntimeException codeBug() throws RuntimeException {
        RuntimeException ex = new IllegalStateException("FAILED ASSERTION");
        ex.printStackTrace(System.err);
        throw ex;
    }

    public static RuntimeException codeBug(String msg) throws RuntimeException {
        RuntimeException ex = new IllegalStateException("FAILED ASSERTION: " + msg);
        ex.printStackTrace(System.err);
        throw ex;
    }
}
