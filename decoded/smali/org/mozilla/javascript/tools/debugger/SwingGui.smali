.class public Lorg/mozilla/javascript/tools/debugger/SwingGui;
.super Ljavax/swing/JFrame;
.source "SwingGui.java"

# interfaces
.implements Lorg/mozilla/javascript/tools/debugger/GuiCallback;


# static fields
.field private static final serialVersionUID:J = -0x7208c10b13b21fc5L


# instance fields
.field private awtEventQueue:Ljava/awt/EventQueue;

.field private console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

.field private context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

.field private currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

.field private desk:Ljavax/swing/JDesktopPane;

.field dim:Lorg/mozilla/javascript/tools/debugger/Dim;

.field dlg:Ljavax/swing/JFileChooser;

.field private exitAction:Ljava/lang/Runnable;

.field private final fileWindows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/tools/debugger/FileWindow;",
            ">;"
        }
    .end annotation
.end field

.field private menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

.field private split1:Ljavax/swing/JSplitPane;

.field private statusBar:Ljavax/swing/JLabel;

.field private toolBar:Ljavax/swing/JToolBar;

.field private final toplevels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/swing/JFrame;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/tools/debugger/Dim;Ljava/lang/String;)V
    .locals 1
    .param p1, "dim"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p2, "title"    # Ljava/lang/String;

    .line 175
    invoke-direct {p0, p2}, Ljavax/swing/JFrame;-><init>(Ljava/lang/String;)V

    .line 154
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 155
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toplevels:Ljava/util/Map;

    .line 158
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 159
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->fileWindows:Ljava/util/Map;

    .line 176
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 177
    invoke-direct {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->init()V

    .line 178
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/tools/debugger/Dim;->setGuiCallback(Lorg/mozilla/javascript/tools/debugger/GuiCallback;)V

    .line 179
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/SwingGui;

    .line 118
    invoke-direct {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->exit()V

    return-void
.end method

.method private chooseFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "title"    # Ljava/lang/String;

    .line 637
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v0, p1}, Ljavax/swing/JFileChooser;->setDialogTitle(Ljava/lang/String;)V

    .line 638
    const/4 v0, 0x0

    .line 639
    .local v0, "CWD":Ljava/io/File;
    const-string v1, "user.dir"

    invoke-static {v1}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 640
    .local v2, "dir":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 641
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    .line 643
    :cond_0
    if-eqz v0, :cond_1

    .line 644
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v3, v0}, Ljavax/swing/JFileChooser;->setCurrentDirectory(Ljava/io/File;)V

    .line 646
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v3, p0}, Ljavax/swing/JFileChooser;->showOpenDialog(Ljava/awt/Component;)I

    move-result v3

    .line 647
    .local v3, "returnVal":I
    if-nez v3, :cond_2

    .line 649
    :try_start_0
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v4}, Ljavax/swing/JFileChooser;->getSelectedFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    .line 650
    .local v4, "result":Ljava/lang/String;
    iget-object v5, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v5}, Ljavax/swing/JFileChooser;->getSelectedFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    move-object v0, v5

    .line 651
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v5

    .line 652
    .local v5, "props":Ljava/util/Properties;
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    invoke-static {v5}, Ljava/lang/System;->setProperties(Ljava/util/Properties;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 654
    return-object v4

    .line 656
    .end local v4    # "result":Ljava/lang/String;
    .end local v5    # "props":Ljava/util/Properties;
    :catch_0
    move-exception v1

    goto :goto_0

    .line 655
    :catch_1
    move-exception v1

    .line 657
    nop

    .line 659
    :cond_2
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private exit()V
    .locals 2

    .line 346
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->exitAction:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 347
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->exitAction:Ljava/lang/Runnable;

    invoke-static {v0}, Ljavax/swing/SwingUtilities;->invokeLater(Ljava/lang/Runnable;)V

    .line 349
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/Dim;->setReturnValue(I)V

    .line 350
    return-void
.end method

.method private getSelectedFrame()Ljavax/swing/JInternalFrame;
    .locals 3

    .line 664
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getAllFrames()[Ljavax/swing/JInternalFrame;

    move-result-object v0

    .line 665
    .local v0, "frames":[Ljavax/swing/JInternalFrame;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 666
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljavax/swing/JInternalFrame;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 667
    aget-object v2, v0, v1

    return-object v2

    .line 665
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 670
    .end local v1    # "i":I
    :cond_1
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v0, v1

    return-object v1
.end method

.method static getShortName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "url"    # Ljava/lang/String;

    .line 362
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 363
    .local v0, "lastSlash":I
    if-gez v0, :cond_0

    .line 364
    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 366
    :cond_0
    move-object v1, p0

    .line 367
    .local v1, "shortName":Ljava/lang/String;
    if-ltz v0, :cond_1

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 368
    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 370
    :cond_1
    return-object v1
.end method

.method private getWindowMenu()Ljavax/swing/JMenu;
    .locals 2

    .line 632
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/Menubar;->getMenu(I)Ljavax/swing/JMenu;

    move-result-object v0

    return-object v0
.end method

.method private init()V
    .locals 16

    .line 223
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/tools/debugger/Menubar;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    .line 224
    iget-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->setJMenuBar(Ljavax/swing/JMenuBar;)V

    .line 225
    new-instance v1, Ljavax/swing/JToolBar;

    invoke-direct {v1}, Ljavax/swing/JToolBar;-><init>()V

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    .line 228
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "Break (Pause)"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Go (F5)"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "Step Into (F11)"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "Step Over (F7)"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "Step Out (F8)"

    aput-object v5, v1, v2

    .line 231
    .local v1, "toolTips":[Ljava/lang/String;
    const/4 v2, 0x0

    .line 232
    .local v2, "count":I
    new-instance v5, Ljavax/swing/JButton;

    const-string v6, "Break"

    invoke-direct {v5, v6}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    move-object v7, v5

    .line 233
    .local v5, "button":Ljavax/swing/JButton;
    .local v7, "breakButton":Ljavax/swing/JButton;
    invoke-virtual {v5, v6}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 234
    invoke-virtual {v5, v6}, Ljavax/swing/JButton;->setActionCommand(Ljava/lang/String;)V

    .line 235
    iget-object v6, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v5, v6}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 236
    invoke-virtual {v5, v4}, Ljavax/swing/JButton;->setEnabled(Z)V

    .line 237
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "count":I
    .local v6, "count":I
    aget-object v2, v1, v2

    invoke-virtual {v5, v2}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 239
    new-instance v2, Ljavax/swing/JButton;

    const-string v8, "Go"

    invoke-direct {v2, v8}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    move-object v9, v2

    .line 240
    .end local v5    # "button":Ljavax/swing/JButton;
    .local v2, "button":Ljavax/swing/JButton;
    .local v9, "goButton":Ljavax/swing/JButton;
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setActionCommand(Ljava/lang/String;)V

    .line 242
    iget-object v5, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v2, v5}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 243
    invoke-virtual {v2, v3}, Ljavax/swing/JButton;->setEnabled(Z)V

    .line 244
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "count":I
    .local v5, "count":I
    aget-object v6, v1, v6

    invoke-virtual {v2, v6}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 246
    new-instance v6, Ljavax/swing/JButton;

    const-string v8, "Step Into"

    invoke-direct {v6, v8}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    move-object v10, v6

    .local v10, "stepIntoButton":Ljavax/swing/JButton;
    move-object v2, v6

    .line 247
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setActionCommand(Ljava/lang/String;)V

    .line 249
    iget-object v6, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v2, v6}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 250
    invoke-virtual {v2, v3}, Ljavax/swing/JButton;->setEnabled(Z)V

    .line 251
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "count":I
    .restart local v6    # "count":I
    aget-object v5, v1, v5

    invoke-virtual {v2, v5}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 253
    new-instance v5, Ljavax/swing/JButton;

    const-string v8, "Step Over"

    invoke-direct {v5, v8}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    move-object v11, v5

    .local v11, "stepOverButton":Ljavax/swing/JButton;
    move-object v2, v5

    .line 254
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 255
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setActionCommand(Ljava/lang/String;)V

    .line 256
    invoke-virtual {v2, v3}, Ljavax/swing/JButton;->setEnabled(Z)V

    .line 257
    iget-object v5, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v2, v5}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 258
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "count":I
    .restart local v5    # "count":I
    aget-object v6, v1, v6

    invoke-virtual {v2, v6}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 260
    new-instance v6, Ljavax/swing/JButton;

    const-string v8, "Step Out"

    invoke-direct {v6, v8}, Ljavax/swing/JButton;-><init>(Ljava/lang/String;)V

    move-object v12, v6

    .local v12, "stepOutButton":Ljavax/swing/JButton;
    move-object v2, v6

    .line 261
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 262
    invoke-virtual {v2, v8}, Ljavax/swing/JButton;->setActionCommand(Ljava/lang/String;)V

    .line 263
    invoke-virtual {v2, v3}, Ljavax/swing/JButton;->setEnabled(Z)V

    .line 264
    iget-object v6, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v2, v6}, Ljavax/swing/JButton;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 265
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "count":I
    .restart local v6    # "count":I
    aget-object v5, v1, v5

    invoke-virtual {v2, v5}, Ljavax/swing/JButton;->setToolTipText(Ljava/lang/String;)V

    .line 267
    invoke-virtual {v11}, Ljavax/swing/JButton;->getPreferredSize()Ljava/awt/Dimension;

    move-result-object v5

    .line 268
    .local v5, "dim":Ljava/awt/Dimension;
    invoke-virtual {v7, v5}, Ljavax/swing/JButton;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 269
    invoke-virtual {v7, v5}, Ljavax/swing/JButton;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 270
    invoke-virtual {v7, v5}, Ljavax/swing/JButton;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 271
    invoke-virtual {v7, v5}, Ljavax/swing/JButton;->setSize(Ljava/awt/Dimension;)V

    .line 272
    invoke-virtual {v9, v5}, Ljavax/swing/JButton;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 273
    invoke-virtual {v9, v5}, Ljavax/swing/JButton;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 274
    invoke-virtual {v9, v5}, Ljavax/swing/JButton;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 275
    invoke-virtual {v10, v5}, Ljavax/swing/JButton;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 276
    invoke-virtual {v10, v5}, Ljavax/swing/JButton;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 277
    invoke-virtual {v10, v5}, Ljavax/swing/JButton;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 278
    invoke-virtual {v11, v5}, Ljavax/swing/JButton;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 279
    invoke-virtual {v11, v5}, Ljavax/swing/JButton;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 280
    invoke-virtual {v11, v5}, Ljavax/swing/JButton;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 281
    invoke-virtual {v12, v5}, Ljavax/swing/JButton;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 282
    invoke-virtual {v12, v5}, Ljavax/swing/JButton;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 283
    invoke-virtual {v12, v5}, Ljavax/swing/JButton;->setMaximumSize(Ljava/awt/Dimension;)V

    .line 284
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v8, v7}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 285
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v8, v9}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 286
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v8, v10}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 287
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v8, v11}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 288
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v8, v12}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 290
    new-instance v8, Ljavax/swing/JPanel;

    invoke-direct {v8}, Ljavax/swing/JPanel;-><init>()V

    .line 291
    .local v8, "contentPane":Ljavax/swing/JPanel;
    new-instance v13, Ljava/awt/BorderLayout;

    invoke-direct {v13}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {v8, v13}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 292
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getContentPane()Ljava/awt/Container;

    move-result-object v13

    iget-object v14, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    const-string v15, "North"

    invoke-virtual {v13, v14, v15}, Ljava/awt/Container;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 293
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getContentPane()Ljava/awt/Container;

    move-result-object v13

    const-string v14, "Center"

    invoke-virtual {v13, v8, v14}, Ljava/awt/Container;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 294
    new-instance v13, Ljavax/swing/JDesktopPane;

    invoke-direct {v13}, Ljavax/swing/JDesktopPane;-><init>()V

    iput-object v13, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    .line 295
    iget-object v13, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    new-instance v15, Ljava/awt/Dimension;

    const/16 v4, 0x12c

    const/16 v3, 0x258

    invoke-direct {v15, v3, v4}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v13, v15}, Ljavax/swing/JDesktopPane;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 296
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    new-instance v13, Ljava/awt/Dimension;

    const/16 v15, 0x96

    const/16 v3, 0x32

    invoke-direct {v13, v15, v3}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v4, v13}, Ljavax/swing/JDesktopPane;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 297
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    new-instance v13, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    const-string v15, "JavaScript Console"

    invoke-direct {v13, v15}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;-><init>(Ljava/lang/String;)V

    iput-object v13, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v4, v13}, Ljavax/swing/JDesktopPane;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 298
    new-instance v4, Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    iput-object v4, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    .line 299
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    new-instance v13, Ljava/awt/Dimension;

    const/16 v15, 0x78

    const/16 v3, 0x258

    invoke-direct {v13, v3, v15}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v4, v13}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 300
    iget-object v3, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    new-instance v4, Ljava/awt/Dimension;

    const/16 v13, 0x32

    invoke-direct {v4, v13, v13}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 302
    new-instance v3, Ljavax/swing/JSplitPane;

    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    iget-object v13, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    const/4 v15, 0x0

    invoke-direct {v3, v15, v4, v13}, Ljavax/swing/JSplitPane;-><init>(ILjava/awt/Component;Ljava/awt/Component;)V

    iput-object v3, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->split1:Ljavax/swing/JSplitPane;

    .line 303
    iget-object v3, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->split1:Ljavax/swing/JSplitPane;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljavax/swing/JSplitPane;->setOneTouchExpandable(Z)V

    .line 304
    iget-object v3, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->split1:Ljavax/swing/JSplitPane;

    move-object v4, v1

    move-object v13, v2

    .end local v1    # "toolTips":[Ljava/lang/String;
    .end local v2    # "button":Ljavax/swing/JButton;
    .local v4, "toolTips":[Ljava/lang/String;
    .local v13, "button":Ljavax/swing/JButton;
    const-wide v1, 0x3fe51eb851eb851fL    # 0.66

    invoke-static {v3, v1, v2}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->setResizeWeight(Ljavax/swing/JSplitPane;D)V

    .line 305
    iget-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->split1:Ljavax/swing/JSplitPane;

    invoke-virtual {v8, v1, v14}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 306
    new-instance v1, Ljavax/swing/JLabel;

    invoke-direct {v1}, Ljavax/swing/JLabel;-><init>()V

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->statusBar:Ljavax/swing/JLabel;

    .line 307
    iget-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->statusBar:Ljavax/swing/JLabel;

    const-string v2, "Thread: "

    invoke-virtual {v1, v2}, Ljavax/swing/JLabel;->setText(Ljava/lang/String;)V

    .line 308
    iget-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->statusBar:Ljavax/swing/JLabel;

    const-string v2, "South"

    invoke-virtual {v8, v1, v2}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 309
    new-instance v1, Ljavax/swing/JFileChooser;

    invoke-direct {v1}, Ljavax/swing/JFileChooser;-><init>()V

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    .line 311
    new-instance v1, Lorg/mozilla/javascript/tools/debugger/SwingGui$1;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui$1;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    .line 334
    .local v1, "filter":Ljavax/swing/filechooser/FileFilter;
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-virtual {v2, v1}, Ljavax/swing/JFileChooser;->addChoosableFileFilter(Ljavax/swing/filechooser/FileFilter;)V

    .line 335
    new-instance v2, Lorg/mozilla/javascript/tools/debugger/SwingGui$2;

    invoke-direct {v2, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui$2;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->addWindowListener(Ljava/awt/event/WindowListener;)V

    .line 342
    return-void
.end method

.method private readFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "fileName"    # Ljava/lang/String;

    .line 719
    :try_start_0
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 720
    .local v0, "r":Ljava/io/Reader;
    :try_start_1
    invoke-static {v0}, Lorg/mozilla/javascript/Kit;->readReader(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 721
    .local v1, "text":Ljava/lang/String;
    :try_start_2
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 726
    .end local v0    # "r":Ljava/io/Reader;
    goto :goto_1

    .line 719
    .end local v1    # "text":Ljava/lang/String;
    .restart local v0    # "r":Ljava/io/Reader;
    :catchall_0
    move-exception v1

    .end local v0    # "r":Ljava/io/Reader;
    .end local p1    # "fileName":Ljava/lang/String;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 721
    .restart local v0    # "r":Ljava/io/Reader;
    .restart local p1    # "fileName":Ljava/lang/String;
    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v3

    :try_start_5
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "fileName":Ljava/lang/String;
    :goto_0
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 722
    .end local v0    # "r":Ljava/io/Reader;
    .restart local p1    # "fileName":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 723
    .local v0, "ex":Ljava/io/IOException;
    nop

    .line 724
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error reading "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 723
    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v3}, Lorg/mozilla/javascript/tools/debugger/MessageDialogWrapper;->showMessageDialog(Ljava/awt/Component;Ljava/lang/String;Ljava/lang/String;I)V

    .line 725
    const/4 v1, 0x0

    .line 727
    .end local v0    # "ex":Ljava/io/IOException;
    .restart local v1    # "text":Ljava/lang/String;
    :goto_1
    return-object v1
.end method

.method private setFilePosition(Lorg/mozilla/javascript/tools/debugger/FileWindow;I)V
    .locals 5
    .param p1, "w"    # Lorg/mozilla/javascript/tools/debugger/FileWindow;
    .param p2, "line"    # I

    .line 555
    const/4 v0, 0x1

    .line 556
    .local v0, "activate":Z
    iget-object v1, p1, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    .line 558
    .local v1, "ta":Ljavax/swing/JTextArea;
    const/4 v2, -0x1

    if-ne p2, v2, :cond_0

    .line 559
    :try_start_0
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 560
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-ne v2, p1, :cond_2

    .line 561
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    goto :goto_0

    .line 564
    :cond_0
    add-int/lit8 v3, p2, -0x1

    invoke-virtual {v1, v3}, Ljavax/swing/JTextArea;->getLineStartOffset(I)I

    move-result v3

    .line 565
    .local v3, "loc":I
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-eq v4, p1, :cond_1

    .line 566
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 568
    :cond_1
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 569
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :try_end_0
    .catch Ljavax/swing/text/BadLocationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 573
    .end local v3    # "loc":I
    :cond_2
    :goto_0
    goto :goto_1

    .line 571
    :catch_0
    move-exception v2

    .line 574
    :goto_1
    if-eqz v0, :cond_4

    .line 575
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->isIcon()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 576
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v2}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v2

    invoke-interface {v2, p1}, Ljavax/swing/DesktopManager;->deiconifyFrame(Ljavax/swing/JInternalFrame;)V

    .line 578
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v2}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v2

    invoke-interface {v2, p1}, Ljavax/swing/DesktopManager;->activateFrame(Ljavax/swing/JInternalFrame;)V

    .line 580
    :try_start_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->show()V

    .line 581
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->toFront()V

    .line 582
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setSelected(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 584
    goto :goto_2

    .line 583
    :catch_1
    move-exception v2

    .line 586
    :cond_4
    :goto_2
    return-void
.end method

.method static setResizeWeight(Ljavax/swing/JSplitPane;D)V
    .locals 5
    .param p0, "pane"    # Ljavax/swing/JSplitPane;
    .param p1, "weight"    # D

    .line 707
    :try_start_0
    const-class v0, Ljavax/swing/JSplitPane;

    const-string v1, "setResizeWeight"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 708
    .local v0, "m":Ljava/lang/reflect/Method;
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 712
    nop

    .end local v0    # "m":Ljava/lang/reflect/Method;
    goto :goto_1

    .line 711
    :catch_0
    move-exception v0

    goto :goto_1

    .line 710
    :catch_1
    move-exception v0

    goto :goto_0

    .line 709
    :catch_2
    move-exception v0

    .line 712
    :goto_0
    nop

    .line 713
    :goto_1
    return-void
.end method

.method private updateEnabled(Z)V
    .locals 4
    .param p1, "interrupted"    # Z

    .line 675
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getJMenuBar()Ljavax/swing/JMenuBar;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Menubar;->updateEnabled(Z)V

    .line 676
    const/4 v0, 0x0

    .local v0, "ci":I
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v1}, Ljavax/swing/JToolBar;->getComponentCount()I

    move-result v1

    .local v1, "cc":I
    :goto_0
    if-ge v0, v1, :cond_1

    .line 678
    if-nez v0, :cond_0

    .line 680
    xor-int/lit8 v2, p1, 0x1

    .local v2, "enableButton":Z
    goto :goto_1

    .line 682
    .end local v2    # "enableButton":Z
    :cond_0
    move v2, p1

    .line 684
    .restart local v2    # "enableButton":Z
    :goto_1
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    invoke-virtual {v3, v0}, Ljavax/swing/JToolBar;->getComponent(I)Ljava/awt/Component;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/awt/Component;->setEnabled(Z)V

    .line 676
    .end local v2    # "enableButton":Z
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 686
    .end local v0    # "ci":I
    .end local v1    # "cc":I
    :cond_1
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 687
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toolBar:Ljavax/swing/JToolBar;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljavax/swing/JToolBar;->setEnabled(Z)V

    .line 689
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getExtendedState()I

    move-result v1

    .line 690
    .local v1, "state":I
    if-ne v1, v2, :cond_2

    .line 691
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->setExtendedState(I)V

    .line 693
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toFront()V

    .line 694
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setEnabled(Z)V

    .line 695
    .end local v1    # "state":I
    goto :goto_2

    .line 696
    :cond_3
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 697
    :cond_4
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setEnabled(Z)V

    .line 699
    :goto_2
    return-void
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 24
    .param p1, "e"    # Ljava/awt/event/ActionEvent;

    .line 786
    move-object/from16 v8, p0

    invoke-virtual/range {p1 .. p1}, Ljava/awt/event/ActionEvent;->getActionCommand()Ljava/lang/String;

    move-result-object v9

    .line 787
    .local v9, "cmd":Ljava/lang/String;
    const/4 v10, -0x1

    .line 788
    .local v10, "returnValue":I
    const-string v0, "Cut"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x0

    if-nez v1, :cond_20

    const-string v1, "Copy"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "Paste"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_9

    .line 793
    :cond_0
    const-string v3, "Step Over"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 794
    const/4 v10, 0x0

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 795
    :cond_1
    const-string v3, "Step Into"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 796
    const/4 v10, 0x1

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 797
    :cond_2
    const-string v3, "Step Out"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 798
    const/4 v10, 0x2

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 799
    :cond_3
    const-string v3, "Go"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 800
    const/4 v10, 0x3

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 801
    :cond_4
    const-string v3, "Break"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 802
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/Dim;->setBreak()V

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 803
    :cond_5
    const-string v3, "Exit"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 804
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->exit()V

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 805
    :cond_6
    const-string v3, "Open"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_8

    .line 806
    const-string v0, "Select a file to compile"

    invoke-direct {v8, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->chooseFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 807
    .local v0, "fileName":Ljava/lang/String;
    if-eqz v0, :cond_7

    .line 808
    invoke-direct {v8, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 809
    .local v1, "text":Ljava/lang/String;
    if-eqz v1, :cond_7

    .line 810
    new-instance v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;

    invoke-direct {v2, v8, v4}, Lorg/mozilla/javascript/tools/debugger/RunProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;I)V

    .line 811
    .local v2, "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    iput-object v0, v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;->fileName:Ljava/lang/String;

    .line 812
    iput-object v1, v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;->text:Ljava/lang/String;

    .line 813
    new-instance v3, Ljava/lang/Thread;

    invoke-direct {v3, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 816
    .end local v0    # "fileName":Ljava/lang/String;
    .end local v1    # "text":Ljava/lang/String;
    .end local v2    # "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    :cond_7
    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_8
    const-string v3, "Load"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 817
    const-string v0, "Select a file to execute"

    invoke-direct {v8, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->chooseFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 818
    .restart local v0    # "fileName":Ljava/lang/String;
    if-eqz v0, :cond_9

    .line 819
    invoke-direct {v8, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 820
    .restart local v1    # "text":Ljava/lang/String;
    if-eqz v1, :cond_9

    .line 821
    new-instance v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;

    const/4 v3, 0x2

    invoke-direct {v2, v8, v3}, Lorg/mozilla/javascript/tools/debugger/RunProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;I)V

    .line 822
    .restart local v2    # "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    iput-object v0, v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;->fileName:Ljava/lang/String;

    .line 823
    iput-object v1, v2, Lorg/mozilla/javascript/tools/debugger/RunProxy;->text:Ljava/lang/String;

    .line 824
    new-instance v3, Ljava/lang/Thread;

    invoke-direct {v3, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 827
    .end local v0    # "fileName":Ljava/lang/String;
    .end local v1    # "text":Ljava/lang/String;
    .end local v2    # "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    :cond_9
    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_a
    const-string v3, "More Windows..."

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 828
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/MoreWindows;

    iget-object v1, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->fileWindows:Ljava/util/Map;

    const-string v2, "Window"

    const-string v3, "Files"

    invoke-direct {v0, v8, v1, v2, v3}, Lorg/mozilla/javascript/tools/debugger/MoreWindows;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 829
    .local v0, "dlg":Lorg/mozilla/javascript/tools/debugger/MoreWindows;
    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/tools/debugger/MoreWindows;->showDialog(Ljava/awt/Component;)Ljava/lang/String;

    .line 830
    .end local v0    # "dlg":Lorg/mozilla/javascript/tools/debugger/MoreWindows;
    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_b
    const-string v3, "Console"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 831
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->isIcon()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 832
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v0

    iget-object v1, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-interface {v0, v1}, Ljavax/swing/DesktopManager;->deiconifyFrame(Ljavax/swing/JInternalFrame;)V

    .line 834
    :cond_c
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->show()V

    .line 835
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v0

    iget-object v1, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-interface {v0, v1}, Ljavax/swing/DesktopManager;->activateFrame(Ljavax/swing/JInternalFrame;)V

    .line 836
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->consoleTextArea:Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;->requestFocus()V

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 837
    :cond_d
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 838
    :cond_e
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 839
    :cond_f
    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 840
    :cond_10
    const-string v0, "Go to function..."

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 841
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/FindFunction;

    const-string v1, "Go to function"

    const-string v2, "Function"

    invoke-direct {v0, v8, v1, v2}, Lorg/mozilla/javascript/tools/debugger/FindFunction;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    .local v0, "dlg":Lorg/mozilla/javascript/tools/debugger/FindFunction;
    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/tools/debugger/FindFunction;->showDialog(Ljava/awt/Component;)Ljava/lang/String;

    .line 843
    .end local v0    # "dlg":Lorg/mozilla/javascript/tools/debugger/FindFunction;
    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_11
    const-string v0, "Go to line..."

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 844
    nop

    .line 846
    const-string v2, "Line number"

    const-string v3, "Go to line..."

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v7}, Ljavax/swing/JOptionPane;->showInputDialog(Ljava/awt/Component;Ljava/lang/Object;Ljava/lang/String;ILjavax/swing/Icon;[Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    .line 854
    .local v1, "s":Ljava/lang/String;
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_12

    goto :goto_1

    .line 858
    :cond_12
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 859
    .local v0, "line":I
    const/4 v2, 0x0

    invoke-virtual {v8, v2, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->showFileWindow(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 862
    .end local v0    # "line":I
    goto :goto_0

    .line 860
    :catch_0
    move-exception v0

    .line 863
    .end local v1    # "s":Ljava/lang/String;
    :goto_0
    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 855
    .restart local v1    # "s":Ljava/lang/String;
    :cond_13
    :goto_1
    return-void

    .line 863
    .end local v1    # "s":Ljava/lang/String;
    :cond_14
    const-string v0, "Tile"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 864
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getAllFrames()[Ljavax/swing/JInternalFrame;

    move-result-object v1

    .line 865
    .local v1, "frames":[Ljavax/swing/JInternalFrame;
    array-length v2, v1

    .line 867
    .local v2, "count":I
    int-to-double v3, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-int v0, v3

    move v3, v0

    .line 868
    .local v0, "rows":I
    .local v3, "cols":I
    mul-int v4, v0, v3

    if-ge v4, v2, :cond_16

    .line 869
    add-int/lit8 v3, v3, 0x1

    .line 870
    mul-int v4, v0, v3

    if-ge v4, v2, :cond_15

    .line 871
    add-int/lit8 v0, v0, 0x1

    move v4, v3

    move v3, v0

    goto :goto_2

    .line 870
    :cond_15
    move v4, v3

    move v3, v0

    goto :goto_2

    .line 868
    :cond_16
    move v4, v3

    move v3, v0

    .line 874
    .end local v0    # "rows":I
    .local v3, "rows":I
    .local v4, "cols":I
    :goto_2
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getSize()Ljava/awt/Dimension;

    move-result-object v5

    .line 875
    .local v5, "size":Ljava/awt/Dimension;
    iget v0, v5, Ljava/awt/Dimension;->width:I

    div-int v6, v0, v4

    .line 876
    .local v6, "w":I
    iget v0, v5, Ljava/awt/Dimension;->height:I

    div-int v7, v0, v3

    .line 877
    .local v7, "h":I
    const/4 v0, 0x0

    .line 878
    .local v0, "x":I
    const/4 v12, 0x0

    .line 879
    .local v12, "y":I
    const/4 v13, 0x0

    move/from16 v18, v12

    move v15, v13

    .end local v12    # "y":I
    .local v15, "i":I
    .local v18, "y":I
    :goto_3
    if-ge v15, v3, :cond_19

    .line 880
    const/4 v12, 0x0

    move/from16 v19, v0

    move v14, v12

    .end local v0    # "x":I
    .local v14, "j":I
    .local v19, "x":I
    :goto_4
    if-ge v14, v4, :cond_18

    .line 881
    mul-int v0, v15, v4

    add-int v13, v0, v14

    .line 882
    .local v13, "index":I
    array-length v0, v1

    if-lt v13, v0, :cond_17

    .line 883
    move/from16 v23, v15

    goto :goto_6

    .line 885
    :cond_17
    aget-object v12, v1, v13

    .line 887
    .local v12, "f":Ljavax/swing/JInternalFrame;
    :try_start_1
    invoke-virtual {v12, v11}, Ljavax/swing/JInternalFrame;->setIcon(Z)V

    .line 888
    invoke-virtual {v12, v11}, Ljavax/swing/JInternalFrame;->setMaximum(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 890
    goto :goto_5

    .line 889
    :catch_1
    move-exception v0

    .line 891
    :goto_5
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v0

    move-object/from16 v20, v12

    .end local v12    # "f":Ljavax/swing/JInternalFrame;
    .local v20, "f":Ljavax/swing/JInternalFrame;
    move-object v12, v0

    move/from16 v21, v13

    .end local v13    # "index":I
    .local v21, "index":I
    move-object/from16 v13, v20

    move/from16 v22, v14

    .end local v14    # "j":I
    .local v22, "j":I
    move/from16 v14, v19

    move/from16 v23, v15

    .end local v15    # "i":I
    .local v23, "i":I
    move/from16 v15, v18

    move/from16 v16, v6

    move/from16 v17, v7

    invoke-interface/range {v12 .. v17}, Ljavax/swing/DesktopManager;->setBoundsForFrame(Ljavax/swing/JComponent;IIII)V

    .line 892
    add-int v19, v19, v6

    .line 880
    .end local v20    # "f":Ljavax/swing/JInternalFrame;
    .end local v21    # "index":I
    add-int/lit8 v14, v22, 0x1

    move/from16 v15, v23

    .end local v22    # "j":I
    .restart local v14    # "j":I
    goto :goto_4

    .end local v23    # "i":I
    .restart local v15    # "i":I
    :cond_18
    move/from16 v22, v14

    move/from16 v23, v15

    .line 894
    .end local v14    # "j":I
    .end local v15    # "i":I
    .restart local v23    # "i":I
    :goto_6
    add-int v18, v18, v7

    .line 895
    const/4 v0, 0x0

    .line 879
    .end local v19    # "x":I
    .restart local v0    # "x":I
    add-int/lit8 v15, v23, 0x1

    .end local v23    # "i":I
    .restart local v15    # "i":I
    goto :goto_3

    :cond_19
    move/from16 v23, v15

    .line 897
    .end local v0    # "x":I
    .end local v1    # "frames":[Ljavax/swing/JInternalFrame;
    .end local v2    # "count":I
    .end local v3    # "rows":I
    .end local v4    # "cols":I
    .end local v5    # "size":Ljava/awt/Dimension;
    .end local v6    # "w":I
    .end local v7    # "h":I
    .end local v15    # "i":I
    .end local v18    # "y":I
    move-object/from16 v2, p1

    goto/16 :goto_b

    :cond_1a
    const-string v0, "Cascade"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 898
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v0}, Ljavax/swing/JDesktopPane;->getAllFrames()[Ljavax/swing/JInternalFrame;

    move-result-object v1

    .line 899
    .restart local v1    # "frames":[Ljavax/swing/JInternalFrame;
    array-length v2, v1

    .line 901
    .restart local v2    # "count":I
    move v0, v11

    .local v0, "y":I
    move v3, v11

    .line 902
    .local v3, "x":I
    iget-object v4, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v4}, Ljavax/swing/JDesktopPane;->getHeight()I

    move-result v4

    .line 903
    .local v4, "h":I
    div-int v5, v4, v2

    .line 904
    .local v5, "d":I
    const/16 v6, 0x1e

    if-le v5, v6, :cond_1b

    const/16 v5, 0x1e

    .line 905
    :cond_1b
    add-int/lit8 v6, v2, -0x1

    move v7, v6

    move v6, v4

    move v4, v3

    move v3, v0

    .end local v0    # "y":I
    .local v3, "y":I
    .local v4, "x":I
    .local v6, "h":I
    .local v7, "i":I
    :goto_7
    if-ltz v7, :cond_1c

    .line 906
    aget-object v15, v1, v7

    .line 908
    .local v15, "f":Ljavax/swing/JInternalFrame;
    :try_start_2
    invoke-virtual {v15, v11}, Ljavax/swing/JInternalFrame;->setIcon(Z)V

    .line 909
    invoke-virtual {v15, v11}, Ljavax/swing/JInternalFrame;->setMaximum(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 911
    goto :goto_8

    .line 910
    :catch_2
    move-exception v0

    .line 912
    :goto_8
    invoke-virtual {v15}, Ljavax/swing/JInternalFrame;->getPreferredSize()Ljava/awt/Dimension;

    move-result-object v0

    .line 913
    .local v0, "dimen":Ljava/awt/Dimension;
    iget v14, v0, Ljava/awt/Dimension;->width:I

    .line 914
    .local v14, "w":I
    iget v6, v0, Ljava/awt/Dimension;->height:I

    .line 915
    iget-object v12, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v12}, Ljavax/swing/JDesktopPane;->getDesktopManager()Ljavax/swing/DesktopManager;

    move-result-object v12

    move-object v13, v15

    move/from16 v18, v14

    .end local v14    # "w":I
    .local v18, "w":I
    move v14, v4

    move-object/from16 v19, v15

    .end local v15    # "f":Ljavax/swing/JInternalFrame;
    .local v19, "f":Ljavax/swing/JInternalFrame;
    move v15, v3

    move/from16 v16, v18

    move/from16 v17, v6

    invoke-interface/range {v12 .. v17}, Ljavax/swing/DesktopManager;->setBoundsForFrame(Ljavax/swing/JComponent;IIII)V

    .line 905
    .end local v0    # "dimen":Ljava/awt/Dimension;
    .end local v19    # "f":Ljavax/swing/JInternalFrame;
    add-int/lit8 v7, v7, -0x1

    add-int/2addr v4, v5

    add-int/2addr v3, v5

    goto :goto_7

    .line 917
    .end local v1    # "frames":[Ljavax/swing/JInternalFrame;
    .end local v2    # "count":I
    .end local v3    # "y":I
    .end local v4    # "x":I
    .end local v5    # "d":I
    .end local v6    # "h":I
    .end local v7    # "i":I
    .end local v18    # "w":I
    :cond_1c
    move-object/from16 v2, p1

    goto :goto_b

    .line 918
    :cond_1d
    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-result-object v1

    .line 919
    .local v1, "obj":Ljava/lang/Object;
    if-eqz v1, :cond_1f

    .line 920
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/tools/debugger/FileWindow;

    .line 922
    .local v2, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :try_start_3
    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->isIcon()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 923
    invoke-virtual {v2, v11}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setIcon(Z)V

    .line 925
    :cond_1e
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setVisible(Z)V

    .line 926
    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->moveToFront()V

    .line 927
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setSelected(Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 929
    move-object/from16 v2, p1

    goto :goto_b

    .line 928
    :catch_3
    move-exception v0

    move-object/from16 v2, p1

    goto :goto_b

    .line 919
    .end local v2    # "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :cond_1f
    move-object/from16 v2, p1

    goto :goto_b

    .line 789
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_20
    :goto_9
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getSelectedFrame()Ljavax/swing/JInternalFrame;

    move-result-object v0

    .line 790
    .local v0, "f":Ljavax/swing/JInternalFrame;
    if-eqz v0, :cond_21

    instance-of v1, v0, Ljava/awt/event/ActionListener;

    if-eqz v1, :cond_21

    .line 791
    move-object v1, v0

    check-cast v1, Ljava/awt/event/ActionListener;

    move-object/from16 v2, p1

    invoke-interface {v1, v2}, Ljava/awt/event/ActionListener;->actionPerformed(Ljava/awt/event/ActionEvent;)V

    goto :goto_a

    .line 790
    :cond_21
    move-object/from16 v2, p1

    .line 793
    .end local v0    # "f":Ljavax/swing/JInternalFrame;
    :goto_a
    nop

    .line 932
    :goto_b
    const/4 v0, -0x1

    if-eq v10, v0, :cond_22

    .line 933
    invoke-direct {v8, v11}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->updateEnabled(Z)V

    .line 934
    iget-object v0, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v0, v10}, Lorg/mozilla/javascript/tools/debugger/Dim;->setReturnValue(I)V

    .line 936
    :cond_22
    return-void
.end method

.method addTopLevel(Ljava/lang/String;Ljavax/swing/JFrame;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "frame"    # Ljavax/swing/JFrame;

    .line 216
    if-eq p2, p0, :cond_0

    .line 217
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->toplevels:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    :cond_0
    return-void
.end method

.method protected createFileWindow(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;I)V
    .locals 7
    .param p1, "sourceInfo"    # Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    .param p2, "line"    # I

    .line 497
    const/4 v0, 0x1

    .line 499
    .local v0, "activate":Z
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->url()Ljava/lang/String;

    move-result-object v1

    .line 500
    .local v1, "url":Ljava/lang/String;
    new-instance v2, Lorg/mozilla/javascript/tools/debugger/FileWindow;

    invoke-direct {v2, p0, p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)V

    .line 501
    .local v2, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->fileWindows:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    const/4 v3, -0x1

    if-eq p2, v3, :cond_1

    .line 503
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-eqz v4, :cond_0

    .line 504
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 507
    :cond_0
    :try_start_0
    iget-object v4, v2, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    add-int/lit8 v5, p2, -0x1

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->getLineStartOffset(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V
    :try_end_0
    .catch Ljavax/swing/text/BadLocationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    goto :goto_0

    .line 508
    :catch_0
    move-exception v4

    .line 510
    .local v4, "exc":Ljavax/swing/text/BadLocationException;
    :try_start_1
    iget-object v5, v2, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->getLineStartOffset(I)I

    move-result v5

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V
    :try_end_1
    .catch Ljavax/swing/text/BadLocationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 513
    goto :goto_0

    .line 511
    :catch_1
    move-exception v5

    .line 512
    .local v5, "ee":Ljavax/swing/text/BadLocationException;
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setPosition(I)V

    .line 516
    .end local v4    # "exc":Ljavax/swing/text/BadLocationException;
    .end local v5    # "ee":Ljavax/swing/text/BadLocationException;
    :cond_1
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->desk:Ljavax/swing/JDesktopPane;

    invoke-virtual {v4, v2}, Ljavax/swing/JDesktopPane;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 517
    if-eq p2, v3, :cond_2

    .line 518
    iput-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    .line 520
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/tools/debugger/Menubar;->addFile(Ljava/lang/String;)V

    .line 521
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setVisible(Z)V

    .line 523
    if-eqz v0, :cond_3

    .line 525
    :try_start_2
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setMaximum(Z)V

    .line 526
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setSelected(Z)V

    .line 527
    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->moveToFront()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 529
    goto :goto_1

    .line 528
    :catch_2
    move-exception v3

    .line 531
    :cond_3
    :goto_1
    return-void
.end method

.method public dispatchNextGuiEvent()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 763
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->awtEventQueue:Ljava/awt/EventQueue;

    .line 764
    .local v0, "queue":Ljava/awt/EventQueue;
    if-nez v0, :cond_0

    .line 765
    invoke-static {}, Ljava/awt/Toolkit;->getDefaultToolkit()Ljava/awt/Toolkit;

    move-result-object v1

    invoke-virtual {v1}, Ljava/awt/Toolkit;->getSystemEventQueue()Ljava/awt/EventQueue;

    move-result-object v0

    .line 766
    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->awtEventQueue:Ljava/awt/EventQueue;

    .line 768
    :cond_0
    invoke-virtual {v0}, Ljava/awt/EventQueue;->getNextEvent()Ljava/awt/AWTEvent;

    move-result-object v1

    .line 769
    .local v1, "event":Ljava/awt/AWTEvent;
    instance-of v2, v1, Ljava/awt/ActiveEvent;

    if-eqz v2, :cond_1

    .line 770
    move-object v2, v1

    check-cast v2, Ljava/awt/ActiveEvent;

    invoke-interface {v2}, Ljava/awt/ActiveEvent;->dispatch()V

    goto :goto_1

    .line 772
    :cond_1
    invoke-virtual {v1}, Ljava/awt/AWTEvent;->getSource()Ljava/lang/Object;

    move-result-object v2

    .line 773
    .local v2, "source":Ljava/lang/Object;
    instance-of v3, v2, Ljava/awt/Component;

    if-eqz v3, :cond_2

    .line 774
    move-object v3, v2

    check-cast v3, Ljava/awt/Component;

    .line 775
    .local v3, "comp":Ljava/awt/Component;
    invoke-virtual {v3, v1}, Ljava/awt/Component;->dispatchEvent(Ljava/awt/AWTEvent;)V

    .end local v3    # "comp":Ljava/awt/Component;
    goto :goto_0

    .line 776
    :cond_2
    instance-of v3, v2, Ljava/awt/MenuComponent;

    if-eqz v3, :cond_3

    .line 777
    move-object v3, v2

    check-cast v3, Ljava/awt/MenuComponent;

    invoke-virtual {v3, v1}, Ljava/awt/MenuComponent;->dispatchEvent(Ljava/awt/AWTEvent;)V

    goto :goto_1

    .line 776
    :cond_3
    :goto_0
    nop

    .line 780
    .end local v2    # "source":Ljava/lang/Object;
    :goto_1
    return-void
.end method

.method public enterInterrupt(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "lastFrame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p2, "threadTitle"    # Ljava/lang/String;
    .param p3, "alertMessage"    # Ljava/lang/String;

    .line 743
    invoke-static {}, Ljavax/swing/SwingUtilities;->isEventDispatchThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 744
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->enterInterruptImpl(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 746
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/tools/debugger/RunProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;I)V

    .line 747
    .local v0, "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    iput-object p1, v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;->lastFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 748
    iput-object p2, v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;->threadTitle:Ljava/lang/String;

    .line 749
    iput-object p3, v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;->alertMessage:Ljava/lang/String;

    .line 750
    invoke-static {v0}, Ljavax/swing/SwingUtilities;->invokeLater(Ljava/lang/Runnable;)V

    .line 752
    .end local v0    # "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    :goto_0
    return-void
.end method

.method enterInterruptImpl(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16
    .param p1, "lastFrame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p2, "threadTitle"    # Ljava/lang/String;
    .param p3, "alertMessage"    # Ljava/lang/String;

    .line 590
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->statusBar:Ljavax/swing/JLabel;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Thread: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljavax/swing/JLabel;->setText(Ljava/lang/String;)V

    .line 592
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->showStopLine(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V

    .line 594
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 595
    const-string v3, "Exception in Script"

    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/javascript/tools/debugger/MessageDialogWrapper;->showMessageDialog(Ljava/awt/Component;Ljava/lang/String;Ljava/lang/String;I)V

    .line 599
    :cond_0
    const/4 v3, 0x1

    invoke-direct {v0, v3}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->updateEnabled(Z)V

    .line 601
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->contextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    move-result-object v3

    .line 603
    .local v3, "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    iget-object v5, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    iget-object v5, v5, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    .line 604
    .local v5, "ctx":Ljavax/swing/JComboBox;, "Ljavax/swing/JComboBox<Ljava/lang/String;>;"
    iget-object v6, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    iget-object v6, v6, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->toolTips:Ljava/util/List;

    .line 605
    .local v6, "toolTips":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v7, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    invoke-virtual {v7}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->disableUpdate()V

    .line 606
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v7

    .line 607
    .local v7, "frameCount":I
    invoke-virtual {v5}, Ljavax/swing/JComboBox;->removeAllItems()V

    .line 610
    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Ljavax/swing/JComboBox;->setSelectedItem(Ljava/lang/Object;)V

    .line 611
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 612
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-ge v8, v7, :cond_2

    .line 613
    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->getFrame(I)Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    move-result-object v9

    .line 614
    .local v9, "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    invoke-virtual {v9}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->getUrl()Ljava/lang/String;

    move-result-object v10

    .line 615
    .local v10, "url":Ljava/lang/String;
    invoke-virtual {v9}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->getLineNumber()I

    move-result v11

    .line 616
    .local v11, "lineNumber":I
    move-object v12, v10

    .line 617
    .local v12, "shortName":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x14

    if-le v13, v14, :cond_1

    .line 618
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "..."

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    add-int/lit8 v14, v14, -0x11

    invoke-virtual {v10, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 620
    :cond_1
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\""

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "\", line "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 621
    .local v13, "location":Ljava/lang/String;
    invoke-virtual {v5, v13, v8}, Ljavax/swing/JComboBox;->insertItemAt(Ljava/lang/Object;I)V

    .line 622
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 623
    .end local v13    # "location":Ljava/lang/String;
    .local v2, "location":Ljava/lang/String;
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 612
    .end local v2    # "location":Ljava/lang/String;
    .end local v9    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .end local v10    # "url":Ljava/lang/String;
    .end local v11    # "lineNumber":I
    .end local v12    # "shortName":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x0

    goto :goto_0

    .line 625
    .end local v8    # "i":I
    :cond_2
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    invoke-virtual {v2}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->enableUpdate()V

    .line 626
    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Ljavax/swing/JComboBox;->setSelectedIndex(I)V

    .line 627
    new-instance v2, Ljava/awt/Dimension;

    invoke-virtual {v5}, Ljavax/swing/JComboBox;->getMinimumSize()Ljava/awt/Dimension;

    move-result-object v8

    iget v8, v8, Ljava/awt/Dimension;->height:I

    const/16 v9, 0x32

    invoke-direct {v2, v9, v8}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v5, v2}, Ljavax/swing/JComboBox;->setMinimumSize(Ljava/awt/Dimension;)V

    .line 628
    return-void
.end method

.method public getConsole()Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;
    .locals 1

    .line 193
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    return-object v0
.end method

.method getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 354
    if-eqz p1, :cond_1

    const-string v0, "<stdin>"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->fileWindows:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;

    return-object v0

    .line 355
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMenubar()Lorg/mozilla/javascript/tools/debugger/Menubar;
    .locals 1

    .line 183
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->menubar:Lorg/mozilla/javascript/tools/debugger/Menubar;

    return-object v0
.end method

.method public isGuiEventThread()Z
    .locals 1

    .line 757
    invoke-static {}, Ljavax/swing/SwingUtilities;->isEventDispatchThread()Z

    move-result v0

    return v0
.end method

.method removeWindow(Lorg/mozilla/javascript/tools/debugger/FileWindow;)V
    .locals 13
    .param p1, "w"    # Lorg/mozilla/javascript/tools/debugger/FileWindow;

    .line 375
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->fileWindows:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    invoke-direct {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getWindowMenu()Ljavax/swing/JMenu;

    move-result-object v0

    .line 377
    .local v0, "windowMenu":Ljavax/swing/JMenu;
    invoke-virtual {v0}, Ljavax/swing/JMenu;->getItemCount()I

    move-result v1

    .line 378
    .local v1, "count":I
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {v0, v2}, Ljavax/swing/JMenu;->getItem(I)Ljavax/swing/JMenuItem;

    move-result-object v2

    .line 379
    .local v2, "lastItem":Ljavax/swing/JMenuItem;
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getShortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 380
    .local v3, "name":Ljava/lang/String;
    const/4 v4, 0x5

    .local v4, "i":I
    :goto_0
    if-ge v4, v1, :cond_7

    .line 381
    invoke-virtual {v0, v4}, Ljavax/swing/JMenu;->getItem(I)Ljavax/swing/JMenuItem;

    move-result-object v5

    .line 382
    .local v5, "item":Ljavax/swing/JMenuItem;
    if-nez v5, :cond_0

    goto/16 :goto_3

    .line 383
    :cond_0
    invoke-virtual {v5}, Ljavax/swing/JMenuItem;->getText()Ljava/lang/String;

    move-result-object v6

    .line 386
    .local v6, "text":Ljava/lang/String;
    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 387
    .local v8, "pos":I
    add-int/lit8 v9, v8, 0x1

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 388
    invoke-virtual {v0, v5}, Ljavax/swing/JMenu;->remove(Ljavax/swing/JMenuItem;)V

    .line 394
    const/4 v9, 0x6

    if-ne v1, v9, :cond_1

    .line 396
    const/4 v7, 0x4

    invoke-virtual {v0, v7}, Ljavax/swing/JMenu;->remove(I)V

    goto :goto_4

    .line 398
    :cond_1
    add-int/lit8 v9, v4, -0x4

    .line 399
    .local v9, "j":I
    :goto_1
    add-int/lit8 v10, v1, -0x1

    const-string v11, "More Windows..."

    if-ge v4, v10, :cond_4

    .line 400
    invoke-virtual {v0, v4}, Ljavax/swing/JMenu;->getItem(I)Ljavax/swing/JMenuItem;

    move-result-object v10

    .line 401
    .local v10, "thisItem":Ljavax/swing/JMenuItem;
    if-eqz v10, :cond_3

    .line 404
    invoke-virtual {v10}, Ljavax/swing/JMenuItem;->getText()Ljava/lang/String;

    move-result-object v6

    .line 405
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 406
    goto :goto_2

    .line 408
    :cond_2
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 409
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v12, v9, 0x30

    int-to-char v12, v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    add-int/lit8 v12, v8, 0x1

    invoke-virtual {v6, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljavax/swing/JMenuItem;->setText(Ljava/lang/String;)V

    .line 410
    add-int/lit8 v11, v9, 0x30

    invoke-virtual {v10, v11}, Ljavax/swing/JMenuItem;->setMnemonic(I)V

    .line 411
    add-int/lit8 v9, v9, 0x1

    .line 399
    .end local v10    # "thisItem":Ljavax/swing/JMenuItem;
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 414
    :cond_4
    :goto_2
    add-int/lit8 v7, v1, -0x6

    if-nez v7, :cond_5

    if-eq v2, v5, :cond_5

    .line 415
    invoke-virtual {v2}, Ljavax/swing/JMenuItem;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 416
    invoke-virtual {v0, v2}, Ljavax/swing/JMenu;->remove(Ljavax/swing/JMenuItem;)V

    .line 420
    .end local v9    # "j":I
    :cond_5
    goto :goto_4

    .line 380
    .end local v5    # "item":Ljavax/swing/JMenuItem;
    .end local v6    # "text":Ljava/lang/String;
    .end local v8    # "pos":I
    :cond_6
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 423
    .end local v4    # "i":I
    :cond_7
    :goto_4
    invoke-virtual {v0}, Ljavax/swing/JMenu;->revalidate()V

    .line 424
    return-void
.end method

.method public setExitAction(Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 188
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->exitAction:Ljava/lang/Runnable;

    .line 189
    return-void
.end method

.method public setVisible(Z)V
    .locals 3
    .param p1, "b"    # Z

    .line 199
    invoke-super {p0, p1}, Ljavax/swing/JFrame;->setVisible(Z)V

    .line 200
    if-eqz p1, :cond_0

    .line 202
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->consoleTextArea:Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;->requestFocus()V

    .line 203
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->context:Lorg/mozilla/javascript/tools/debugger/ContextWindow;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2}, Ljavax/swing/JSplitPane;->setDividerLocation(D)V

    .line 205
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->setMaximum(Z)V

    .line 206
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->setSelected(Z)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->show()V

    .line 208
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->consoleTextArea:Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/shell/ConsoleTextArea;->requestFocus()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    goto :goto_0

    .line 209
    :catch_0
    move-exception v0

    .line 212
    :cond_0
    :goto_0
    return-void
.end method

.method protected showFileWindow(Ljava/lang/String;I)V
    .locals 5
    .param p1, "sourceUrl"    # Ljava/lang/String;
    .param p2, "lineNumber"    # I

    .line 453
    if-eqz p1, :cond_0

    .line 454
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-result-object v0

    .local v0, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    goto :goto_0

    .line 456
    .end local v0    # "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getSelectedFrame()Ljavax/swing/JInternalFrame;

    move-result-object v0

    .line 457
    .local v0, "f":Ljavax/swing/JInternalFrame;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;

    if-eqz v1, :cond_1

    .line 458
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-object v0, v1

    .local v1, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    goto :goto_0

    .line 460
    .end local v1    # "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->currentWindow:Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-object v0, v1

    .line 463
    .local v0, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :goto_0
    const/4 v1, -0x1

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    .line 464
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v2, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->sourceInfo(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    move-result-object v2

    .line 465
    .local v2, "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    invoke-virtual {p0, v2, v1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->createFileWindow(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;I)V

    .line 466
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-result-object v0

    .line 468
    .end local v2    # "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    :cond_2
    if-nez v0, :cond_3

    .line 469
    return-void

    .line 471
    :cond_3
    const/4 v2, 0x1

    if-le p2, v1, :cond_5

    .line 472
    add-int/lit8 v1, p2, -0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->getPosition(I)I

    move-result v1

    .line 473
    .local v1, "start":I
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->getPosition(I)I

    move-result v3

    sub-int/2addr v3, v2

    .line 474
    .local v3, "end":I
    if-gtz v1, :cond_4

    .line 475
    return-void

    .line 477
    :cond_4
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->select(I)V

    .line 478
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->setCaretPosition(I)V

    .line 479
    iget-object v4, v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->moveCaretPosition(I)V

    .line 482
    .end local v1    # "start":I
    .end local v3    # "end":I
    :cond_5
    :try_start_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->isIcon()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 483
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setIcon(Z)V

    .line 485
    :cond_6
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setVisible(Z)V

    .line 486
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->moveToFront()V

    .line 487
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->setSelected(Z)V

    .line 488
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->requestFocus()V

    .line 489
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->requestFocus()V

    .line 490
    iget-object v1, v0, Lorg/mozilla/javascript/tools/debugger/FileWindow;->textArea:Lorg/mozilla/javascript/tools/debugger/FileTextArea;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/FileTextArea;->requestFocus()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 492
    goto :goto_1

    .line 491
    :catch_0
    move-exception v1

    .line 493
    :goto_1
    return-void
.end method

.method showStopLine(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V
    .locals 3
    .param p1, "frame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 428
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 429
    .local v0, "sourceName":Ljava/lang/String;
    if-eqz v0, :cond_1

    const-string v1, "<stdin>"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 434
    :cond_0
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->showFileWindow(Ljava/lang/String;I)V

    .line 435
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->getLineNumber()I

    move-result v1

    .line 436
    .local v1, "lineNumber":I
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-result-object v2

    .line 437
    .local v2, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    if-eqz v2, :cond_2

    .line 438
    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->setFilePosition(Lorg/mozilla/javascript/tools/debugger/FileWindow;I)V

    goto :goto_1

    .line 430
    .end local v1    # "lineNumber":I
    .end local v2    # "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 431
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->console:Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/JSInternalConsole;->show()V

    .line 441
    :cond_2
    :goto_1
    return-void
.end method

.method protected updateFileWindow(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)Z
    .locals 3
    .param p1, "sourceInfo"    # Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    .line 543
    invoke-virtual {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->url()Ljava/lang/String;

    move-result-object v0

    .line 544
    .local v0, "fileName":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getFileWindow(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/FileWindow;

    move-result-object v1

    .line 545
    .local v1, "w":Lorg/mozilla/javascript/tools/debugger/FileWindow;
    if-eqz v1, :cond_0

    .line 546
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->updateText(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)V

    .line 547
    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/FileWindow;->show()V

    .line 548
    const/4 v2, 0x1

    return v2

    .line 550
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public updateSourceText(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)V
    .locals 2
    .param p1, "sourceInfo"    # Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    .line 735
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/tools/debugger/RunProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;I)V

    .line 736
    .local v0, "proxy":Lorg/mozilla/javascript/tools/debugger/RunProxy;
    iput-object p1, v0, Lorg/mozilla/javascript/tools/debugger/RunProxy;->sourceInfo:Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    .line 737
    invoke-static {v0}, Ljavax/swing/SwingUtilities;->invokeLater(Ljava/lang/Runnable;)V

    .line 738
    return-void
.end method
