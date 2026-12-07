package com.mimax.ai;

import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.provider.Settings;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.concurrent.TimeUnit;

/* loaded from: classes4.dex */
public final class DeviceCapabilities {
    public final boolean appIs64Bit;
    public final String primaryAbi;
    public final String release;
    public final int sdkInt;
    public final String[] supportedAbis = Build.SUPPORTED_ABIS;
    public final boolean systemHas64BitAbi;

    private DeviceCapabilities() {
        this.appIs64Bit = Process.is64Bit();
        this.systemHas64BitAbi = Build.SUPPORTED_64_BIT_ABIS != null && Build.SUPPORTED_64_BIT_ABIS.length > 0;
        this.sdkInt = Build.VERSION.SDK_INT;
        this.release = Build.VERSION.RELEASE == null ? "unknown" : Build.VERSION.RELEASE;
        this.primaryAbi = this.supportedAbis.length != 0 ? this.supportedAbis[0] : "unknown";
    }

    public static DeviceCapabilities detect() {
        return new DeviceCapabilities();
    }

    public String architectureLabel() {
        if (this.appIs64Bit) {
            return "64-bit (تطبيق 64 بت)";
        }
        if (this.systemHas64BitAbi) {
            return "نظام 32 بت على جهاز يدعم 64 بت";
        }
        if (this.primaryAbi.startsWith("armeabi") || this.primaryAbi.equals("arm")) {
            return "ARM32";
        }
        return this.primaryAbi.startsWith("arm64") ? "ARM64" : this.primaryAbi.equals("x86_64") ? "x86_64" : this.primaryAbi.equals("x86") ? "x86" : this.primaryAbi;
    }

    public String abiList() {
        StringBuilder b = new StringBuilder();
        for (String abi : this.supportedAbis) {
            if (b.length() > 0) {
                b.append(", ");
            }
            b.append(abi);
        }
        return b.length() == 0 ? "غير معروف" : b.toString();
    }

    public boolean adbEnabled(Context context) {
        try {
            return Settings.Global.getInt(context.getContentResolver(), "adb_enabled", 0) == 1;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean suBinaryPresent() {
        String[] paths = {"/system/bin/su", "/system/xbin/su", "/sbin/su", "/vendor/bin/su"};
        for (String path : paths) {
            if (new File(path).canExecute()) {
                return true;
            }
        }
        return false;
    }

    public static String requestRootCheck() {
        Process process = null;
        try {
            try {
                Process process2 = new ProcessBuilder("su", "-c", "id").redirectErrorStream(true).start();
                boolean ended = process2.waitFor(3L, TimeUnit.SECONDS);
                if (!ended) {
                    process2.destroy();
                    if (process2 != null) {
                        process2.destroy();
                    }
                    return "لم يصل رد من مدير Root خلال المهلة.";
                }
                BufferedReader reader = new BufferedReader(new InputStreamReader(process2.getInputStream(), "UTF-8"));
                StringBuilder output = new StringBuilder();
                while (true) {
                    String line = reader.readLine();
                    if (line == null) {
                        break;
                    }
                    output.append(line).append('\n');
                }
                reader.close();
                if (process2.exitValue() != 0 || !output.toString().contains("uid=0")) {
                    if (process2 != null) {
                        process2.destroy();
                    }
                    return "لم تُمنح صلاحية Root أو أنها غير متاحة.";
                }
                String str = "Root متاح فعلياً: " + output.toString().trim();
                if (process2 != null) {
                    process2.destroy();
                }
                return str;
            } catch (Exception e) {
                String str2 = "Root غير متاح: " + (e.getMessage() == null ? e.toString() : e.getMessage());
                if (0 != 0) {
                    process.destroy();
                }
                return str2;
            }
        } catch (Throwable th) {
            if (0 != 0) {
                process.destroy();
            }
            throw th;
        }
    }
}
