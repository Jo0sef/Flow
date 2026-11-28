package com.jo0sef.flow;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;

/* One-time notice: the old package is still installed next to this one. */
public class OldNotice {
    static final String OLD = "com.jo0sef.flow";

    public static void check(final Activity act) {
        try {
            if (act.isFinishing() || S.sp.getBoolean("old_notice_done", false)) return;
            boolean there;
            try {
                act.getPackageManager().getPackageInfo(OLD, 0);
                there = true;
            } catch (Exception e) {
                there = false;
            }
            if (!there) return;
            S.sp.edit().putBoolean("old_notice_done", true).apply();
            AlertDialog.Builder b = Ui.builder(act)
                .setTitle("امسح النسخة القديمة")
                .setMessage("دي النسخة الجديدة من فلو وبتتحدّث لوحدها من هنا ورايح. النسخة القديمة لسه متسطّبة على موبايلك ومش هتتحدّث تاني، فامسحها عشان ما يبقاش عندك اتنين. ملفاتك في فولدر Flow هتفضل زي ما هي.");
            b.setPositiveButton("امسح القديمة", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface d, int i) {
                    try {
                        act.startActivity(new Intent(Intent.ACTION_DELETE, Uri.parse("package:" + OLD)));
                    } catch (Exception e) {
                    }
                }
            });
            b.setNegativeButton("بعدين", null);
            Ui.show(b.create());
        } catch (Throwable t) {
        }
    }
}
