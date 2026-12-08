.class public final Lfr/testudo/spacecorsair/mod/ModMissile;
.super Ljava/lang/Object;
.source "ModMissile.java"


# static fields
.field public static final FAST_SPEED:F = 1.4f

.field public static final FAST_TURN:F = 2.5f

.field static final REACQUIRE:J = 0x1388L

.field private static logCached:Z

.field private static logCheckedAt:J

.field public static on:Z

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 39
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModMissile;->on:Z

    .line 48
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0, v1, v1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMissile;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fetch(Lfr/testudo/spacecorsair/business/Element;J)Lfr/testudo/spacecorsair/business/Element;
    .registers 14

    .prologue
    const/4 v4, 0x0

    .line 88
    if-nez p0, :cond_5

    move-object v3, v4

    .line 117
    :goto_4
    return-object v3

    .line 89
    :cond_5
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 90
    if-eqz v0, :cond_29

    .line 91
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->beamTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 92
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModMissile;->hostile(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, v3, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    long-to-float v1, p1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_29

    .line 93
    const-string v0, "lock"

    invoke-static {p0, v3, v0}, Lfr/testudo/spacecorsair/mod/ModMissile;->log(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;)V

    goto :goto_4

    .line 116
    :catch_26
    move-exception v0

    move-object v3, v4

    .line 117
    goto :goto_4

    .line 97
    :cond_29
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 99
    const v1, 0x4b189680    # 1.0E7f

    .line 100
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 101
    const/4 v0, 0x0

    move v5, v0

    move-object v3, v4

    :goto_3b
    if-ge v5, v7, :cond_88

    .line 102
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 103
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMissile;->hostile(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_4f

    move-object v0, v3

    .line 101
    :goto_4a
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move-object v3, v0

    goto :goto_3b

    .line 104
    :cond_4f
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v8, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 105
    long-to-float v8, p1

    cmpl-float v8, v2, v8

    if-ltz v8, :cond_5e

    move-object v0, v3

    goto :goto_4a

    .line 106
    :cond_5e
    iget-object v8, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v8, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->getAngularWithInRad(Lfr/testudo/spacecorsair/engine/Vector2;)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 107
    const/high16 v9, 0x43b40000    # 360.0f

    rem-float/2addr v8, v9

    const/high16 v9, 0x42b40000    # 90.0f

    add-float/2addr v8, v9

    invoke-static {v8}, Lfr/testudo/spacecorsair/business/Element;->normalizeSpin(F)F

    move-result v8

    .line 108
    const/high16 v9, 0x42200000    # 40.0f

    div-float/2addr v2, v9

    iget v9, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    sub-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v2, v8

    .line 109
    cmpg-float v8, v2, v1

    if-gez v8, :cond_8f

    move v1, v2

    .line 111
    goto :goto_4a

    .line 114
    :cond_88
    const-string v0, "near"

    invoke-static {p0, v3, v0}, Lfr/testudo/spacecorsair/mod/ModMissile;->log(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;)V
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8d} :catch_26

    goto/16 :goto_4

    :cond_8f
    move-object v0, v3

    goto :goto_4a
.end method

.method public static hostile(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 7

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 54
    if-eqz p0, :cond_c

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_d

    .line 76
    :cond_c
    :goto_c
    return v3

    .line 55
    :cond_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->untargetable(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 56
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_34

    .line 57
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 58
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;

    if-eqz v0, :cond_28

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;->isHiddenMode:Z

    if-nez v0, :cond_c

    .line 59
    :cond_28
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/RocketTourelle;

    if-eqz v0, :cond_32

    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/RocketTourelle;

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/RocketTourelle;->hidden:Z

    if-nez v0, :cond_c

    :cond_32
    move v3, v2

    .line 60
    goto :goto_c

    .line 62
    :cond_34
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v0, :cond_c

    move-object v0, p0

    .line 63
    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    .line 64
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->allowPlayerDamage:Z

    if-nez v1, :cond_c

    .line 65
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v1, :cond_5e

    .line 66
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    move-object v1, p0

    .line 67
    check-cast v1, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 68
    if-eqz v4, :cond_5e

    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLive;->titanHostile(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)Z

    move-result v4

    if-eqz v4, :cond_5e

    if-eqz v1, :cond_5c

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v1, :cond_5e

    :cond_5c
    move v3, v2

    goto :goto_c

    .line 70
    :cond_5e
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 71
    if-eqz v1, :cond_6f

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v1, :cond_6f

    move v1, v2

    .line 72
    :goto_67
    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    sget-object v5, Lfr/testudo/spacecorsair/business/world/civil/CivilState;->ATTACK_TARGET:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    if-ne v4, v5, :cond_71

    move v3, v1

    goto :goto_c

    :cond_6f
    move v1, v3

    .line 71
    goto :goto_67

    .line 73
    :cond_71
    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    sget-object v5, Lfr/testudo/spacecorsair/business/world/civil/CivilState;->ESCAPE:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    if-ne v4, v5, :cond_7f

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->damageRecievedByPlayer:I

    if-lez v0, :cond_7d

    :goto_7b
    move v3, v2

    goto :goto_c

    :cond_7d
    move v2, v3

    goto :goto_7b

    .line 74
    :cond_7f
    if-eqz v1, :cond_89

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->defenseStatus:Lfr/testudo/spacecorsair/business/world/civil/CivilShip$SelfDefenseStatus;

    sget-object v1, Lfr/testudo/spacecorsair/business/world/civil/CivilShip$SelfDefenseStatus;->target_engaged:Lfr/testudo/spacecorsair/business/world/civil/CivilShip$SelfDefenseStatus;

    if-ne v0, v1, :cond_89

    :goto_87
    move v3, v2

    goto :goto_c

    :cond_89
    move v2, v3

    goto :goto_87
.end method

.method private static log(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 207
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModMissile;->logOn()Z

    move-result v0

    if-nez v0, :cond_7

    .line 214
    :goto_6
    return-void

    .line 209
    :cond_7
    :try_start_7
    const-string v1, "CorsairMod"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "misslog "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v0, :cond_40

    const-string v0, "reacquire"

    :goto_1a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 210
    if-nez p1, :cond_43

    const-string v0, "none"

    :goto_32
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 209
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 211
    :catch_3e
    move-exception v0

    goto :goto_6

    .line 209
    :cond_40
    const-string v0, "launch"

    goto :goto_1a

    .line 210
    :cond_43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModMissile;->name(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " d="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_69} :catch_3e

    move-result-object v0

    goto :goto_32
.end method

.method static logOn()Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 192
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModMissile;->logCheckedAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x1388

    cmp-long v0, v6, v8

    if-lez v0, :cond_2f

    .line 193
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModMissile;->logCheckedAt:J

    .line 196
    :try_start_12
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 197
    if-eqz v0, :cond_32

    const-string v3, "corsair_misslog"

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_1e} :catch_34

    move-result v0

    if-eqz v0, :cond_32

    move v0, v1

    .line 201
    :goto_22
    if-nez v0, :cond_2c

    const-string v0, "corsair_misslog"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    :cond_2c
    move v2, v1

    :cond_2d
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModMissile;->logCached:Z

    .line 203
    :cond_2f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModMissile;->logCached:Z

    return v0

    :cond_32
    move v0, v2

    .line 197
    goto :goto_22

    .line 198
    :catch_34
    move-exception v0

    move v0, v2

    goto :goto_22
.end method

.method private static name(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 217
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 218
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v1, :cond_27

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 219
    :cond_27
    return-object v0
.end method

.method public static policeMissile(Lfr/testudo/spacecorsair/business/Element;F)Z
    .registers 10

    .prologue
    const/4 v5, 0x0

    const/4 v0, 0x0

    .line 148
    :try_start_2
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 149
    if-eqz p0, :cond_12

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_12

    if-eqz v1, :cond_12

    iget-boolean v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-eqz v2, :cond_13

    .line 172
    :cond_12
    :goto_12
    return v0

    .line 150
    :cond_13
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 151
    if-eqz v2, :cond_12

    .line 152
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModMissile;->spec(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    move-result-object v3

    .line 153
    if-eqz v3, :cond_12

    .line 154
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newMissile()Lfr/testudo/spacecorsair/business/projectiles/Missile;

    move-result-object v4

    invoke-virtual {v4, v3, p0, v1}, Lfr/testudo/spacecorsair/business/projectiles/Missile;->initWithSpecs(Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/projectiles/Missile;

    move-result-object v1

    .line 155
    if-eqz v1, :cond_12

    .line 156
    cmpl-float v3, p1, v5

    if-lez v3, :cond_31

    iput p1, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->damage:F

    .line 157
    :cond_31
    iget v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->alumedMaxTurnFactor:F

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v3, v4

    iput v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->alumedMaxTurnFactor:F

    .line 158
    iget v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->pouseeForce:F

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v3, v4

    iput v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->pouseeForce:F

    .line 159
    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 160
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMissile;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v6, 0x0

    const/high16 v7, -0x3db80000    # -50.0f

    invoke-virtual {v3, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 161
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMissile;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 162
    iget-object v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMissile;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 163
    iget-object v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v6, 0x0

    const v7, -0x3fcccccd    # -2.8f

    invoke-virtual {v3, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 164
    iget-object v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 165
    iget-object v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 166
    const/16 v3, 0x4b0

    iput v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->timeAllume:I

    .line 167
    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iput v3, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->spin:F

    .line 168
    iget-object v2, v2, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModMissile;->logOn()Z

    move-result v2

    if-eqz v2, :cond_b5

    const-string v2, "CorsairMod"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "misslog police fast missile from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModMissile;->name(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " dmg="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;->damage:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_b5} :catch_b8

    .line 170
    :cond_b5
    const/4 v0, 0x1

    goto/16 :goto_12

    .line 171
    :catch_b8
    move-exception v1

    goto/16 :goto_12
.end method

.method private static spec(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;
    .registers 3

    .prologue
    .line 177
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v0, :cond_10

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    if-eqz v0, :cond_10

    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->missileSpec:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    .line 182
    :cond_f
    :goto_f
    return-object v0

    .line 178
    :cond_10
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->level:I

    .line 179
    const/4 v1, 0x6

    if-gt v0, v1, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpecBuilder;->defensorMissileSpec1a6:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    .line 181
    :goto_17
    if-nez v0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpecBuilder;->defensorMissileSpec6a10:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    goto :goto_f

    .line 180
    :cond_1c
    const/16 v1, 0xa

    if-gt v0, v1, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpecBuilder;->defensorMissileSpec6a10:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    goto :goto_17

    :cond_23
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpecBuilder;->defensorMissileSpec11a15:Lfr/testudo/spacecorsair/business/loot/stuff/missile/MissileSpec;

    goto :goto_17
.end method

.method public static track(Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 5

    .prologue
    .line 127
    :try_start_0
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModMissile;->on:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->isAntiMissile:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sendAndForget:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_13

    .line 137
    :cond_12
    :goto_12
    return-void

    .line 128
    :cond_13
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 129
    if-eqz v0, :cond_1b

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_12

    .line 130
    :cond_1b
    if-nez v0, :cond_2e

    sget-wide v0, Lfr/testudo/spacecorsair/mod/Mod;->frameCounter:J

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x7

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_12

    .line 131
    :cond_2e
    const-wide/16 v0, 0x1388

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModMissile;->fetch(Lfr/testudo/spacecorsair/business/Element;J)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 132
    iput-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 133
    if-eqz v0, :cond_12

    invoke-virtual {v0, p0}, Lfr/testudo/spacecorsair/business/Element;->onMissileLockedOnMe(Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3b} :catch_3c

    goto :goto_12

    .line 134
    :catch_3c
    move-exception v0

    goto :goto_12
.end method
