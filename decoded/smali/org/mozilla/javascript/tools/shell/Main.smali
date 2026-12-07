.class public Lorg/mozilla/javascript/tools/shell/Main;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;,
        Lorg/mozilla/javascript/tools/shell/Main$ScriptReference;,
        Lorg/mozilla/javascript/tools/shell/Main$IProxy;
    }
.end annotation


# static fields
.field private static final EXITCODE_FILE_NOT_FOUND:I = 0x4

.field private static final EXITCODE_RUNTIME_ERROR:I = 0x3

.field protected static errorReporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

.field protected static exitCode:I

.field static fileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static global:Lorg/mozilla/javascript/tools/shell/Global;

.field static mainModule:Ljava/lang/String;

.field static modulePath:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static processStdin:Z

.field static require:Lorg/mozilla/javascript/commonjs/module/Require;

.field static sandboxed:Z

.field private static final scriptCache:Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;

.field private static securityImpl:Lorg/mozilla/javascript/tools/shell/SecurityProxy;

.field public static shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

.field static useRequire:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 54
    new-instance v0, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-direct {v0}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    .line 56
    new-instance v0, Lorg/mozilla/javascript/tools/shell/Global;

    invoke-direct {v0}, Lorg/mozilla/javascript/tools/shell/Global;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    .line 58
    const/4 v0, 0x0

    sput v0, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 61
    const/4 v1, 0x1

    sput-boolean v1, Lorg/mozilla/javascript/tools/shell/Main;->processStdin:Z

    .line 62
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    .line 65
    sput-boolean v0, Lorg/mozilla/javascript/tools/shell/Main;->sandboxed:Z

    .line 66
    sput-boolean v0, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    .line 69
    new-instance v0, Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;-><init>(I)V

    sput-object v0, Lorg/mozilla/javascript/tools/shell/Main;->scriptCache:Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;

    .line 72
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    new-instance v1, Lorg/mozilla/javascript/tools/shell/Main$IProxy;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/tools/shell/Main$IProxy;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/shell/Global;->initQuitAction(Lorg/mozilla/javascript/tools/shell/QuitAction;)V

    .line 73
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/javascript/Context;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Context;

    .line 53
    invoke-static {p0}, Lorg/mozilla/javascript/tools/shell/Main;->printPromiseWarnings(Lorg/mozilla/javascript/Context;)V

    return-void
.end method

