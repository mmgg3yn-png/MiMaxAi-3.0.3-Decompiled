.class Lorg/mozilla/javascript/tools/debugger/MyTreeTable;
.super Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;
.source "SwingGui.java"


# static fields
.field private static final serialVersionUID:J = 0x2ffaacb2ddbaffb9L


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/tools/debugger/VariableModel;)V
    .locals 0
    .param p1, "model"    # Lorg/mozilla/javascript/tools/debugger/VariableModel;

    .line 2426
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;-><init>(Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;)V

    .line 2427
    return-void
.end method


# virtual methods
.method public isCellEditable(Ljava/util/EventObject;)Z
    .locals 20
    .param p1, "e"    # Ljava/util/EventObject;

    .line 2468
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Ljava/awt/event/MouseEvent;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    .line 2469
    move-object v2, v1

    check-cast v2, Ljava/awt/event/MouseEvent;

    .line 2476
    .local v2, "me":Ljava/awt/event/MouseEvent;
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getButton()I

    move-result v5

    if-ne v5, v4, :cond_1

    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getModifiersEx()I

    move-result v5

    if-nez v5, :cond_1

    .line 2477
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getPoint()Ljava/awt/Point;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->rowAtPoint(Ljava/awt/Point;)I

    move-result v5

    .line 2478
    .local v5, "row":I
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->getColumnCount()I

    move-result v6

    sub-int/2addr v6, v4

    .local v6, "counter":I
    :goto_0
    if-ltz v6, :cond_1

    .line 2479
    const-class v7, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;

    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->getColumnClass(I)Ljava/lang/Class;

    move-result-object v8

    if-ne v7, v8, :cond_0

    .line 2480
    new-instance v7, Ljava/awt/event/MouseEvent;

    iget-object v10, v0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    .line 2483
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getID()I

    move-result v11

    .line 2484
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getWhen()J

    move-result-wide v12

    .line 2485
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getModifiersEx()I

    move-result v14

    .line 2486
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getX()I

    move-result v8

    invoke-virtual {v0, v5, v6, v4}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->getCellRect(IIZ)Ljava/awt/Rectangle;

    move-result-object v9

    iget v9, v9, Ljava/awt/Rectangle;->x:I

    sub-int v15, v8, v9

    .line 2487
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getY()I

    move-result v16

    .line 2488
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getClickCount()I

    move-result v17

    .line 2489
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->isPopupTrigger()Z

    move-result v18

    .line 2490
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getButton()I

    move-result v19

    move-object v9, v7

    invoke-direct/range {v9 .. v19}, Ljava/awt/event/MouseEvent;-><init>(Ljava/awt/Component;IJIIIIZI)V

    .line 2491
    .local v7, "newME":Ljava/awt/event/MouseEvent;
    iget-object v8, v0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->dispatchEvent(Ljava/awt/AWTEvent;)V

    .line 2492
    goto :goto_1

    .line 2478
    .end local v7    # "newME":Ljava/awt/event/MouseEvent;
    :cond_0
    add-int/lit8 v6, v6, -0x1

    goto :goto_0

    .line 2496
    .end local v5    # "row":I
    .end local v6    # "counter":I
    :cond_1
    :goto_1
    invoke-virtual {v2}, Ljava/awt/event/MouseEvent;->getClickCount()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_2

    .line 2497
    return v4

    .line 2499
    :cond_2
    return v3

    .line 2501
    .end local v2    # "me":Ljava/awt/event/MouseEvent;
    :cond_3
    if-nez v1, :cond_4

    .line 2502
    return v4

    .line 2504
    :cond_4
    return v3
.end method

.method public resetTree(Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;)Ljavax/swing/JTree;
    .locals 4
    .param p1, "treeTableModel"    # Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;

    .line 2431
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;-><init>(Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;Ljavax/swing/tree/TreeModel;)V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    .line 2434
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModelAdapter;

    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-direct {v0, p1, v1}, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModelAdapter;-><init>(Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;Ljavax/swing/JTree;)V

    invoke-super {p0, v0}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;->setModel(Ljavax/swing/table/TableModel;)V

    .line 2437
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$ListToTreeSelectionModelWrapper;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$ListToTreeSelectionModelWrapper;-><init>(Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;)V

    .line 2438
    .local v0, "selectionWrapper":Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$ListToTreeSelectionModelWrapper;
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->setSelectionModel(Ljavax/swing/tree/TreeSelectionModel;)V

    .line 2439
    invoke-virtual {v0}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$ListToTreeSelectionModelWrapper;->getListSelectionModel()Ljavax/swing/ListSelectionModel;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setSelectionModel(Ljavax/swing/ListSelectionModel;)V

    .line 2442
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->getRowHeight()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    .line 2444
    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setRowHeight(I)V

    goto :goto_0

    .line 2445
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->getRowHeight()I

    move-result v1

    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->getRowHeight()I

    move-result v3

    if-eq v1, v3, :cond_1

    .line 2446
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->getRowHeight()I

    move-result v3

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->setRowHeight(I)V

    .line 2450
    :cond_1
    :goto_0
    const-class v1, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;

    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {p0, v1, v3}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setDefaultRenderer(Ljava/lang/Class;Ljavax/swing/table/TableCellRenderer;)V

    .line 2451
    const-class v1, Lorg/mozilla/javascript/tools/debugger/treetable/TreeTableModel;

    new-instance v3, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellEditor;

    invoke-direct {v3, p0}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellEditor;-><init>(Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable;)V

    invoke-virtual {p0, v1, v3}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setDefaultEditor(Ljava/lang/Class;Ljavax/swing/table/TableCellEditor;)V

    .line 2452
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setShowGrid(Z)V

    .line 2453
    new-instance v1, Ljava/awt/Dimension;

    invoke-direct {v1, v2, v2}, Ljava/awt/Dimension;-><init>(II)V

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->setIntercellSpacing(Ljava/awt/Dimension;)V

    .line 2454
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->setRootVisible(Z)V

    .line 2455
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->setShowsRootHandles(Z)V

    .line 2456
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;->getCellRenderer()Ljavax/swing/tree/TreeCellRenderer;

    move-result-object v1

    check-cast v1, Ljavax/swing/tree/DefaultTreeCellRenderer;

    .line 2457
    .local v1, "r":Ljavax/swing/tree/DefaultTreeCellRenderer;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljavax/swing/tree/DefaultTreeCellRenderer;->setOpenIcon(Ljavax/swing/Icon;)V

    .line 2458
    invoke-virtual {v1, v2}, Ljavax/swing/tree/DefaultTreeCellRenderer;->setClosedIcon(Ljavax/swing/Icon;)V

    .line 2459
    invoke-virtual {v1, v2}, Ljavax/swing/tree/DefaultTreeCellRenderer;->setLeafIcon(Ljavax/swing/Icon;)V

    .line 2460
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/MyTreeTable;->tree:Lorg/mozilla/javascript/tools/debugger/treetable/JTreeTable$TreeTableCellRenderer;

    return-object v2
.end method
