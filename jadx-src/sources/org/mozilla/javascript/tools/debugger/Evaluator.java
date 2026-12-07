package org.mozilla.javascript.tools.debugger;

import javax.swing.JTable;

/* compiled from: SwingGui.java */
/* loaded from: classes.dex */
class Evaluator extends JTable {
    private static final long serialVersionUID = 8133672432982594256L;
    MyTableModel tableModel;

    public Evaluator(SwingGui debugGui) {
        super(new MyTableModel(debugGui));
        this.tableModel = getModel();
    }
}
