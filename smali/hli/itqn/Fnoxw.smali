###### Class hli.itqn.Fnoxw (hli.itqn.Fnoxw)
.class public Lhli/itqn/Fnoxw;
.super Landroid/app/Application;
.source "Fnoxw.java"


# static fields
.field private static final BT:[B

.field private static final DISK:Z = false

.field private static final DN:[B

.field private static final FACT:Z = false

.field private static final K1:[B

.field private static final K2:[B

.field private static final NM:[B

.field private static final RA:[B

.field private static final RS:Ljava/lang/String; = ""

.field private static final TAG:Ljava/lang/String; = "rqoab"

.field private static final XK:[B

.field private static cx:Landroid/content/Context;

.field private static extra:Ljava/lang/ClassLoader;

.field private static ok:Z

.field private static real:Landroid/app/Application;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 57
    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_3a

    sput-object v1, Lhli/itqn/Fnoxw;->XK:[B

    .line 58
    new-array v1, v0, [B

    fill-array-data v1, :array_46

    sput-object v1, Lhli/itqn/Fnoxw;->K1:[B

    .line 59
    new-array v0, v0, [B

    fill-array-data v0, :array_52

    sput-object v0, Lhli/itqn/Fnoxw;->K2:[B

    .line 60
    const/16 v0, 0x11

    new-array v0, v0, [B

    fill-array-data v0, :array_5e

    sput-object v0, Lhli/itqn/Fnoxw;->NM:[B

    .line 62
    const/16 v0, 0x21

    new-array v0, v0, [B

    fill-array-data v0, :array_6c

    sput-object v0, Lhli/itqn/Fnoxw;->RA:[B

    .line 65
    const/4 v0, 0x6

    new-array v1, v0, [B

    fill-array-data v1, :array_82

    sput-object v1, Lhli/itqn/Fnoxw;->DN:[B

    .line 66
    new-array v0, v0, [B

    fill-array-data v0, :array_8a

    sput-object v0, Lhli/itqn/Fnoxw;->BT:[B

    return-void

    nop

    :array_3a
    .array-data 1
        -0x69t
        0x5t
        0x6ft
        -0x6bt
        -0x40t
        -0x25t
        0x74t
        0x6ct
        0x17t
        -0x35t
        -0x7ft
        -0x23t
        0x64t
        0x0t
        -0x71t
        -0x33t
    .end array-data

    :array_46
    .array-data 1
        0x4at
        0x73t
        -0x23t
        0x7at
        -0x1ft
        0x74t
        0x6t
        -0x9t
        0x3dt
        -0x62t
        0x69t
        -0x3ct
        0x63t
        0x73t
        -0x41t
        0x2t
    .end array-data

    :array_52
    .array-data 1
        0x13t
        0x73t
        0x2et
        0x6t
        -0x50t
        -0x4ct
        -0x45t
        0x72t
        0x7t
        0x7et
        0x69t
        -0x2at
        -0x4at
        -0x38t
        0x5et
        0x6ft
    .end array-data

    :array_5e
    .array-data 1
        -0x59t
        0x7dt
        0x1et
        -0x59t
        -0x58t
        -0x42t
        0x1ft
        0x4t
        0x22t
        -0x60t
        -0x1ct
        -0x18t
        0x56t
        0x2et
        -0x1at
        -0x57t
        -0x11t
    .end array-data

    nop

    :array_6c
    .array-data 1
        -0xct
        0x6at
        0x2t
        -0x45t
        -0x53t
        -0x4ct
        0x16t
        0x5t
        0x7bt
        -0x52t
        -0x51t
        -0x42t
        0xbt
        0x72t
        -0x16t
        -0x1dt
        -0x1ct
        0x60t
        0x1dt
        -0x1dt
        -0x57t
        -0x48t
        0x11t
        0x42t
        0x54t
        -0x4et
        -0x12t
        -0x50t
        0xdt
        0x76t
        -0x1dt
        -0x5at
        -0x20t
    .end array-data

    nop

    :array_82
    .array-data 1
        -0x5t
        0x6bt
        0x5t
        -0x1t
        -0x5dt
        -0x57t
    .end array-data

    nop

    :array_8a
    .array-data 1
        -0x5at
        0x2bt
        0x58t
        -0x10t
        -0xct
        -0x47t
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private static apkOf(Ljava/lang/ClassLoader;)Ljava/lang/String;
    .registers 4

    .line 272
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "AndroidManifest.xml"

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v1

    .line 273
    if-nez v1, :cond_f

    .line 274
    const-string v1, "classes.dex"

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v1

    .line 276
    :cond_f
    if-nez v1, :cond_12

    .line 277
    return-object v0

    .line 279
    :cond_12
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 280
    const-string v1, "file:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 281
    const/16 v2, 0x21

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 282
    if-gez v1, :cond_25

    .line 283
    return-object v0

    .line 285
    :cond_25
    if-le v2, v1, :cond_2c

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_30

    :cond_2c
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 286
    :goto_30
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_1 .. :try_end_3e} :catchall_3f

    return-object p0

    .line 287
    :catchall_3f
    move-exception p0

    .line 288
    return-object v0
.end method

.method private static dataDirNoContext()Ljava/lang/String;
    .registers 6

    .line 522
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 523
    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 524
    const-string v4, "getSystemContext"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 525
    const-string v4, "currentProcessName"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 526
    if-eqz v1, :cond_50

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_50

    .line 529
    :cond_3f
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 530
    const-string v2, "dataDir"

    invoke-static {v1, v2}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_4f
    .catchall {:try_start_1 .. :try_end_4f} :catchall_51

    return-object v1

    .line 527
    :cond_50
    :goto_50
    return-object v0

    .line 531
    :catchall_51
    move-exception v1

    .line 532
    return-object v0
.end method

.method private static delegate(Landroid/content/Context;Landroid/app/Application;)V
    .registers 11

    .line 631
    const-string v0, "mInitialApplication"

    const-string v1, "mApplication"

    const-string v2, "rqoab"

    sget-object v3, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;

    if-nez v3, :cond_9d

    if-nez p0, :cond_e

    goto/16 :goto_9d

    .line 634
    :cond_e
    sget-object v3, Lhli/itqn/Fnoxw;->RA:[B

    invoke-static {v3}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v3

    .line 635
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1b

    .line 636
    return-void

    .line 639
    :cond_1b
    const/4 v4, 0x0

    :try_start_1c
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 640
    invoke-virtual {v5, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 641
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 642
    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Application;
    :try_end_37
    .catchall {:try_start_1c .. :try_end_37} :catchall_94

    .line 644
    :try_start_37
    const-string v7, "mPackageInfo"

    invoke-static {p0, v7}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v1, v3}, Lhli/itqn/Fnoxw;->sfld(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_41

    .line 647
    goto :goto_45

    .line 645
    :catchall_41
    move-exception v7

    .line 646
    :try_start_42
    invoke-static {v2, v1, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 648
    :goto_45
    const-class v1, Landroid/app/Application;

    const-string v7, "attach"

    const-class v8, Landroid/content/Context;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 649
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 655
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    sput-object v3, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;
    :try_end_5f
    .catchall {:try_start_42 .. :try_end_5f} :catchall_94

    .line 659
    :try_start_5f
    const-string p0, "android.app.ActivityThread"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "currentActivityThread"

    new-array v6, v5, [Ljava/lang/Class;

    .line 660
    invoke-virtual {p0, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 661
    invoke-static {p0, v0, v3}, Lhli/itqn/Fnoxw;->sfld(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 662
    const-string v1, "mAllApplications"

    invoke-static {p0, v1}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 663
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_8e

    .line 664
    check-cast p0, Ljava/util/List;

    .line 665
    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 666
    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e

    .line 667
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8e
    .catchall {:try_start_5f .. :try_end_8e} :catchall_8f

    .line 672
    :cond_8e
    goto :goto_93

    .line 670
    :catchall_8f
    move-exception p0

    .line 671
    :try_start_90
    invoke-static {v2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    .line 676
    :goto_93
    goto :goto_9c

    .line 673
    :catchall_94
    move-exception p0

    .line 674
    sput-object v4, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;

    .line 675
    const-string p1, "application delegate failed"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 677
    :goto_9c
    return-void

    .line 632
    :cond_9d
    :goto_9d
    return-void
.end method

.method private static dicto([B)[B
    .registers 6

    .line 135
    invoke-static {}, Lhli/itqn/Fnoxw;->sk()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 136
    array-length v1, p0

    new-array v1, v1, [B

    .line 137
    const/4 v2, 0x0

    :goto_a
    array-length v3, p0

    if-ge v2, v3, :cond_21

    .line 138
    aget-byte v3, p0, v2

    xor-int/2addr v3, v0

    and-int/lit16 v3, v3, 0xff

    .line 139
    and-int/lit8 v4, v3, 0xf

    shl-int/lit8 v4, v4, 0x4

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 137
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 141
    :cond_21
    return-object v1
.end method

.method private static declared-synchronized ensureDex(Landroid/content/Context;)V
    .registers 6

    const-class v0, Lhli/itqn/Fnoxw;

    monitor-enter v0

    .line 490
    :try_start_3
    sget-boolean v1, Lhli/itqn/Fnoxw;->ok:Z

    if-nez v1, :cond_40

    if-nez p0, :cond_a

    goto :goto_40

    .line 493
    :cond_a
    invoke-static {}, Lhli/itqn/Fnoxw;->hx()V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_42

    .line 495
    nop

    .line 497
    const/4 v1, 0x0

    :try_start_f
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_16

    .line 499
    goto :goto_18

    .line 498
    :catchall_16
    move-exception v2

    move-object v2, v1

    .line 500
    :goto_18
    :try_start_18
    invoke-static {v2, p0}, Lhli/itqn/Fnoxw;->load(Ljava/lang/String;Landroid/content/Context;)[[B

    move-result-object v2

    .line 501
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_36

    .line 502
    nop

    .line 505
    :try_start_21
    invoke-static {v2, v3}, Lhli/itqn/Fnoxw;->inmem([[BLjava/lang/ClassLoader;)Ljava/lang/ClassLoader;

    move-result-object v1
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_26

    .line 507
    goto :goto_27

    .line 506
    :catchall_26
    move-exception v4

    .line 509
    :goto_27
    if-nez v1, :cond_2d

    .line 510
    :try_start_29
    invoke-static {p0, v2}, Lhli/itqn/Fnoxw;->onDisk(Landroid/content/Context;[[B)Ljava/lang/ClassLoader;

    move-result-object v1

    .line 512
    :cond_2d
    invoke-static {v3, v1}, Lhli/itqn/Fnoxw;->merge(Ljava/lang/ClassLoader;Ljava/lang/ClassLoader;)V

    .line 513
    sput-object v1, Lhli/itqn/Fnoxw;->extra:Ljava/lang/ClassLoader;

    .line 514
    const/4 p0, 0x1

    sput-boolean p0, Lhli/itqn/Fnoxw;->ok:Z
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_36

    .line 517
    goto :goto_3e

    .line 515
    :catchall_36
    move-exception p0

    .line 516
    :try_start_37
    const-string v1, "rqoab"

    const-string v2, "dex vault failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_42

    .line 518
    :goto_3e
    monitor-exit v0

    return-void

    .line 491
    :cond_40
    :goto_40
    monitor-exit v0

    return-void

    .line 489
    :catchall_42
    move-exception p0

    :try_start_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw p0
.end method

.method private static fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 395
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 396
    :goto_4
    if-eqz v0, :cond_19

    .line 398
    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 399
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 400
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_6 .. :try_end_12} :catch_13

    return-object p0

    .line 401
    :catch_13
    move-exception v1

    .line 402
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 403
    goto :goto_4

    .line 405
    :cond_19
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static hkdf([B[BI)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-static {p1, p0}, Lhli/itqn/Fnoxw;->mac([B[B)[B

    move-result-object p0

    .line 123
    int-to-byte p1, p2

    const/4 p2, 0x2

    new-array p2, p2, [B

    const/4 v0, 0x0

    aput-byte p1, p2, v0

    const/4 p1, 0x1

    aput-byte p1, p2, p1

    .line 124
    invoke-static {p0, p2}, Lhli/itqn/Fnoxw;->mac([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static hx()V
    .registers 6

    .line 103
    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "forName"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 104
    const-class v1, Ljava/lang/Class;

    const-string v2, "getDeclaredMethod"

    const-class v3, Ljava/lang/String;

    const-class v4, [Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 106
    const-string v2, "dalvik.system.VMRuntime"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 107
    const-string v2, "getRuntime"

    move-object v4, v3

    check-cast v4, [Ljava/lang/Object;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    .line 108
    const-string v4, "setHiddenApiExemptions"

    const-class v5, [Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    .line 110
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "L"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_61

    .line 112
    goto :goto_62

    .line 111
    :catchall_61
    move-exception v0

    .line 113
    :goto_62
    return-void
.end method

.method private static inflate([B)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 146
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 147
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, 0x40

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 148
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 149
    :goto_16
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_34

    .line 150
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 151
    if-nez v2, :cond_2f

    .line 152
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_34

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 153
    goto :goto_34

    .line 156
    :cond_2f
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 157
    goto :goto_16

    .line 158
    :cond_34
    :goto_34
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 159
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static initGcm(Ljavax/crypto/Cipher;Ljavax/crypto/spec/SecretKeySpec;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    new-instance v0, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v1, 0x80

    invoke-direct {v0, v1, p2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 p2, 0x2

    invoke-virtual {p0, p2, p1, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 132
    return-void
.end method

.method private static inmem([[BLjava/lang/ClassLoader;)Ljava/lang/ClassLoader;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 306
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "dalvik.system.InMemoryDexClassLoader"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_6e

    .line 309
    nop

    .line 310
    array-length v2, p0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, v3, :cond_37

    .line 312
    :try_start_d
    aget-object v2, p0, v4

    array-length v2, v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 313
    aget-object v3, p0, v4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 314
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 315
    const-class v3, Ljava/nio/ByteBuffer;

    const-class v5, Ljava/lang/ClassLoader;

    filled-new-array {v3, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 317
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ClassLoader;
    :try_end_35
    .catchall {:try_start_d .. :try_end_35} :catchall_36

    return-object v2

    .line 318
    :catchall_36
    move-exception v2

    .line 322
    :cond_37
    :try_start_37
    array-length v2, p0

    new-array v2, v2, [Ljava/nio/ByteBuffer;

    .line 323
    nop

    :goto_3b
    array-length v3, p0

    if-ge v4, v3, :cond_55

    .line 324
    aget-object v3, p0, v4

    array-length v3, v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 325
    aget-object v5, p0, v4

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 326
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 327
    aput-object v3, v2, v4

    .line 323
    add-int/lit8 v4, v4, 0x1

    goto :goto_3b

    .line 329
    :cond_55
    const-class p0, [Ljava/nio/ByteBuffer;

    const-class v3, Ljava/lang/ClassLoader;

    filled-new-array {p0, v3}, [Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 331
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ClassLoader;
    :try_end_6b
    .catchall {:try_start_37 .. :try_end_6b} :catchall_6c

    return-object p0

    .line 332
    :catchall_6c
    move-exception p0

    .line 333
    return-object v0

    .line 307
    :catchall_6e
    move-exception p0

    .line 308
    return-object v0
.end method

.method public static instantiateReal(Ljava/lang/ClassLoader;)Landroid/app/Application;
    .registers 6

    .line 610
    const/4 v0, 0x0

    const-string v1, "rqoab"

    if-eqz p0, :cond_54

    sget-boolean v2, Lhli/itqn/Fnoxw;->ok:Z

    if-nez v2, :cond_a

    goto :goto_54

    .line 614
    :cond_a
    sget-object v2, Lhli/itqn/Fnoxw;->RA:[B

    invoke-static {v2}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v2

    .line 615
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_17

    .line 616
    return-object v0

    .line 619
    :cond_17
    :try_start_17
    invoke-virtual {p0, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 620
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 621
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    .line 622
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "direct real app "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4c
    .catchall {:try_start_17 .. :try_end_4c} :catchall_4d

    .line 623
    return-object p0

    .line 624
    :catchall_4d
    move-exception p0

    .line 625
    const-string v2, "real application create failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 626
    return-object v0

    .line 611
    :cond_54
    :goto_54
    const-string p0, "direct real skipped: vault not awake"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    return-object v0
.end method

.method private static le32([BI)I
    .registers 4

    .line 191
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static load(Ljava/lang/String;Landroid/content/Context;)[[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 293
    sget-object v0, Lhli/itqn/Fnoxw;->NM:[B

    invoke-static {v0}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 294
    invoke-static {}, Lhli/itqn/Fnoxw;->master()[B

    move-result-object v1

    .line 295
    array-length v2, v0

    new-array v2, v2, [[B

    .line 296
    const/4 v3, 0x0

    :goto_14
    array-length v4, v0

    if-ge v3, v4, :cond_35

    .line 297
    if-eqz p1, :cond_20

    aget-object v4, v0, v3

    invoke-static {p1, v4}, Lhli/itqn/Fnoxw;->slurp(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v4

    goto :goto_26

    :cond_20
    aget-object v4, v0, v3

    invoke-static {p0, v4}, Lhli/itqn/Fnoxw;->zipRead(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v4

    .line 298
    :goto_26
    const/16 v5, 0x68

    invoke-static {v4, v1, v5}, Lhli/itqn/Fnoxw;->pull([B[BI)[B

    move-result-object v4

    invoke-static {v4}, Lhli/itqn/Fnoxw;->unmask([B)[B

    move-result-object v4

    aput-object v4, v2, v3

    .line 296
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 300
    :cond_35
    return-object v2
.end method

.method private static mac([B[B)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 117
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p0, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 118
    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static master()[B
    .registers 6

    .line 93
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 94
    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x10

    if-ge v1, v2, :cond_30

    .line 95
    sget-object v2, Lhli/itqn/Fnoxw;->K1:[B

    aget-byte v2, v2, v1

    sget-object v3, Lhli/itqn/Fnoxw;->XK:[B

    sget-object v4, Lhli/itqn/Fnoxw;->XK:[B

    array-length v4, v4

    rem-int v4, v1, v4

    aget-byte v3, v3, v4

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 96
    add-int/lit8 v2, v1, 0x10

    sget-object v3, Lhli/itqn/Fnoxw;->K2:[B

    aget-byte v3, v3, v1

    sget-object v4, Lhli/itqn/Fnoxw;->XK:[B

    sget-object v5, Lhli/itqn/Fnoxw;->XK:[B

    array-length v5, v5

    rem-int v5, v1, v5

    aget-byte v4, v4, v5

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 94
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 98
    :cond_30
    return-object v0
.end method

.method private static merge(Ljava/lang/ClassLoader;Ljava/lang/ClassLoader;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 435
    invoke-static {p1}, Lhli/itqn/Fnoxw;->pathList(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p1

    .line 436
    invoke-static {p0}, Lhli/itqn/Fnoxw;->pathList(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p0

    .line 437
    const-string v0, "dexElements"

    invoke-static {p1, v0}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 438
    invoke-static {p0, v0}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 439
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v2

    .line 440
    invoke-static {v1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v3

    .line 441
    if-eqz v2, :cond_35

    .line 444
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    add-int v5, v2, v3

    invoke-static {v4, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    .line 445
    const/4 v5, 0x0

    invoke-static {p1, v5, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 446
    invoke-static {v1, v5, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 447
    invoke-static {p0, v0, v4}, Lhli/itqn/Fnoxw;->sfld(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 448
    return-void

    .line 442
    :cond_35
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "vault produced no dex elements"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static onDisk(Landroid/content/Context;[[B)Ljava/lang/ClassLoader;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 338
    const-string v0, "UTF-8"

    sget-object v1, Lhli/itqn/Fnoxw;->DN:[B

    invoke-static {v1}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    .line 339
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_22

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_22

    .line 340
    :cond_1a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "vault dir"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 342
    :cond_22
    :goto_22
    new-instance v3, Ljava/io/File;

    const-string v4, "o"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 343
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_3e

    .line 344
    :cond_36
    new-instance p0, Ljava/io/IOException;

    const-string p1, "vault opt"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 346
    :cond_3e
    :goto_3e
    sget-object v4, Lhli/itqn/Fnoxw;->BT:[B

    invoke-static {v4}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v4

    .line 347
    nop

    .line 348
    new-instance v5, Ljava/io/File;

    const-string v6, "b"

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 350
    :try_start_4c
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_7b

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    int-to-long v8, v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_7b

    .line 351
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v6, v6

    new-array v6, v6, [B

    .line 352
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 353
    invoke-virtual {v7, v6}, Ljava/io/FileInputStream;->read([B)I

    .line 354
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 355
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v6, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_7a
    .catchall {:try_start_4c .. :try_end_7a} :catchall_7d

    goto :goto_7c

    .line 359
    :cond_7b
    move v6, v2

    :goto_7c
    goto :goto_7f

    .line 357
    :catchall_7d
    move-exception v6

    .line 358
    move v6, v2

    .line 360
    :goto_7f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 361
    nop

    :goto_85
    array-length v8, p1

    if-ge v2, v8, :cond_db

    .line 362
    new-instance v8, Ljava/io/File;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".dex"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 363
    if-eqz v6, :cond_b8

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_b8

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    aget-object v11, p1, v2

    array-length v11, v11

    int-to-long v11, v11

    cmp-long v9, v9, v11

    if-eqz v9, :cond_ca

    .line 364
    :cond_b8
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 365
    aget-object v10, p1, v2

    invoke-virtual {v9, v10}, Ljava/io/FileOutputStream;->write([B)V

    .line 366
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    .line 368
    :try_start_c5
    invoke-virtual {v8}, Ljava/io/File;->setReadOnly()Z
    :try_end_c8
    .catchall {:try_start_c5 .. :try_end_c8} :catchall_c9

    .line 370
    goto :goto_ca

    .line 369
    :catchall_c9
    move-exception v9

    .line 372
    :cond_ca
    :goto_ca
    if-lez v2, :cond_d1

    .line 373
    sget-object v9, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    :cond_d1
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    add-int/lit8 v2, v2, 0x1

    goto :goto_85

    .line 377
    :cond_db
    if-nez v6, :cond_ec

    .line 378
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 379
    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 380
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 382
    :cond_ec
    const-string p1, "dalvik.system.DexClassLoader"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 383
    const-class v0, Ljava/lang/String;

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v4, Ljava/lang/ClassLoader;

    filled-new-array {v0, v1, v2, v4}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 386
    nop

    .line 387
    const/4 v0, 0x0

    :try_start_104
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    filled-new-array {v1, v2, v0, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 386
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ClassLoader;
    :try_end_11a
    .catchall {:try_start_104 .. :try_end_11a} :catchall_11b

    return-object v1

    .line 388
    :catchall_11b
    move-exception v1

    .line 389
    nop

    .line 390
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    filled-new-array {v1, v0, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 389
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ClassLoader;

    return-object p0
.end method

.method private static onDiskBare(Ljava/lang/ClassLoader;[[B)Ljava/lang/ClassLoader;
    .registers 10

    .line 538
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lhli/itqn/Fnoxw;->dataDirNoContext()Ljava/lang/String;

    move-result-object v1

    .line 539
    if-nez v1, :cond_8

    .line 540
    return-object v0

    .line 542
    :cond_8
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "code_cache"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lhli/itqn/Fnoxw;->DN:[B

    invoke-static {v1}, Lhli/itqn/Fnoxw;->s([B)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 543
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_27

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_27

    .line 544
    return-object v0

    .line 546
    :cond_27
    new-instance v1, Ljava/io/File;

    const-string v3, "o"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 547
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_3b

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_3b

    .line 548
    return-object v0

    .line 550
    :cond_3b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 551
    const/4 v4, 0x0

    :goto_41
    array-length v5, p1

    if-ge v4, v5, :cond_7e

    .line 552
    new-instance v5, Ljava/io/File;

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".dex"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 553
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 554
    aget-object v7, p1, v4

    invoke-virtual {v6, v7}, Ljava/io/FileOutputStream;->write([B)V

    .line 555
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 556
    if-lez v4, :cond_74

    .line 557
    sget-object v6, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    :cond_74
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 561
    :cond_7e
    const-string p1, "dalvik.system.DexClassLoader"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 562
    const-class v2, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/lang/ClassLoader;

    filled-new-array {v2, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1
    :try_end_94
    .catchall {:try_start_1 .. :try_end_94} :catchall_b8

    .line 565
    nop

    .line 566
    :try_start_95
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v2, v1, v0, p0}, [Ljava/lang/Object;

    move-result-object v1

    .line 565
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ClassLoader;
    :try_end_a7
    .catchall {:try_start_95 .. :try_end_a7} :catchall_a8

    return-object v1

    .line 567
    :catchall_a8
    move-exception v1

    .line 568
    :try_start_a9
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1, v0, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ClassLoader;
    :try_end_b7
    .catchall {:try_start_a9 .. :try_end_b7} :catchall_b8

    return-object p0

    .line 570
    :catchall_b8
    move-exception p0

    .line 571
    const-string p1, "rqoab"

    const-string v1, "disk vault failed"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 572
    return-object v0
.end method

.method private static pathList(Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 424
    const-string v0, "dalvik.system.BaseDexClassLoader"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 425
    const-string v1, "pathList"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 426
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 427
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 428
    if-eqz p0, :cond_17

    .line 431
    return-object p0

    .line 429
    :cond_17
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, v1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static pull([B[BI)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 163
    if-eqz p0, :cond_61

    array-length v0, p0

    const/16 v1, 0x2d

    if-lt v0, v1, :cond_61

    .line 166
    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 167
    const/16 v3, 0x1c

    invoke-static {p0, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 168
    array-length v5, p0

    invoke-static {p0, v3, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 169
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    invoke-static {p1, v2, p2}, Lhli/itqn/Fnoxw;->hkdf([B[BI)[B

    move-result-object p1

    const-string v5, "AES"

    invoke-direct {v3, p1, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 170
    const-string p1, "AES/GCM/NoPadding"

    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    .line 172
    :try_start_2a
    invoke-static {v5, v3, v4}, Lhli/itqn/Fnoxw;->initGcm(Ljavax/crypto/Cipher;Ljavax/crypto/spec/SecretKeySpec;[B)V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    .line 176
    goto :goto_3c

    .line 173
    :catchall_2e
    move-exception v5

    .line 174
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    .line 175
    new-instance p1, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p1, v4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v4, 0x2

    invoke-virtual {v5, v4, v3, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 177
    :goto_3c
    const/16 p1, 0x11

    new-array p1, p1, [B

    .line 178
    invoke-static {v2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 179
    int-to-byte p2, p2

    aput-byte p2, p1, v1

    .line 180
    invoke-virtual {v5, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 181
    invoke-virtual {v5, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 182
    array-length p1, p0

    const/4 p2, 0x1

    invoke-static {p0, p2, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 183
    invoke-static {p1}, Lhli/itqn/Fnoxw;->dicto([B)[B

    move-result-object p1

    .line 184
    aget-byte p0, p0, v0

    and-int/2addr p0, p2

    if-eqz p0, :cond_60

    .line 185
    invoke-static {p1}, Lhli/itqn/Fnoxw;->inflate([B)[B

    move-result-object p1

    .line 187
    :cond_60
    return-object p1

    .line 164
    :cond_61
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "vault blob too short"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static s([B)Ljava/lang/String;
    .registers 6

    .line 81
    array-length v0, p0

    new-array v0, v0, [B

    .line 82
    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_19

    .line 83
    aget-byte v2, p0, v1

    sget-object v3, Lhli/itqn/Fnoxw;->XK:[B

    sget-object v4, Lhli/itqn/Fnoxw;->XK:[B

    array-length v4, v4

    rem-int v4, v1, v4

    aget-byte v3, v3, v4

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 82
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 86
    :cond_19
    :try_start_19
    new-instance p0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_21

    return-object p0

    .line 87
    :catchall_21
    move-exception p0

    .line 88
    const-string p0, ""

    return-object p0
.end method

.method private static sfld(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 409
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 410
    :goto_4
    if-eqz v0, :cond_18

    .line 412
    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 413
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 414
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_11
    .catch Ljava/lang/NoSuchFieldException; {:try_start_6 .. :try_end_11} :catch_12

    .line 415
    return-void

    .line 416
    :catch_12
    move-exception v1

    .line 417
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 418
    goto :goto_4

    .line 420
    :cond_18
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sk()I
    .registers 1

    .line 77
    const/16 v0, 0x7e

    return v0
.end method

.method private static slurp(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 241
    nop

    .line 243
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    .line 245
    goto :goto_a

    .line 244
    :catchall_8
    move-exception v0

    const/4 v0, 0x0

    .line 246
    :goto_a
    if-eqz v0, :cond_12

    .line 248
    :try_start_c
    invoke-static {v0, p1}, Lhli/itqn/Fnoxw;->zipRead(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_11

    return-object p0

    .line 249
    :catchall_11
    move-exception v1

    .line 253
    :cond_12
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 254
    if-eqz v1, :cond_25

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 255
    invoke-static {v1, p1}, Lhli/itqn/Fnoxw;->zipRead(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_26

    return-object p0

    .line 258
    :cond_25
    goto :goto_27

    .line 257
    :catchall_26
    move-exception v0

    .line 259
    :goto_27
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 260
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 261
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 263
    :goto_38
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_43

    .line 264
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_38

    .line 266
    :cond_43
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 267
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static swapRes(Landroid/content/Context;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 458
    const-string v0, ""

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 459
    return-void

    .line 461
    :cond_9
    invoke-static {p0, v0}, Lhli/itqn/Fnoxw;->slurp(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    .line 462
    invoke-static {}, Lhli/itqn/Fnoxw;->master()[B

    move-result-object v1

    const/16 v2, 0x6f

    invoke-static {v0, v1, v2}, Lhli/itqn/Fnoxw;->pull([B[BI)[B

    move-result-object v0

    .line 463
    const-string v1, "rso"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    .line 464
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_33

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_33

    .line 465
    :cond_2b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "vault dir"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 467
    :cond_33
    :goto_33
    new-instance v3, Ljava/io/File;

    const-string v4, "r.so"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 468
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 470
    :try_start_3f
    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_9c

    .line 472
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 473
    nop

    .line 474
    const-string v0, "android.content.res.AssetManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 475
    new-array v1, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 476
    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v4, "addAssetPath"

    invoke-virtual {v0, v4, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 477
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 478
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 479
    if-eqz v0, :cond_94

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_94

    .line 482
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "mResourcesImpl"

    invoke-static {v0, v2}, Lhli/itqn/Fnoxw;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 483
    if-nez v0, :cond_8e

    .line 484
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 486
    :cond_8e
    const-string p0, "mAssets"

    invoke-static {v0, p0, v1}, Lhli/itqn/Fnoxw;->sfld(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 487
    return-void

    .line 480
    :cond_94
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "vault opt"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 472
    :catchall_9c
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 473
    throw p0
.end method

.method private static unmask([B)[B
    .registers 5

    .line 200
    if-eqz p0, :cond_32

    array-length v0, p0

    const/16 v1, 0x98

    if-ge v0, v1, :cond_8

    goto :goto_32

    .line 203
    :cond_8
    const/16 v0, 0x24

    invoke-static {p0, v0}, Lhli/itqn/Fnoxw;->le32([BI)I

    move-result v0

    const/16 v1, 0x70

    if-ne v0, v1, :cond_13

    .line 204
    return-object p0

    .line 206
    :cond_13
    const/16 v0, 0x38

    invoke-static {p0, v0}, Lhli/itqn/Fnoxw;->le32([BI)I

    move-result v0

    add-int/lit8 v0, v0, 0x18

    array-length v1, p0

    if-eq v0, v1, :cond_1f

    .line 207
    return-object p0

    .line 209
    :cond_1f
    array-length v0, p0

    add-int/lit8 v0, v0, -0x18

    new-array v0, v0, [B

    .line 210
    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 211
    array-length v1, p0

    const/16 v3, 0x20

    sub-int/2addr v1, v3

    invoke-static {p0, v3, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 212
    return-object v0

    .line 201
    :cond_32
    :goto_32
    return-object p0
.end method

.method public static wake(Ljava/lang/ClassLoader;)V
    .registers 4

    .line 577
    const-string v0, "rqoab"

    sget-boolean v1, Lhli/itqn/Fnoxw;->ok:Z

    if-nez v1, :cond_3a

    if-nez p0, :cond_9

    goto :goto_3a

    .line 580
    :cond_9
    invoke-static {}, Lhli/itqn/Fnoxw;->hx()V

    .line 582
    :try_start_c
    invoke-static {p0}, Lhli/itqn/Fnoxw;->apkOf(Ljava/lang/ClassLoader;)Ljava/lang/String;

    move-result-object v1

    .line 583
    if-nez v1, :cond_13

    .line 584
    return-void

    .line 586
    :cond_13
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lhli/itqn/Fnoxw;->load(Ljava/lang/String;Landroid/content/Context;)[[B

    move-result-object v1

    .line 587
    invoke-static {v1, p0}, Lhli/itqn/Fnoxw;->inmem([[BLjava/lang/ClassLoader;)Ljava/lang/ClassLoader;

    move-result-object v2

    .line 588
    if-nez v2, :cond_22

    .line 589
    invoke-static {p0, v1}, Lhli/itqn/Fnoxw;->onDiskBare(Ljava/lang/ClassLoader;[[B)Ljava/lang/ClassLoader;

    move-result-object v2

    .line 591
    :cond_22
    if-nez v2, :cond_25

    .line 592
    return-void

    .line 594
    :cond_25
    invoke-static {p0, v2}, Lhli/itqn/Fnoxw;->merge(Ljava/lang/ClassLoader;Ljava/lang/ClassLoader;)V

    .line 595
    sput-object v2, Lhli/itqn/Fnoxw;->extra:Ljava/lang/ClassLoader;

    .line 596
    const/4 p0, 0x1

    sput-boolean p0, Lhli/itqn/Fnoxw;->ok:Z

    .line 597
    const-string p0, "direct wake ok"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_c .. :try_end_32} :catchall_33

    .line 600
    goto :goto_39

    .line 598
    :catchall_33
    move-exception p0

    .line 599
    const-string v1, "dex vault wake deferred"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 601
    :goto_39
    return-void

    .line 578
    :cond_3a
    :goto_3a
    return-void
.end method

.method public static wrapper(Landroid/app/Application;)Landroid/app/Application;
    .registers 1

    .line 605
    sget-object p0, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;

    return-object p0
.end method

.method private static zipRead(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 218
    :try_start_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "assets/"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 219
    if-nez p0, :cond_22

    .line 220
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 222
    :cond_22
    if-eqz p0, :cond_52

    .line 225
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    .line 226
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 227
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    const-wide/16 v4, 0x40

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 228
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 230
    :goto_3c
    invoke-virtual {p1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_47

    .line 231
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3c

    .line 233
    :cond_47
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 234
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_4e
    .catchall {:try_start_5 .. :try_end_4e} :catchall_58

    .line 236
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 234
    return-object p0

    .line 223
    :cond_52
    :try_start_52
    new-instance p0, Ljava/io/FileNotFoundException;

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_58

    .line 236
    :catchall_58
    move-exception p0

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 237
    throw p0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 5

    .line 681
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    .line 682
    sput-object p1, Lhli/itqn/Fnoxw;->cx:Landroid/content/Context;

    .line 684
    :try_start_5
    invoke-static {}, Lhli/itqn/Fnoxw;->hx()V

    .line 685
    invoke-static {p1}, Lhli/itqn/Fnoxw;->swapRes(Landroid/content/Context;)V
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    .line 688
    goto :goto_14

    .line 686
    :catchall_c
    move-exception v0

    .line 687
    const-string v1, "rqoab"

    const-string v2, "resource vault failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 689
    :goto_14
    invoke-static {p1}, Lhli/itqn/Fnoxw;->ensureDex(Landroid/content/Context;)V

    .line 690
    invoke-static {p1, p0}, Lhli/itqn/Fnoxw;->delegate(Landroid/content/Context;Landroid/app/Application;)V

    .line 691
    return-void
.end method

.method public onCreate()V
    .registers 2

    .line 695
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 696
    sget-object v0, Lhli/itqn/Fnoxw;->cx:Landroid/content/Context;

    if-eqz v0, :cond_a

    sget-object v0, Lhli/itqn/Fnoxw;->cx:Landroid/content/Context;

    goto :goto_b

    :cond_a
    move-object v0, p0

    .line 697
    :goto_b
    invoke-static {v0}, Lhli/itqn/Fnoxw;->ensureDex(Landroid/content/Context;)V

    .line 698
    invoke-static {v0, p0}, Lhli/itqn/Fnoxw;->delegate(Landroid/content/Context;Landroid/app/Application;)V

    .line 699
    sget-object v0, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;

    if-eqz v0, :cond_1a

    .line 700
    sget-object v0, Lhli/itqn/Fnoxw;->real:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->onCreate()V

    .line 702
    :cond_1a
    return-void
.end method
