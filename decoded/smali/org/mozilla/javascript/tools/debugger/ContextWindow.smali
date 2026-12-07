.class Lorg/mozilla/javascript/tools/debugger/ContextWindow;
.super Ljavax/swing/JPanel;
.source "SwingGui.java"

# interfaces
.implements Ljava/awt/event/ActionListener;


# static fields
.field private static final serialVersionUID:J = 0x2000b40c9d971f53L


# instance fields
.field private cmdLine:Lorg/mozilla/javascript/tools/debugger/EvalTextArea;

.field context:Ljavax/swing/JComboBox;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/swing/JComboBox<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

.field private enabled:Z

.field private evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

.field private localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

.field split:Ljavax/swing/JSplitPane;

.field private tableModel:Lorg/mozilla/javascript/tools/debugger/MyTableModel;

.field private tabs:Ljavax/swing/JTabbedPane;

.field private tabs2:Ljavax/swing/JTabbedPane;

.field private thisTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

.field toolTips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V
    .locals 28
    .param p1, "debugGui"    # Lorg/mozilla/javascript/tools/debugger/SwingGui;

    .line 2551
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    invoke-direct/range {p0 .. p0}, Ljavax/swing/JPanel;-><init>()V

    .line 2552
    iput-object v14, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    .line 2553
    const/4 v13, 0x0

    iput-boolean v13, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->enabled:Z

    .line 2554
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    move-object v12, v0

    .line 2555
    .local v12, "left":Ljavax/swing/JPanel;
    new-instance v0, Ljavax/swing/JToolBar;

    invoke-direct {v0}, Ljavax/swing/JToolBar;-><init>()V

    move-object v11, v0

    .line 2556
    .local v11, "t1":Ljavax/swing/JToolBar;
    const-string v0, "Variables"

    invoke-virtual {v11, v0}, Ljavax/swing/JToolBar;->setName(Ljava/lang/String;)V

    .line 2557
    new-instance v0, Ljava/awt/GridLayout;

    invoke-direct {v0}, Ljava/awt/GridLayout;-><init>()V

    invoke-virtual {v11, v0}, Ljavax/swing/JToolBar;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2558
    invoke-virtual {v11, v12}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2559
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    move-object v10, v0

    .line 2560
    .local v10, "p1":Ljavax/swing/JPanel;
    new-instance v0, Ljava/awt/GridLayout;

    invoke-direct {v0}, Ljava/awt/GridLayout;-><init>()V

    invoke-virtual {v10, v0}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2561
    new-instance v0, Ljavax/swing/JPanel;

    invoke-direct {v0}, Ljavax/swing/JPanel;-><init>()V

    move-object v9, v0

    .line 2562
    .local v9, "p2":Ljavax/swing/JPanel;
    new-instance v0, Ljava/awt/GridLayout;

    invoke-direct {v0}, Ljava/awt/GridLayout;-><init>()V

    invoke-virtual {v9, v0}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2563
    invoke-virtual {v10, v11}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2564
    new-instance v0, Ljavax/swing/JLabel;

    const-string v1, "Context:"

    invoke-direct {v0, v1}, Ljavax/swing/JLabel;-><init>(Ljava/lang/String;)V

    move-object v8, v0

    .line 2565
    .local v8, "label":Ljavax/swing/JLabel;
    new-instance v0, Ljavax/swing/JComboBox;

    invoke-direct {v0}, Ljavax/swing/JComboBox;-><init>()V

    iput-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    .line 2566
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v0, v13}, Ljavax/swing/JComboBox;->setLightWeightPopupEnabled(Z)V

    .line 2567
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->toolTips:Ljava/util/List;

    .line 2568
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v0}, Ljavax/swing/JComboBox;->getBorder()Ljavax/swing/border/Border;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljavax/swing/JLabel;->setBorder(Ljavax/swing/border/Border;)V

    .line 2569
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v0, v15}, Ljavax/swing/JComboBox;->addActionListener(Ljava/awt/event/ActionListener;)V

    .line 2570
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    const-string v1, "ContextSwitch"

    invoke-virtual {v0, v1}, Ljavax/swing/JComboBox;->setActionCommand(Ljava/lang/String;)V

    .line 2571
    new-instance v0, Ljava/awt/GridBagLayout;

    invoke-direct {v0}, Ljava/awt/GridBagLayout;-><init>()V

    move-object v5, v0

    .line 2572
    .local v5, "layout":Ljava/awt/GridBagLayout;
    invoke-virtual {v12, v5}, Ljavax/swing/JPanel;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2573
    new-instance v0, Ljava/awt/GridBagConstraints;

    invoke-direct {v0}, Ljava/awt/GridBagConstraints;-><init>()V

    move-object v1, v0

    .line 2574
    .local v1, "lc":Ljava/awt/GridBagConstraints;
    iget-object v0, v1, Ljava/awt/GridBagConstraints;->insets:Ljava/awt/Insets;

    const/4 v2, 0x5

    iput v2, v0, Ljava/awt/Insets;->left:I

    .line 2575
    const/16 v0, 0x11

    iput v0, v1, Ljava/awt/GridBagConstraints;->anchor:I

    .line 2576
    iput v2, v1, Ljava/awt/GridBagConstraints;->ipadx:I

    .line 2577
    invoke-virtual {v5, v8, v1}, Ljava/awt/GridBagLayout;->setConstraints(Ljava/awt/Component;Ljava/awt/GridBagConstraints;)V

    .line 2578
    invoke-virtual {v12, v8}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2579
    new-instance v3, Ljava/awt/GridBagConstraints;

    invoke-direct {v3}, Ljava/awt/GridBagConstraints;-><init>()V

    move-object v7, v3

    .line 2580
    .local v7, "c":Ljava/awt/GridBagConstraints;
    iput v13, v7, Ljava/awt/GridBagConstraints;->gridwidth:I

    .line 2581
    const/4 v3, 0x2

    iput v3, v7, Ljava/awt/GridBagConstraints;->fill:I

    .line 2582
    iput v0, v7, Ljava/awt/GridBagConstraints;->anchor:I

    .line 2583
    iget-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v5, v4, v7}, Ljava/awt/GridBagLayout;->setConstraints(Ljava/awt/Component;Ljava/awt/GridBagConstraints;)V

    .line 2584
    iget-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v12, v4}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2585
    new-instance v4, Ljavax/swing/JTabbedPane;

    const/4 v6, 0x3

    invoke-direct {v4, v6}, Ljavax/swing/JTabbedPane;-><init>(I)V

    iput-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    .line 2586
    iget-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    new-instance v6, Ljava/awt/Dimension;

    const/16 v0, 0x1f4

    const/16 v13, 0x12c

    invoke-direct {v6, v0, v13}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v4, v6}, Ljavax/swing/JTabbedPane;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 2587
    new-instance v4, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    new-instance v6, Lorg/mozilla/javascript/tools/debugger/VariableModel;

    invoke-direct {v6}, Lorg/mozilla/javascript/tools/debugger/VariableModel;-><init>()V

    invoke-direct {v4, v6}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;-><init>(Lorg/mozilla/javascript/tools/debugger/VariableModel;)V

    iput-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->thisTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    .line 2588
    new-instance v4, Ljavax/swing/JScrollPane;

    iget-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->thisTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    invoke-direct {v4, v6}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    .line 2589
    .local v4, "jsp":Ljavax/swing/JScrollPane;
    invoke-virtual {v4}, Ljavax/swing/JScrollPane;->getViewport()Ljavax/swing/JViewport;

    move-result-object v6

    new-instance v0, Ljava/awt/Dimension;

    invoke-direct {v0, v2, v3}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v6, v0}, Ljavax/swing/JViewport;->setViewSize(Ljava/awt/Dimension;)V

    .line 2590
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    const-string v2, "this"

    invoke-virtual {v0, v2, v4}, Ljavax/swing/JTabbedPane;->add(Ljava/lang/String;Ljava/awt/Component;)Ljava/awt/Component;

    .line 2591
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    new-instance v2, Lorg/mozilla/javascript/tools/debugger/VariableModel;

    invoke-direct {v2}, Lorg/mozilla/javascript/tools/debugger/VariableModel;-><init>()V

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;-><init>(Lorg/mozilla/javascript/tools/debugger/VariableModel;)V

    iput-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    .line 2592
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setAutoResizeMode(I)V

    .line 2593
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 2594
    new-instance v0, Ljavax/swing/JScrollPane;

    iget-object v3, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    invoke-direct {v0, v3}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    .line 2595
    .end local v4    # "jsp":Ljavax/swing/JScrollPane;
    .local v0, "jsp":Ljavax/swing/JScrollPane;
    iget-object v3, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    const-string v4, "Locals"

    invoke-virtual {v3, v4, v0}, Ljavax/swing/JTabbedPane;->add(Ljava/lang/String;Ljava/awt/Component;)Ljava/awt/Component;

    .line 2596
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    iput-wide v3, v7, Ljava/awt/GridBagConstraints;->weighty:D

    iput-wide v3, v7, Ljava/awt/GridBagConstraints;->weightx:D

    .line 2597
    const/4 v4, 0x0

    iput v4, v7, Ljava/awt/GridBagConstraints;->gridheight:I

    .line 2598
    const/4 v3, 0x1

    iput v3, v7, Ljava/awt/GridBagConstraints;->fill:I

    .line 2599
    const/16 v6, 0x11

    iput v6, v7, Ljava/awt/GridBagConstraints;->anchor:I

    .line 2600
    iget-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    invoke-virtual {v5, v6, v7}, Ljava/awt/GridBagLayout;->setConstraints(Ljava/awt/Component;Ljava/awt/GridBagConstraints;)V

    .line 2601
    iget-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs:Ljavax/swing/JTabbedPane;

    invoke-virtual {v12, v6}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2602
    new-instance v6, Lorg/mozilla/javascript/tools/debugger/Evaluator;

    invoke-direct {v6, v14}, Lorg/mozilla/javascript/tools/debugger/Evaluator;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    iput-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

    .line 2603
    new-instance v6, Lorg/mozilla/javascript/tools/debugger/EvalTextArea;

    invoke-direct {v6, v14}, Lorg/mozilla/javascript/tools/debugger/EvalTextArea;-><init>(Lorg/mozilla/javascript/tools/debugger/SwingGui;)V

    iput-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->cmdLine:Lorg/mozilla/javascript/tools/debugger/EvalTextArea;

    .line 2605
    iget-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

    iget-object v6, v6, Lorg/mozilla/javascript/tools/debugger/Evaluator;->tableModel:Lorg/mozilla/javascript/tools/debugger/MyTableModel;

    iput-object v6, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tableModel:Lorg/mozilla/javascript/tools/debugger/MyTableModel;

    .line 2606
    new-instance v6, Ljavax/swing/JScrollPane;

    iget-object v4, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

    invoke-direct {v6, v4}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    move-object v0, v6

    .line 2607
    new-instance v4, Ljavax/swing/JToolBar;

    invoke-direct {v4}, Ljavax/swing/JToolBar;-><init>()V

    .line 2608
    .local v4, "t2":Ljavax/swing/JToolBar;
    const-string v6, "Evaluate"

    invoke-virtual {v4, v6}, Ljavax/swing/JToolBar;->setName(Ljava/lang/String;)V

    .line 2609
    new-instance v3, Ljavax/swing/JTabbedPane;

    const/4 v2, 0x3

    invoke-direct {v3, v2}, Ljavax/swing/JTabbedPane;-><init>(I)V

    iput-object v3, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs2:Ljavax/swing/JTabbedPane;

    .line 2610
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs2:Ljavax/swing/JTabbedPane;

    const-string v3, "Watch"

    invoke-virtual {v2, v3, v0}, Ljavax/swing/JTabbedPane;->add(Ljava/lang/String;Ljava/awt/Component;)Ljava/awt/Component;

    .line 2611
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs2:Ljavax/swing/JTabbedPane;

    new-instance v3, Ljavax/swing/JScrollPane;

    iget-object v13, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->cmdLine:Lorg/mozilla/javascript/tools/debugger/EvalTextArea;

    invoke-direct {v3, v13}, Ljavax/swing/JScrollPane;-><init>(Ljava/awt/Component;)V

    invoke-virtual {v2, v6, v3}, Ljavax/swing/JTabbedPane;->add(Ljava/lang/String;Ljava/awt/Component;)Ljava/awt/Component;

    .line 2612
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs2:Ljavax/swing/JTabbedPane;

    new-instance v3, Ljava/awt/Dimension;

    const/16 v6, 0x1f4

    const/16 v13, 0x12c

    invoke-direct {v3, v6, v13}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {v2, v3}, Ljavax/swing/JTabbedPane;->setPreferredSize(Ljava/awt/Dimension;)V

    .line 2613
    new-instance v2, Ljava/awt/GridLayout;

    invoke-direct {v2}, Ljava/awt/GridLayout;-><init>()V

    invoke-virtual {v4, v2}, Ljavax/swing/JToolBar;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2614
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tabs2:Ljavax/swing/JTabbedPane;

    invoke-virtual {v4, v2}, Ljavax/swing/JToolBar;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2615
    invoke-virtual {v9, v4}, Ljavax/swing/JPanel;->add(Ljava/awt/Component;)Ljava/awt/Component;

    .line 2616
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/tools/debugger/Evaluator;->setAutoResizeMode(I)V

    .line 2617
    new-instance v2, Ljavax/swing/JSplitPane;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v10, v9}, Ljavax/swing/JSplitPane;-><init>(ILjava/awt/Component;Ljava/awt/Component;)V

    iput-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    .line 2618
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    invoke-virtual {v2, v3}, Ljavax/swing/JSplitPane;->setOneTouchExpandable(Z)V

    .line 2619
    iget-object v2, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    move-object/from16 v16, v0

    move-object v13, v1

    .end local v0    # "jsp":Ljavax/swing/JScrollPane;
    .end local v1    # "lc":Ljava/awt/GridBagConstraints;
    .local v13, "lc":Ljava/awt/GridBagConstraints;
    .local v16, "jsp":Ljavax/swing/JScrollPane;
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->setResizeWeight(Ljavax/swing/JSplitPane;D)V

    .line 2620
    new-instance v0, Ljava/awt/BorderLayout;

    invoke-direct {v0}, Ljava/awt/BorderLayout;-><init>()V

    invoke-virtual {v15, v0}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setLayout(Ljava/awt/LayoutManager;)V

    .line 2621
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    const-string v1, "Center"

    invoke-virtual {v15, v0, v1}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 2623
    move-object v3, v11

    .line 2624
    .local v3, "finalT1":Ljavax/swing/JToolBar;
    move-object v6, v4

    .line 2625
    .local v6, "finalT2":Ljavax/swing/JToolBar;
    move-object v1, v4

    const/16 v17, 0x0

    .end local v4    # "t2":Ljavax/swing/JToolBar;
    .local v1, "t2":Ljavax/swing/JToolBar;
    move-object v4, v10

    .line 2626
    .local v4, "finalP1":Ljavax/swing/JPanel;
    move-object/from16 v18, v7

    .end local v7    # "c":Ljava/awt/GridBagConstraints;
    .local v18, "c":Ljava/awt/GridBagConstraints;
    move-object v7, v9

    .line 2627
    .local v7, "finalP2":Ljavax/swing/JPanel;
    iget-object v0, v15, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->split:Ljavax/swing/JSplitPane;

    .line 2628
    .local v0, "finalSplit":Ljavax/swing/JSplitPane;
    move-object/from16 v2, p0

    .line 2630
    .local v2, "finalThis":Ljavax/swing/JPanel;
    new-instance v19, Lorg/mozilla/javascript/tools/debugger/ContextWindow$1;

    move-object/from16 v20, v0

    .end local v0    # "finalSplit":Ljavax/swing/JSplitPane;
    .local v20, "finalSplit":Ljavax/swing/JSplitPane;
    move-object/from16 v0, v19

    move-object/from16 v21, v13

    move-object v13, v1

    .end local v1    # "t2":Ljavax/swing/JToolBar;
    .local v13, "t2":Ljavax/swing/JToolBar;
    .local v21, "lc":Ljava/awt/GridBagConstraints;
    move-object/from16 v1, p0

    move-object/from16 v22, v5

    .end local v5    # "layout":Ljava/awt/GridBagLayout;
    .local v22, "layout":Ljava/awt/GridBagLayout;
    move-object/from16 v5, p1

    move-object/from16 v23, v8

    .end local v8    # "label":Ljavax/swing/JLabel;
    .local v23, "label":Ljavax/swing/JLabel;
    move-object/from16 v8, v20

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/javascript/tools/debugger/ContextWindow$1;-><init>(Lorg/mozilla/javascript/tools/debugger/ContextWindow;Ljavax/swing/JPanel;Ljavax/swing/JToolBar;Ljavax/swing/JPanel;Lorg/mozilla/javascript/tools/debugger/SwingGui;Ljavax/swing/JToolBar;Ljavax/swing/JPanel;Ljavax/swing/JSplitPane;)V

    .line 2745
    .local v0, "clistener":Ljava/awt/event/ComponentListener;
    new-instance v1, Lorg/mozilla/javascript/tools/debugger/ContextWindow$2;

    move-object v8, v1

    move-object v5, v9

    .end local v9    # "p2":Ljavax/swing/JPanel;
    .local v5, "p2":Ljavax/swing/JPanel;
    move-object/from16 v9, p0

    move-object/from16 v19, v4

    .end local v10    # "p1":Ljavax/swing/JPanel;
    .local v4, "p1":Ljavax/swing/JPanel;
    .local v19, "finalP1":Ljavax/swing/JPanel;
    move-object v10, v2

    move-object/from16 v24, v2

    move-object v2, v11

    .end local v11    # "t1":Ljavax/swing/JToolBar;
    .local v2, "t1":Ljavax/swing/JToolBar;
    .local v24, "finalThis":Ljavax/swing/JPanel;
    move-object/from16 v25, v12

    .end local v12    # "left":Ljavax/swing/JPanel;
    .local v25, "left":Ljavax/swing/JPanel;
    move-object v12, v6

    move-object/from16 v26, v3

    move-object v3, v13

    move/from16 v27, v17

    move-object/from16 v17, v5

    move/from16 v5, v27

    .end local v5    # "p2":Ljavax/swing/JPanel;
    .end local v13    # "t2":Ljavax/swing/JToolBar;
    .local v3, "t2":Ljavax/swing/JToolBar;
    .local v17, "p2":Ljavax/swing/JPanel;
    .local v26, "finalT1":Ljavax/swing/JToolBar;
    move-object v13, v7

    move-object/from16 v14, v20

    invoke-direct/range {v8 .. v14}, Lorg/mozilla/javascript/tools/debugger/ContextWindow$2;-><init>(Lorg/mozilla/javascript/tools/debugger/ContextWindow;Ljavax/swing/JPanel;Ljavax/swing/JToolBar;Ljavax/swing/JToolBar;Ljavax/swing/JPanel;Ljavax/swing/JSplitPane;)V

    invoke-virtual {v4, v1}, Ljavax/swing/JPanel;->addContainerListener(Ljava/awt/event/ContainerListener;)V

    .line 2779
    invoke-virtual {v2, v0}, Ljavax/swing/JToolBar;->addComponentListener(Ljava/awt/event/ComponentListener;)V

    .line 2780
    invoke-virtual {v3, v0}, Ljavax/swing/JToolBar;->addComponentListener(Ljava/awt/event/ComponentListener;)V

    .line 2781
    invoke-virtual {v15, v5}, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->setEnabled(Z)V

    .line 2782
    return-void
