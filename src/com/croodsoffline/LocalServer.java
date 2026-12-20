package com.croodsoffline;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/**
 * In-process stand-in for Rovio's cloud (cloud.rovio.com) for The Croods 1.3.1.
 *
 * Java port of server/fake_rovio.py from the croods-revival project. It listens on
 * 127.0.0.1 inside the phone, so the game needs no PC, emulator or extra app.
 *
 * Plain java.* APIs only (no android.*), so it can be tested on a desktop JVM.
 * Resources live inside the APK under assets/offline/ (see build_phone.py).
 */
public final class LocalServer {

    /** Must match NEW_URL in build_phone.py (the build script checks this). */
    public static final int PORT = 18734;

    private static final String ASSET_DIR = "assets/offline/files/";
    private static final String ROUTES_INDEX = "assets/offline/routes.tsv";
    private static final String ROUTES_DIR = "assets/offline/";

    /** Key GameLua::loadTextFileToString uses for downloaded files (libCroods.so @ 0x6a91a0). */
    private static final byte[] ASSET_KEY = hex(
            "38a89ab39f107ae8a05e943442840399439631f86cf8c2a8874900178e2fdba5");

    private static final Charset UTF8 = Charset.forName("UTF-8");
    private static final Charset LATIN1 = Charset.forName("ISO-8859-1");
    private static final int MAX_BODY = 64 * 1024 * 1024;

    private static LocalServer instance;

    private final int port;
    private final String base;
    private volatile File saveDir;
    private final File filesDir;
    private volatile int curSlot;
    private int pendingSlot;
    private boolean pendingWipe;
    private final Object saveLock = new Object();
    private final Map<String, byte[]> encAssets = new java.util.concurrent.ConcurrentHashMap<String, byte[]>();
    // One-time variant of IAP (carries a one-off save correction); served until its marker file exists.
    private static final String ONCE_ENTRY = "assets/offline/once/IAP";
    private byte[] iapPlain;
    private byte[] oncePlain;
    private boolean iapIsOnce;
    private File onceMarker;
    private final Map<String, String> encMd5 = new java.util.concurrent.ConcurrentHashMap<String, String>();
    private final Map<String, Route> routes = new HashMap<String, Route>();
    private ServerSocket serverSocket;

    private static final class Route {
        final int code;
        final String body;
        Route(int code, String body) { this.code = code; this.body = body; }
    }

    private static final class Response {
        final int code;
        final byte[] data;
        final String ctype;
        Response(int code, byte[] data, String ctype) { this.code = code; this.data = data; this.ctype = ctype; }
    }

    private static final class Request {
        String method;
        String target;
        String version;
        Map<String, String> headers = new HashMap<String, String>();
        byte[] body = new byte[0];
    }

    // ------------------------------------------------------------------ start-up

    /** Starts the server once per process. Never throws. */
    public static synchronized void start(String apkPath, String dataDir) {
        start(apkPath, dataDir, PORT);
    }

    public static synchronized void start(String apkPath, String dataDir, int port) {
        if (instance != null) {
            return;
        }
        installGuard();
        try {
            LocalServer s = new LocalServer(apkPath, dataDir, port);
            s.begin();
            instance = s;
            log("listening on 127.0.0.1:" + port);
        } catch (Throwable t) {
            log("start failed: " + t);
        }
    }

    private LocalServer(String apkPath, String dataDir, int port) throws IOException {
        this.port = port;
        this.base = "http://127.0.0.1:" + port;
        this.filesDir = new File(dataDir);
        this.curSlot = SaveSlots.current(filesDir);
        this.saveDir = SaveSlots.dirFor(filesDir, curSlot);
        this.onceMarker = new File(dataDir, "gemfix_v3.done");
        if (!saveDir.isDirectory() && !saveDir.mkdirs() && !saveDir.isDirectory()) {
            throw new IOException("cannot create " + saveDir);
        }
        ZipFile zip = new ZipFile(apkPath);
        try {
            loadRoutes(zip);
            loadAssets(zip);
        } finally {
            try { zip.close(); } catch (IOException ignored) { }
        }
    }