.method static evalInlineScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scriptText"    # Ljava/lang/String;

    .line 201
    const/4 v0, 0x3

    :try_start_0
    const-string v1, "<command>"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v1, v2, v3}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v1

    .line 202
    .local v1, "script":Lorg/mozilla/javascript/Script;
    if-eqz v1, :cond_0

    .line 203
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getShellScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/VirtualMachineError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 208
    .end local v1    # "script":Lorg/mozilla/javascript/Script;
    :catch_0
    move-exception v1

    .line 210
    .local v1, "ex":Ljava/lang/VirtualMachineError;
    invoke-virtual {v1}, Ljava/lang/VirtualMachineError;->printStackTrace()V

    .line 211
    const-string v2, "msg.uncaughtJSException"

    invoke-virtual {v1}, Ljava/lang/VirtualMachineError;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 212
    .local v2, "msg":Ljava/lang/String;
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 213
    sput v0, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    goto :goto_1

    .line 205
    .end local v1    # "ex":Ljava/lang/VirtualMachineError;
    .end local v2    # "msg":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 206
    .local v1, "rex":Lorg/mozilla/javascript/RhinoException;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v2

    invoke-static {v2, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 207
    sput v0, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 214
    .end local v1    # "rex":Lorg/mozilla/javascript/RhinoException;
    :cond_0
    :goto_0
    nop

    .line 215
    :goto_1
    return-void
.end method

.method public static exec([Ljava/lang/String;)I
    .locals 3
    .param p0, "origArgs"    # [Ljava/lang/String;

    .line 150
    new-instance v0, Lorg/mozilla/javascript/tools/ToolErrorReporter;

    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;-><init>(ZLjava/io/PrintStream;)V

    sput-object v0, Lorg/mozilla/javascript/tools/shell/Main;->errorReporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    .line 151
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->errorReporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setErrorReporter(Lorg/mozilla/javascript/ErrorReporter;)V

    .line 152
    invoke-static {p0}, Lorg/mozilla/javascript/tools/shell/Main;->processOptions([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 153
    .local v0, "args":[Ljava/lang/String;
    sget v1, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    if-lez v1, :cond_0

    .line 154
    sget v1, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    return v1

    .line 156
    :cond_0
    sget-boolean v1, Lorg/mozilla/javascript/tools/shell/Main;->processStdin:Z

    if-eqz v1, :cond_1

    .line 157
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    iget-boolean v1, v1, Lorg/mozilla/javascript/tools/shell/Global;->initialized:Z

    if-nez v1, :cond_2

    .line 160
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/Global;->init(Lorg/mozilla/javascript/ContextFactory;)V

    .line 162
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/tools/shell/Main$IProxy;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/tools/shell/Main$IProxy;-><init>(I)V

    .line 163
    .local v1, "iproxy":Lorg/mozilla/javascript/tools/shell/Main$IProxy;
    iput-object v0, v1, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->args:[Ljava/lang/String;

    .line 164
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    .line 166
    sget v2, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    return v2
.end method

.method private static getDigest(Ljava/lang/Object;)[B
    .locals 4
    .param p0, "source"    # Ljava/lang/Object;

    .line 586
    const/4 v0, 0x0

    .line 588
    .local v0, "digest":[B
    if-eqz p0, :cond_1

    .line 589
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 590
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .local v1, "bytes":[B
    goto :goto_0

    .line 592
    .end local v1    # "bytes":[B
    :cond_0
    move-object v1, p0

    check-cast v1, [B

    check-cast v1, [B

    .line 595
    .restart local v1    # "bytes":[B
    :goto_0
    :try_start_0
    const-string v2, "MD5"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 596
    .local v2, "md":Ljava/security/MessageDigest;
    invoke-virtual {v2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    .line 600
    .end local v2    # "md":Ljava/security/MessageDigest;
    goto :goto_1

    .line 597
    :catch_0
    move-exception v2

    .line 599
    .local v2, "nsa":Ljava/security/NoSuchAlgorithmException;
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 603
    .end local v1    # "bytes":[B
    .end local v2    # "nsa":Ljava/security/NoSuchAlgorithmException;
    :cond_1
    :goto_1
    return-object v0
.end method

.method public static getErr()Ljava/io/PrintStream;
    .locals 1

    .line 681
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getErr()Ljava/io/PrintStream;

    move-result-object v0

    return-object v0
.end method

.method public static getGlobal()Lorg/mozilla/javascript/tools/shell/Global;
    .locals 1

    .line 218
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    return-object v0
.end method

.method public static getIn()Ljava/io/InputStream;
    .locals 1

    .line 665
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getIn()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public static getOut()Ljava/io/PrintStream;
    .locals 1

    .line 673
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v0

    return-object v0
.end method

.method static getScope(Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "path"    # Ljava/lang/String;

    .line 226
    sget-boolean v0, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    if-eqz v0, :cond_2

    .line 230
    if-nez p0, :cond_0

    .line 232
    new-instance v0, Ljava/io/File;

    const-string v1, "user.dir"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    .local v0, "uri":Ljava/net/URI;
    goto :goto_1

    .line 235
    .end local v0    # "uri":Ljava/net/URI;
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/tools/SourceReader;->toUrl(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 237
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .restart local v0    # "uri":Ljava/net/URI;
    goto :goto_0

    .line 238
    .end local v0    # "uri":Ljava/net/URI;
    :catch_0
    move-exception v0

    .line 240
    .local v0, "x":Ljava/net/URISyntaxException;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 241
    .local v0, "uri":Ljava/net/URI;
    :goto_0
    goto :goto_1

    .line 243
    .end local v0    # "uri":Ljava/net/URI;
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 246
    .restart local v0    # "uri":Ljava/net/URI;
    :goto_1
    new-instance v1, Lorg/mozilla/javascript/commonjs/module/ModuleScope;

    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lorg/mozilla/javascript/commonjs/module/ModuleScope;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/net/URI;Ljava/net/URI;)V

    return-object v1

    .line 248
    .end local v0    # "uri":Ljava/net/URI;
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    return-object v0
.end method

.method static getShellScope()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 222
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/javascript/tools/shell/Main;->getScope(Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private static initJavaPolicySecuritySupport()V
    .locals 4

    .line 412
    :try_start_0
    const-string v0, "org.mozilla.javascript.tools.shell.JavaPolicySecurity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 413
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/tools/shell/SecurityProxy;

    sput-object v1, Lorg/mozilla/javascript/tools/shell/Main;->securityImpl:Lorg/mozilla/javascript/tools/shell/SecurityProxy;

    .line 414
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->securityImpl:Lorg/mozilla/javascript/tools/shell/SecurityProxy;

    invoke-static {v1}, Lorg/mozilla/javascript/SecurityController;->initGlobal(Lorg/mozilla/javascript/SecurityController;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 415
    return-void

    .line 416
    .end local v0    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    goto :goto_0

    :catch_4
    move-exception v0

    goto :goto_0

    :catch_5
    move-exception v0

    .line 422
    .local v0, "ex":Ljava/lang/Throwable;
    :goto_0
    nop

    .line 424
    .local v0, "exObj":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can not load security support: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static loadCompiledScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;[BLjava/lang/Object;)Lorg/mozilla/javascript/Script;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "securityDomain"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 609
    if-eqz p2, :cond_3

    .line 614
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 615
    .local v0, "nameStart":I
    if-gez v0, :cond_0

    .line 616
    const/4 v0, 0x0

    goto :goto_0

    .line 618
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 620
    :goto_0
    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 621
    .local v1, "nameEnd":I
    if-ge v1, v0, :cond_1

    .line 624
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 626
    :cond_1
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 628
    .local v2, "name":Ljava/lang/String;
    nop

    .line 629
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getApplicationClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v3, p3}, Lorg/mozilla/javascript/SecurityController;->createLoader(Ljava/lang/ClassLoader;Ljava/lang/Object;)Lorg/mozilla/javascript/GeneratedClassLoader;

    move-result-object v3

    .line 630
    .local v3, "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    invoke-interface {v3, v2, p2}, Lorg/mozilla/javascript/GeneratedClassLoader;->defineClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v4

    .line 631
    .local v4, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v3, v4}, Lorg/mozilla/javascript/GeneratedClassLoader;->linkClass(Ljava/lang/Class;)V

    .line 632
    const-class v5, Lorg/mozilla/javascript/Script;

    invoke-virtual {v5, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 635
    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Script;

    return-object v5

    .line 633
    :cond_2
    const-string v5, "msg.must.implement.Script"

    invoke-static {v5}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v5

    .end local v0    # "nameStart":I
    .end local v1    # "nameEnd":I
    .end local v2    # "name":Ljava/lang/String;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "data":[B
    .end local p3    # "securityDomain":Ljava/lang/Object;
    throw v5
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 636
    .end local v3    # "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    .end local v4    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v0    # "nameStart":I
    .restart local v1    # "nameEnd":I
    .restart local v2    # "name":Ljava/lang/String;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "data":[B
    .restart local p3    # "securityDomain":Ljava/lang/Object;
    :catch_0
    move-exception v3

    goto :goto_1

    :catch_1
    move-exception v3

    goto :goto_1

    :catch_2
    move-exception v3

    goto :goto_1

    :catch_3
    move-exception v3

    .line 640
    .local v3, "ex":Ljava/lang/ReflectiveOperationException;
    :goto_1
    invoke-virtual {v3}, Ljava/lang/ReflectiveOperationException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 641
    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v4

    .line 610
    .end local v0    # "nameStart":I
    .end local v1    # "nameEnd":I
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "ex":Ljava/lang/ReflectiveOperationException;
    :cond_3
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 2
    .param p0, "args"    # [Ljava/lang/String;

    .line 135
    :try_start_0
    const-string v0, "rhino.use_java_policy_security"

    invoke-static {v0}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->initJavaPolicySecuritySupport()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    :cond_0
    goto :goto_0

    .line 138
    :catch_0
    move-exception v0

    .line 139
    .local v0, "ex":Ljava/lang/SecurityException;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/SecurityException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 142
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :goto_0
    invoke-static {p0}, Lorg/mozilla/javascript/tools/shell/Main;->exec([Ljava/lang/String;)I

    move-result v0

    .line 143
    .local v0, "result":I
    if-eqz v0, :cond_1

    .line 144
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 146
    :cond_1
    return-void
.end method

.method private static printPromiseWarnings(Lorg/mozilla/javascript/Context;)V
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;

    .line 646
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getUnhandledPromiseTracker()Lorg/mozilla/javascript/UnhandledRejectionTracker;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/UnhandledRejectionTracker;->enumerate()Ljava/util/List;

    move-result-object v0

    .line 647
    .local v0, "unhandled":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 648
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 649
    .local v1, "result":Ljava/lang/Object;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unhandled rejected promise: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 650
    .local v2, "msg":Ljava/lang/String;
    instance-of v3, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v3, :cond_0

    .line 651
    move-object v3, v1

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    const-string v4, "stack"

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 652
    .local v3, "stack":Ljava/lang/Object;
    if-eqz v3, :cond_0

    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v3, v4, :cond_0

    .line 653
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 656
    .end local v3    # "stack":Ljava/lang/Object;
    :cond_0
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 657
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_1

    .line 658
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  and "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 659
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " other unhandled rejected promises"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 658
    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 662
    .end local v1    # "result":Ljava/lang/Object;
    .end local v2    # "msg":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method public static processFile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 540
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->securityImpl:Lorg/mozilla/javascript/tools/shell/SecurityProxy;

    if-nez v0, :cond_0

    .line 541
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/javascript/tools/shell/Main;->processFileSecure(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 543
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->securityImpl:Lorg/mozilla/javascript/tools/shell/SecurityProxy;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/javascript/tools/shell/SecurityProxy;->callProcessFileSecure(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V

    .line 545
    :goto_0
    return-void
.end method

.method public static processFileNoThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "filename"    # Ljava/lang/String;

    .line 520
    const/4 v0, 0x3

    :try_start_0
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/tools/shell/Main;->processFile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/VirtualMachineError; {:try_start_0 .. :try_end_0} :catch_0

    .line 535
    :goto_0
    goto :goto_1

    .line 529
    :catch_0
    move-exception v1

    .line 531
    .local v1, "ex":Ljava/lang/VirtualMachineError;
    invoke-virtual {v1}, Ljava/lang/VirtualMachineError;->printStackTrace()V

    .line 532
    const-string v2, "msg.uncaughtJSException"

    invoke-virtual {v1}, Ljava/lang/VirtualMachineError;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 533
    .local v2, "msg":Ljava/lang/String;
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 534
    sput v0, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    goto :goto_1

    .line 526
    .end local v1    # "ex":Ljava/lang/VirtualMachineError;
    .end local v2    # "msg":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 527
    .local v1, "rex":Lorg/mozilla/javascript/RhinoException;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v2

    invoke-static {v2, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 528
    sput v0, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .end local v1    # "rex":Lorg/mozilla/javascript/RhinoException;
    goto :goto_0

    .line 521
    :catch_2
    move-exception v0

    .line 522
    .local v0, "ioex":Ljava/io/IOException;
    nop

    .line 524
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 523
    const-string v2, "msg.couldnt.read.source"

    invoke-static {v2, p2, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 522
    invoke-static {v1}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 525
    const/4 v1, 0x4

    sput v1, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .end local v0    # "ioex":Ljava/io/IOException;
    goto :goto_0

    .line 536
    :goto_1
    return-void
.end method

.method static processFileSecure(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "securityDomain"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 550
    const-string v0, ".class"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    .line 551
    .local v0, "isClass":Z
    xor-int/lit8 v1, v0, 0x1

    invoke-static {p2, v1}, Lorg/mozilla/javascript/tools/shell/Main;->readFileOrUrl(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v1

    .line 553
    .local v1, "source":Ljava/lang/Object;
    invoke-static {v1}, Lorg/mozilla/javascript/tools/shell/Main;->getDigest(Ljava/lang/Object;)[B

    move-result-object v2

    .line 554
    .local v2, "digest":[B
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getOptimizationLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 555
    .local v3, "key":Ljava/lang/String;
    sget-object v4, Lorg/mozilla/javascript/tools/shell/Main;->scriptCache:Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;->get(Ljava/lang/String;[B)Lorg/mozilla/javascript/tools/shell/Main$ScriptReference;

    move-result-object v4

    .line 556
    .local v4, "ref":Lorg/mozilla/javascript/tools/shell/Main$ScriptReference;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lorg/mozilla/javascript/tools/shell/Main$ScriptReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Script;

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 558
    .local v5, "script":Lorg/mozilla/javascript/Script;
    :goto_0
    if-nez v5, :cond_5

    .line 559
    if-eqz v0, :cond_1

    .line 560
    move-object v6, v1

    check-cast v6, [B

    check-cast v6, [B

    invoke-static {p0, p2, v6, p3}, Lorg/mozilla/javascript/tools/shell/Main;->loadCompiledScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;[BLjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v5

    goto :goto_3

    .line 562
    :cond_1
    move-object v6, v1

    check-cast v6, Ljava/lang/String;

    .line 566
    .local v6, "strSrc":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x23

    if-ne v7, v8, :cond_4

    .line 567
    const/4 v7, 0x1

    .local v7, "i":I
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v7, v8, :cond_4

    .line 568
    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 569
    .local v8, "c":I
    const/16 v9, 0xa

    if-eq v8, v9, :cond_3

    const/16 v9, 0xd

    if-ne v8, v9, :cond_2

    goto :goto_2

    .line 567
    .end local v8    # "c":I
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 570
    .restart local v8    # "c":I
    :cond_3
    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 571
    nop

    .line 575
    .end local v7    # "i":I
    .end local v8    # "c":I
    :cond_4
    const/4 v7, 0x1

    invoke-virtual {p0, v6, p2, v7, p3}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v5

    .line 577
    .end local v6    # "strSrc":Ljava/lang/String;
    :goto_3
    sget-object v6, Lorg/mozilla/javascript/tools/shell/Main;->scriptCache:Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;

    invoke-virtual {v6, v3, v2, v5}, Lorg/mozilla/javascript/tools/shell/Main$ScriptCache;->put(Ljava/lang/String;[BLorg/mozilla/javascript/Script;)V

    .line 580
    :cond_5
    if-eqz v5, :cond_6

    .line 581
    invoke-interface {v5, p0, p1}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    .line 583
    :cond_6
    return-void
.end method

.method static processFiles(Lorg/mozilla/javascript/Context;[Ljava/lang/String;)V
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "args"    # [Ljava/lang/String;

    .line 173
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/Object;

    .line 174
    .local v0, "array":[Ljava/lang/Object;
    const/4 v1, 0x0

    array-length v2, p1

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 175
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 176
    .local v1, "argsObj":Lorg/mozilla/javascript/Scriptable;
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    const-string v3, "arguments"

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v1, v4}, Lorg/mozilla/javascript/tools/shell/Global;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 178
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 180
    .local v3, "file":Ljava/lang/String;
    const/4 v4, 0x3

    :try_start_0
    invoke-static {p0, v3}, Lorg/mozilla/javascript/tools/shell/Main;->processSource(Lorg/mozilla/javascript/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/VirtualMachineError; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    :goto_1
    goto :goto_2

    .line 189
    :catch_0
    move-exception v5

    .line 191
    .local v5, "ex":Ljava/lang/VirtualMachineError;
    invoke-virtual {v5}, Ljava/lang/VirtualMachineError;->printStackTrace()V

    .line 192
    const-string v6, "msg.uncaughtJSException"

    invoke-virtual {v5}, Ljava/lang/VirtualMachineError;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 193
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 194
    sput v4, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    goto :goto_2

    .line 186
    .end local v5    # "ex":Ljava/lang/VirtualMachineError;
    .end local v6    # "msg":Ljava/lang/String;
    :catch_1
    move-exception v5

    .line 187
    .local v5, "rex":Lorg/mozilla/javascript/RhinoException;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v6

    invoke-static {v6, v5}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 188
    sput v4, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .end local v5    # "rex":Lorg/mozilla/javascript/RhinoException;
    goto :goto_1

    .line 181
    :catch_2
    move-exception v4

    .line 182
    .local v4, "ioex":Ljava/io/IOException;
    nop

    .line 184
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    .line 183
    const-string v6, "msg.couldnt.read.source"

    invoke-static {v6, v3, v5}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 182
    invoke-static {v5}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 185
    const/4 v5, 0x4

    sput v5, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .end local v4    # "ioex":Ljava/io/IOException;
    goto :goto_1

    .line 196
    .end local v3    # "file":Ljava/lang/String;
    :goto_2
    goto :goto_0

    .line 197
    :cond_0
    return-void
.end method

.method public static processOptions([Ljava/lang/String;)[Ljava/lang/String;
    .locals 9
    .param p0, "args"    # [Ljava/lang/String;

    .line 255
    const/4 v0, 0x0

    .line 256
    .local v0, "i":I
    :goto_0
    array-length v1, p0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 257
    new-array v1, v2, [Ljava/lang/String;

    return-object v1

    .line 259
    :cond_0
    aget-object v1, p0, v0

    .line 260
    .local v1, "arg":Ljava/lang/String;
    const-string v3, "-"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 261
    sput-boolean v2, Lorg/mozilla/javascript/tools/shell/Main;->processStdin:Z

    .line 262
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    sput-object v1, Lorg/mozilla/javascript/tools/shell/Main;->mainModule:Ljava/lang/String;

    .line 264
    array-length v3, p0

    sub-int/2addr v3, v0

    sub-int/2addr v3, v5

    new-array v3, v3, [Ljava/lang/String;

    .line 265
    .local v3, "result":[Ljava/lang/String;
    add-int/lit8 v4, v0, 0x1

    array-length v6, p0

    sub-int/2addr v6, v0

    sub-int/2addr v6, v5

    invoke-static {p0, v4, v3, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 266
    return-object v3

    .line 268
    .end local v3    # "result":[Ljava/lang/String;
    :cond_1
    const-string v4, "-version"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-class v6, Lorg/mozilla/javascript/tools/shell/Main;

    const-string v7, "msg.shell.usage"

    const/4 v8, 0x0

    if-eqz v4, :cond_4

    .line 269
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_2

    .line 270
    move-object v2, v1

    .line 271
    .local v2, "usageError":Ljava/lang/String;
    goto/16 :goto_5

    .line 275
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_2
    :try_start_0
    aget-object v2, p0, v0

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    .local v2, "version":I
    nop

    .line 280
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->isValidLanguageVersion(I)Z

    move-result v3

    if-nez v3, :cond_3

    .line 281
    aget-object v3, p0, v0

    .line 282
    .local v3, "usageError":Ljava/lang/String;
    move-object v2, v3

    goto/16 :goto_5

    .line 284
    .end local v3    # "usageError":Ljava/lang/String;
    :cond_3
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setLanguageVersion(I)V

    .line 285
    goto/16 :goto_4

    .line 276
    .end local v2    # "version":I
    :catch_0
    move-exception v2

    .line 277
    .local v2, "ex":Ljava/lang/NumberFormatException;
    aget-object v3, p0, v0

    .line 278
    .restart local v3    # "usageError":Ljava/lang/String;
    move-object v2, v3

    goto/16 :goto_5

    .line 287
    .end local v2    # "ex":Ljava/lang/NumberFormatException;
    .end local v3    # "usageError":Ljava/lang/String;
    :cond_4
    const-string v4, "-opt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a

    const-string v4, "-O"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_2

    .line 309
    :cond_5
    const-string v4, "-encoding"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 310
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_6

    .line 311
    move-object v2, v1

    .line 312
    .local v2, "usageError":Ljava/lang/String;
    goto/16 :goto_5

    .line 314
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_6
    aget-object v2, p0, v0

    .line 315
    .local v2, "enc":Ljava/lang/String;
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setCharacterEncoding(Ljava/lang/String;)V

    .line 316
    goto/16 :goto_4

    .line 318
    .end local v2    # "enc":Ljava/lang/String;
    :cond_7
    const-string v4, "-strict"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 319
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setStrictMode(Z)V

    .line 320
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setAllowReservedKeywords(Z)V

    .line 321
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->errorReporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->setIsReportingWarnings(Z)V

    .line 322
    goto/16 :goto_4

    .line 324
    :cond_8
    const-string v4, "-fatal-warnings"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 325
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setWarningAsError(Z)V

    .line 326
    goto/16 :goto_4

    .line 328
    :cond_9
    const-string v4, "-e"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 329
    sput-boolean v2, Lorg/mozilla/javascript/tools/shell/Main;->processStdin:Z

    .line 330
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_a

    .line 331
    move-object v2, v1

    .line 332
    .local v2, "usageError":Ljava/lang/String;
    goto/16 :goto_5

    .line 334
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_a
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    iget-boolean v2, v2, Lorg/mozilla/javascript/tools/shell/Global;->initialized:Z

    if-nez v2, :cond_b

    .line 335
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/shell/Global;->init(Lorg/mozilla/javascript/ContextFactory;)V

    .line 337
    :cond_b
    new-instance v2, Lorg/mozilla/javascript/tools/shell/Main$IProxy;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/tools/shell/Main$IProxy;-><init>(I)V

    .line 338
    .local v2, "iproxy":Lorg/mozilla/javascript/tools/shell/Main$IProxy;
    aget-object v3, p0, v0

    iput-object v3, v2, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->scriptText:Ljava/lang/String;

    .line 339
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    .line 340
    goto/16 :goto_4

    .line 342
    .end local v2    # "iproxy":Lorg/mozilla/javascript/tools/shell/Main$IProxy;
    :cond_c
    const-string v4, "-require"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 343
    sput-boolean v5, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    .line 344
    goto/16 :goto_4

    .line 346
    :cond_d
    const-string v4, "-sandbox"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 347
    sput-boolean v5, Lorg/mozilla/javascript/tools/shell/Main;->sandboxed:Z

    .line 348
    sput-boolean v5, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    .line 349
    goto/16 :goto_4

    .line 351
    :cond_e
    const-string v4, "-modules"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 352
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_f

    .line 353
    move-object v2, v1

    .line 354
    .local v2, "usageError":Ljava/lang/String;
    goto/16 :goto_5

    .line 356
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_f
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->modulePath:Ljava/util/List;

    if-nez v2, :cond_10

    .line 357
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Lorg/mozilla/javascript/tools/shell/Main;->modulePath:Ljava/util/List;

    .line 359
    :cond_10
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->modulePath:Ljava/util/List;

    aget-object v3, p0, v0

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    sput-boolean v5, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    .line 361
    goto/16 :goto_4

    .line 363
    :cond_11
    const-string v4, "-w"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 364
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->errorReporter:Lorg/mozilla/javascript/tools/ToolErrorReporter;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->setIsReportingWarnings(Z)V

    .line 365
    goto/16 :goto_4

    .line 367
    :cond_12
    const-string v4, "-f"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 368
    sput-boolean v2, Lorg/mozilla/javascript/tools/shell/Main;->processStdin:Z

    .line 369
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_13

    .line 370
    move-object v2, v1

    .line 371
    .restart local v2    # "usageError":Ljava/lang/String;
    goto/16 :goto_5

    .line 373
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_13
    aget-object v2, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 374
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4

    .line 376
    :cond_14
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->fileList:Ljava/util/List;

    aget-object v3, p0, v0

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    aget-object v2, p0, v0

    sput-object v2, Lorg/mozilla/javascript/tools/shell/Main;->mainModule:Ljava/lang/String;

    .line 379
    goto/16 :goto_4

    .line 381
    :cond_15
    const-string v2, "-sealedlib"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 382
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/shell/Global;->setSealedStdLib(Z)V

    .line 383
    goto :goto_4

    .line 385
    :cond_16
    const-string v2, "-debug"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 386
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setGeneratingDebug(Z)V

    .line 387
    goto :goto_4

    .line 389
    :cond_17
    const-string v2, "-?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "-help"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_1

    .line 398
    :cond_18
    move-object v2, v1

    .line 399
    .restart local v2    # "usageError":Ljava/lang/String;
    goto :goto_5

    .line 391
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_19
    :goto_1
    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v2

    .line 394
    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 393
    invoke-static {v7, v3}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 392
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 395
    sput v5, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 396
    return-object v8

    .line 288
    :cond_1a
    :goto_2
    add-int/lit8 v0, v0, 0x1

    array-length v2, p0

    if-ne v0, v2, :cond_1b

    .line 289
    move-object v2, v1

    .line 290
    .restart local v2    # "usageError":Ljava/lang/String;
    goto :goto_5

    .line 294
    .end local v2    # "usageError":Ljava/lang/String;
    :cond_1b
    :try_start_1
    aget-object v2, p0, v0

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 298
    .local v2, "opt":I
    nop

    .line 299
    const/4 v3, -0x2

    if-ne v2, v3, :cond_1c

    .line 301
    const/4 v2, -0x1

    goto :goto_3

    .line 302
    :cond_1c
    invoke-static {v2}, Lorg/mozilla/javascript/Context;->isValidOptimizationLevel(I)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 303
    aget-object v3, p0, v0

    .line 304
    .restart local v3    # "usageError":Ljava/lang/String;
    move-object v2, v3

    goto :goto_5

    .line 306
    .end local v3    # "usageError":Ljava/lang/String;
    :cond_1d
    :goto_3
    sget-object v3, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->setOptimizationLevel(I)V

    .line 307
    nop

    .line 255
    .end local v1    # "arg":Ljava/lang/String;
    .end local v2    # "opt":I
    :goto_4
    add-int/2addr v0, v5

    goto/16 :goto_0

    .line 295
    .restart local v1    # "arg":Ljava/lang/String;
    :catch_1
    move-exception v2

    .line 296
    .local v2, "ex":Ljava/lang/NumberFormatException;
    aget-object v3, p0, v0

    .line 297
    .restart local v3    # "usageError":Ljava/lang/String;
    move-object v2, v3

    .line 402
    .end local v0    # "i":I
    .end local v1    # "arg":Ljava/lang/String;
    .end local v3    # "usageError":Ljava/lang/String;
    .local v2, "usageError":Ljava/lang/String;
    :goto_5
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v0

    const-string v1, "msg.shell.invalid"

    invoke-static {v1, v2}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 403
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/Global;->getOut()Ljava/io/PrintStream;

    move-result-object v0

    .line 404
    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 405
    sput v5, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 406
    return-object v8
.end method

.method public static processSource(Lorg/mozilla/javascript/Context;Ljava/lang/String;)V
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 436
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-eqz v2, :cond_2

    const-string v0, "-"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 511
    :cond_0
    sget-boolean v0, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->mainModule:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 512
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->require:Lorg/mozilla/javascript/commonjs/module/Require;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/commonjs/module/Require;->requireMain(Lorg/mozilla/javascript/Context;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    goto/16 :goto_8

    .line 514
    :cond_1
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/tools/shell/Main;->getScope(Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    invoke-static {v1, v0, v2}, Lorg/mozilla/javascript/tools/shell/Main;->processFile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 437
    :cond_2
    :goto_0
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getShellScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 439
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->getCharacterEncoding()Ljava/lang/String;

    move-result-object v4

    .line 440
    .local v4, "charEnc":Ljava/lang/String;
    if-eqz v4, :cond_3

    .line 441
    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    move-object v5, v0

    .local v0, "cs":Ljava/nio/charset/Charset;
    goto :goto_1

    .line 443
    .end local v0    # "cs":Ljava/nio/charset/Charset;
    :cond_3
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    move-object v5, v0

    .line 445
    .local v5, "cs":Ljava/nio/charset/Charset;
    :goto_1
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/tools/shell/Global;->getConsole(Ljava/nio/charset/Charset;)Lorg/mozilla/javascript/tools/shell/ShellConsole;

    move-result-object v6

    .line 446
    .local v6, "console":Lorg/mozilla/javascript/tools/shell/ShellConsole;
    if-nez v2, :cond_4

    .line 448
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getImplementationVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->println(Ljava/lang/String;)V

    .line 451
    :cond_4
    const/4 v0, 0x1

    .line 452
    .local v0, "lineno":I
    const/4 v7, 0x0

    .line 453
    .local v7, "hitEOF":Z
    :goto_2
    if-nez v7, :cond_b

    .line 454
    sget-object v8, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v8, v1}, Lorg/mozilla/javascript/tools/shell/Global;->getPrompts(Lorg/mozilla/javascript/Context;)[Ljava/lang/String;

    move-result-object v8

    .line 455
    .local v8, "prompts":[Ljava/lang/String;
    const/4 v9, 0x0

    .line 456
    .local v9, "prompt":Ljava/lang/String;
    if-nez v2, :cond_5

    const/4 v10, 0x0

    aget-object v9, v8, v10

    .line 457
    :cond_5
    invoke-virtual {v6}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->flush()V

    .line 458
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object v11, v9

    move v9, v0

    .line 464
    .end local v0    # "lineno":I
    .local v9, "lineno":I
    .local v10, "source":Ljava/lang/StringBuilder;
    .local v11, "prompt":Ljava/lang/String;
    :goto_3
    :try_start_0
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->readLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 468
    .local v0, "newline":Ljava/lang/String;
    nop

    .line 469
    if-nez v0, :cond_6

    .line 470
    const/4 v7, 0x1

    .line 471
    goto :goto_4

    .line 473
    :cond_6
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v13, 0xa

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 474
    add-int/lit8 v9, v9, 0x1

    .line 475
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/Context;->stringIsCompilableUnit(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto :goto_4

    .line 476
    :cond_7
    const/4 v12, 0x1

    aget-object v11, v8, v12

    .line 477
    .end local v0    # "newline":Ljava/lang/String;
    goto :goto_3

    .line 465
    :catch_0
    move-exception v0

    move-object v12, v0

    move-object v0, v12

    .line 466
    .local v0, "ioe":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->println(Ljava/lang/String;)V

    .line 467
    nop

    .line 479
    .end local v0    # "ioe":Ljava/io/IOException;
    :goto_4
    :try_start_1
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 480
    .local v13, "finalSource":Ljava/lang/String;
    const-string v0, "<stdin>"

    const/4 v14, 0x0

    invoke-virtual {v1, v13, v0, v9, v14}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v0

    move-object v14, v0

    .line 481
    .local v14, "script":Lorg/mozilla/javascript/Script;
    if-eqz v14, :cond_a

    .line 482
    invoke-interface {v14, v1, v3}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    .line 484
    .local v15, "result":Ljava/lang/Object;
    invoke-static {}, Lorg/mozilla/javascript/Context;->getUndefinedValue()Ljava/lang/Object;

    move-result-object v0

    if-eq v15, v0, :cond_9

    instance-of v0, v15, Lorg/mozilla/javascript/Function;

    if-eqz v0, :cond_8

    .line 486
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v12, "function"

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/VirtualMachineError; {:try_start_1 .. :try_end_1} :catch_2

    if-nez v0, :cond_9

    .line 488
    :cond_8
    :try_start_2
    invoke-static {v15}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->println(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/VirtualMachineError; {:try_start_2 .. :try_end_2} :catch_2

    .line 491
    goto :goto_5

    .line 489
    :catch_1
    move-exception v0

    .line 490
    .local v0, "rex":Lorg/mozilla/javascript/RhinoException;
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v12

    invoke-static {v12, v0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 493
    .end local v0    # "rex":Lorg/mozilla/javascript/RhinoException;
    :cond_9
    :goto_5
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/shell/Global;->history:Lorg/mozilla/javascript/NativeArray;

    .line 494
    .local v0, "h":Lorg/mozilla/javascript/NativeArray;
    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1, v0, v10}, Lorg/mozilla/javascript/NativeArray;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 496
    .end local v0    # "h":Lorg/mozilla/javascript/NativeArray;
    .end local v15    # "result":Ljava/lang/Object;
    :cond_a
    invoke-static/range {p0 .. p0}, Lorg/mozilla/javascript/tools/shell/Main;->printPromiseWarnings(Lorg/mozilla/javascript/Context;)V
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/VirtualMachineError; {:try_start_3 .. :try_end_3} :catch_2

    .end local v13    # "finalSource":Ljava/lang/String;
    .end local v14    # "script":Lorg/mozilla/javascript/Script;
    goto :goto_6

    .line 500
    :catch_2
    move-exception v0

    .line 502
    .local v0, "ex":Ljava/lang/VirtualMachineError;
    invoke-virtual {v0}, Ljava/lang/VirtualMachineError;->printStackTrace()V

    .line 503
    nop

    .line 504
    invoke-virtual {v0}, Ljava/lang/VirtualMachineError;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "msg.uncaughtJSException"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->getMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 505
    .local v1, "msg":Ljava/lang/String;
    invoke-static {v1}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 506
    const/4 v2, 0x3

    sput v2, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    goto :goto_7

    .line 497
    .end local v0    # "ex":Ljava/lang/VirtualMachineError;
    .end local v1    # "msg":Ljava/lang/String;
    :catch_3
    move-exception v0

    const/4 v2, 0x3

    .line 498
    .local v0, "rex":Lorg/mozilla/javascript/RhinoException;
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 499
    sput v2, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 507
    .end local v0    # "rex":Lorg/mozilla/javascript/RhinoException;
    :goto_6
    nop

    .line 508
    .end local v8    # "prompts":[Ljava/lang/String;
    .end local v10    # "source":Ljava/lang/StringBuilder;
    .end local v11    # "prompt":Ljava/lang/String;
    :goto_7
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v0, v9

    goto/16 :goto_2

    .line 509
    .end local v9    # "lineno":I
    .local v0, "lineno":I
    :cond_b
    invoke-virtual {v6}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->println()V

    .line 510
    invoke-virtual {v6}, Lorg/mozilla/javascript/tools/shell/ShellConsole;->flush()V

    .line 511
    .end local v0    # "lineno":I
    .end local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "charEnc":Ljava/lang/String;
    .end local v5    # "cs":Ljava/nio/charset/Charset;
    .end local v6    # "console":Lorg/mozilla/javascript/tools/shell/ShellConsole;
    .end local v7    # "hitEOF":Z
    nop

    .line 516
    :goto_8
    return-void
.end method

.method private static readFileOrUrl(Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 1
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "convertToString"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 695
    sget-object v0, Lorg/mozilla/javascript/tools/shell/Main;->shellContextFactory:Lorg/mozilla/javascript/tools/shell/ShellContextFactory;

    .line 696
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ShellContextFactory;->getCharacterEncoding()Ljava/lang/String;

    move-result-object v0

    .line 695
    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/tools/SourceReader;->readFileOrUrl(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static setErr(Ljava/io/PrintStream;)V
    .locals 1
    .param p0, "err"    # Ljava/io/PrintStream;

    .line 685
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/tools/shell/Global;->setErr(Ljava/io/PrintStream;)V

    .line 686
    return-void
.end method

.method public static setIn(Ljava/io/InputStream;)V
    .locals 1
    .param p0, "in"    # Ljava/io/InputStream;

    .line 669
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/tools/shell/Global;->setIn(Ljava/io/InputStream;)V

    .line 670
    return-void
.end method

.method public static setOut(Ljava/io/PrintStream;)V
    .locals 1
    .param p0, "out"    # Ljava/io/PrintStream;

    .line 677
    invoke-static {}, Lorg/mozilla/javascript/tools/shell/Main;->getGlobal()Lorg/mozilla/javascript/tools/shell/Global;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/tools/shell/Global;->setOut(Ljava/io/PrintStream;)V

    .line 678
    return-void
.end method
