package org.mozilla.javascript.tools.debugger;

import java.awt.Color;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.FontMetrics;
import java.awt.Graphics;
import java.awt.Polygon;
import java.awt.Rectangle;
import java.awt.event.MouseEvent;
import java.awt.event.MouseListener;
import javax.swing.JPanel;
import javax.swing.text.BadLocationException;

/* compiled from: SwingGui.java */
/* loaded from: classes.dex */
class FileHeader extends JPanel implements MouseListener {
    private static final long serialVersionUID = -2858905404778259127L;
    private FileWindow fileWindow;
    private int pressLine = -1;

    public FileHeader(FileWindow fileWindow) {
        this.fileWindow = fileWindow;
        addMouseListener(this);
        update();
    }

    public void update() {
        FileTextArea textArea = this.fileWindow.textArea;
        Font font = textArea.getFont();
        setFont(font);
        FontMetrics metrics = getFontMetrics(font);
        int h = metrics.getHeight();
        int lineCount = textArea.getLineCount() + 1;
        String dummy = Integer.toString(lineCount);
        if (dummy.length() < 2) {
            dummy = "99";
        }
        Dimension d = new Dimension();
        d.width = metrics.stringWidth(dummy) + 16;
        d.height = (lineCount * h) + 100;
        setPreferredSize(d);
        setSize(d);
    }

    public void paint(Graphics g) {
        FileHeader fileHeader = this;
        super.paint(g);
        FileTextArea textArea = fileHeader.fileWindow.textArea;
        Font font = textArea.getFont();
        g.setFont(font);
        FontMetrics metrics = fileHeader.getFontMetrics(font);
        Rectangle clip = g.getClipBounds();
        g.setColor(getBackground());
        g.fillRect(clip.x, clip.y, clip.width, clip.height);
        int ascent = metrics.getMaxAscent();
        int h = metrics.getHeight();
        int lineCount = textArea.getLineCount() + 1;
        String dummy = Integer.toString(lineCount);
        if (dummy.length() < 2) {
        }
        int startLine = clip.y / h;
        int endLine = ((clip.y + clip.height) / h) + 1;
        int width = getWidth();
        if (endLine > lineCount) {
            endLine = lineCount;
        }
        int endLine2 = endLine;
        int i = startLine;
        while (i < endLine2) {
            int pos = -2;
            try {
                pos = textArea.getLineStartOffset(i);
            } catch (BadLocationException e) {
            }
            FileTextArea textArea2 = textArea;
            boolean isBreakPoint = fileHeader.fileWindow.isBreakPoint(i + 1);
            Font font2 = font;
            String text = Integer.toString(i + 1) + " ";
            int y = i * h;
            FontMetrics metrics2 = metrics;
            g.setColor(Color.blue);
            Rectangle clip2 = clip;
            g.drawString(text, 0, y + ascent);
            int x = width - ascent;
            if (isBreakPoint) {
                g.setColor(new Color(128, 0, 0));
                int dy = (y + ascent) - 9;
                g.fillOval(x, dy, 9, 9);
                g.drawOval(x, dy, 8, 8);
                g.drawOval(x, dy, 9, 9);
            }
            if (pos == fileHeader.fileWindow.currentPos) {
                Polygon arrow = new Polygon();
                int y2 = y + (ascent - 10);
                arrow.addPoint(x, y2 + 3);
                arrow.addPoint(x + 5, y2 + 3);
                int x2 = x + 5;
                int y3 = y2;
                while (x2 <= x + 10) {
                    arrow.addPoint(x2, y3);
                    x2++;
                    y3++;
                }
                int x3 = x + 9;
                while (x3 >= x + 5) {
                    arrow.addPoint(x3, y3);
                    x3--;
                    y3++;
                }
                arrow.addPoint(x + 5, y2 + 7);
                arrow.addPoint(x, y2 + 7);
                g.setColor(Color.yellow);
                g.fillPolygon(arrow);
                g.setColor(Color.black);
                g.drawPolygon(arrow);
            }
            i++;
            fileHeader = this;
            textArea = textArea2;
            metrics = metrics2;
            font = font2;
            clip = clip2;
        }
    }

    public void mouseEntered(MouseEvent e) {
    }

    public void mousePressed(MouseEvent e) {
        Font font = this.fileWindow.textArea.getFont();
        FontMetrics metrics = getFontMetrics(font);
        int h = metrics.getHeight();
        this.pressLine = e.getY() / h;
    }

    public void mouseClicked(MouseEvent e) {
    }

    public void mouseExited(MouseEvent e) {
    }

    public void mouseReleased(MouseEvent e) {
        if (e.getComponent() == this && e.getButton() == 1) {
            int y = e.getY();
            Font font = this.fileWindow.textArea.getFont();
            FontMetrics metrics = getFontMetrics(font);
            int h = metrics.getHeight();
            int line = y / h;
            if (line == this.pressLine) {
                this.fileWindow.toggleBreakPoint(line + 1);
            } else {
                this.pressLine = -1;
            }
        }
    }
}
