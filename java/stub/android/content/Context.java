package android.content;

/**
 * 仅用于编译期占位（compileOnly），不会打进 APK。
 * Delphi 把真实的 android.content.Context 实例传给 CtpBridge。
 * 这里只需声明用到的方法签名, 运行期调用的是 Android 框架的真实实现。
 */
public class Context {

    public java.io.File getFilesDir() {
        return null;
    }

    /** 应用专属外部目录: /sdcard/Android/data/&lt;包名&gt;/files, 无需存储权限即可读写。 */
    public java.io.File getExternalFilesDir(String type) {
        return null;
    }

    public java.io.File getCacheDir() {
        return null;
    }

    public String getPackageName() {
        return null;
    }
}
