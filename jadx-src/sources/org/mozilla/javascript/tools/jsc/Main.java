package org.mozilla.javascript.tools.jsc;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.StringTokenizer;
import org.mozilla.javascript.CompilerEnvirons;
import org.mozilla.javascript.optimizer.ClassCompiler;
import org.mozilla.javascript.tools.SourceReader;
import org.mozilla.javascript.tools.ToolErrorReporter;

/* loaded from: classes.dex */
public class Main {
    private String characterEncoding;
    private ClassCompiler compiler;
    private String destinationDir;
    private boolean printHelp;
    private String targetName;
    private String targetPackage;
    private ToolErrorReporter reporter = new ToolErrorReporter(true);
    private CompilerEnvirons compilerEnv = new CompilerEnvirons();

    public static void main(String[] args) {
        Main main = new Main();
        String[] args2 = main.processOptions(args);
        if (args2 == null) {
            if (main.printHelp) {
                System.out.println(ToolErrorReporter.getMessage("msg.jsc.usage", Main.class.getName()));
                System.exit(0);
            }
            System.exit(1);
        }
        if (!main.reporter.hasReportedError()) {
            main.processSource(args2);
        }
    }

    public Main() {
        this.compilerEnv.setErrorReporter(this.reporter);
        this.compiler = new ClassCompiler(this.compilerEnv);
    }

    public String[] processOptions(String[] args) {
        int j;
        this.targetPackage = "";
        this.compilerEnv.setGenerateDebugInfo(false);
        int i = 0;
        while (i < args.length) {
            String arg = args[i];
            if (!arg.startsWith("-")) {
                int tail = args.length - i;
                if (this.targetName != null && tail > 1) {
                    addError("msg.multiple.js.to.file", this.targetName);
                    return null;
                }
                String[] result = new String[tail];
                for (int j2 = 0; j2 != tail; j2++) {
                    result[j2] = args[i + j2];
                }
                return result;
            }
            if (arg.equals("-help") || arg.equals("-h") || arg.equals("--help")) {
                this.printHelp = true;
                return null;
            }
            try {
                if (arg.equals("-version") && (i = i + 1) < args.length) {
                    int version = Integer.parseInt(args[i]);
                    this.compilerEnv.setLanguageVersion(version);
                } else if ((arg.equals("-opt") || arg.equals("-O")) && (i = i + 1) < args.length) {
                    int optLevel = Integer.parseInt(args[i]);
                    this.compilerEnv.setOptimizationLevel(optLevel);
                } else if (arg.equals("-nosource")) {
                    this.compilerEnv.setGeneratingSource(false);
                } else if (arg.equals("-debug") || arg.equals("-g")) {
                    this.compilerEnv.setGenerateDebugInfo(true);
                } else if (arg.equals("-main-method-class") && (i = i + 1) < args.length) {
                    this.compiler.setMainMethodClass(args[i]);
                } else if (arg.equals("-encoding") && (i = i + 1) < args.length) {
                    this.characterEncoding = args[i];
                } else if (arg.equals("-o") && (i = i + 1) < args.length) {
                    String name = args[i];
                    int end = name.length();
                    if (end == 0 || !Character.isJavaIdentifierStart(name.charAt(0))) {
                        addError("msg.invalid.classfile.name", name);
                    } else {
                        int j3 = 1;
                        while (true) {
                            if (j3 >= end) {
                                break;
                            }
                            char c = name.charAt(j3);
                            if (Character.isJavaIdentifierPart(c)) {
                                j3++;
                            } else if (c == '.' && j3 == end - 6 && name.endsWith(".class")) {
                                name = name.substring(0, j3);
                            } else {
                                addError("msg.invalid.classfile.name", name);
                            }
                        }
                        this.targetName = name;
                    }
                } else {
                    if (arg.equals("-observe-instruction-count")) {
                        this.compilerEnv.setGenerateObserverCount(true);
                    }
                    if (arg.equals("-package") && (i = i + 1) < args.length) {
                        String pkg = args[i];
                        int end2 = pkg.length();
                        while (j != end2) {
                            char c2 = pkg.charAt(j);
                            if (Character.isJavaIdentifierStart(c2)) {
                                do {
                                    j++;
                                    if (j == end2) {
                                        break;
                                    }
                                    c2 = pkg.charAt(j);
                                } while (Character.isJavaIdentifierPart(c2));
                                if (j == end2) {
                                    break;
                                }
                                j = (c2 == '.' && j != end2 + (-1)) ? j + 1 : 0;
                            }
                            addError("msg.package.name", this.targetPackage);
                            return null;
                        }
                        this.targetPackage = pkg;
                    } else if (arg.equals("-extends") && (i = i + 1) < args.length) {
                        String targetExtends = args[i];
                        try {
                            Class<?> superClass = Class.forName(targetExtends);
                            this.compiler.setTargetExtends(superClass);
                        } catch (ClassNotFoundException e) {
                            throw new Error(e.toString());
                        }
                    } else if (arg.equals("-implements") && (i = i + 1) < args.length) {
                        String targetImplements = args[i];
                        StringTokenizer st = new StringTokenizer(targetImplements, ",");
                        List<Class<?>> list = new ArrayList<>();
                        while (st.hasMoreTokens()) {
                            String className = st.nextToken();
                            try {
                                list.add(Class.forName(className));
                            } catch (ClassNotFoundException e2) {
                                throw new Error(e2.toString());
                            }
                        }
                        Class<?>[] implementsClasses = (Class[]) list.toArray(new Class[list.size()]);
                        this.compiler.setTargetImplements(implementsClasses);
                    } else if (arg.equals("-d") && (i = i + 1) < args.length) {
                        this.destinationDir = args[i];
                    } else {
                        badUsage(arg);
                        return null;
                    }
                }
                i++;
            } catch (NumberFormatException e3) {
                badUsage(args[i]);
                return null;
            }
        }
        p(ToolErrorReporter.getMessage("msg.no.file"));
        return null;
    }

