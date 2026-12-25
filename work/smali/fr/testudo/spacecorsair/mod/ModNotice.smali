.class final Lfr/testudo/spacecorsair/mod/ModNotice;
.super Ljava/lang/Object;
.source "ModNotice.java"


# static fields
.field private static volatile wanted:Lfr/testudo/spacecorsair/mod/ModNotice;


# instance fields
.field volatile text:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capture()V
    .registers 9

    .prologue
    const-wide/16 v4, 0x0

    .line 27
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModNotice;->wanted:Lfr/testudo/spacecorsair/mod/ModNotice;

    .line 28
    if-eqz v6, :cond_a

    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModNotice;->text:Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 45
    :cond_a
    :goto_a
    return-void

    .line 30
    :cond_b
    :try_start_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSector;->noticeSector()Ljava/lang/String;

    move-result-object v7

    .line 31
    sget v8, Lfr/testudo/spacecorsair/mod/ModEvents;->kind:I

    .line 32
    if-nez v8, :cond_8f

    move-wide v2, v4

    .line 33
    :goto_14
    const-string v0, "No active sector alerts."

    const-string v1, "No hay alertas activas en el sector."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 34
    if-eqz v7, :cond_5a

    cmp-long v1, v2, v4

    if-lez v1, :cond_5a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v1

    if-nez v1, :cond_5a

    .line 35
    const/4 v0, 0x2

    if-ne v8, v0, :cond_95

    const-string v0, "Bounty target"

    const-string v1, "Objetivo con recompensa"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    :goto_33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 40
    :cond_5a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nCCEF \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-eqz v0, :cond_aa

    const-string v0, "Pursuit in progress"

    const-string v2, "Persecuci\u00f3n en curso"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    :goto_77
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lfr/testudo/spacecorsair/mod/ModNotice;->text:Ljava/lang/String;
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_81} :catch_82

    goto :goto_a

    .line 42
    :catch_82
    move-exception v0

    .line 43
    const-string v0, "Local feed unavailable."

    const-string v1, "Bolet\u00edn local no disponible."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lfr/testudo/spacecorsair/mod/ModNotice;->text:Ljava/lang/String;

    goto/16 :goto_a

    .line 32
    :cond_8f
    :try_start_8f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEvents;->noticeSeconds()J

    move-result-wide v0

    move-wide v2, v0

    goto :goto_14

    .line 36
    :cond_95
    const/4 v0, 0x3

    if-ne v8, v0, :cond_a1

    const-string v0, "Salvage race"

    const-string v1, "Carrera de rescate"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 37
    :cond_a1
    const-string v0, "Distress call"

    const-string v1, "Se\u00f1al de auxilio"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 41
    :cond_aa
    const-string v0, "No pursuit reported"

    const-string v2, "Sin persecuciones registradas"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_b1
    .catch Ljava/lang/RuntimeException; {:try_start_8f .. :try_end_b1} :catch_82

    move-result-object v0

    goto :goto_77
.end method

.method static day(Ljava/util/Calendar;)I
    .registers 3

    .prologue
    .line 12
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private static key()Ljava/lang/String;
    .registers 1

    .prologue
    .line 13
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_7

    const-string v0, "muteTest"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "mutePilot"

    goto :goto_6
.end method

.method static mute(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 18
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNotice;->key()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModNotice;->day(Ljava/util/Calendar;)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 19
    return-void
.end method

.method static muted(Landroid/content/Context;)Z
    .registers 4

    .prologue
    .line 15
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNotice;->key()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModNotice;->day(Ljava/util/Calendar;)I

    move-result v1

    if-ne v0, v1, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method static request()Lfr/testudo/spacecorsair/mod/ModNotice;
    .registers 1

    .prologue
    .line 22
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModNotice;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModNotice;-><init>()V

    .line 23
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNotice;->wanted:Lfr/testudo/spacecorsair/mod/ModNotice;

    .line 24
    return-object v0
.end method
