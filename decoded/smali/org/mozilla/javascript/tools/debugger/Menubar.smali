.class Lorg/mozilla/javascript/tools/debugger/Menubar;
.super Ljavax/swing/JMenuBar;
.source "SwingGui.java"

# interfaces
.implements Ljava/awt/event/ActionListener;


# static fields
.field private static final serialVersionUID:J = 0x2ca5af859e3599a5L


# instance fields
.field private breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

.field private breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

.field private breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

.field private debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

.field private interruptOnlyItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/swing/JMenuItem;",
            ">;"
        }
    .end annotation
.end field

.field private runOnlyItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/swing/JMenuItem;",
            ">;"
        }
    .end annotation
.end field

.field private windowMenu:Ljavax/swing/JMenu;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V
    .locals 23
    .param p1, "debugGui"    # Lorg/mozilla/javascript/tools/debugger/SwingGui;

    .line 2869
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljavax/swing/JMenuBar;-><init>()V

    .line 2846
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2847
    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->interruptOnlyItems:Ljava/util/List;

    .line 2850
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->runOnlyItems:Ljava/util/List;

    .line 2870
    move-object/from16 v1, p1

    iput-object v1, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    .line 2871
    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Open..."

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "Run..."

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const/4 v4, 0x2

    const-string v7, ""

    aput-object v7, v3, v4

    const/4 v8, 0x3

    const-string v9, "Exit"

    aput-object v9, v3, v8

    .line 2872
    .local v3, "fileItems":[Ljava/lang/String;
    new-array v10, v2, [Ljava/lang/String;

    const-string v11, "Open"

    aput-object v11, v10, v5

    const-string v11, "Load"

    aput-object v11, v10, v6

    aput-object v7, v10, v4

    aput-object v9, v10, v8

    move-object v7, v10

    .line 2873
    .local v7, "fileCmds":[Ljava/lang/String;
    new-array v9, v2, [C

    fill-array-data v9, :array_0

    .line 2874
    .local v9, "fileShortCuts":[C
    const/16 v10, 0x4f

    const/16 v11, 0x51

    const/16 v12, 0x4e

    filled-new-array {v10, v12, v5, v11}, [I

    move-result-object v10

    .line 2875
    .local v10, "fileAccelerators":[I
    const/4 v11, 0x5

    new-array v12, v11, [Ljava/lang/String;

    const-string v13, "Cut"

    aput-object v13, v12, v5

    const-string v13, "Copy"

    aput-object v13, v12, v6

    const-string v13, "Paste"

    aput-object v13, v12, v4

    const-string v13, "Go to function..."

    aput-object v13, v12, v8

    const-string v13, "Go to line..."

    aput-object v13, v12, v2

    .line 2876
    .local v12, "editItems":[Ljava/lang/String;
    new-array v13, v11, [C

    fill-array-data v13, :array_1

    .line 2877
    .local v13, "editShortCuts":[C
    const/16 v14, 0x4c

    filled-new-array {v5, v5, v5, v5, v14}, [I

    move-result-object v14

    .line 2878
    .local v14, "editAccelerators":[I
    new-array v15, v11, [Ljava/lang/String;

    const-string v16, "Break"

    aput-object v16, v15, v5

    const-string v16, "Go"

    aput-object v16, v15, v6

    const-string v16, "Step Into"

    aput-object v16, v15, v4

    const-string v16, "Step Over"

    aput-object v16, v15, v8

    const-string v16, "Step Out"

    aput-object v16, v15, v2

    move-object v2, v15

    .line 2879
    .local v2, "debugItems":[Ljava/lang/String;
    new-array v11, v11, [C

    fill-array-data v11, :array_2

    .line 2880
    .local v11, "debugShortCuts":[C
    new-array v15, v8, [Ljava/lang/String;

    const-string v16, "Metal"

    aput-object v16, v15, v5

    const-string v16, "Windows"

    aput-object v16, v15, v6

    const-string v6, "Motif"

    aput-object v6, v15, v4

    move-object v4, v15

    .line 2881
    .local v4, "plafItems":[Ljava/lang/String;
    new-array v6, v8, [C

    fill-array-data v6, :array_3

    .line 2882
    .local v6, "plafShortCuts":[C
    const/4 v8, 0x7

    new-array v8, v8, [I

    fill-array-data v8, :array_4

    .line 2886
    .local v8, "debugAccelerators":[I
    new-instance v15, Ljavax/swing/JMenu;

    const-string v5, "File"

    invoke-direct {v15, v5}, Ljavax/swing/JMenu;-><init>(Ljava/lang/String;)V

    move-object v5, v15

    .line 2887
    .local v5, "fileMenu":Ljavax/swing/JMenu;
    const/16 v15, 0x46

    invoke-virtual {v5, v15}, Ljavax/swing/JMenu;->setMnemonic(C)V

    .line 2888
    new-instance v15, Ljavax/swing/JMenu;

    const-string v1, "Edit"

    invoke-direct {v15, v1}, Ljavax/swing/JMenu;-><init>(Ljava/lang/String;)V

    move-object v1, v15

    .line 2889
    .local v1, "editMenu":Ljavax/swing/JMenu;
    const/16 v15, 0x45

    invoke-virtual {v1, v15}, Ljavax/swing/JMenu;->setMnemonic(C)V

    .line 2890
    new-instance v15, Ljavax/swing/JMenu;

    move-object/from16 v18, v8

    .end local v8    # "debugAccelerators":[I
    .local v18, "debugAccelerators":[I
    const-string v8, "Platform"

    invoke-direct {v15, v8}, Ljavax/swing/JMenu;-><init>(Ljava/lang/String;)V

    move-object v8, v15

    .line 2891
    .local v8, "plafMenu":Ljavax/swing/JMenu;
    const/16 v15, 0x50

    invoke-virtual {v8, v15}, Ljavax/swing/JMenu;->setMnemonic(C)V

    .line 2892
    new-instance v15, Ljavax/swing/JMenu;

    move-object/from16 v19, v11

    .end local v11    # "debugShortCuts":[C
    .local v19, "debugShortCuts":[C
    const-string v11, "Debug"

    invoke-direct {v15, v11}, Ljavax/swing/JMenu;-><init>(Ljava/lang/String;)V

    move-object v11, v15

    .line 2893
    .local v11, "debugMenu":Ljavax/swing/JMenu;
    const/16 v15, 0x44

    invoke-virtual {v11, v15}, Ljavax/swing/JMenu;->setMnemonic(C)V

    .line 2894
    new-instance v15, Ljavax/swing/JMenu;

    move-object/from16 v20, v11

    .end local v11    # "debugMenu":Ljavax/swing/JMenu;
    .local v20, "debugMenu":Ljavax/swing/JMenu;
    const-string v11, "Window"

    invoke-direct {v15, v11}, Ljavax/swing/JMenu;-><init>(Ljava/lang/String;)V

    iput-object v15, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    .line 2895
    iget-object v11, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    const/16 v15, 0x57

    invoke-virtual {v11, v15}, Ljavax/swing/JMenu;->setMnemonic(C)V

    .line 2896
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    array-length v15, v3

    move-object/from16 v21, v2

    .end local v2    # "debugItems":[Ljava/lang/String;
    .local v21, "debugItems":[Ljava/lang/String;
    if-ge v11, v15, :cond_2

    .line 2897
    aget-object v15, v3, v11

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_0

    .line 2898
    invoke-virtual {v5}, Ljavax/swing/JMenu;->addSeparator()V

    move-object/from16 v22, v3

    goto :goto_1

    .line 2900
    :cond_0
    new-instance v15, Ljavax/swing/JMenuItem;

    aget-object v2, v3, v11

    move-object/from16 v22, v3

    .end local v3    # "fileItems":[Ljava/lang/String;
    .local v22, "fileItems":[Ljava/lang/String;
    aget-char v3, v9, v11

    invoke-direct {v15, v2, v3}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v2, v15

    .line 2901
    .local v2, "item":Ljavax/swing/JMenuItem;
    aget-object v3, v7, v11

    invoke-virtual {v2, v3}, Ljavax/swing/JMenuItem;->setActionCommand(Ljava/lang/String;)V

    .line 2902
    invoke-virtual {v2, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2903
    invoke-virtual {v5, v2}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2904
    aget v3, v10, v11

    if-eqz v3, :cond_1

    .line 2905
    aget v3, v10, v11

    .line 2906
    const/16 v15, 0x80

    invoke-static {v3, v15}, Ljavax/swing/KeyStroke;->getKeyStroke(II)Ljavax/swing/KeyStroke;

    move-result-object v3

    .line 2907
    .local v3, "k":Ljavax/swing/KeyStroke;
    invoke-virtual {v2, v3}, Ljavax/swing/JMenuItem;->setAccelerator(Ljavax/swing/KeyStroke;)V

    .line 2896
    .end local v2    # "item":Ljavax/swing/JMenuItem;
    .end local v3    # "k":Ljavax/swing/KeyStroke;
    :cond_1
    :goto_1
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    goto :goto_0

    .end local v22    # "fileItems":[Ljava/lang/String;
    .local v3, "fileItems":[Ljava/lang/String;
    :cond_2
    move-object/from16 v22, v3

    .line 2911
    .end local v3    # "fileItems":[Ljava/lang/String;
    .end local v11    # "i":I
    .restart local v22    # "fileItems":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    array-length v3, v12

    if-ge v2, v3, :cond_4

    .line 2912
    new-instance v3, Ljavax/swing/JMenuItem;

    aget-object v11, v12, v2

    aget-char v15, v13, v2

    invoke-direct {v3, v11, v15}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    .line 2913
    .local v3, "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v3, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2914
    invoke-virtual {v1, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2915
    aget v11, v14, v2

    if-eqz v11, :cond_3

    .line 2916
    aget v11, v14, v2

    .line 2917
    const/16 v15, 0x80

    invoke-static {v11, v15}, Ljavax/swing/KeyStroke;->getKeyStroke(II)Ljavax/swing/KeyStroke;

    move-result-object v11

    .line 2918
    .local v11, "k":Ljavax/swing/KeyStroke;
    invoke-virtual {v3, v11}, Ljavax/swing/JMenuItem;->setAccelerator(Ljavax/swing/KeyStroke;)V

    goto :goto_3

    .line 2915
    .end local v11    # "k":Ljavax/swing/KeyStroke;
    :cond_3
    const/16 v15, 0x80

    .line 2911
    .end local v3    # "item":Ljavax/swing/JMenuItem;
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2921
    .end local v2    # "i":I
    :cond_4
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_4
    array-length v3, v4

    if-ge v2, v3, :cond_5

    .line 2922
    new-instance v3, Ljavax/swing/JMenuItem;

    aget-object v11, v4, v2

    aget-char v15, v6, v2

    invoke-direct {v3, v11, v15}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    .line 2923
    .restart local v3    # "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v3, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2924
    invoke-virtual {v8, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2921
    .end local v3    # "item":Ljavax/swing/JMenuItem;
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 2926
    .end local v2    # "i":I
    :cond_5
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_5
    move-object/from16 v3, v21

    .end local v21    # "debugItems":[Ljava/lang/String;
    .local v3, "debugItems":[Ljava/lang/String;
    array-length v11, v3

    if-ge v2, v11, :cond_8

    .line 2927
    new-instance v11, Ljavax/swing/JMenuItem;

    aget-object v15, v3, v2

    move-object/from16 v21, v3

    .end local v3    # "debugItems":[Ljava/lang/String;
    .restart local v21    # "debugItems":[Ljava/lang/String;
    aget-char v3, v19, v2

    invoke-direct {v11, v15, v3}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v3, v11

    .line 2928
    .local v3, "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v3, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2929
    aget v11, v18, v2

    if-eqz v11, :cond_6

    .line 2930
    aget v11, v18, v2

    const/4 v15, 0x0

    invoke-static {v11, v15}, Ljavax/swing/KeyStroke;->getKeyStroke(II)Ljavax/swing/KeyStroke;

    move-result-object v11

    .line 2931
    .restart local v11    # "k":Ljavax/swing/KeyStroke;
    invoke-virtual {v3, v11}, Ljavax/swing/JMenuItem;->setAccelerator(Ljavax/swing/KeyStroke;)V

    .line 2933
    .end local v11    # "k":Ljavax/swing/KeyStroke;
    :cond_6
    if-eqz v2, :cond_7

    .line 2934
    iget-object v11, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->interruptOnlyItems:Ljava/util/List;

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 2936
    :cond_7
    iget-object v11, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->runOnlyItems:Ljava/util/List;

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2938
    :goto_6
    move-object/from16 v11, v20

    .end local v20    # "debugMenu":Ljavax/swing/JMenu;
    .local v11, "debugMenu":Ljavax/swing/JMenu;
    invoke-virtual {v11, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2926
    .end local v3    # "item":Ljavax/swing/JMenuItem;
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .end local v11    # "debugMenu":Ljavax/swing/JMenu;
    .end local v21    # "debugItems":[Ljava/lang/String;
    .local v3, "debugItems":[Ljava/lang/String;
    .restart local v20    # "debugMenu":Ljavax/swing/JMenu;
    :cond_8
    move-object/from16 v21, v3

    move-object/from16 v11, v20

    .line 2940
    .end local v2    # "i":I
    .end local v3    # "debugItems":[Ljava/lang/String;
    .end local v20    # "debugMenu":Ljavax/swing/JMenu;
    .restart local v11    # "debugMenu":Ljavax/swing/JMenu;
    .restart local v21    # "debugItems":[Ljava/lang/String;
    new-instance v2, Ljavax/swing/JCheckBoxMenuItem;

    const-string v3, "Break on Exceptions"

    invoke-direct {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    .line 2941
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    const/16 v3, 0x58

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setMnemonic(C)V

    .line 2942
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v2, v0}, Ljavax/swing/JCheckBoxMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2943
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setSelected(Z)V

    .line 2944
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v11, v2}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2946
    new-instance v2, Ljavax/swing/JCheckBoxMenuItem;

    const-string v3, "Break on Function Enter"

    invoke-direct {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    .line 2947
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    const/16 v3, 0x45

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setMnemonic(C)V

    .line 2948
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v2, v0}, Ljavax/swing/JCheckBoxMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2949
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setSelected(Z)V

    .line 2950
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v11, v2}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2952
    new-instance v2, Ljavax/swing/JCheckBoxMenuItem;

    const-string v3, "Break on Function Return"

    invoke-direct {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    .line 2953
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    const/16 v3, 0x52

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setMnemonic(C)V

    .line 2954
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v2, v0}, Ljavax/swing/JCheckBoxMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2955
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljavax/swing/JCheckBoxMenuItem;->setSelected(Z)V

    .line 2956
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v11, v2}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2958
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/tools/debugger/Menubar;->add(Ljavax/swing/JMenu;)Ljavax/swing/JMenu;

    .line 2959
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/Menubar;->add(Ljavax/swing/JMenu;)Ljavax/swing/JMenu;

    .line 2961
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/tools/debugger/Menubar;->add(Ljavax/swing/JMenu;)Ljavax/swing/JMenu;

    .line 2963
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    new-instance v3, Ljavax/swing/JMenuItem;

    const-string v15, "Cascade"

    move-object/from16 v17, v1

    .end local v1    # "editMenu":Ljavax/swing/JMenu;
    .local v17, "editMenu":Ljavax/swing/JMenu;
    const/16 v1, 0x41

    invoke-direct {v3, v15, v1}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v1, v3

    .local v1, "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v2, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2964
    invoke-virtual {v1, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2965
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    new-instance v3, Ljavax/swing/JMenuItem;

    const-string v15, "Tile"

    move-object/from16 v20, v1

    .end local v1    # "item":Ljavax/swing/JMenuItem;
    .local v20, "item":Ljavax/swing/JMenuItem;
    const/16 v1, 0x54

    invoke-direct {v3, v15, v1}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v1, v3

    .end local v20    # "item":Ljavax/swing/JMenuItem;
    .restart local v1    # "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v2, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2966
    invoke-virtual {v1, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2967
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v2}, Ljavax/swing/JMenu;->addSeparator()V

    .line 2968
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    new-instance v3, Ljavax/swing/JMenuItem;

    const-string v15, "Console"

    move-object/from16 v20, v1

    .end local v1    # "item":Ljavax/swing/JMenuItem;
    .restart local v20    # "item":Ljavax/swing/JMenuItem;
    const/16 v1, 0x43

    invoke-direct {v3, v15, v1}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v1, v3

    .end local v20    # "item":Ljavax/swing/JMenuItem;
    .restart local v1    # "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v2, v3}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 2969
    invoke-virtual {v1, v0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2970
    iget-object v2, v0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/Menubar;->add(Ljavax/swing/JMenu;)Ljavax/swing/JMenu;

    .line 2972
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/Menubar;->updateEnabled(Z)V

    .line 2973
    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x4es
        0x0s
        0x58s
    .end array-data

    :array_1
    .array-data 2
        0x54s
        0x43s
        0x50s
        0x46s
        0x4cs
    .end array-data

    nop

    :array_2
    .array-data 2
        0x42s
        0x47s
        0x49s
        0x4fs
        0x54s
    .end array-data

    nop

    :array_3
    .array-data 2
        0x4ds
        0x57s
        0x46s
    .end array-data

    nop

    :array_4
    .array-data 4
        0x13
        0x74
        0x7a
        0x76
        0x77
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 5
    .param p1, "e"    # Ljava/awt/event/ActionEvent;

    .line 3000
    invoke-virtual {p1}, Ljava/awt/event/ActionEvent;->getActionCommand()Ljava/lang/String;

    move-result-object v0

    .line 3001
    .local v0, "cmd":Ljava/lang/String;
    const/4 v1, 0x0

    .line 3002
    .local v1, "plaf_name":Ljava/lang/String;
    const-string v2, "Metal"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3003
    const-string v1, "javax.swing.plaf.metal.MetalLookAndFeel"

    goto :goto_0

    .line 3004
    :cond_0
    const-string v2, "Windows"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3005
    const-string v1, "com.sun.java.swing.plaf.windows.WindowsLookAndFeel"

    goto :goto_0

    .line 3006
    :cond_1
    const-string v2, "Motif"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 3007
    const-string v1, "com.sun.java.swing.plaf.motif.MotifLookAndFeel"

    .line 3022
    :goto_0
    :try_start_0
    invoke-static {v1}, Ljavax/swing/UIManager;->setLookAndFeel(Ljava/lang/String;)V

    .line 3023
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    invoke-static {v2}, Ljavax/swing/SwingUtilities;->updateComponentTreeUI(Ljava/awt/Component;)V

    .line 3024
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v2, v2, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dlg:Ljavax/swing/JFileChooser;

    invoke-static {v2}, Ljavax/swing/SwingUtilities;->updateComponentTreeUI(Ljava/awt/Component;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3027
    goto :goto_1

    .line 3025
    :catch_0
    move-exception v2

    .line 3028
    :goto_1
    return-void

    .line 3009
    :cond_2
    invoke-virtual {p1}, Ljava/awt/event/ActionEvent;->getSource()Ljava/lang/Object;

    move-result-object v2

    .line 3010
    .local v2, "source":Ljava/lang/Object;
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    if-ne v2, v3, :cond_3

    .line 3011
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v3, v3, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v4}, Ljavax/swing/JCheckBoxMenuItem;->isSelected()Z

    move-result v4

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/tools/debugger/Dim;->setBreakOnExceptions(Z)V

    goto :goto_2

    .line 3012
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    if-ne v2, v3, :cond_4

    .line 3013
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v3, v3, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v4}, Ljavax/swing/JCheckBoxMenuItem;->isSelected()Z

    move-result v4

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/tools/debugger/Dim;->setBreakOnEnter(Z)V

    goto :goto_2

    .line 3014
    :cond_4
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    if-ne v2, v3, :cond_5

    .line 3015
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v3, v3, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    invoke-virtual {v4}, Ljavax/swing/JCheckBoxMenuItem;->isSelected()Z

    move-result v4

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/tools/debugger/Dim;->setBreakOnReturn(Z)V

    goto :goto_2

    .line 3017
    :cond_5
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->actionPerformed(Ljava/awt/event/ActionEvent;)V

    .line 3019
    :goto_2
    return-void
.end method

.method public addFile(Ljava/lang/String;)V
    .locals 9
    .param p1, "url"    # Ljava/lang/String;

    .line 3032
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v0}, Ljavax/swing/JMenu;->getItemCount()I

    move-result v0

    .line 3034
    .local v0, "count":I
    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 3035
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v1}, Ljavax/swing/JMenu;->addSeparator()V

    .line 3036
    add-int/lit8 v0, v0, 0x1

    .line 3038
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljavax/swing/JMenu;->getItem(I)Ljavax/swing/JMenuItem;

    move-result-object v1

    .line 3039
    .local v1, "lastItem":Ljavax/swing/JMenuItem;
    const/4 v2, 0x0

    .line 3040
    .local v2, "hasMoreWin":Z
    const/4 v3, 0x5

    .line 3041
    .local v3, "maxWin":I
    const-string v4, "More Windows..."

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljavax/swing/JMenuItem;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3042
    const/4 v2, 0x1

    .line 3043
    add-int/lit8 v3, v3, 0x1

    .line 3045
    :cond_1
    if-nez v2, :cond_2

    add-int/lit8 v5, v0, -0x4

    const/4 v6, 0x5

    if-ne v5, v6, :cond_2

    .line 3046
    iget-object v5, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    new-instance v6, Ljavax/swing/JMenuItem;

    const/16 v7, 0x4d

    invoke-direct {v6, v4, v7}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v7, v6

    .local v7, "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v5, v6}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 3047
    invoke-virtual {v7, v4}, Ljavax/swing/JMenuItem;->setActionCommand(Ljava/lang/String;)V

    .line 3048
    invoke-virtual {v7, p0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 3049
    return-void

    .line 3050
    .end local v7    # "item":Ljavax/swing/JMenuItem;
    :cond_2
    add-int/lit8 v4, v0, -0x4

    if-gt v4, v3, :cond_5

    .line 3051
    if-eqz v2, :cond_3

    .line 3052
    add-int/lit8 v0, v0, -0x1

    .line 3053
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v4, v1}, Ljavax/swing/JMenu;->remove(Ljavax/swing/JMenuItem;)V

    .line 3055
    :cond_3
    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->getShortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3057
    .local v4, "shortName":Ljava/lang/String;
    iget-object v5, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    new-instance v6, Ljavax/swing/JMenuItem;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v8, v0, -0x4

    add-int/lit8 v8, v8, 0x30

    int-to-char v8, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v0, -0x4

    add-int/lit8 v8, v8, 0x30

    invoke-direct {v6, v7, v8}, Ljavax/swing/JMenuItem;-><init>(Ljava/lang/String;I)V

    move-object v7, v6

    .restart local v7    # "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v5, v6}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 3062
    if-eqz v2, :cond_4

    .line 3063
    iget-object v5, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->windowMenu:Ljavax/swing/JMenu;

    invoke-virtual {v5, v1}, Ljavax/swing/JMenu;->add(Ljavax/swing/JMenuItem;)Ljavax/swing/JMenuItem;

    .line 3065
    .end local v4    # "shortName":Ljava/lang/String;
    :cond_4
    nop

    .line 3068
    invoke-virtual {v7, p1}, Ljavax/swing/JMenuItem;->setActionCommand(Ljava/lang/String;)V

    .line 3069
    invoke-virtual {v7, p0}, Ljavax/swing/JMenuItem;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 3070
    return-void

    .line 3066
    .end local v7    # "item":Ljavax/swing/JMenuItem;
    :cond_5
    return-void
.end method

.method public getBreakOnEnter()Ljavax/swing/JCheckBoxMenuItem;
    .locals 1

    .line 2982
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnEnter:Ljavax/swing/JCheckBoxMenuItem;

    return-object v0
.end method

.method public getBreakOnExceptions()Ljavax/swing/JCheckBoxMenuItem;
    .locals 1

    .line 2977
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnExceptions:Ljavax/swing/JCheckBoxMenuItem;

    return-object v0
.end method

.method public getBreakOnReturn()Ljavax/swing/JCheckBoxMenuItem;
    .locals 1

    .line 2987
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->breakOnReturn:Ljavax/swing/JCheckBoxMenuItem;

    return-object v0
.end method

.method public getDebugMenu()Ljavax/swing/JMenu;
    .locals 1

    .line 2992
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/tools/debugger/Menubar;->getMenu(I)Ljavax/swing/JMenu;

    move-result-object v0

    return-object v0
.end method

.method public updateEnabled(Z)V
    .locals 3
    .param p1, "interrupted"    # Z

    .line 3074
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->interruptOnlyItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 3075
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->interruptOnlyItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/swing/JMenuItem;

    .line 3076
    .local v1, "item":Ljavax/swing/JMenuItem;
    invoke-virtual {v1, p1}, Ljavax/swing/JMenuItem;->setEnabled(Z)V

    .line 3074
    .end local v1    # "item":Ljavax/swing/JMenuItem;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3079
    .end local v0    # "i":I
    :cond_0
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->runOnlyItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 3080
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Menubar;->runOnlyItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/swing/JMenuItem;

    .line 3081
    .restart local v1    # "item":Ljavax/swing/JMenuItem;
    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljavax/swing/JMenuItem;->setEnabled(Z)V

    .line 3079
    .end local v1    # "item":Ljavax/swing/JMenuItem;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 3083
    .end local v0    # "i":I
    :cond_1
    return-void
.end method
