package com.croodsoffline;

import android.app.ActivityManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Crash self-report. Runs on a background daemon thread started from Boot; every step is
 * wrapped so that nothing in here can ever take the game down. When the previous run of the
 * game ended abnormally, it writes croods_report_*.txt into the Downloads folder.
 */
final class Diag {
    private Diag() {}

    static void start(final Context ctx) {
        Thread th = new Thread(new Runnable() {
            @Override public void run() {
                try {
                    Diag.run(ctx);
                } catch (Throwable t) {
                    try { System.err.println("croods-local: diag failed: " + t); } catch (Throwable ignore) {}
                }
            }
        }, "croods-diag");
        th.setDaemon(true);
        th.start();
    }

    private static void run(Context ctx) throws Throwable {
        File dir = ctx.getFilesDir();
        File stateFile = new File(dir, "diag_last_reported");
        File crashFile = new File(dir, "last_java_crash.txt");
        File logFile = new File(dir, "croods_local.log");

        long last = -1;
        try { last = Long.parseLong(readText(stateFile, 64).trim()); } catch (Throwable ignore) {}

        StringBuilder exits = new StringBuilder();
        long maxTs = last;
        boolean suspicious = false;
        List<?> list = null;
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            Method m = ActivityManager.class.getMethod("getHistoricalProcessExitReasons",
                    String.class, int.class, int.class);
            list = (List<?>) m.invoke(am, ctx.getPackageName(), 0, 8);
        } catch (Throwable t) {
            exits.append("exit reasons unavailable: ").append(t).append('\n');
        }
        StringBuilder tomb = new StringBuilder();
        if (list != null) {
            int idx = 0;
            for (Object o : list) {
                Class<?> c = o.getClass();
                long ts = ((Number) c.getMethod("getTimestamp").invoke(o)).longValue();
                int reason = ((Number) c.getMethod("getReason").invoke(o)).intValue();
                int status = ((Number) c.getMethod("getStatus").invoke(o)).intValue();
                int imp = ((Number) c.getMethod("getImportance").invoke(o)).intValue();
                Object desc = c.getMethod("getDescription").invoke(o);
                String pname = String.valueOf(c.getMethod("getProcessName").invoke(o));
                exits.append(String.format(Locale.US,
                        "#%d time=%s reason=%d(%s) status=%d importance=%d process=%s desc=%s\n",
                        idx, fmt(ts), reason, reasonName(reason), status, imp, pname, desc));
                boolean isNew = ts > last;
                if (isNew && (reason == 2 || reason == 4 || reason == 5 || reason == 6 || reason == 7
                        || (reason == 1 && status != 0))) suspicious = true;
                if (isNew && reason == 5 && tomb.length() == 0) {
                    try {
                        InputStream in = (InputStream) c.getMethod("getTraceInputStream").invoke(o);
                        if (in != null) {
                            byte[] b = readAll(in, 300 * 1024);
                            tomb.append("--- native crash trace (protobuf tombstone, base64) ---\n");
                            tomb.append(Base64.encodeToString(b, Base64.DEFAULT));
                            tomb.append("\n--- end trace ---\n");
                        }
                    } catch (Throwable t) {
                        tomb.append("trace read failed: ").append(t).append('\n');
                    }
                }
                if (ts > maxTs) maxTs = ts;
                idx++;
            }
        }
        boolean newJavaCrash = crashFile.exists() && crashFile.lastModified() > last;
        if (newJavaCrash && crashFile.lastModified() > maxTs) maxTs = crashFile.lastModified();
        boolean firstRun = false;
        String lc = logcat();
        String lastLua = "";
        for (String line : lc.split("\n")) {
            if (line.contains("LUAERR")) lastLua = line;
        }
        File luaState = new File(dir, "diag_last_lua");
        boolean newLua = lastLua.length() > 0 && !lastLua.equals(readText(luaState, 4000));
        if (!(suspicious || newJavaCrash || firstRun || newLua)) return;
        if (newLua) { try { writeText(luaState, lastLua); } catch (Throwable ignore) {} }