    private static void badUsage(String s) {
        System.err.println(ToolErrorReporter.getMessage("msg.jsc.bad.usage", Main.class.getName(), s));
    }

    public void processSource(String[] filenames) {
        String mainClassName;
        File targetTopDir;
        String[] strArr = filenames;
        int i = 0;
        while (i != strArr.length) {
            String filename = strArr[i];
            if (!filename.endsWith(".js")) {
                addError("msg.extension.not.js", filename);
                return;
            }
            File f = new File(filename);
            String source = readSource(f);
            if (source == null) {
                return;
            }
            String mainClassName2 = this.targetName;
            if (mainClassName2 == null) {
                String name = f.getName();
                String nojs = name.substring(0, name.length() - 3);
                mainClassName2 = getClassName(nojs);
            }
            if (this.targetPackage.length() != 0) {
                mainClassName = this.targetPackage + "." + mainClassName2;
            } else {
                mainClassName = mainClassName2;
            }
            Object[] compiled = this.compiler.compileToClassFiles(source, filename, 1, mainClassName);
            if (compiled == null || compiled.length == 0) {
                return;
            }
            if (this.destinationDir != null) {
                targetTopDir = new File(this.destinationDir);
            } else {
                String parent = f.getParent();
                if (parent == null) {
                    targetTopDir = null;
                } else {
                    File targetTopDir2 = new File(parent);
                    targetTopDir = targetTopDir2;
                }
            }
            for (int j = 0; j != compiled.length; j += 2) {
                String className = (String) compiled[j];
                byte[] bytes = (byte[]) compiled[j + 1];
                try {
                    File outfile = getOutputFile(targetTopDir, className);
                    FileOutputStream os = new FileOutputStream(outfile);
                    try {
                        os.write(bytes);
                        os.close();
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } finally {
                        }
                    }
                } catch (IOException ioe) {
                    addFormatedError(ioe.toString());
                }
            }
            i++;
            strArr = filenames;
        }
    }

    private String readSource(File f) {
        String absPath = f.getAbsolutePath();
        if (!f.isFile()) {
            addError("msg.jsfile.not.found", absPath);
            return null;
        }
        try {
            return (String) SourceReader.readFileOrUrl(absPath, true, this.characterEncoding);
        } catch (FileNotFoundException e) {
            addError("msg.couldnt.open", absPath);
            return null;
        } catch (IOException ioe) {
            addFormatedError(ioe.toString());
            return null;
        }
    }

    private File getOutputFile(File parentDir, String className) throws IOException {
        String path = className.replace('.', File.separatorChar);
        File f = new File(parentDir, path.concat(".class"));
        String dirPath = f.getParent();
        if (dirPath != null) {
            File dir = new File(dirPath);
            if (!dir.exists() && !dir.mkdirs()) {
                throw new IOException("Error making output directory " + dirPath);
            }
        }
        return f;
    }

    String getClassName(String name) {
        char[] s = new char[name.length() + 1];
        int j = 0;
        if (!Character.isJavaIdentifierStart(name.charAt(0))) {
            int j2 = 0 + 1;
            s[0] = '_';
            j = j2;
        }
        int i = 0;
        while (i < name.length()) {
            char c = name.charAt(i);
            if (Character.isJavaIdentifierPart(c)) {
                s[j] = c;
            } else {
                s[j] = '_';
            }
            i++;
            j++;
        }
        return new String(s).trim();
    }

    private static void p(String s) {
        System.out.println(s);
    }

    private void addError(String messageId, String arg) {
        String msg;
        if (arg == null) {
            msg = ToolErrorReporter.getMessage(messageId);
        } else {
            msg = ToolErrorReporter.getMessage(messageId, arg);
        }
        addFormatedError(msg);
    }

    private void addFormatedError(String message) {
        this.reporter.error(message, null, -1, null, -1);
    }
}
