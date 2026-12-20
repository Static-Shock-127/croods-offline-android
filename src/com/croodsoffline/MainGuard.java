package com.croodsoffline;

import android.os.Handler;
import android.os.Looper;

/**
 * Modern Android throws SecurityException from legacy ad/analytics SDK calls (device id etc.)
 * that run as messages on the main thread. Normally that kills the app. This re-enters the
 * main loop after such an exception so the offending message is dropped and the game goes on.
 */
final class MainGuard {
    private MainGuard() {}

    private static final int MAX_SWALLOWED = 500;

    /** Errors we expect on modern Android and that never affect play: no crash report for these. */
    private static boolean isKnownHarmless(Throwable t) {
        String m = String.valueOf(t.getMessage());
        return m.contains("getDeviceId") || m.contains("LocalNotificationsWrapper");
    }

    static void install() {
        final Looper main = Looper.getMainLooper();
        new Handler(main).post(new Runnable() {
            @Override public void run() {
                int swallowed = 0;
                while (true) {
                    try {
                        Looper.loop();
                        return; // looper quit normally
                    } catch (Throwable t) {
                        swallowed++;
                        LocalServer.note("main-thread exception swallowed (#" + swallowed + "): " + t);
                        if (!isKnownHarmless(t)) {
                            LocalServer.noteCrash(Thread.currentThread(), t);
                        }
                        if (swallowed > MAX_SWALLOWED || t instanceof OutOfMemoryError) {
                            throw (RuntimeException) new RuntimeException("giving up", t);
                        }
                    }
                }
            }
        });
    }
}