        StringBuilder r = new StringBuilder();
        r.append("The Croods Offline - crash report\n");
        r.append("generated ").append(fmt(System.currentTimeMillis())).append('\n');
        r.append("device: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL)
                .append(" | android ").append(Build.VERSION.RELEASE).append(" sdk ").append(Build.VERSION.SDK_INT)
                .append(" | build ").append(Build.DISPLAY).append('\n');
        r.append("abis: ");
        try {
            String[] abis = (String[]) Build.class.getField("SUPPORTED_ABIS").get(null);
            for (String a : abis) r.append(a).append(' ');
        } catch (Throwable t) { r.append(Build.CPU_ABI); }
        r.append('\n');
        try {
            Object v = Class.forName("android.system.Os").getMethod("sysconf", int.class)
                    .invoke(null, Class.forName("android.system.OsConstants").getField("_SC_PAGESIZE").getInt(null));
            r.append("page size: ").append(v).append('\n');
        } catch (Throwable t) { r.append("page size: ?\n"); }
        r.append("\n=== previous process exits ===\n").append(exits);
        r.append("\n=== last java crash ===\n").append(newJavaCrash || crashFile.exists() ? readText(crashFile, 40000) : "(none)\n");
        r.append("\n=== server log ===\n");
        r.append(tail(readText(new File(dir, "croods_local.log.1"), 100000), 8000));
        r.append(tail(readText(logFile, 100000), 20000));
        r.append("\n").append(tomb);
        try {
            File sd = new File(dir, "offline_saves");
            File[] fs = sd.listFiles();
            if (fs != null) {
                r.append("\n=== saves ===\n");
                for (File f : fs) {
                    r.append("--- ").append(f.getName()).append(" (").append(f.length()).append(" bytes, base64) ---\n");
                    r.append(Base64.encodeToString(readAll(new FileInputStream(f), 400 * 1024), Base64.NO_WRAP)).append('\n');
                }
            }
        } catch (Throwable t) {
            r.append("saves dump failed: ").append(t).append('\n');
        }
        r.append("\n=== logcat ===\n").append(lc);

        String name = "croods_report_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".txt";
        String where = save(ctx, name, r.toString().getBytes("UTF-8"));
        try { writeText(stateFile, Long.toString(maxTs)); } catch (Throwable ignore) {}
        if (suspicious || newJavaCrash || newLua) toast(ctx, "Croods crash report saved: " + where);
    }

    private static String save(Context ctx, String name, byte[] data) {
        try {
            ContentResolver cr = ctx.getContentResolver();
            ContentValues cv = new ContentValues();
            cv.put("_display_name", name);
            cv.put("mime_type", "text/plain");
            cv.put("relative_path", "Download/");
            Uri u = cr.insert(Uri.parse("content://media/external/downloads"), cv);
            if (u != null) {
                OutputStream o = cr.openOutputStream(u);
                try { o.write(data); } finally { o.close(); }
                return "Downloads/" + name;
            }
        } catch (Throwable t) {
            System.err.println("croods-local: downloads save failed: " + t);
        }
        try {
            File d = ctx.getExternalFilesDir(null);
            if (d == null) d = ctx.getFilesDir();
            File f = new File(d, name);
            FileOutputStream o = new FileOutputStream(f);
            try { o.write(data); } finally { o.close(); }
            return f.getAbsolutePath();
        } catch (Throwable t) {
            return "(could not save: " + t + ")";
        }
    }

    private static void toast(final Context ctx, final String msg) {
        try {
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override public void run() {
                    try { Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show(); } catch (Throwable ignore) {}
                }
            });
        } catch (Throwable ignore) {}
    }

    private static String logcat() {
        StringBuilder sb = new StringBuilder();
        String[][] cmds = {
            {"logcat", "-d", "-v", "threadtime", "-b", "main,crash", "-t", "2500"},
            {"logcat", "-d", "-v", "threadtime", "-t", "2500"}};
        for (String[] cmd : cmds) {
            try {
                Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
                final InputStream in = p.getInputStream();
                final ByteArrayOutputStream bo = new ByteArrayOutputStream();
                Thread rd = new Thread(new Runnable() {
                    @Override public void run() {
                        try {
                            byte[] b = new byte[8192];
                            int n;
                            while ((n = in.read(b)) > 0 && bo.size() < 600 * 1024) {
                                synchronized (bo) { bo.write(b, 0, n); }
                            }
                        } catch (Throwable ignore) {}
                    }
                });
                rd.setDaemon(true);
                rd.start();
                rd.join(8000);
                try { p.destroy(); } catch (Throwable ignore) {}
                String s;
                synchronized (bo) { s = new String(bo.toByteArray(), "UTF-8"); }
                if (s.length() > 200) return s;
                sb.append(s);
            } catch (Throwable t) {
                sb.append("logcat failed: ").append(t).append('\n');
            }
        }
        return sb.toString();
    }

    private static String reasonName(int r) {
        switch (r) {
            case 0: return "UNKNOWN"; case 1: return "EXIT_SELF"; case 2: return "SIGNALED";
            case 3: return "LOW_MEMORY"; case 4: return "CRASH"; case 5: return "CRASH_NATIVE";
            case 6: return "ANR"; case 7: return "INITIALIZATION_FAILURE"; case 8: return "PERMISSION_CHANGE";
            case 9: return "EXCESSIVE_RESOURCE_USAGE"; case 10: return "USER_REQUESTED";
            case 11: return "USER_STOPPED"; case 12: return "DEPENDENCY_DIED"; case 13: return "OTHER";
            default: return "?";
        }
    }

    private static String fmt(long ms) {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(new Date(ms));
    }

    private static String tail(String s, int n) {
        return s.length() <= n ? s : s.substring(s.length() - n);
    }

    private static byte[] readAll(InputStream in, int max) throws Exception {
        try {
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] b = new byte[8192];
            int n;
            while ((n = in.read(b)) > 0 && bo.size() < max) bo.write(b, 0, n);
            return bo.toByteArray();
        } finally {
            in.close();
        }
    }

    private static String readText(File f, int max) {
        try {
            if (!f.exists()) return "";
            return new String(readAll(new FileInputStream(f), max), "UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }

    private static void writeText(File f, String s) throws Exception {
        FileOutputStream o = new FileOutputStream(f);
        try { o.write(s.getBytes("UTF-8")); } finally { o.close(); }
    }
}