    private void loadRoutes(ZipFile zip) throws IOException {
        String index = new String(readEntry(zip, ROUTES_INDEX), UTF8);
        for (String line : index.split("\n")) {
            if (line.length() == 0) continue;
            String[] f = line.split("\t", -1);
            if (f.length != 3) continue;
            int code = Integer.parseInt(f[1]);
            String body = new String(readEntry(zip, ROUTES_DIR + f[2]), UTF8);
            routes.put(f[0], new Route(code, body));
        }
    }

    private void loadAssets(ZipFile zip) throws IOException {
        try {
            Enumeration<? extends ZipEntry> en = zip.entries();
            while (en.hasMoreElements()) {
                ZipEntry e = en.nextElement();
                String n = e.getName();
                if (e.isDirectory() || !n.startsWith(ASSET_DIR)) continue;
                String name = n.substring(ASSET_DIR.length());
                if (name.length() == 0 || name.indexOf('/') >= 0) continue;
                byte[] raw = readEntry(zip, n);
                if (name.equals("IAP")) iapPlain = raw;
                byte[] enc = encrypt(raw);
                encAssets.put(name, enc);
                encMd5.put(name, md5hex(enc));
            }
            ZipEntry oe = zip.getEntry(ONCE_ENTRY);
            if (oe != null && !onceMarker.exists()) {
                oncePlain = readEntry(zip, ONCE_ENTRY);
            }
            rebuildIap();
        } catch (IOException e) {
            throw e;
        } catch (Exception e) {
            throw new IOException("asset load failed: " + e);
        }
    }

    private void begin() throws IOException {
        ServerSocket ss = new ServerSocket();
        ss.setReuseAddress(true);
        ss.bind(new InetSocketAddress(InetAddress.getByAddress(new byte[] {127, 0, 0, 1}), port), 64);
        serverSocket = ss;
        Thread t = new Thread("croods-local-accept") {
            @Override public void run() { acceptLoop(); }
        };
        t.setDaemon(true);
        t.start();
    }

    private void acceptLoop() {
        while (true) {
            final Socket c;
            try {
                c = serverSocket.accept();
            } catch (IOException e) {
                if (serverSocket.isClosed()) return;
                log("accept: " + e);
                continue;
            }
            Thread t = new Thread("croods-local-conn") {
                @Override public void run() { serve(c); }
            };
            t.setDaemon(true);
            t.start();
        }
    }

