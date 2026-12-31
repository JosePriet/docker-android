.class final Lfr/testudo/spacecorsair/mod/ModLogin;
.super Ljava/lang/Object;
.source "ModLogin.java"


# static fields
.field static final COOP_QUIET_MS:J = 0xafc8L

.field static final C_DAY1:I = 0x2710

.field static final C_DAY3:I = 0x61a8

.field static final C_DAY5:I = 0xc350

.field static final C_DAY7:I = 0x186a0

.field static final DAYS:I = 0x7

.field static final GAP_MS:J = 0x2932e00L

.field static final K_DAY:Ljava/lang/String; = "login_day"

.field static final K_MS:Ljava/lang/String; = "login_ms"

.field static final K_N:Ljava/lang/String; = "login_n"

.field static final REPAIR_KITS:I = 0x3

.field static final SHIP:Ljava/lang/String; = "hullHornet"

.field private static volatile claimNow:Z

.field private static coopSeenMs:J

.field private static volatile dlg:Landroid/app/AlertDialog;

.field private static flightMs:J

.field private static volatile open:Z

.field private static openMs:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/app/AlertDialog;
    .registers 1

    .prologue
    .line 24
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic access$002(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .registers 1

    .prologue
    .line 24
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 24
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z

    return p0
.end method

.method private static claim()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 153
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v7

    .line 154
    if-nez v7, :cond_8

    .line 165
    :cond_7
    :goto_7
    return-void

    .line 155
    :cond_8
    const-string v0, "login_n"

    invoke-interface {v7, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 156
    const-string v1, "login_day"

    invoke-interface {v7, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "login_ms"

    const-wide/16 v4, 0x0

    invoke-interface {v7, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLogin;->dayKey(Ljava/util/Calendar;)I

    move-result v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModLogin;->due(IIJIJ)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 157
    add-int/lit8 v1, v0, 0x1

    .line 158
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->grant(I)Ljava/lang/String;

    move-result-object v2

    .line 159
    :try_start_34
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->storageManager:Lfr/testudo/spacecorsair/storage/StorageManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/storage/StorageManager;->save()V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_3b} :catch_cb

    .line 160
    :goto_3b
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "login_n"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "login_day"

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLogin;->dayKey(Ljava/util/Calendar;)I

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "login_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 161
    const-string v0, "login"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "day "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string v0, "Reward received"

    const-string v3, "Recompensa recibida"

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 163
    const/4 v0, 0x7

    if-ge v1, v0, :cond_d3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "Come back tomorrow for day "

    const-string v5, "Vuelve ma\u00f1ana para el d\u00eda "

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 164
    :goto_bd
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 162
    invoke-static {v3, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 159
    :catch_cb
    move-exception v0

    const-string v3, "ModLogin.save"

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_3b

    .line 164
    :cond_d3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Beginner event complete."

    const-string v4, "Evento de bienvenida completado."

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_bd
.end method

.method static credits(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%,d"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " credits"

    const-string v2, " cr\u00e9ditos"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static cut(I)F
    .registers 5

    .prologue
    const v3, 0x3e4ccccd    # 0.2f

    .line 56
    const/4 v0, 0x1

    if-gt p0, v0, :cond_8

    const/4 v0, 0x0

    .line 58
    :goto_7
    return v0

    .line 57
    :cond_8
    const/16 v0, 0x14

    if-gt p0, v0, :cond_14

    add-int/lit8 v0, p0, -0x1

    int-to-float v0, v0

    mul-float/2addr v0, v3

    const/high16 v1, 0x41980000    # 19.0f

    div-float/2addr v0, v1

    goto :goto_7

    .line 58
    :cond_14
    const/high16 v0, 0x3f000000    # 0.5f

    const v1, 0x3e99999a    # 0.3f

    add-int/lit8 v2, p0, -0x14

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x41a00000    # 20.0f

    div-float/2addr v1, v2

    add-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_7
.end method

.method static dayKey(Ljava/util/Calendar;)I
    .registers 2

    .prologue
    .line 41
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNotice;->day(Ljava/util/Calendar;)I

    move-result v0

    return v0
.end method

.method private static dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 253
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 254
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLogin$2;

    invoke-direct {v1, v0, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModLogin$2;-><init>(Lfr/testudo/spacecorsair/activity/Main;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 274
    :goto_c
    return-void

    .line 271
    :catch_d
    move-exception v0

    .line 272
    const-string v1, "ModLogin.dialog"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method static due(IIJIJ)Z
    .registers 13

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 45
    if-ltz p0, :cond_7

    const/4 v2, 0x7

    if-lt p0, v2, :cond_9

    :cond_7
    move v0, v1

    .line 47
    :cond_8
    :goto_8
    return v0

    .line 46
    :cond_9
    if-eqz p0, :cond_8

    .line 47
    if-le p4, p1, :cond_16

    sub-long v2, p5, p2

    const-wide/32 v4, 0x2932e00

    cmp-long v2, v2, v4

    if-gez v2, :cond_8

    :cond_16
    move v0, v1

    goto :goto_8
.end method

.method static grant(I)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 169
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 171
    packed-switch p0, :pswitch_data_fa

    .line 200
    :goto_11
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 172
    :pswitch_16
    const/16 v1, 0x2710

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    :pswitch_22
    move v0, v1

    .line 174
    :goto_23
    if-ge v0, v5, :cond_2d

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->instaRepair:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v3, v2, v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 175
    :cond_2d
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->instaRepair:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/Mod;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 177
    :pswitch_41
    const/16 v1, 0x61a8

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    .line 178
    :pswitch_4d
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0, v2, v4}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    goto :goto_11

    .line 179
    :pswitch_59
    const v1, 0xc350

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    .line 181
    :pswitch_66
    const-string v1, "hullHornet"

    invoke-static {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    .line 182
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c0

    .line 183
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    const-string v3, "New ship: "

    const-string v4, "Nave nueva: "

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/Mod;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 185
    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->shipLevel()I

    move-result v3

    if-ge v0, v3, :cond_bd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " (flyable from level "

    const-string v4, " (pilotable desde el nivel "

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->shipLevel()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b8
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_11

    :cond_bd
    const-string v0, ""

    goto :goto_b8

    .line 187
    :cond_c0
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 188
    const-string v1, "You already own the Hornet: "

    const-string v3, "Ya tienes la Hornet: "

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    if-eqz v0, :cond_d8

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->price:I

    :goto_d3
    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto/16 :goto_11

    :cond_d8
    const v0, 0x13880

    goto :goto_d3

    .line 194
    :pswitch_dc
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLogin;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    invoke-static {v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    .line 195
    const/16 v1, 0xa

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 196
    const v1, 0x186a0

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto/16 :goto_11

    .line 171
    :pswitch_data_fa
    .packed-switch 0x1
        :pswitch_16
        :pswitch_22
        :pswitch_41
        :pswitch_4d
        :pswitch_59
        :pswitch_66
        :pswitch_dc
    .end packed-switch
.end method

.method private static item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V
    .registers 6

    .prologue
    .line 217
    if-nez p0, :cond_a

    if-eqz p2, :cond_9

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    :cond_9
    :goto_9
    return-void

    .line 218
    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->of(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 219
    if-eqz p2, :cond_9

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (in your hold)"

    const-string v2, " (en tu bodega)"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9
.end method

.method private static offer(I)V
    .registers 9

    .prologue
    const/16 v7, 0xa

    const/4 v6, 0x7

    const/4 v1, 0x1

    .line 225
    .line 226
    :try_start_4
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_c} :catch_41

    .line 227
    :goto_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v1

    .line 228
    :goto_12
    if-gt v2, v6, :cond_4c

    .line 229
    if-ge v2, p0, :cond_44

    const-string v1, "\u2713 "

    :goto_18
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "Day "

    const-string v5, "D\u00eda "

    .line 230
    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ": "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->rewardText(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 228
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_12

    .line 226
    :catch_41
    move-exception v0

    move v0, v1

    goto :goto_c

    .line 229
    :cond_44
    if-ne v2, p0, :cond_49

    const-string v1, "\u25b6 "

    goto :goto_18

    :cond_49
    const-string v1, "\u2022 "

    goto :goto_18

    .line 232
    :cond_4c
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "One reward per day you play. Missed days are kept."

    const-string v2, "Una recompensa por cada d\u00eda que juegues. Los d\u00edas perdidos se guardan."

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Beginner login rewards"

    const-string v2, "Recompensas de bienvenida"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Day "

    const-string v2, "D\u00eda "

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 235
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Claim"

    const-string v3, "Reclamar"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 234
    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    return-void
.end method

.method private static pay(ILjava/lang/StringBuilder;)V
    .registers 3

    .prologue
    .line 212
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, p0}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V

    .line 213
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    return-void
.end method

.method static pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 8

    .prologue
    .line 205
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->pool(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Ljava/util/ArrayList;

    move-result-object v2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 206
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV34;->fits(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 207
    :cond_23
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    move-object v0, v1

    .line 208
    :goto_2a
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_32

    const/4 v0, 0x0

    :goto_31
    return-object v0

    :cond_32
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-double v4, v1

    mul-double/2addr v2, v4

    double-to-int v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    goto :goto_31

    :cond_44
    move-object v0, v2

    goto :goto_2a
.end method

.method static pool(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lfr/testudo/spacecorsair/business/loot/LootRarety;",
            "I)",
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;",
            ">;"
        }
    .end annotation

    .prologue
    .line 89
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 90
    invoke-static {}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->values()[Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v3

    array-length v4, v3

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v4, :cond_8a

    aget-object v5, v3, v2

    .line 92
    :try_start_14
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getRarety()Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v6

    if-ne v6, p0, :cond_2c

    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isEquipable()Z

    move-result v6

    if-eqz v6, :cond_2c

    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isConsommable()Z

    move-result v6

    if-nez v6, :cond_2c

    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isMap()Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 90
    :cond_2c
    :goto_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 95
    :cond_2f
    sget-object v6, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_SHIPS:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    .line 96
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v6

    .line 97
    if-eqz v6, :cond_2c

    iget v7, v6, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    if-gt v7, p1, :cond_2c

    .line 98
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v7

    .line 99
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLock;->requiredShip(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    move-result-object v8

    if-nez v8, :cond_2c

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModDev;->isDev(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z

    move-result v8

    if-nez v8, :cond_2c

    const-string v8, "dev"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2c

    const-string v8, "debug"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2c

    .line 100
    sget-object v8, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    if-ne p0, v8, :cond_7b

    const-string v8, "mod"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2c

    const-string v8, "rep"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2c

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModRep;->secretIndex(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v7

    if-gez v7, :cond_2c

    .line 101
    :cond_7b
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    iget v6, v6, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    add-int/lit8 v7, p1, -0x6

    if-lt v6, v7, :cond_2c

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_87} :catch_88

    goto :goto_2c

    .line 103
    :catch_88
    move-exception v5

    goto :goto_2c

    .line 107
    :cond_8a
    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    if-eq p0, v2, :cond_94

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_95

    :cond_94
    move-object v0, v1

    :cond_95
    return-object v0
.end method

.method private static repause()V
    .registers 2

    .prologue
    .line 240
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLogin$1;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModLogin$1;-><init>()V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 248
    :goto_c
    return-void

    .line 245
    :catch_d
    move-exception v0

    .line 246
    const-string v1, "ModLogin.repause"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method static rewardText(II)Ljava/lang/String;
    .registers 5

    .prologue
    .line 69
    packed-switch p0, :pswitch_data_98

    .line 77
    const-string v0, ""

    :goto_5
    return-object v0

    .line 70
    :pswitch_6
    const/16 v0, 0x2710

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 71
    :pswitch_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "instant repair kits"

    const-string v2, "kits de reparaci\u00f3n instant\u00e1nea"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 72
    :pswitch_2d
    const/16 v0, 0x61a8

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 73
    :pswitch_38
    const-string v0, "A random rare item for your level"

    const-string v1, "Un objeto raro al azar para tu nivel"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 74
    :pswitch_41
    const v0, 0xc350

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 75
    :pswitch_4d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Free ship: Hornet (flyable from level "

    const-string v2, "Nave gratis: Hornet (pilotable desde el nivel "

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->shipLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 76
    :pswitch_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A random legendary item you can equip, plus "

    const-string v2, "Un objeto legendario al azar que puedas equipar, m\u00e1s "

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x186a0

    invoke-static {v1, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->scaled(II)I

    move-result v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_5

    .line 69
    nop

    :pswitch_data_98
    .packed-switch 0x1
        :pswitch_6
        :pswitch_11
        :pswitch_2d
        :pswitch_38
        :pswitch_41
        :pswitch_4d
        :pswitch_71
    .end packed-switch
.end method

.method static scaled(II)I
    .registers 9

    .prologue
    const/4 v6, 0x1

    .line 62
    const/16 v0, 0x28

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 63
    int-to-double v2, p0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV34;->bounty(I)F

    move-result v1

    float-to-double v4, v1

    mul-double/2addr v2, v4

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModV34;->bounty(I)F

    move-result v1

    float-to-double v4, v1

    div-double/2addr v2, v4

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->cut(I)F

    move-result v0

    sub-float v0, v1, v0

    float-to-double v0, v0

    mul-double/2addr v0, v2

    .line 64
    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method static shipLevel()I
    .registers 1

    .prologue
    .line 111
    :try_start_0
    const-string v0, "hullHornet"

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    :goto_c
    return v0

    :catch_d
    move-exception v0

    const/16 v0, 0xa

    goto :goto_c
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    const/4 v7, 0x0

    .line 119
    :try_start_1
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->claim()V

    .line 149
    :cond_e
    :goto_e
    return-void

    .line 120
    :cond_f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    if-eqz v0, :cond_4e

    .line 123
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    .line 124
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    .line 125
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;

    .line 126
    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3b

    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->repause()V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_31} :catch_32

    goto :goto_e

    .line 145
    :catch_32
    move-exception v0

    .line 146
    const-string v1, "ModLogin.tick"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 147
    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    goto :goto_e

    .line 127
    :cond_3b
    :try_start_3b
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;

    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    goto :goto_e

    .line 131
    :cond_4e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 132
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v2, :cond_5a

    sget v2, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-eqz v2, :cond_5c

    :cond_5a
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->coopSeenMs:J

    .line 133
    :cond_5c
    if-eqz p0, :cond_e

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_e

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_e

    .line 134
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIntro;->isActive()Z

    move-result v2

    if-nez v2, :cond_80

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->ownsScreen()Z

    move-result v2

    if-nez v2, :cond_80

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModLogin;->coopSeenMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xafc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_85

    :cond_80
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    goto :goto_e

    .line 135
    :cond_85
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    .line 136
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_e

    .line 137
    const-wide/32 v0, -0xdac0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    .line 138
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 139
    if-eqz v2, :cond_e

    .line 140
    const-string v0, "login_n"

    const/4 v1, 0x0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 141
    const-string v1, "login_day"

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "login_ms"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLogin;->dayKey(Ljava/util/Calendar;)I

    move-result v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModLogin;->due(IIJIJ)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 142
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    .line 143
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    .line 144
    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->offer(I)V
    :try_end_d1
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_d1} :catch_32

    goto/16 :goto_e
.end method
