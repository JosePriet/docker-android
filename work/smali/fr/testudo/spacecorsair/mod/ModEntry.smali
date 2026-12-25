.class final Lfr/testudo/spacecorsair/mod/ModEntry;
.super Ljava/lang/Object;
.source "ModEntry.java"


# static fields
.field private static completed:Z

.field private static generation:I

.field static volatile hold:Z

.field private static recovery:I

.field private static test:Z

.field private static welcome:Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 10
    sget v0, Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I

    return v0
.end method

.method static synthetic access$100()I
    .registers 1

    .prologue
    .line 10
    sget v0, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    return v0
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 10
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->test:Z

    return v0
.end method

.method static attach(Landroid/app/Activity;)Z
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 36
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->window(Landroid/app/Activity;)V

    .line 37
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 38
    const-string v3, "recovery"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 39
    const-string v3, "recovery"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    .line 40
    const-string v3, "test"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModEntry;->test:Z

    .line 41
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "recovery"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 43
    :cond_2f
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModEntry;->completed:Z

    if-eqz v2, :cond_34

    .line 64
    :goto_33
    return v0

    .line 44
    :cond_34
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->noDialog(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_43

    sget v2, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    if-eqz v2, :cond_41

    :goto_3e
    sput v1, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    goto :goto_33

    :cond_41
    move v0, v1

    goto :goto_3e

    .line 45
    :cond_43
    const-class v1, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v1

    const/4 v2, 0x0

    :try_start_47
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_64

    .line 46
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    .line 47
    sget v1, Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I

    .line 49
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModEntry$1;

    invoke-direct {v3, v1, p0}, Lfr/testudo/spacecorsair/mod/ModEntry$1;-><init>(ILandroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_33

    .line 45
    :catchall_64
    move-exception v0

    :try_start_65
    monitor-exit v1
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_64

    throw v0
.end method

.method static declared-synchronized defer(Lfr/testudo/spacecorsair/engine/GameThread;IIIIZLjava/lang/String;)Z
    .registers 16

    .prologue
    .line 69
    const-class v8, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v8

    :try_start_3
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1e

    if-nez v0, :cond_a

    const/4 v0, 0x0

    .line 76
    :goto_8
    monitor-exit v8

    return v0

    .line 70
    :cond_a
    :try_start_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    if-nez v0, :cond_1c

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModEntry$2;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModEntry$2;-><init>(Lfr/testudo/spacecorsair/engine/GameThread;IIIIZLjava/lang/String;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;
    :try_end_1c
    .catchall {:try_start_a .. :try_end_1c} :catchall_1e

    .line 76
    :cond_1c
    const/4 v0, 0x1

    goto :goto_8

    .line 69
    :catchall_1e
    move-exception v0

    monitor-exit v8

    throw v0
.end method

.method static declared-synchronized finish()V
    .registers 3

    .prologue
    .line 80
    const-class v1, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_4
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->completed:Z

    .line 81
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    .line 82
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    .line 83
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    .line 84
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    .line 85
    if-eqz v0, :cond_1c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1e

    .line 86
    :cond_1c
    monitor-exit v1

    return-void

    .line 80
    :catchall_1e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static markRecovery(Landroid/content/Context;I)V
    .registers 5

    .prologue
    .line 21
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "recovery"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "test"

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 22
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 18
    const-string v0, "corsair_launch"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static window(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 29
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_1c

    const v0, 0x1030128

    :goto_9
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V

    .line 31
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xfaf4ea

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1b} :catch_20

    .line 33
    :goto_1b
    return-void

    .line 30
    :cond_1c
    const v0, 0x103013f

    goto :goto_9

    .line 32
    :catch_20
    move-exception v0

    const-string v1, "ModEntry.window"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b
.end method
