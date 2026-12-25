.class final Lfr/testudo/spacecorsair/mod/ModActivation;
.super Ljava/lang/Object;
.source "ModActivation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;
    }
.end annotation


# static fields
.field private static final OLD:J = 0xe8d4a51000L

.field static final RETURN:Ljava/lang/String; = "preloadChain"

.field static final SAVE_ROOM:J = 0x400000L

.field private static final handoff:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

.field private static owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModLaunch;",
            ">;"
        }
    .end annotation
.end field

.field static volatile pending:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 50
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->handoff:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 10
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static activate(Lfr/testudo/spacecorsair/mod/ModLaunch;)V
    .registers 4

    .prologue
    .line 107
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_26

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_26

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activating:Z

    if-eqz v0, :cond_26

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activationPage:I

    .line 108
    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->gone()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 144
    :cond_26
    :goto_26
    return-void

    .line 109
    :cond_27
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->handoff:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v1

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->advance(ZZ)Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    move-result-object v0

    .line 110
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->WAIT:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    if-eq v0, v1, :cond_26

    .line 111
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->FAILED:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    if-ne v0, v1, :cond_41

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->failedActivation()V

    goto :goto_26

    .line 112
    :cond_41
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->RESTART:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    if-ne v0, v1, :cond_56

    .line 113
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->restart(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_26

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->handoff:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->restartFailed()V

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->failedActivation()V

    goto :goto_26

    .line 116
    :cond_56
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 119
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModActivation$1;

    invoke-direct {v1, v0}, Lfr/testudo/spacecorsair/mod/ModActivation$1;-><init>(Landroid/content/Context;)V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->handoff:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    goto :goto_26
.end method

.method static age(Ljava/io/File;)Z
    .registers 5

    .prologue
    const-wide v2, 0xe8d4a51000L

    .line 93
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1b

    :cond_19
    const/4 v0, 0x1

    :goto_1a
    return v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method static deliver(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 59
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModActivation;->pending:Z

    if-eqz v0, :cond_1a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->working()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_1a

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_1b

    .line 77
    :cond_1a
    :goto_1a
    return-void

    .line 60
    :cond_1b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_57

    const/4 v0, 0x0

    .line 62
    :goto_20
    if-eqz v0, :cond_60

    :try_start_22
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_60

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->disposed:Z

    if-nez v1, :cond_60

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->gone()Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    .line 63
    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    if-eq v1, p0, :cond_42

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    if-eqz v1, :cond_60

    .line 64
    :cond_42
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->dismissUpdates()V

    .line 65
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->activating:Z

    if-nez v1, :cond_1a

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_4c} :catch_4d

    goto :goto_1a

    .line 73
    :catch_4d
    move-exception v0

    .line 74
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModActivation;->pending:Z

    .line 75
    const-string v1, "launch.deliver"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1a

    .line 60
    :cond_57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModLaunch;

    goto :goto_20

    .line 66
    :cond_60
    :try_start_60
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    if-nez v0, :cond_1a

    .line 67
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->dismissUpdates()V

    .line 68
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModLaunch;-><init>(Landroid/app/Activity;)V

    .line 69
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->show()V

    .line 70
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->track(Lfr/testudo/spacecorsair/mod/ModLaunch;)V

    .line 71
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_75} :catch_4d

    goto :goto_1a
.end method

.method static matches(Ljava/lang/String;Ljava/lang/String;ZZ)Z
    .registers 5

    .prologue
    .line 80
    if-eqz p0, :cond_e

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    if-nez p2, :cond_e

    if-nez p3, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static restart(Landroid/app/Activity;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 165
    :cond_7
    :goto_7
    return v0

    .line 151
    :cond_8
    :try_start_8
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->installedChain(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 152
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 153
    if-eqz v2, :cond_7

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "preloadChain"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 154
    const v1, 0x10018000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 155
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModContent;->plannedExit()V

    .line 157
    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 158
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModActivation;->pending:Z

    .line 159
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    .line 160
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/System;->exit(I)V
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_4c} :catch_4e

    .line 161
    const/4 v0, 0x1

    goto :goto_7

    .line 162
    :catch_4e
    move-exception v1

    .line 163
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "preloadChain"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 164
    const-string v2, "launch.activate"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method static returned(Landroid/content/Context;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 83
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 84
    const-string v2, "preloadChain"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 85
    if-nez v2, :cond_f

    .line 87
    :goto_e
    return v0

    .line 86
    :cond_f
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "preloadChain"

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 87
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->safeMode(Landroid/content/Context;)Z

    move-result v3

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    if-eqz v4, :cond_29

    const/4 v0, 0x1

    :cond_29
    invoke-static {v2, v1, v3, v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->matches(Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v0

    goto :goto_e
.end method

.method static track(Lfr/testudo/spacecorsair/mod/ModLaunch;)V
    .registers 2

    .prologue
    .line 53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;

    .line 54
    return-void
.end method

.method static whole(Ljava/io/File;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 100
    :try_start_1
    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_23
    .catch Ljava/lang/StackOverflowError; {:try_start_1 .. :try_end_d} :catch_26

    .line 101
    :try_start_d
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    invoke-virtual {v0, v2}, Lcom/google/gson/JsonParser;->parse(Ljava/io/Reader;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonObject()Z
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1e

    move-result v0

    :try_start_1a
    invoke-virtual {v2}, Ljava/io/Reader;->close()V

    .line 103
    :goto_1d
    return v0

    .line 101
    :catchall_1e
    move-exception v0

    invoke-virtual {v2}, Ljava/io/Reader;->close()V

    throw v0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_23} :catch_23
    .catch Ljava/lang/StackOverflowError; {:try_start_1a .. :try_end_23} :catch_26

    .line 102
    :catch_23
    move-exception v0

    move v0, v1

    goto :goto_1d

    .line 103
    :catch_26
    move-exception v0

    move v0, v1

    goto :goto_1d
.end method

.method static written(Ljava/io/File;)Z
    .registers 5

    .prologue
    .line 95
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const-wide v2, 0xe8d4a51000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_15

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModActivation;->whole(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method
