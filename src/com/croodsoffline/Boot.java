package com.croodsoffline;

import android.app.Application;

/**
 * Application class (set via android:name in the patched manifest). Runs before any activity,
 * so the local server is already listening when the game's first network request goes out.
 */
public class Boot extends Application {
    @Override
    public void onCreate() {
        super.onCreate();
        try {
            LocalServer.setDiagFiles(new java.io.File(getFilesDir(), "croods_local.log"),
                    new java.io.File(getFilesDir(), "last_java_crash.txt"));
        } catch (Throwable ignore) {
        }
        try {
            SaveSlots.applyPending(getFilesDir());
        } catch (Throwable ignore) {
        }
        try {
            LocalServer.start(getPackageCodePath(), getFilesDir().getAbsolutePath());
        } catch (Throwable t) {
            System.err.println("croods-local: boot failed: " + t);
        }
        try {
            Cutout.install(this);
        } catch (Throwable ignore) {
        }
        try {
            MainGuard.install();
        } catch (Throwable ignore) {
        }
        try {
            Diag.start(this);
        } catch (Throwable ignore) {
        }
    }
}