    /**
     * The manifest keeps old permission-gated SDK code (ads/analytics) that now fails with
     * SecurityException when a permission was not granted. On a background thread that would
     * kill the whole app, so swallow exactly that case; everything else goes to the original
     * handler.
     */
    private static void installGuard() {
        final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override public void uncaughtException(Thread t, Throwable e) {
                recordCrash(t, e);
                if (!"main".equals(t.getName()) && hasSecurityException(e)) {
                    log("ignored SecurityException on thread " + t.getName() + ": " + e);
                    return;
                }
                if (prev != null) {
                    prev.uncaughtException(t, e);
                }
            }
        });
    }

    private static boolean hasSecurityException(Throwable e) {
        int depth = 0;
        while (e != null && depth++ < 10) {
            if (e instanceof SecurityException) return true;
            e = e.getCause();
        }
        return false;
    }

    // ------------------------------------------------------------------ HTTP layer

    private void serve(Socket s) {
        try {
            s.setTcpNoDelay(true);
            InputStream in = new BufferedInputStream(s.getInputStream(), 8192);
            OutputStream out = new BufferedOutputStream(s.getOutputStream(), 8192);
            while (true) {
                Request req = readRequest(in, out);
                if (req == null) break;
                Response resp;
                try {
                    resp = handle(req);
                } catch (Throwable t) {
                    log("handler error: " + t);
                    resp = new Response(500, "{\"error\": \"internal\"}".getBytes(UTF8), "application/json");
                }
                String conn = req.headers.get("connection");
                boolean http11 = "HTTP/1.1".equals(req.version);
                boolean keep = http11 ? !(conn != null && conn.toLowerCase().contains("close"))
                                      : (conn != null && conn.toLowerCase().contains("keep-alive"));
                writeResponse(out, resp, keep);
                if (!keep) break;
            }
        } catch (IOException ignored) {
            // client went away
        } catch (Throwable t) {
            log("connection error: " + t);
        } finally {
            try { s.close(); } catch (IOException ignored) { }
        }
    }

    private static String readLine(InputStream in) throws IOException {
        ByteArrayOutputStream b = new ByteArrayOutputStream(128);
        while (true) {
            int c = in.read();
            if (c < 0) {
                if (b.size() == 0) return null;
                break;
            }
            if (c == '\n') break;
            b.write(c);
            if (b.size() > 65536) throw new IOException("line too long");
        }
        byte[] a = b.toByteArray();
        int n = a.length;
        if (n > 0 && a[n - 1] == '\r') n--;
        return new String(a, 0, n, LATIN1);
    }

    private Request readRequest(InputStream in, OutputStream out) throws IOException {
        String line = readLine(in);
        while (line != null && line.length() == 0) {
            line = readLine(in);       // tolerate stray blank lines between requests
        }
        if (line == null) return null;
        String[] parts = line.split(" ");
        if (parts.length < 2) throw new IOException("bad request line");
        Request r = new Request();
        r.method = parts[0];
        r.target = parts[1];
        r.version = parts.length >= 3 ? parts[2] : "HTTP/1.0";
        if (r.target.startsWith("http://") || r.target.startsWith("https://")) {
            int slash = r.target.indexOf('/', r.target.indexOf("//") + 2);
            r.target = slash < 0 ? "/" : r.target.substring(slash);
        }
        int count = 0;
        while (true) {
            String h = readLine(in);
            if (h == null) throw new IOException("eof in headers");
            if (h.length() == 0) break;
            if (++count > 200) throw new IOException("too many headers");
            int i = h.indexOf(':');
            if (i <= 0) continue;
            r.headers.put(h.substring(0, i).trim().toLowerCase(), h.substring(i + 1).trim());
        }
        String expect = r.headers.get("expect");
        String te = r.headers.get("transfer-encoding");
        boolean chunked = te != null && te.toLowerCase().contains("chunked");
        String cl = r.headers.get("content-length");
        long len = 0;
        if (cl != null) {
            try { len = Long.parseLong(cl.trim()); } catch (NumberFormatException e) { len = 0; }
        }
        boolean hasBody = chunked || len > 0;
        if (hasBody && expect != null && expect.toLowerCase().contains("100-continue")
                && "HTTP/1.1".equals(r.version)) {
            out.write("HTTP/1.1 100 Continue\r\n\r\n".getBytes(LATIN1));
            out.flush();
        }
        if (chunked) {
            r.body = readChunked(in);
        } else if (len > 0) {
            if (len > MAX_BODY) throw new IOException("body too large");
            byte[] b = new byte[(int) len];
            int off = 0;
            while (off < b.length) {
                int n = in.read(b, off, b.length - off);
                if (n < 0) throw new IOException("eof in body");
                off += n;
            }
            r.body = b;
        }
        return r;
    }

    private static byte[] readChunked(InputStream in) throws IOException {
        ByteArrayOutputStream all = new ByteArrayOutputStream();
        while (true) {
            String sz = readLine(in);
            if (sz == null) throw new IOException("eof in chunk header");
            int semi = sz.indexOf(';');
            if (semi >= 0) sz = sz.substring(0, semi);
            sz = sz.trim();
            if (sz.length() == 0) continue;
            int n = Integer.parseInt(sz, 16);
            if (n == 0) {
                String t;
                while ((t = readLine(in)) != null && t.length() > 0) { /* skip trailers */ }
                break;
            }
            if (all.size() + (long) n > MAX_BODY) throw new IOException("body too large");
            byte[] c = new byte[n];
            int off = 0;
            while (off < n) {
                int r = in.read(c, off, n - off);
                if (r < 0) throw new IOException("eof in chunk");
                off += r;
            }
            all.write(c, 0, n);
            readLine(in);              // CRLF after chunk data
        }
        return all.toByteArray();
    }

    private static String reason(int code) {
        switch (code) {
            case 200: return "OK";
            case 204: return "No Content";
            case 404: return "Not Found";
            case 500: return "Internal Server Error";
            case 501: return "Not Implemented";
            default: return "OK";
        }
    }

    private void writeResponse(OutputStream out, Response r, boolean keep) throws IOException {
        StringBuilder h = new StringBuilder(128);
        h.append("HTTP/1.1 ").append(r.code).append(' ').append(reason(r.code)).append("\r\n");
        h.append("Content-Type: ").append(r.ctype).append("\r\n");
        h.append("Content-Length: ").append(r.data.length).append("\r\n");
        if (!keep) h.append("Connection: close\r\n");
        h.append("\r\n");
        out.write(h.toString().getBytes(LATIN1));
        out.write(r.data);
        out.flush();
    }

    // ------------------------------------------------------------------ routing (mirrors fake_rovio.py)

    private Response handle(Request req) {
        String m = req.method;
        if (!("GET".equals(m) || "POST".equals(m) || "PUT".equals(m) || "DELETE".equals(m))) {
            return new Response(501, "Unsupported method".getBytes(UTF8), "text/plain");
        }
        String path = req.target;
        String query = "";
        int q = path.indexOf('?');
        if (q >= 0) {
            query = path.substring(q + 1);
            path = path.substring(0, q);
        }
        int hash = query.indexOf('#');
        if (hash >= 0) query = query.substring(0, hash);
        hash = path.indexOf('#');
        if (hash >= 0) path = path.substring(0, hash);

        Response resp = route(m, path, query, req.body);
        log(m + " " + req.target + " -> " + resp.code);
        return resp;
    }

    private Response route(String method, String path, String query, byte[] body) {
        if (path.equals("/assets/2.0/asset")) {
            List<String> names = parseQs(query).get("assetNames");
            StringBuilder sb = new StringBuilder("{\"assets\": [");
            boolean first = true;
            if (names != null) {
                for (String name : names) {
                    String key = baseName(name);
                    String md5 = encMd5.get(key);
                    if (md5 == null) {
                        log("missing asset " + name);
                        continue;
                    }
                    if (!first) sb.append(", ");
                    first = false;
                    sb.append("{\"name\": ").append(jstr(name))
                      .append(", \"hash\": ").append(jstr(md5))
                      .append(", \"cdnURL\": ").append(jstr(base + "/cdn/" + name))
                      .append(", \"os\": \"android\", \"distributionChannel\": \"google\", \"clientVersion\": \"1.3.1\"}");
                }
            }
            sb.append("]}");
            return new Response(200, sb.toString().getBytes(UTF8), "application/json");
        }
        if (path.startsWith("/cdn/")) {
            String cname = baseName(path.substring("/cdn/".length()));
            byte[] data = encAssets.get(cname);
            if (cname.equals("IAP") && iapIsOnce && !onceMarker.exists()) {
                try { onceMarker.createNewFile(); } catch (Throwable t) { log("marker failed: " + t); }
                log("served one-time IAP variant");
                rebuildIap();
            }
            if (data == null) return new Response(404, new byte[0], "application/json");
            return new Response(200, data, "application/octet-stream");
        }
        if (path.equals("/storage/state")) {
            return storage(method, query, body);
        }
        if (path.equals("/identityLevel2/profile/own") && routes.get(path) != null) {
            // The launch page cannot see anything else this early, so the current save slot
            // rides on the profile name ("Grug", "Grug 2", "Grug 3").
            String nm = curSlot > 1 ? "Grug " + curSlot : "Grug";
            String pb = routes.get(path).body.replace("\"Grug\"", "\"" + nm + "\"");
            return new Response(200, pb.getBytes(UTF8), "application/json");
        }
        Route r = routes.get(path);
        if (r == null) {
            return new Response(404, "{\"error\": \"unknown\"}".getBytes(UTF8), "application/json");
        }
        if (r.code == 204) return new Response(204, new byte[0], "application/json");
        String data = r.body.replace("\"__NOW__\"", Long.toString(System.currentTimeMillis() / 1000L));
        return new Response(r.code, data.getBytes(UTF8), "application/json");
    }

    /** Cloud save. GET ?key=K -> [{key,hash,value}] or 204; POST key=K&value=V&... stores V. */
    private Response storage(String method, String query, byte[] body) {
        List<String> keys;
        StringBuilder sb = new StringBuilder("[");
        boolean first = true;
        boolean flipped = false;
        synchronized (saveLock) {
            if ("POST".equals(method)) {
                Map<String, List<String>> form = parseForm(body);
                keys = form.get("key");
                List<String> values = form.get("value");
                List<String> hashes = form.get("hash");
                if (keys == null) keys = new ArrayList<String>();
                if (values == null) values = new ArrayList<String>();
                int n = Math.min(keys.size(), values.size());
                for (int i = 0; i < n; i++) {
                    if ("__croods_log".equals(keys.get(i))) { log("lua " + values.get(i)); continue; }
                    if ("__croods_cmd".equals(keys.get(i))) { handleCmd(values.get(i)); continue; }
                    writeSave(keys.get(i), values.get(i));
                    String h = (hashes != null && i < hashes.size()) ? hashes.get(i) : null;
                    if (h != null && h.startsWith(CMD_PREFIX)) handleCmd(h.substring(CMD_PREFIX.length()));
                }
            } else {
                flipped = applyPendingSwitch();
                keys = parseQs(query).get("key");
                if (keys == null) keys = new ArrayList<String>();
            }
            for (String k : keys) {
                String v = readSave(k);
                if (v == null) continue;
                if (!first) sb.append(", ");
                first = false;
                sb.append("{\"key\": ").append(jstr(k))
                  .append(", \"hash\": ").append(jstr(md5hex(v.getBytes(UTF8))))
                  .append(", \"value\": ").append(jstr(v)).append("}");
            }
        }
        sb.append("]");
        if (flipped) rebuildIap();
        if (first) return new Response(204, new byte[0], "application/json");
        return new Response(200, sb.toString().getBytes(UTF8), "application/json");
    }

    // ------------------------------------------------------------------ save slots

    private static final String CMD_PREFIX = "croods-cmd:";

    /** The in-game menu sets the save "hash" of its last upload to croods-cmd:switch:N or :new:N. */
    private void handleCmd(String c) {
        try {
            String[] p = c.split(":");
            int n = Integer.parseInt(p[1]);
            if (n < 1 || n > SaveSlots.COUNT) return;
            if ("switch".equals(p[0])) { pendingSlot = n; pendingWipe = false; }
            else if ("new".equals(p[0])) { pendingSlot = n; pendingWipe = true; }
            else if ("pick".equals(p[0])) {
                pendingSlot = n;
                pendingWipe = n != curSlot && SaveSlots.lastPlayed(SaveSlots.dirFor(filesDir, n)) == 0;
            }
            else return;
            log("slot command " + c + " (applies on next load)");
        } catch (Throwable t) {
            log("bad slot command " + c + ": " + t);
        }
    }

    /** Called with saveLock held, on a load (GET): everything uploaded before it went to the old slot. */
    private boolean applyPendingSwitch() {
        if (pendingSlot < 1) return false;
        int n = pendingSlot;
        File nd = SaveSlots.dirFor(filesDir, n);
        if (!nd.isDirectory()) nd.mkdirs();
        if (pendingWipe) SaveSlots.wipe(nd);
        saveDir = nd;
        curSlot = n;
        SaveSlots.setCurrent(filesDir, n);
        log("switched to slot " + n + (pendingWipe ? " (new game)" : ""));
        pendingSlot = 0;
        pendingWipe = false;
        return true;
    }

    private String slotsLua() {
        StringBuilder sb = new StringBuilder("_G.CROODS_SLOTS = {current=").append(curSlot).append(", info={");
        java.text.SimpleDateFormat f = new java.text.SimpleDateFormat("d MMM HH:mm", java.util.Locale.US);
        for (int i = 1; i <= SaveSlots.COUNT; i++) {
            long t = SaveSlots.lastPlayed(SaveSlots.dirFor(filesDir, i));
            if (i > 1) sb.append(',');
            if (t == 0) sb.append("false"); else sb.append('"').append(f.format(new java.util.Date(t))).append('"');
        }
        return sb.append("}}\n").toString();
    }

    /** The IAP script carries the slot list, so it is rebuilt whenever the slots change. */
    private synchronized void rebuildIap() {
        try {
            boolean once = oncePlain != null && !onceMarker.exists();
            byte[] base = once ? oncePlain : iapPlain;
            if (base == null) return;
            byte[] head = slotsLua().getBytes(UTF8);
            byte[] plain = new byte[head.length + base.length];
            System.arraycopy(head, 0, plain, 0, head.length);
            System.arraycopy(base, 0, plain, head.length, base.length);
            byte[] enc = encrypt(plain);
            encAssets.put("IAP", enc);
            encMd5.put("IAP", md5hex(enc));
            iapIsOnce = once;
        } catch (Throwable t) {
            log("iap rebuild failed: " + t);
        }
    }

    // ------------------------------------------------------------------ save files

    private File saveFile(String key) {
        byte[] kb = key.getBytes(UTF8);
        StringBuilder n = new StringBuilder(kb.length * 2 + 4);
        for (byte b : kb) {
            n.append(Character.forDigit((b >> 4) & 15, 16)).append(Character.forDigit(b & 15, 16));
        }
        if (n.length() == 0) n.append("00");
        return new File(saveDir, n.toString() + ".sav");
    }

    private void writeSave(String key, String value) {
        File f = saveFile(key);
        File tmp = new File(f.getPath() + ".tmp");
        try {
            FileOutputStream o = new FileOutputStream(tmp);
            try {
                o.write(value.getBytes(UTF8));
                o.flush();
                o.getFD().sync();
            } finally {
                o.close();
            }
            if (!tmp.renameTo(f)) {
                if (f.exists() && !f.delete()) throw new IOException("cannot replace " + f);
                if (!tmp.renameTo(f)) throw new IOException("cannot rename " + tmp);
            }
        } catch (IOException e) {
            log("save write failed: " + e);
        }
    }

    private String readSave(String key) {
        File f = saveFile(key);
        if (!f.isFile()) return null;
        try {
            FileInputStream i = new FileInputStream(f);
            try {
                ByteArrayOutputStream b = new ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int n;
                while ((n = i.read(buf)) > 0) b.write(buf, 0, n);
                return new String(b.toByteArray(), UTF8);
            } finally {
                i.close();
            }
        } catch (IOException e) {
            log("save read failed: " + e);
            return null;
        }
    }

    // ------------------------------------------------------------------ helpers

    private static byte[] readEntry(ZipFile zip, String name) throws IOException {
        ZipEntry e = zip.getEntry(name);
        if (e == null) throw new IOException("missing in apk: " + name);
        InputStream in = zip.getInputStream(e);
        try {
            ByteArrayOutputStream b = new ByteArrayOutputStream(Math.max(64, (int) Math.max(0, e.getSize())));
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) b.write(buf, 0, n);
            return b.toByteArray();
        } finally {
            in.close();
        }
    }

    private static byte[] encrypt(byte[] data) throws Exception {
        Cipher c = Cipher.getInstance("AES/CBC/PKCS5Padding");
        c.init(Cipher.ENCRYPT_MODE, new SecretKeySpec(ASSET_KEY, "AES"), new IvParameterSpec(new byte[16]));
        return c.doFinal(data);
    }

    private static String md5hex(byte[] data) {
        try {
            byte[] d = MessageDigest.getInstance("MD5").digest(data);
            StringBuilder s = new StringBuilder(32);
            for (byte b : d) {
                s.append(Character.forDigit((b >> 4) & 15, 16)).append(Character.forDigit(b & 15, 16));
            }
            return s.toString();
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    private static String baseName(String name) {
        int i = name.lastIndexOf('/');
        return i < 0 ? name : name.substring(i + 1);
    }

    /** Python json.dumps(str) with ensure_ascii=True. */
    static String jstr(String s) {
        StringBuilder b = new StringBuilder(s.length() + 2);
        b.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '"': b.append("\\\""); break;
                case '\\': b.append("\\\\"); break;
                case '\n': b.append("\\n"); break;
                case '\r': b.append("\\r"); break;
                case '\t': b.append("\\t"); break;
                case '\b': b.append("\\b"); break;
                case '\f': b.append("\\f"); break;
                default:
                    if (c < 0x20 || c > 0x7e) {
                        b.append("\\u");
                        String h = Integer.toHexString(c);
                        for (int k = h.length(); k < 4; k++) b.append('0');
                        b.append(h);
                    } else {
                        b.append(c);
                    }
            }
        }
        return b.append('"').toString();
    }

    /** urllib.parse.unquote: %XX runs are decoded as UTF-8 (invalid -> U+FFFD), '+' untouched. */
    static String unquote(String s) {
        if (s.indexOf('%') < 0) return s;
        StringBuilder out = new StringBuilder(s.length());
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        int i = 0, n = s.length();
        while (i < n) {
            char c = s.charAt(i);
            if (c == '%' && i + 2 < n
                    && Character.digit(s.charAt(i + 1), 16) >= 0 && Character.digit(s.charAt(i + 2), 16) >= 0) {
                bytes.write(Character.digit(s.charAt(i + 1), 16) * 16 + Character.digit(s.charAt(i + 2), 16));
                i += 3;
                continue;
            }
            if (bytes.size() > 0) {
                out.append(new String(bytes.toByteArray(), UTF8));
                bytes.reset();
            }
            out.append(c);
            i++;
        }
        if (bytes.size() > 0) out.append(new String(bytes.toByteArray(), UTF8));
        return out.toString();
    }

    /** urllib.parse.parse_qs: '&' separated, '+' is a space, blank values dropped. */
    static Map<String, List<String>> parseQs(String query) {
        Map<String, List<String>> out = new HashMap<String, List<String>>();
        if (query == null || query.length() == 0) return out;
        for (String pair : query.split("&")) {
            if (pair.length() == 0) continue;
            int eq = pair.indexOf('=');
            if (eq < 0) continue;                       // no '=' and keep_blank_values=False
            String v = pair.substring(eq + 1);
            if (v.length() == 0) continue;
            String k = unquote(pair.substring(0, eq).replace('+', ' '));
            v = unquote(v.replace('+', ' '));
            List<String> l = out.get(k);
            if (l == null) { l = new ArrayList<String>(); out.put(k, l); }
            l.add(v);
        }
        return out;
    }

    /** fake_rovio.parse_form: latin-1 body, '+' kept literal (value is url-safe base64). */
    static Map<String, List<String>> parseForm(byte[] body) {
        Map<String, List<String>> out = new HashMap<String, List<String>>();
        for (String part : new String(body, LATIN1).split("&")) {
            if (part.length() == 0) continue;
            int eq = part.indexOf('=');
            String k = eq < 0 ? part : part.substring(0, eq);
            String v = eq < 0 ? "" : part.substring(eq + 1);
            k = unquote(k);
            v = unquote(v);
            List<String> l = out.get(k);
            if (l == null) { l = new ArrayList<String>(); out.put(k, l); }
            l.add(v);
        }
        return out;
    }

    private static byte[] hex(String s) {
        byte[] b = new byte[s.length() / 2];
        for (int i = 0; i < b.length; i++) {
            b[i] = (byte) Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
        }
        return b;
    }

    private static volatile java.io.File logFile;
    private static volatile java.io.File crashFile;

    /** Optional files for diagnostics (never required; failures are ignored). */
    public static void setDiagFiles(java.io.File log, java.io.File crash) {
        logFile = log;
        crashFile = crash;
    }

    public static void note(String msg) {
        log(msg);
    }

    public static void noteCrash(Thread t, Throwable e) {
        recordCrash(t, e);
    }

    private static void log(String msg) {
        System.err.println("croods-local: " + msg);
        java.io.File f = logFile;
        if (f == null) return;
        try {
            synchronized (LocalServer.class) {
                if (f.length() > 200 * 1024) {
                    java.io.File old = new java.io.File(f.getPath() + ".1");
                    old.delete();
                    f.renameTo(old);
                }
                java.io.FileWriter w = new java.io.FileWriter(f, true);
                try {
                    w.write(new java.text.SimpleDateFormat("MM-dd HH:mm:ss.SSS", java.util.Locale.US)
                            .format(new java.util.Date()) + " " + msg + "\n");
                } finally {
                    w.close();
                }
            }
        } catch (Throwable ignore) {
        }
    }

    private static void recordCrash(Thread t, Throwable e) {
        java.io.File f = crashFile;
        if (f == null) return;
        try {
            java.io.StringWriter sw = new java.io.StringWriter();
            java.io.PrintWriter pw = new java.io.PrintWriter(sw);
            pw.println("time=" + new java.util.Date() + " thread=" + (t == null ? "?" : t.getName()));
            e.printStackTrace(pw);
            pw.flush();
            java.io.FileOutputStream o = new java.io.FileOutputStream(f);
            try {
                o.write(sw.toString().getBytes("UTF-8"));
                o.getFD().sync();
            } finally {
                o.close();
            }
        } catch (Throwable ignore) {
        }
    }
}