.end method


# virtual methods
.method public actionPerformed(Ljava/awt/event/ActionEvent;)V
    .locals 9
    .param p1, "e"    # Ljava/awt/event/ActionEvent;

    .line 2809
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->enabled:Z

    if-nez v0, :cond_0

    return-void

    .line 2810
    :cond_0
    invoke-virtual {p1}, Ljava/awt/event/ActionEvent;->getActionCommand()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContextSwitch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2811
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v0, v0, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/Dim;->currentContextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    move-result-object v0

    .line 2812
    .local v0, "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    if-nez v0, :cond_1

    .line 2813
    return-void

    .line 2815
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v1}, Ljavax/swing/JComboBox;->getSelectedIndex()I

    move-result v1

    .line 2816
    .local v1, "frameIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->toolTips:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljavax/swing/JComboBox;->setToolTipText(Ljava/lang/String;)V

    .line 2817
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v2

    .line 2818
    .local v2, "frameCount":I
    if-lt v1, v2, :cond_2

    .line 2819
    return-void

    .line 2821
    :cond_2
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->getFrame(I)Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    move-result-object v3

    .line 2822
    .local v3, "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->scope()Ljava/lang/Object;

    move-result-object v4

    .line 2823
    .local v4, "scope":Ljava/lang/Object;
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->thisObj()Ljava/lang/Object;

    move-result-object v5

    .line 2824
    .local v5, "thisObj":Ljava/lang/Object;
    iget-object v6, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->thisTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    new-instance v7, Lorg/mozilla/javascript/tools/debugger/VariableModel;

    iget-object v8, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v8, v8, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-direct {v7, v8, v5}, Lorg/mozilla/javascript/tools/debugger/VariableModel;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->resetTree(Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;)Ljavax/swing/JTree;

    .line 2826
    if-eq v4, v5, :cond_3

    .line 2827
    new-instance v6, Lorg/mozilla/javascript/tools/debugger/VariableModel;

    iget-object v7, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v7, v7, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-direct {v6, v7, v4}, Lorg/mozilla/javascript/tools/debugger/VariableModel;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;Ljava/lang/Object;)V

    .local v6, "scopeModel":Lorg/mozilla/javascript/tools/debugger/VariableModel;
    goto :goto_0

    .line 2829
    .end local v6    # "scopeModel":Lorg/mozilla/javascript/tools/debugger/VariableModel;
    :cond_3
    new-instance v6, Lorg/mozilla/javascript/tools/debugger/VariableModel;

    invoke-direct {v6}, Lorg/mozilla/javascript/tools/debugger/VariableModel;-><init>()V

    .line 2831
    .restart local v6    # "scopeModel":Lorg/mozilla/javascript/tools/debugger/VariableModel;
    :goto_0
    iget-object v7, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->resetTree(Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;)Ljavax/swing/JTree;

    .line 2832
    iget-object v7, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    iget-object v7, v7, Lorg/mozilla/javascript/tools/debugger/SwingGui;->dim:Lorg/mozilla/javascript/tools/debugger/Dim;

    invoke-virtual {v7, v1}, Lorg/mozilla/javascript/tools/debugger/Dim;->contextSwitch(I)V

    .line 2833
    iget-object v7, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->debugGui:Lorg/mozilla/javascript/tools/debugger/SwingGui;

    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/tools/debugger/SwingGui;->showStopLine(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V

    .line 2834
    iget-object v7, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->tableModel:Lorg/mozilla/javascript/tools/debugger/MyTableModel;

    invoke-virtual {v7}, Lorg/mozilla/javascript/tools/debugger/MyTableModel;->updateModel()V

    .line 2836
    .end local v0    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .end local v1    # "frameIndex":I
    .end local v2    # "frameCount":I
    .end local v3    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .end local v4    # "scope":Ljava/lang/Object;
    .end local v5    # "thisObj":Ljava/lang/Object;
    .end local v6    # "scopeModel":Lorg/mozilla/javascript/tools/debugger/VariableModel;
    :cond_4
    return-void
.end method

.method public disableUpdate()V
    .locals 1

    .line 2796
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->enabled:Z

    .line 2797
    return-void
.end method

.method public enableUpdate()V
    .locals 1

    .line 2801
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->enabled:Z

    .line 2802
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 2787
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->context:Ljavax/swing/JComboBox;

    invoke-virtual {v0, p1}, Ljavax/swing/JComboBox;->setEnabled(Z)V

    .line 2788
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->thisTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setEnabled(Z)V

    .line 2789
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->localsTable:Lorg/mozilla/javascript/tools/debugger/MyTreeTable;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setEnabled(Z)V

    .line 2790
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->evaluator:Lorg/mozilla/javascript/tools/debugger/Evaluator;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Evaluator;->setEnabled(Z)V

    .line 2791
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/ContextWindow;->cmdLine:Lorg/mozilla/javascript/tools/debugger/EvalTextArea;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/tools/debugger/EvalTextArea;->setEnabled(Z)V

    .line 2792
    return-void
.end method
