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

    .line 25
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 26
    const-string v3, "recovery"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 27
    const-string v3, "recovery"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    .line 28
    const-string v3, "test"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModEntry;->test:Z

    .line 29
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "recovery"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 31
    :cond_2c
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModEntry;->completed:Z

    if-eqz v2, :cond_31

    .line 52
    :goto_30
    return v0

    .line 32
    :cond_31
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->noDialog(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    sget v2, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    if-eqz v2, :cond_3e

    :goto_3b
    sput v1, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    goto :goto_30

    :cond_3e
    move v0, v1

    goto :goto_3b

    .line 33
    :cond_40
    const-class v1, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v1

    const/4 v2, 0x0

    :try_start_44
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    monitor-exit v1
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_61

    .line 34
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    .line 35
    sget v1, Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I

    .line 37
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModEntry$1;

    invoke-direct {v3, v1, p0}, Lfr/testudo/spacecorsair/mod/ModEntry$1;-><init>(ILandroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_30

    .line 33
    :catchall_61
    move-exception v0

    :try_start_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v0
.end method

.method static declared-synchronized defer(Lfr/testudo/spacecorsair/engine/GameThread;IIIIZLjava/lang/String;)Z
    .registers 16

    .prologue
    .line 57
    const-class v8, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v8

    :try_start_3
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1e

    if-nez v0, :cond_a

    const/4 v0, 0x0

    .line 64
    :goto_8
    monitor-exit v8

    return v0

    .line 58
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

    .line 64
    :cond_1c
    const/4 v0, 0x1

    goto :goto_8

    .line 57
    :catchall_1e
    move-exception v0

    monitor-exit v8

    throw v0
.end method

.method static declared-synchronized finish()V
    .registers 3

    .prologue
    .line 68
    const-class v1, Lfr/testudo/spacecorsair/mod/ModEntry;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_4
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->completed:Z

    .line 69
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I

    .line 70
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    .line 71
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    .line 72
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModEntry;->welcome:Ljava/lang/Runnable;

    .line 73
    if-eqz v0, :cond_1c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1e

    .line 74
    :cond_1c
    monitor-exit v1

    return-void

    .line 68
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
