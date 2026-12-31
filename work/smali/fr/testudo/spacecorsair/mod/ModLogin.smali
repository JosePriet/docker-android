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

    .line 136
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v7

    .line 137
    if-nez v7, :cond_8

    .line 148
    :cond_7
    :goto_7
    return-void

    .line 138
    :cond_8
    const-string v0, "login_n"

    invoke-interface {v7, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 139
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

    .line 140
    add-int/lit8 v1, v0, 0x1

    .line 141
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->grant(I)Ljava/lang/String;

    move-result-object v2

    .line 142
    :try_start_34
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->storageManager:Lfr/testudo/spacecorsair/storage/StorageManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/storage/StorageManager;->save()V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_3b} :catch_cb

    .line 143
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

    .line 144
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

    .line 145
    const-string v0, "Reward received"

    const-string v3, "Recompensa recibida"

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 146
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

    .line 147
    :goto_bd
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 145
    invoke-static {v3, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 142
    :catch_cb
    move-exception v0

    const-string v3, "ModLogin.save"

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_3b

    .line 147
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
    .line 64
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
    .line 234
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 235
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLogin$2;

    invoke-direct {v1, v0, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModLogin$2;-><init>(Lfr/testudo/spacecorsair/activity/Main;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 255
    :goto_c
    return-void

    .line 252
    :catch_d
    move-exception v0

    .line 253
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
    .registers 6

    .prologue
    const/4 v4, 0x3

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 152
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 154
    packed-switch p0, :pswitch_data_e2

    .line 183
    :goto_11
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 155
    :pswitch_16
    const/16 v0, 0x2710

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    :pswitch_1c
    move v0, v1

    .line 157
    :goto_1d
    if-ge v0, v4, :cond_27

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->instaRepair:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v3, v2, v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 158
    :cond_27
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->instaRepair:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/Mod;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 160
    :pswitch_3b
    const/16 v0, 0x61a8

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    .line 161
    :pswitch_41
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    goto :goto_11

    .line 162
    :pswitch_4d
    const v0, 0xc350

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto :goto_11

    .line 164
    :pswitch_54
    const-string v1, "hullHornet"

    invoke-static {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    .line 165
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ae

    .line 166
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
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

    .line 168
    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->shipLevel()I

    move-result v3

    if-ge v0, v3, :cond_ab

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

    :goto_a6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_11

    :cond_ab
    const-string v0, ""

    goto :goto_a6

    .line 170
    :cond_ae
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 171
    const-string v1, "You already own the Hornet: "

    const-string v3, "Ya tienes la Hornet: "

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    if-eqz v0, :cond_c6

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->price:I

    :goto_c1
    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto/16 :goto_11

    :cond_c6
    const v0, 0x13880

    goto :goto_c1

    .line 177
    :pswitch_ca
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLogin;->item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V

    .line 178
    const/16 v0, 0xa

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    const v0, 0x186a0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->pay(ILjava/lang/StringBuilder;)V

    goto/16 :goto_11

    .line 154
    :pswitch_data_e2
    .packed-switch 0x1
        :pswitch_16
        :pswitch_1c
        :pswitch_3b
        :pswitch_41
        :pswitch_4d
        :pswitch_54
        :pswitch_ca
    .end packed-switch
.end method

.method private static item(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/StringBuilder;Z)V
    .registers 6

    .prologue
    .line 200
    if-nez p0, :cond_a

    if-eqz p2, :cond_9

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    :cond_9
    :goto_9
    return-void

    .line 201
    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->of(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 202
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
    .registers 8

    .prologue
    const/16 v6, 0xa

    const/4 v5, 0x7

    .line 208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 209
    const/4 v0, 0x1

    move v1, v0

    :goto_a
    if-gt v1, v5, :cond_41

    .line 210
    if-ge v1, p0, :cond_39

    const-string v0, "\u2713 "

    :goto_10
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "Day "

    const-string v4, "D\u00eda "

    .line 211
    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->rewardText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 209
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 210
    :cond_39
    if-ne v1, p0, :cond_3e

    const-string v0, "\u25b6 "

    goto :goto_10

    :cond_3e
    const-string v0, "\u2022 "

    goto :goto_10

    .line 213
    :cond_41
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "One reward per day you play. Missed days are kept."

    const-string v3, "Una recompensa por cada d\u00eda que juegues. Los d\u00edas perdidos se guardan."

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Beginner login rewards"

    const-string v3, "Recompensas de bienvenida"

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Day "

    const-string v3, "D\u00eda "

    invoke-static {v1, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Claim"

    const-string v3, "Reclamar"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 215
    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLogin;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    return-void
.end method

.method private static pay(ILjava/lang/StringBuilder;)V
    .registers 3

    .prologue
    .line 195
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, p0}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V

    .line 196
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    return-void
.end method

.method static pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 8

    .prologue
    .line 188
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLogin;->pool(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Ljava/util/ArrayList;

    move-result-object v2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 189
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

    .line 190
    :cond_23
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    move-object v0, v1

    .line 191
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
    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-static {}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->values()[Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v3

    array-length v4, v3

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v4, :cond_8a

    aget-object v5, v3, v2

    .line 75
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

    .line 73
    :cond_2c
    :goto_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 78
    :cond_2f
    sget-object v6, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_SHIPS:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    .line 79
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v6

    .line 80
    if-eqz v6, :cond_2c

    iget v7, v6, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    if-gt v7, p1, :cond_2c

    .line 81
    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v7

    .line 82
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

    .line 83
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

    .line 84
    :cond_7b
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    iget v6, v6, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    add-int/lit8 v7, p1, -0x6

    if-lt v6, v7, :cond_2c

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_87} :catch_88

    goto :goto_2c

    .line 86
    :catch_88
    move-exception v5

    goto :goto_2c

    .line 90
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
    .line 221
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLogin$1;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModLogin$1;-><init>()V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 229
    :goto_c
    return-void

    .line 226
    :catch_d
    move-exception v0

    .line 227
    const-string v1, "ModLogin.repause"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method static rewardText(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 52
    packed-switch p0, :pswitch_data_86

    .line 60
    const-string v0, ""

    :goto_5
    return-object v0

    .line 53
    :pswitch_6
    const/16 v0, 0x2710

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 54
    :pswitch_d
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

    .line 55
    :pswitch_29
    const/16 v0, 0x61a8

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 56
    :pswitch_30
    const-string v0, "A random rare item for your level"

    const-string v1, "Un objeto raro al azar para tu nivel"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 57
    :pswitch_39
    const v0, 0xc350

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 58
    :pswitch_41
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

    .line 59
    :pswitch_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A random legendary item you can equip, plus "

    const-string v2, "Un objeto legendario al azar que puedas equipar, m\u00e1s "

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x186a0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLogin;->credits(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 52
    :pswitch_data_86
    .packed-switch 0x1
        :pswitch_6
        :pswitch_d
        :pswitch_29
        :pswitch_30
        :pswitch_39
        :pswitch_41
        :pswitch_65
    .end packed-switch
.end method

.method static shipLevel()I
    .registers 1

    .prologue
    .line 94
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

    .line 102
    :try_start_1
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->claim()V

    .line 132
    :cond_e
    :goto_e
    return-void

    .line 103
    :cond_f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    if-eqz v0, :cond_4e

    .line 106
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    .line 107
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    .line 108
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;

    .line 109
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

    .line 128
    :catch_32
    move-exception v0

    .line 129
    const-string v1, "ModLogin.tick"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 130
    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    goto :goto_e

    .line 110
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

    .line 114
    :cond_4e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 115
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v2, :cond_5a

    sget v2, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-eqz v2, :cond_5c

    :cond_5a
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->coopSeenMs:J

    .line 116
    :cond_5c
    if-eqz p0, :cond_e

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_e

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_e

    .line 117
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

    .line 118
    :cond_85
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    .line 119
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_e

    .line 120
    const-wide/32 v0, -0xdac0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModLogin;->flightMs:J

    .line 121
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 122
    if-eqz v2, :cond_e

    .line 123
    const-string v0, "login_n"

    const/4 v1, 0x0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 124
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

    .line 125
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModLogin;->open:Z

    .line 126
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModLogin;->openMs:J

    .line 127
    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->offer(I)V
    :try_end_d1
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_d1} :catch_32

    goto/16 :goto_e
.end method
