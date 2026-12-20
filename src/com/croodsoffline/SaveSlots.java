package com.croodsoffline;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;

/** Save-slot bookkeeping (pure Java, no Android classes). Slot 1 is the pre-existing save folder. */
final class SaveSlots {
    static final int COUNT = 3;
    private static final String CURRENT = "slot_current.txt";
    private static final String PENDING = "slot_wipe.txt";

    private SaveSlots() {}

    static File dirFor(File filesDir, int slot) {
        return new File(filesDir, slot == 1 ? "offline_saves" : "offline_saves_s" + slot);
    }

    static int current(File filesDir) {
        try {
            int n = Integer.parseInt(read(new File(filesDir, CURRENT)).trim());
            if (n >= 1 && n <= COUNT) return n;
        } catch (Throwable ignore) {
        }
        return 1;
    }

    static void setCurrent(File filesDir, int slot) {
        write(new File(filesDir, CURRENT), Integer.toString(slot));
    }

    /** Erasing the slot that is running must happen before the next start, so no late save can undo it. */
    static void queueWipe(File filesDir, int slot) {
        File p = new File(filesDir, PENDING);
        String old = "";
        try { old = read(p); } catch (Throwable ignore) { }
        write(p, old + slot + "\n");
    }

    static void applyPending(File filesDir) {
        File p = new File(filesDir, PENDING);
        if (!p.isFile()) return;
        try {
            for (String s : read(p).split("\\s+")) {
                if (s.length() == 0) continue;
                int n = Integer.parseInt(s);
                if (n >= 1 && n <= COUNT) wipe(dirFor(filesDir, n));
            }
        } catch (Throwable ignore) {
        }
        p.delete();
    }

    static void wipe(File dir) {
        File[] fs = dir.listFiles();
        if (fs == null) return;
        for (File f : fs) {
            String n = f.getName();
            if (n.endsWith(".sav") || n.endsWith(".tmp")) f.delete();
        }
    }

    /** Newest save time in the slot, 0 if empty. */
    static long lastPlayed(File dir) {
        long best = 0;
        File[] fs = dir.listFiles();
        if (fs == null) return 0;
        for (File f : fs) {
            if (f.getName().endsWith(".sav") && f.length() > 0 && f.lastModified() > best) best = f.lastModified();
        }
        return best;
    }

    private static String read(File f) throws java.io.IOException {
        InputStream in = new FileInputStream(f);
        try {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[256];
            int n;
            while ((n = in.read(buf)) > 0) b.write(buf, 0, n);
            return new String(b.toByteArray(), "UTF-8");
        } finally {
            in.close();
        }
    }

    private static void write(File f, String s) {
        try {
            FileOutputStream o = new FileOutputStream(f);
            try { o.write(s.getBytes("UTF-8")); } finally { o.close(); }
        } catch (Throwable ignore) {
        }
    }
}
