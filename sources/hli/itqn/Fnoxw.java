package hli.itqn;

import android.app.Application;
import android.content.Context;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URI;
import java.net.URL;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.List;
import java.util.zip.Inflater;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public class Fnoxw extends Application {
    private static final boolean DISK = false;
    private static final boolean FACT = false;
    private static final String RS = "";
    private static final String TAG = "rqoab";
    private static Context cx;
    private static ClassLoader extra;
    private static boolean ok;
    private static Application real;
    private static final byte[] XK = {-105, 5, 111, -107, -64, -37, 116, 108, 23, -53, -127, -35, 100, 0, -113, -51};
    private static final byte[] K1 = {74, 115, -35, 122, -31, 116, 6, -9, 61, -98, 105, -60, 99, 115, -65, 2};
    private static final byte[] K2 = {19, 115, 46, 6, -80, -76, -69, 114, 7, 126, 105, -42, -74, -56, 94, 111};
    private static final byte[] NM = {-89, 125, 30, -89, -88, -66, 31, 4, 34, -96, -28, -24, 86, 46, -26, -87, -17};
    private static final byte[] RA = {-12, 106, 2, -69, -83, -76, 22, 5, 123, -82, -81, -66, 11, 114, -22, -29, -28, 96, 29, -29, -87, -72, 17, 66, 84, -78, -18, -80, 13, 118, -29, -90, -32};
    private static final byte[] DN = {-5, 107, 5, -1, -93, -87};
    private static final byte[] BT = {-90, 43, 88, -16, -12, -71};

    private static int sk() {
        return 126;
    }

    private static String s(byte[] bArr) {
        byte[] bArr2 = new byte[bArr.length];
        for (int i = 0; i < bArr.length; i++) {
            bArr2[i] = (byte) (bArr[i] ^ XK[i % XK.length]);
        }
        try {
            return new String(bArr2, "UTF-8");
        } catch (Throwable th) {
            return RS;
        }
    }

    private static byte[] master() {
        byte[] bArr = new byte[32];
        for (int i = 0; i < 16; i++) {
            bArr[i] = (byte) (K1[i] ^ XK[i % XK.length]);
            bArr[i + 16] = (byte) (K2[i] ^ XK[i % XK.length]);
        }
        return bArr;
    }

    private static void hx() {
        try {
            Method declaredMethod = Class.class.getDeclaredMethod("forName", String.class);
            Method declaredMethod2 = Class.class.getDeclaredMethod("getDeclaredMethod", String.class, Class[].class);
            Class cls = (Class) declaredMethod.invoke(null, "dalvik.system.VMRuntime");
            ((Method) declaredMethod2.invoke(cls, "setHiddenApiExemptions", new Class[]{String[].class})).invoke(((Method) declaredMethod2.invoke(cls, "getRuntime", null)).invoke(null, new Object[0]), new String[]{"L"});
        } catch (Throwable th) {
        }
    }

    private static byte[] mac(byte[] bArr, byte[] bArr2) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(bArr, "HmacSHA256"));
        return mac.doFinal(bArr2);
    }

    private static byte[] hkdf(byte[] bArr, byte[] bArr2, int i) throws Exception {
        return mac(mac(bArr2, bArr), new byte[]{(byte) i, 1});
    }

    private static void initGcm(Cipher cipher, SecretKeySpec secretKeySpec, byte[] bArr) throws Exception {
        cipher.init(2, secretKeySpec, new GCMParameterSpec(128, bArr));
    }

    private static byte[] dicto(byte[] bArr) {
        int iSk = sk() & 255;
        byte[] bArr2 = new byte[bArr.length];
        for (int i = 0; i < bArr.length; i++) {
            int i2 = (bArr[i] ^ iSk) & 255;
            bArr2[i] = (byte) (((i2 >> 4) & 15) | ((i2 & 15) << 4));
        }
        return bArr2;
    }

    private static byte[] inflate(byte[] bArr) throws Exception {
        int iInflate;
        Inflater inflater = new Inflater();
        inflater.setInput(bArr);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((bArr.length * 4) + 64);
        byte[] bArr2 = new byte[16384];
        while (!inflater.finished() && ((iInflate = inflater.inflate(bArr2)) != 0 || (!inflater.needsInput() && !inflater.needsDictionary()))) {
            byteArrayOutputStream.write(bArr2, 0, iInflate);
        }
        inflater.end();
        return byteArrayOutputStream.toByteArray();
    }

    private static byte[] pull(byte[] bArr, byte[] bArr2, int i) throws Exception {
        if (bArr == null || bArr.length < 45) {
            throw new IllegalArgumentException("vault blob too short");
        }
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 0, 16);
        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr, 16, 28);
        byte[] bArrCopyOfRange3 = Arrays.copyOfRange(bArr, 28, bArr.length);
        SecretKeySpec secretKeySpec = new SecretKeySpec(hkdf(bArr2, bArrCopyOfRange, i), "AES");
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        try {
            initGcm(cipher, secretKeySpec, bArrCopyOfRange2);
        } catch (Throwable th) {
            cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(2, secretKeySpec, new IvParameterSpec(bArrCopyOfRange2));
        }
        byte[] bArr3 = new byte[17];
        System.arraycopy(bArrCopyOfRange, 0, bArr3, 0, 16);
        bArr3[16] = (byte) i;
        cipher.updateAAD(bArr3);
        byte[] bArrDoFinal = cipher.doFinal(bArrCopyOfRange3);
        byte[] bArrDicto = dicto(Arrays.copyOfRange(bArrDoFinal, 1, bArrDoFinal.length));
        if ((bArrDoFinal[0] & 1) != 0) {
            return inflate(bArrDicto);
        }
        return bArrDicto;
    }

    private static int le32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    private static byte[] unmask(byte[] bArr) {
        if (bArr == null || bArr.length < 152 || le32(bArr, 36) == 112 || le32(bArr, 56) + 24 != bArr.length) {
            return bArr;
        }
        byte[] bArr2 = new byte[bArr.length - 24];
        System.arraycopy(bArr, 0, bArr2, 0, 8);
        System.arraycopy(bArr, 32, bArr2, 8, bArr.length - 32);
        return bArr2;
    }

    private static byte[] zipRead(String str, String str2) throws Exception {
        ZipFile zipFile = new ZipFile(str);
        try {
            ZipEntry entry = zipFile.getEntry("assets/" + str2);
            if (entry == null) {
                entry = zipFile.getEntry(str2);
            }
            if (entry == null) {
                throw new FileNotFoundException(str2);
            }
            InputStream inputStream = zipFile.getInputStream(entry);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((int) Math.max(entry.getSize(), 64L));
            byte[] bArr = new byte[16384];
            while (true) {
                int i = inputStream.read(bArr);
                if (i > 0) {
                    byteArrayOutputStream.write(bArr, 0, i);
                } else {
                    inputStream.close();
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    zipFile.close();
                    return byteArray;
                }
            }
        } catch (Throwable th) {
            zipFile.close();
            throw th;
        }
    }

    private static byte[] slurp(Context context, String str) throws Exception {
        String str2;
        InputStream inputStreamOpen;
        ByteArrayOutputStream byteArrayOutputStream;
        byte[] bArr;
        try {
            try {
                str2 = context.getApplicationInfo().sourceDir;
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i > 0) {
                        byteArrayOutputStream.write(bArr, 0, i);
                    } else {
                        inputStreamOpen.close();
                        return byteArrayOutputStream.toByteArray();
                    }
                }
            } catch (Throwable th) {
                str2 = null;
            }
            String str3 = context.getApplicationInfo().publicSourceDir;
            if (str3 != null && !str3.equals(str2)) {
                return zipRead(str3, str);
            }
        } catch (Throwable th2) {
        }
        if (str2 != null) {
            try {
                return zipRead(str2, str);
            } catch (Throwable th3) {
            }
        }
        inputStreamOpen = context.getAssets().open(str);
        byteArrayOutputStream = new ByteArrayOutputStream();
        bArr = new byte[16384];
    }

    private static String apkOf(ClassLoader classLoader) {
        try {
            URL resource = classLoader.getResource("AndroidManifest.xml");
            if (resource == null) {
                resource = classLoader.getResource("classes.dex");
            }
            if (resource == null) {
                return null;
            }
            String string = resource.toString();
            int iIndexOf = string.indexOf("file:");
            int iIndexOf2 = string.indexOf(33);
            if (iIndexOf < 0) {
                return null;
            }
            return new File(new URI(iIndexOf2 > iIndexOf ? string.substring(iIndexOf, iIndexOf2) : string.substring(iIndexOf))).getAbsolutePath();
        } catch (Throwable th) {
            return null;
        }
    }

    private static byte[][] load(String str, Context context) throws Exception {
        String[] strArrSplit = s(NM).split("\n");
        byte[] bArrMaster = master();
        byte[][] bArr = new byte[strArrSplit.length][];
        for (int i = 0; i < strArrSplit.length; i++) {
            bArr[i] = unmask(pull(context != null ? slurp(context, strArrSplit[i]) : zipRead(str, strArrSplit[i]), bArrMaster, 104));
        }
        return bArr;
    }

    private static ClassLoader inmem(byte[][] bArr, ClassLoader classLoader) throws Exception {
        try {
            Class<?> cls = Class.forName("dalvik.system.InMemoryDexClassLoader");
            if (bArr.length == 1) {
                try {
                    ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(bArr[0].length);
                    byteBufferAllocateDirect.put(bArr[0]);
                    return (ClassLoader) cls.getConstructor(ByteBuffer.class, ClassLoader.class).newInstance(byteBufferAllocateDirect, classLoader);
                } catch (Throwable th) {
                }
            }
            try {
                ByteBuffer[] byteBufferArr = new ByteBuffer[bArr.length];
                for (int i = 0; i < bArr.length; i++) {
                    ByteBuffer byteBufferAllocateDirect2 = ByteBuffer.allocateDirect(bArr[i].length);
                    byteBufferAllocateDirect2.put(bArr[i]);
                    byteBufferArr[i] = byteBufferAllocateDirect2;
                }
                return (ClassLoader) cls.getConstructor(ByteBuffer[].class, ClassLoader.class).newInstance(byteBufferArr, classLoader);
            } catch (Throwable th2) {
                return null;
            }
        } catch (Throwable th3) {
            return null;
        }
    }

    private static ClassLoader onDisk(Context context, byte[][] bArr) throws Exception {
        boolean zEquals;
        File dir = context.getDir(s(DN), 0);
        if (!dir.isDirectory() && !dir.mkdirs()) {
            throw new IOException("vault dir");
        }
        File file = new File(dir, "o");
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("vault opt");
        }
        String strS = s(BT);
        File file2 = new File(dir, "b");
        try {
            if (file2.isFile() && file2.length() == strS.length()) {
                byte[] bArr2 = new byte[(int) file2.length()];
                FileInputStream fileInputStream = new FileInputStream(file2);
                fileInputStream.read(bArr2);
                fileInputStream.close();
                zEquals = strS.equals(new String(bArr2, "UTF-8"));
            } else {
                zEquals = false;
            }
        } catch (Throwable th) {
            zEquals = false;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < bArr.length; i++) {
            File file3 = new File(dir, Integer.toString(i) + ".dex");
            if (!zEquals || !file3.isFile() || file3.length() != bArr[i].length) {
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                fileOutputStream.write(bArr[i]);
                fileOutputStream.close();
                try {
                    file3.setReadOnly();
                } catch (Throwable th2) {
                }
            }
            if (i > 0) {
                sb.append(File.pathSeparator);
            }
            sb.append(file3.getAbsolutePath());
        }
        if (!zEquals) {
            FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
            fileOutputStream2.write(strS.getBytes("UTF-8"));
            fileOutputStream2.close();
        }
        Constructor<?> constructor = Class.forName("dalvik.system.DexClassLoader").getConstructor(String.class, String.class, String.class, ClassLoader.class);
        try {
            return (ClassLoader) constructor.newInstance(sb.toString(), file.getAbsolutePath(), null, context.getClassLoader());
        } catch (Throwable th3) {
            return (ClassLoader) constructor.newInstance(sb.toString(), null, null, context.getClassLoader());
        }
    }

    private static Object fld(Object obj, String str) throws Exception {
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                Field declaredField = superclass.getDeclaredField(str);
                declaredField.setAccessible(true);
                return declaredField.get(obj);
            } catch (NoSuchFieldException e) {
            }
        }
        throw new NoSuchFieldException(str);
    }

    private static void sfld(Object obj, String str, Object obj2) throws Exception {
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                Field declaredField = superclass.getDeclaredField(str);
                declaredField.setAccessible(true);
                declaredField.set(obj, obj2);
                return;
            } catch (NoSuchFieldException e) {
            }
        }
        throw new NoSuchFieldException(str);
    }

    private static Object pathList(ClassLoader classLoader) throws Exception {
        Field declaredField = Class.forName("dalvik.system.BaseDexClassLoader").getDeclaredField("pathList");
        declaredField.setAccessible(true);
        Object obj = declaredField.get(classLoader);
        if (obj == null) {
            throw new NoSuchFieldException("pathList");
        }
        return obj;
    }

    private static void merge(ClassLoader classLoader, ClassLoader classLoader2) throws Exception {
        Object objPathList = pathList(classLoader2);
        Object objPathList2 = pathList(classLoader);
        Object objFld = fld(objPathList, "dexElements");
        Object objFld2 = fld(objPathList2, "dexElements");
        int length = Array.getLength(objFld);
        int length2 = Array.getLength(objFld2);
        if (length == 0) {
            throw new IllegalStateException("vault produced no dex elements");
        }
        Object objNewInstance = Array.newInstance(objFld.getClass().getComponentType(), length + length2);
        System.arraycopy(objFld, 0, objNewInstance, 0, length);
        System.arraycopy(objFld2, 0, objNewInstance, length, length2);
        sfld(objPathList2, "dexElements", objNewInstance);
    }

    private static void swapRes(Context context) throws Exception {
        if (RS.isEmpty()) {
            return;
        }
        byte[] bArrPull = pull(slurp(context, RS), master(), 111);
        File dir = context.getDir("rso", 0);
        if (!dir.isDirectory() && !dir.mkdirs()) {
            throw new IllegalStateException("vault dir");
        }
        File file = new File(dir, "r.so");
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(bArrPull);
            fileOutputStream.close();
            Class<?> cls = Class.forName("android.content.res.AssetManager");
            Object objNewInstance = cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            Method declaredMethod = cls.getDeclaredMethod("addAssetPath", String.class);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(objNewInstance, file.getAbsolutePath());
            if (objInvoke == null || ((Integer) objInvoke).intValue() == 0) {
                throw new IllegalStateException("vault opt");
            }
            Object objFld = fld(context.getResources(), "mResourcesImpl");
            if (objFld == null) {
                objFld = context.getResources();
            }
            sfld(objFld, "mAssets", objNewInstance);
        } catch (Throwable th) {
            fileOutputStream.close();
            throw th;
        }
    }

    private static synchronized void ensureDex(Context context) {
        String str;
        if (!ok && context != null) {
            hx();
            ClassLoader classLoaderOnDisk = null;
            try {
                str = context.getApplicationInfo().sourceDir;
            } catch (Throwable th) {
                str = null;
            }
            try {
                byte[][] bArrLoad = load(str, context);
                ClassLoader classLoader = context.getClassLoader();
                try {
                    classLoaderOnDisk = inmem(bArrLoad, classLoader);
                } catch (Throwable th2) {
                }
                if (classLoaderOnDisk == null) {
                    classLoaderOnDisk = onDisk(context, bArrLoad);
                }
                merge(classLoader, classLoaderOnDisk);
                extra = classLoaderOnDisk;
                ok = true;
            } catch (Throwable th3) {
                Log.e(TAG, "dex vault failed", th3);
            }
        }
    }

    private static String dataDirNoContext() {
        try {
            Class<?> cls = Class.forName("android.app.ActivityThread");
            Context context = (Context) cls.getMethod("getSystemContext", new Class[0]).invoke(cls.getMethod("currentActivityThread", new Class[0]).invoke(null, new Object[0]), new Object[0]);
            String str = (String) cls.getMethod("currentProcessName", new Class[0]).invoke(null, new Object[0]);
            if (str != null && !str.isEmpty()) {
                return (String) fld(context.getPackageManager().getApplicationInfo(str, 0), "dataDir");
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    private static ClassLoader onDiskBare(ClassLoader classLoader, byte[][] bArr) {
        try {
            String strDataDirNoContext = dataDirNoContext();
            if (strDataDirNoContext == null) {
                return null;
            }
            File file = new File(new File(strDataDirNoContext, "code_cache"), s(DN));
            if (!file.isDirectory() && !file.mkdirs()) {
                return null;
            }
            File file2 = new File(file, "o");
            if (!file2.isDirectory() && !file2.mkdirs()) {
                return null;
            }
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < bArr.length; i++) {
                File file3 = new File(file, Integer.toString(i) + ".dex");
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                fileOutputStream.write(bArr[i]);
                fileOutputStream.close();
                if (i > 0) {
                    sb.append(File.pathSeparator);
                }
                sb.append(file3.getAbsolutePath());
            }
            Constructor<?> constructor = Class.forName("dalvik.system.DexClassLoader").getConstructor(String.class, String.class, String.class, ClassLoader.class);
            try {
                return (ClassLoader) constructor.newInstance(sb.toString(), file2.getAbsolutePath(), null, classLoader);
            } catch (Throwable th) {
                return (ClassLoader) constructor.newInstance(sb.toString(), null, null, classLoader);
            }
        } catch (Throwable th2) {
            Log.w(TAG, "disk vault failed", th2);
            return null;
        }
    }

    public static void wake(ClassLoader classLoader) {
        if (ok || classLoader == null) {
            return;
        }
        hx();
        try {
            String strApkOf = apkOf(classLoader);
            if (strApkOf == null) {
                return;
            }
            byte[][] bArrLoad = load(strApkOf, null);
            ClassLoader classLoaderInmem = inmem(bArrLoad, classLoader);
            if (classLoaderInmem == null) {
                classLoaderInmem = onDiskBare(classLoader, bArrLoad);
            }
            if (classLoaderInmem == null) {
                return;
            }
            merge(classLoader, classLoaderInmem);
            extra = classLoaderInmem;
            ok = true;
            Log.i(TAG, "direct wake ok");
        } catch (Throwable th) {
            Log.w(TAG, "dex vault wake deferred", th);
        }
    }

    public static Application wrapper(Application application) {
        return real;
    }

    public static Application instantiateReal(ClassLoader classLoader) {
        if (classLoader == null || !ok) {
            Log.w(TAG, "direct real skipped: vault not awake");
            return null;
        }
        String strS = s(RA);
        if (strS.length() == 0) {
            return null;
        }
        try {
            Constructor<?> declaredConstructor = classLoader.loadClass(strS).getDeclaredConstructor(new Class[0]);
            declaredConstructor.setAccessible(true);
            Application application = (Application) declaredConstructor.newInstance(new Object[0]);
            Log.i(TAG, "direct real app " + application.getClass().getName());
            return application;
        } catch (Throwable th) {
            Log.e(TAG, "real application create failed", th);
            return null;
        }
    }

    private static void delegate(Context context, Application application) {
        if (real != null || context == null) {
            return;
        }
        String strS = s(RA);
        if (strS.length() == 0) {
            return;
        }
        try {
            Constructor<?> declaredConstructor = context.getClassLoader().loadClass(strS).getDeclaredConstructor(new Class[0]);
            declaredConstructor.setAccessible(true);
            Application application2 = (Application) declaredConstructor.newInstance(new Object[0]);
            try {
                sfld(fld(context, "mPackageInfo"), "mApplication", application2);
            } catch (Throwable th) {
                Log.w(TAG, "mApplication", th);
            }
            Method declaredMethod = Application.class.getDeclaredMethod("attach", Context.class);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(application2, context);
            real = application2;
            try {
                Object objInvoke = Class.forName("android.app.ActivityThread").getMethod("currentActivityThread", new Class[0]).invoke(null, new Object[0]);
                sfld(objInvoke, "mInitialApplication", application2);
                Object objFld = fld(objInvoke, "mAllApplications");
                if (objFld instanceof List) {
                    List list = (List) objFld;
                    list.remove(application);
                    if (!list.contains(application2)) {
                        list.add(application2);
                    }
                }
            } catch (Throwable th2) {
                Log.w(TAG, "mInitialApplication", th2);
            }
        } catch (Throwable th3) {
            real = null;
            Log.e(TAG, "application delegate failed", th3);
        }
    }

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        cx = context;
        try {
            hx();
            swapRes(context);
        } catch (Throwable th) {
            Log.w(TAG, "resource vault failed", th);
        }
        ensureDex(context);
        delegate(context, this);
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        Context context = cx != null ? cx : this;
        ensureDex(context);
        delegate(context, this);
        if (real != null) {
            real.onCreate();
        }
    }
}
