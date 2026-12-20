package com.croodsoffline;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowManager;

import java.lang.reflect.Field;

/**
 * Lets every activity draw into the display cut-out (camera notch) area, so the game fills the
 * whole screen instead of leaving a black bar on the notch side.
 */
final class Cutout {
    private Cutout() {}

    static void install(Application app) {
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityCreated(Activity a, Bundle b) { apply(a); }
            @Override public void onActivityStarted(Activity a) { apply(a); }
            @Override public void onActivityResumed(Activity a) { apply(a); }
            @Override public void onActivityPaused(Activity a) {}
            @Override public void onActivityStopped(Activity a) {}
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
            @Override public void onActivityDestroyed(Activity a) {}
        });
    }

    private static void apply(Activity a) {
        try {
            Window w = a.getWindow();
            WindowManager.LayoutParams lp = w.getAttributes();
            Field f = WindowManager.LayoutParams.class.getField("layoutInDisplayCutoutMode");
            if (f.getInt(lp) != 1) {
                f.setInt(lp, 1); // LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
                w.setAttributes(lp);
            }
        } catch (Throwable ignore) {
            // older Android without cut-outs: nothing to do
        }
    }
}
