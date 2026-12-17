.class public final Lfr/testudo/spacecorsair/mod/ModResolute;
.super Ljava/lang/Object;
.source "ModResolute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModResolute$St;
    }
.end annotation


# static fields
.field static final ART:Ljava/lang/String; = "secret_spartan"

.field static final BIG_CUT:F = 0.5f

.field static final CD:I = 0x3

.field static final CD_MS:J = 0x4e20L

.field static final DR:F = 0.15f

.field static final ENGAGED_MS:J = 0xfa0L

.field static final FIRE:I = 0x2

.field static final FIRE_MS:J = 0x1388L

.field static final M0:F = 1.0f

.field static final M1:F = 1.5f

.field static final M2:F = 2.0f

.field static final M3:F = 3.0f

.field static final N:I = 0x6

.field static final ORBIT_S:F = 24.0f

.field static final OWN_CLASS:I = 0x3

.field static final P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

.field private static final POL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModResolute$St;",
            ">;"
        }
    .end annotation
.end field

.field static final POLICE_CAP:F = 0.4f

.field static final POLICE_CD_MS:J = 0x9c40L

.field static final POLICE_DR:F = 0.7f

.field static final RADIUS:F = 0.62f

.field static final READY:I = 0x0

.field private static final SHOTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final SOAK:I = 0x1

.field static final SOAK_MS:J = 0x1f40L

.field static final T1:F = 0.1f

.field static final T2:F = 0.25f

.field static final T3:F = 0.5f

.field static final TRIG_HULL:F = 0.05f

.field static final TRIG_SHIELD:F = 0.2f

.field static final WINDOW_MS:J = 0xbb8L

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static cachedAt:J

.field private static cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

.field private static cachedStage:I

.field private static engaged:Lfr/testudo/spacecorsair/business/Element;

.field private static engagedAt:J

.field private static errLogs:I

.field static lanceHit:Z

.field private static logNext:J

.field private static logs:I

.field private static noTgtLogs:I

.field private static polHitNext:J

.field private static reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

.field private static testSeen:Ljava/lang/String;

.field private static tvAt:J

.field private static tvCache:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 96
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute$St;-><init>(Z)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 97
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    .line 99
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    .line 157
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    .line 470
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static alive(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 553
    if-eqz p0, :cond_f

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_f

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method static bigCut()F
    .registers 4

    .prologue
    .line 66
    const-string v0, "resolute.big_cut"

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static bigFactor(IZF)F
    .registers 5

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 144
    if-nez p1, :cond_7

    const/4 v1, 0x3

    if-le p0, v1, :cond_8

    :cond_7
    sub-float/2addr v0, p2

    :cond_8
    return v0
.end method

.method static bigFx(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 180
    :try_start_2
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_19

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_17

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    const/4 v3, 0x5

    if-lt v0, v3, :cond_17

    move v0, v1

    .line 184
    :goto_16
    return v0

    :cond_17
    move v0, v2

    .line 180
    goto :goto_16

    .line 181
    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 182
    if-eqz v0, :cond_2b

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_26} :catch_2d

    move-result v0

    if-eqz v0, :cond_2b

    :goto_29
    move v0, v1

    goto :goto_16

    :cond_2b
    move v1, v2

    goto :goto_29

    .line 183
    :catch_2d
    move-exception v0

    move v0, v2

    .line 184
    goto :goto_16
.end method

.method private static bossOrTitan(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 410
    :try_start_1
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-nez v1, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_15

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    const/4 v0, 0x1

    .line 412
    :cond_14
    :goto_14
    return v0

    .line 411
    :catch_15
    move-exception v1

    goto :goto_14
.end method

.method static built(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Ljava/lang/String;Z)V
    .registers 6

    .prologue
    .line 196
    if-nez p2, :cond_a

    :try_start_2
    const-string v0, "secret_spartan"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    :goto_f
    return-void

    .line 197
    :cond_10
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute$St;-><init>(Z)V

    .line 198
    const-string v1, "corsair_elite_s5"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->forceS5:Z

    .line 199
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resolute police built s5="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3d} :catch_3e

    goto :goto_f

    .line 201
    :catch_3e
    move-exception v0

    goto :goto_f
.end method

.method static capPlayer(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 7

    .prologue
    .line 377
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_13

    if-eqz p2, :cond_13

    :try_start_7
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_13

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 387
    :cond_13
    :goto_13
    return p1

    .line 378
    :cond_14
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->shot(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)[Ljava/lang/Object;

    move-result-object v0

    .line 379
    if-eqz v0, :cond_13

    .line 380
    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 381
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v1, :cond_13

    .line 382
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeCap()F

    move-result v3

    invoke-static {p1, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->capped(FFFF)F

    move-result v1

    .line 383
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    add-float/2addr v2, v1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    .line 384
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_39} :catch_3b

    move p1, v1

    .line 385
    goto :goto_13

    .line 386
    :catch_3b
    move-exception v0

    goto :goto_13
.end method

.method static capped(FFFF)F
    .registers 6

    .prologue
    .line 149
    const/4 v0, 0x0

    mul-float v1, p3, p2

    sub-float/2addr v1, p1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static cdMs()J
    .registers 5

    .prologue
    .line 64
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "resolute.cd_s"

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x43960000    # 300.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static clear()V
    .registers 1

    .prologue
    .line 208
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method static clsOf(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 3

    .prologue
    const/4 v0, -0x1

    .line 401
    :try_start_1
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_13

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    if-nez v1, :cond_10

    .line 405
    :cond_f
    :goto_f
    return v0

    .line 401
    :cond_10
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    goto :goto_f

    .line 402
    :cond_13
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-eqz v1, :cond_1b

    const/4 v0, 0x6

    goto :goto_f

    .line 403
    :cond_1b
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_f

    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_24} :catch_26

    move-result v0

    goto :goto_f

    .line 404
    :catch_26
    move-exception v1

    goto :goto_f
.end method

.method static dr()F
    .registers 4

    .prologue
    .line 58
    const-string v0, "resolute.dr"

    const v1, 0x3e19999a    # 0.15f

    const/4 v2, 0x0

    const v3, 0x3f666666    # 0.9f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;ZFFFF)V
    .registers 41

    .prologue
    .line 595
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    const v3, 0x3f1eb852    # 0.62f

    mul-float v13, v3, v2

    const v3, 0x3e2e147b    # 0.17f

    mul-float v26, v3, v2

    .line 596
    move-object/from16 v0, p1

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    move-wide/from16 v28, v0

    .line 597
    if-eqz p2, :cond_117

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_117

    const/4 v2, 0x1

    move/from16 v25, v2

    :goto_20
    if-eqz p2, :cond_11c

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_11c

    const/4 v2, 0x1

    move/from16 v24, v2

    :goto_2c
    if-eqz p2, :cond_121

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_121

    const/4 v2, 0x1

    move/from16 v23, v2

    .line 598
    :goto_38
    if-eqz v25, :cond_126

    const-string v2, "fx_resolute_plate_soak"

    :goto_3c
    const-string v3, "fx_core"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 599
    const-string v2, "fx_core"

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_130

    const/4 v2, 0x1

    move/from16 v19, v2

    .line 600
    :goto_4f
    const-string v2, "fx_resolute_arc_strip"

    const-string v3, "fx_beam"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 601
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_135

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v22, v2

    .line 602
    :goto_74
    if-eqz v25, :cond_e4

    .line 603
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v28

    long-to-double v4, v0

    const-wide v6, 0x4061800000000000L    # 140.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v3, v2

    .line 604
    const-string v2, "fx_glow"

    const v4, 0x402ccccd    # 2.7f

    mul-float v5, v13, v4

    const v4, 0x402ccccd    # 2.7f

    mul-float v6, v13, v4

    const/4 v7, 0x0

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f666666    # 0.9f

    const/high16 v10, 0x3f800000    # 1.0f

    const v4, 0x3df5c28f    # 0.12f

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v11

    add-float/2addr v3, v4

    const v4, 0x3e19999a    # 0.15f

    mul-float v4, v4, v22

    add-float v11, v3, v4

    const/4 v12, 0x1

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 605
    const-string v2, "fx_shock"

    const/high16 v3, 0x40100000    # 2.25f

    mul-float v5, v13, v3

    const/high16 v3, 0x40100000    # 2.25f

    mul-float v6, v13, v3

    move-wide/from16 v0, v28

    long-to-float v3, v0

    const/high16 v4, 0x41f00000    # 30.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x43b40000    # 360.0f

    rem-float v7, v3, v4

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const v10, 0x3ee66666    # 0.45f

    const v3, 0x3dcccccd    # 0.1f

    const v4, 0x3df5c28f    # 0.12f

    mul-float v4, v4, v22

    add-float v11, v3, v4

    const/4 v12, 0x1

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 607
    :cond_e4
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v27, v0

    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v30, v0

    .line 608
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModResolute;->orbit(Lfr/testudo/spacecorsair/mod/ModResolute$St;)F

    move-result v31

    .line 609
    const/4 v2, 0x0

    :goto_f3
    const/4 v3, 0x6

    if-ge v2, v3, :cond_13a

    .line 610
    mul-int/lit8 v3, v2, 0x3c

    int-to-float v3, v3

    add-float v3, v3, v31

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 611
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float/2addr v3, v13

    add-float v3, v3, p3

    aput v3, v27, v2

    .line 612
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v3, v13

    add-float v3, v3, p4

    aput v3, v30, v2

    .line 609
    add-int/lit8 v2, v2, 0x1

    goto :goto_f3

    .line 597
    :cond_117
    const/4 v2, 0x0

    move/from16 v25, v2

    goto/16 :goto_20

    :cond_11c
    const/4 v2, 0x0

    move/from16 v24, v2

    goto/16 :goto_2c

    :cond_121
    const/4 v2, 0x0

    move/from16 v23, v2

    goto/16 :goto_38

    .line 598
    :cond_126
    if-eqz v24, :cond_12c

    const-string v2, "fx_resolute_plate_fire"

    goto/16 :goto_3c

    :cond_12c
    const-string v2, "fx_resolute_plate_idle"

    goto/16 :goto_3c

    .line 599
    :cond_130
    const/4 v2, 0x0

    move/from16 v19, v2

    goto/16 :goto_4f

    .line 601
    :cond_135
    const/4 v2, 0x0

    move/from16 v22, v2

    goto/16 :goto_74

    .line 614
    :cond_13a
    if-eqz v25, :cond_19a

    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3e4ccccd    # 0.2f

    move-wide/from16 v0, v28

    long-to-double v4, v0

    const-wide v6, 0x4056800000000000L    # 90.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    move v13, v2

    .line 615
    :goto_153
    const/4 v2, 0x0

    move v14, v2

    :goto_155
    const/4 v2, 0x6

    if-ge v14, v2, :cond_1b1

    .line 616
    add-int/lit8 v2, v14, 0x1

    rem-int/lit8 v2, v2, 0x6

    .line 617
    const/high16 v3, 0x3f400000    # 0.75f

    const/high16 v4, 0x3e800000    # 0.25f

    move-wide/from16 v0, v28

    long-to-double v6, v0

    const-wide v8, 0x404b800000000000L    # 55.0

    div-double/2addr v6, v8

    int-to-double v8, v14

    const-wide v10, 0x3ffe666666666666L    # 1.9

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v4, v5

    add-float v11, v3, v4

    .line 618
    aget v3, v27, v14

    aget v4, v30, v14

    aget v5, v27, v2

    aget v6, v30, v2

    if-eqz v25, :cond_1ad

    const v2, 0x3f0ccccd    # 0.55f

    :goto_186
    mul-float v7, v26, v2

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f733333    # 0.95f

    const/high16 v10, 0x3f800000    # 1.0f

    mul-float/2addr v11, v13

    const/4 v12, 0x1

    move-object v2, v15

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 615
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_155

    .line 614
    :cond_19a
    if-eqz v24, :cond_1a1

    const v2, 0x3ee66666    # 0.45f

    move v13, v2

    goto :goto_153

    :cond_1a1
    if-eqz v23, :cond_1a8

    const v2, 0x3da3d70a    # 0.08f

    move v13, v2

    goto :goto_153

    :cond_1a8
    const v2, 0x3e3851ec    # 0.18f

    move v13, v2

    goto :goto_153

    .line 618
    :cond_1ad
    const v2, 0x3eb33333    # 0.35f

    goto :goto_186

    .line 620
    :cond_1b1
    const/4 v2, 0x0

    move/from16 v21, v2

    :goto_1b4
    const/4 v2, 0x6

    move/from16 v0, v21

    if-ge v0, v2, :cond_311

    .line 621
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->flare:[J

    aget-wide v4, v4, v21

    sub-long v4, v28, v4

    long-to-float v4, v4

    const/high16 v5, 0x435c0000    # 220.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v32

    .line 622
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->muzzle:[J

    aget-wide v4, v4, v21

    sub-long v4, v28, v4

    long-to-float v4, v4

    const/high16 v5, 0x43200000    # 160.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v33

    .line 623
    if-eqz v25, :cond_2f2

    const v2, 0x3f59999a    # 0.85f

    const v3, 0x3e19999a    # 0.15f

    move-wide/from16 v0, v28

    long-to-double v4, v0

    const-wide/high16 v6, 0x405e000000000000L    # 120.0

    div-double/2addr v4, v6

    move/from16 v0, v21

    int-to-double v6, v0

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    move v13, v2

    .line 624
    :goto_1fb
    mul-int/lit8 v2, v21, 0x3c

    int-to-float v2, v2

    add-float v2, v2, v31

    const/high16 v3, 0x42b40000    # 90.0f

    add-float v7, v2, v3

    .line 625
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v3, v3, v32

    add-float/2addr v2, v3

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, v33

    add-float/2addr v3, v2

    if-eqz v25, :cond_308

    const v2, 0x3dcccccd    # 0.1f

    mul-float v2, v2, v22

    :goto_218
    add-float/2addr v2, v3

    mul-float v5, v26, v2

    .line 627
    aget v3, v27, v21

    aget v4, v30, v21

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f4ccccd    # 0.8f

    const v10, 0x3ec28f5c    # 0.38f

    const/high16 v2, 0x3f800000    # 1.0f

    const v6, 0x3ecccccd    # 0.4f

    mul-float v6, v6, v32

    add-float/2addr v6, v13

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/4 v12, 0x1

    move-object/from16 v2, v20

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 628
    if-eqz v19, :cond_30b

    move-object/from16 v8, v20

    :goto_23e
    aget v9, v27, v21

    aget v10, v30, v21

    const v2, 0x3f19999a    # 0.6f

    mul-float v11, v5, v2

    const v2, 0x3f19999a    # 0.6f

    mul-float v12, v5, v2

    const v14, 0x3ee66666    # 0.45f

    const v15, 0x3f733333    # 0.95f

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v13

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v4, v4, v32

    add-float/2addr v3, v4

    const v4, 0x3f19999a    # 0.6f

    mul-float v4, v4, v33

    add-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v17

    const/16 v18, 0x1

    move v13, v7

    invoke-static/range {v8 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 629
    if-nez v25, :cond_27a

    const/4 v2, 0x0

    cmpl-float v2, v32, v2

    if-gtz v2, :cond_27a

    const/4 v2, 0x0

    cmpl-float v2, v33, v2

    if-lez v2, :cond_2ab

    :cond_27a
    const-string v2, "fx_glow"

    aget v3, v27, v21

    aget v4, v30, v21

    const v6, 0x3fe66666    # 1.8f

    mul-float v13, v5, v6

    const v6, 0x3fe66666    # 1.8f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f000000    # 0.5f

    const v9, 0x3f733333    # 0.95f

    const/high16 v10, 0x3f800000    # 1.0f

    const v5, 0x3e19999a    # 0.15f

    const v11, 0x3eb33333    # 0.35f

    mul-float v11, v11, v32

    add-float/2addr v5, v11

    const v11, 0x3ecccccd    # 0.4f

    mul-float v11, v11, v33

    add-float/2addr v11, v5

    if-eqz v25, :cond_30f

    const v5, 0x3df5c28f    # 0.12f

    :goto_2a5
    add-float/2addr v11, v5

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 630
    :cond_2ab
    const v2, 0x3f733333    # 0.95f

    cmpl-float v2, v32, v2

    if-lez v2, :cond_2ec

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v4

    if-gez v2, :cond_2ec

    const-string v2, "fx_core"

    aget v3, v27, v21

    sub-float v3, v3, p5

    aget v4, v30, v21

    sub-float v4, v4, p6

    const/high16 v5, -0x3d900000    # -60.0f

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    const/high16 v6, -0x3d900000    # -60.0f

    const/high16 v7, 0x42700000    # 60.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    const/high16 v7, 0x43820000    # 260.0f

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v9, 0x41d00000    # 26.0f

    const v10, 0x3f19999a    # 0.6f

    const v11, 0x3f733333    # 0.95f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 620
    :cond_2ec
    add-int/lit8 v2, v21, 0x1

    move/from16 v21, v2

    goto/16 :goto_1b4

    .line 623
    :cond_2f2
    if-eqz v24, :cond_2fa

    const v2, 0x3f733333    # 0.95f

    move v13, v2

    goto/16 :goto_1fb

    :cond_2fa
    if-eqz v23, :cond_302

    const v2, 0x3ee66666    # 0.45f

    move v13, v2

    goto/16 :goto_1fb

    :cond_302
    const v2, 0x3f333333    # 0.7f

    move v13, v2

    goto/16 :goto_1fb

    .line 625
    :cond_308
    const/4 v2, 0x0

    goto/16 :goto_218

    .line 628
    :cond_30b
    const-string v8, "fx_glow"

    goto/16 :goto_23e

    .line 629
    :cond_30f
    const/4 v5, 0x0

    goto :goto_2a5

    .line 632
    :cond_311
    return-void
.end method

.method private static emitter(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;ILfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 10

    .prologue
    .line 478
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModResolute;->orbit(Lfr/testudo/spacecorsair/mod/ModResolute$St;)F

    move-result v0

    mul-int/lit8 v1, p2, 0x3c

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 479
    const v2, 0x3f1eb852    # 0.62f

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    mul-float/2addr v2, v3

    .line 480
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v4

    invoke-virtual {p3, v3, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 481
    return-void
.end method

.method public static enemyDamage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 296
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_9

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModPrologue;->hullHit(Lfr/testudo/spacecorsair/business/Element;F)F

    move-result p1

    .line 297
    :cond_9
    invoke-static {p0, p1, p3}, Lfr/testudo/spacecorsair/mod/ModDimension;->hull(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v1

    .line 299
    :try_start_d
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_18

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    invoke-static {p0, v1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModDrones;->damage(Lfr/testudo/spacecorsair/mod/ModDrones$Drone;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v0

    .line 312
    :goto_17
    return v0

    .line 300
    :cond_18
    if-eqz p0, :cond_2a

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_2a

    cmpg-float v0, v1, v2

    if-lez v0, :cond_2a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c

    :cond_2a
    move v0, v1

    goto :goto_17

    .line 301
    :cond_2c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 302
    if-eqz v0, :cond_3c

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v2

    if-nez v2, :cond_3e

    :cond_3c
    move v0, v1

    goto :goto_17

    .line 303
    :cond_3e
    if-eqz p3, :cond_56

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-ne p3, v2, :cond_56

    const/4 v2, 0x1

    .line 304
    :goto_45
    if-eqz v2, :cond_4a

    const/4 v3, 0x0

    sput-object v3, Lfr/testudo/spacecorsair/mod/ModResolute;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 305
    :cond_4a
    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->immune(I)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 306
    if-eqz v2, :cond_58

    move v0, v1

    goto :goto_17

    .line 303
    :cond_56
    const/4 v2, 0x0

    goto :goto_45

    .line 307
    :cond_58
    invoke-static {p0, v0, v1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->soakPolice(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v0

    goto :goto_17

    .line 309
    :cond_5d
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-nez v2, :cond_65

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeWindow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FF)V
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_65} :catch_67

    :cond_65
    move v0, v1

    .line 310
    goto :goto_17

    .line 311
    :catch_67
    move-exception v0

    move v0, v1

    .line 312
    goto :goto_17
.end method

.method private static exempt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z
    .registers 3

    .prologue
    .line 212
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModResolute;->lanceHit:Z

    if-nez v0, :cond_10

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/Mine;

    if-nez v0, :cond_10

    if-eqz p1, :cond_12

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static fire(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V
    .registers 34

    .prologue
    .line 486
    const/4 v7, 0x0

    .line 487
    const/4 v6, 0x0

    .line 488
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v4, :cond_d8

    move-object/from16 v4, p0

    .line 489
    check-cast v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 490
    iget-boolean v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v5, :cond_19

    iget-object v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v5, :cond_19

    iget-object v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v5, v5

    if-nez v5, :cond_1a

    .line 550
    :cond_19
    :goto_19
    return-void

    .line 491
    :cond_1a
    iget-object v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    .line 492
    iget v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootSpeed:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v7

    .line 493
    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, v7

    iget v8, v4, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootLifeTime:I

    int-to-float v8, v8

    mul-float v10, v5, v8

    .line 494
    iget v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootDamage:I

    int-to-float v5, v5

    move-object/from16 v0, p1

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    mul-float/2addr v5, v8

    .line 495
    const/16 v8, 0x50

    iget v9, v4, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->timeBewteenShootInMilli:I

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-long v8, v8

    move-object/from16 v20, v6

    move-object/from16 v21, v4

    move-wide/from16 v22, v8

    move/from16 v24, v7

    move/from16 v25, v10

    .line 506
    :goto_48
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a9

    move-object/from16 v0, p1

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->fireMs()J

    move-result-wide v8

    const-wide/16 v10, 0x32

    sub-long/2addr v8, v10

    cmp-long v4, v6, v8

    if-lez v4, :cond_a9

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v4, :cond_115

    const-string v4, "police"

    :goto_6a
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " fire setup speed="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " range="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " dmg="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " reload="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-wide/from16 v0, v22

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 507
    :cond_a9
    const/4 v4, 0x0

    cmpg-float v4, v24, v4

    if-lez v4, :cond_19

    const/4 v4, 0x0

    cmpg-float v4, v5, v4

    if-lez v4, :cond_19

    .line 508
    const/4 v6, 0x0

    .line 509
    const/4 v4, 0x0

    .line 510
    const/4 v7, 0x0

    move/from16 v28, v7

    :goto_b8
    const/4 v7, 0x6

    move/from16 v0, v28

    if-ge v0, v7, :cond_2ed

    .line 511
    move-object/from16 v0, p1

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    aget-wide v8, v7, v28

    sub-long v8, v8, p2

    aput-wide v8, v7, v28

    .line 512
    move-object/from16 v0, p1

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    aget-wide v8, v7, v28

    const-wide/16 v10, 0x0

    cmp-long v7, v8, v10

    if-lez v7, :cond_119

    .line 510
    :goto_d3
    add-int/lit8 v7, v28, 0x1

    move/from16 v28, v7

    goto :goto_b8

    .line 497
    :cond_d8
    move-object/from16 v0, p0

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v4, :cond_19

    move-object/from16 v4, p0

    .line 498
    check-cast v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 499
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->policeFactionOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    .line 500
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    if-ltz v5, :cond_113

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    array-length v8, v8

    if-ge v5, v8, :cond_113

    :goto_ef
    aget-object v5, v6, v5

    const/4 v6, 0x0

    aget-object v6, v5, v6

    .line 501
    iget v10, v6, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->speed:F

    .line 502
    iget v11, v6, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    .line 503
    iget v5, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->bulletDamage:F

    move-object/from16 v0, p1

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    mul-float/2addr v5, v8

    .line 504
    const-wide/16 v8, 0x96

    iget-wide v12, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->milleSecBetweenShots:J

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-wide/from16 v22, v8

    move/from16 v24, v10

    move/from16 v25, v11

    goto/16 :goto_48

    .line 500
    :cond_113
    const/4 v5, 0x0

    goto :goto_ef

    .line 506
    :cond_115
    const-string v4, "player"

    goto/16 :goto_6a

    .line 513
    :cond_119
    if-nez v4, :cond_30e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v25

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModResolute;->target(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;F)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v27

    const/16 v26, 0x1

    .line 514
    :goto_127
    if-nez v27, :cond_16f

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    const-wide/16 v6, 0x78

    aput-wide v6, v4, v28

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_29f

    sget v4, Lfr/testudo/spacecorsair/mod/ModResolute;->noTgtLogs:I

    add-int/lit8 v6, v4, 0x1

    sput v6, Lfr/testudo/spacecorsair/mod/ModResolute;->noTgtLogs:I

    const/4 v6, 0x5

    if-ge v4, v6, :cond_29f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v4, :cond_16c

    const-string v4, "police"

    :goto_14d
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " no target in range "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    move/from16 v4, v26

    move-object/from16 v6, v27

    goto/16 :goto_d3

    :cond_16c
    const-string v4, "player"

    goto :goto_14d

    .line 515
    :cond_16f
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v28

    invoke-static {v0, v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModResolute;->emitter(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;ILfr/testudo/spacecorsair/engine/Vector2;)V

    .line 516
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, v27

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v4

    .line 517
    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v6, v6, v24

    div-float/2addr v4, v6

    .line 518
    move-object/from16 v0, v27

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v27

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    move-object/from16 v0, v27

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, v27

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v8, v9

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    .line 519
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v4, v7

    float-to-double v8, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v4, v6, v4

    float-to-double v6, v4

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    double-to-float v4, v6

    const/high16 v6, 0x42b40000    # 90.0f

    add-float v13, v4, v6

    .line 521
    if-eqz v21, :cond_2a5

    .line 522
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v4

    move-object/from16 v0, v21

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootLifeTime:I

    move-object/from16 v0, v21

    iget v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletA:F

    move-object/from16 v0, v21

    iget v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletR:F

    move-object/from16 v0, v21

    iget v10, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletG:F

    move-object/from16 v0, v21

    iget v11, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletB:F

    move-object/from16 v0, v21

    iget-object v12, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move-object/from16 v7, p0

    .line 523
    invoke-virtual/range {v4 .. v12}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v4

    .line 529
    :goto_1e9
    iget-object v6, v4, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 530
    iget-object v6, v4, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v7, 0x0

    move/from16 v0, v24

    neg-float v8, v0

    invoke-virtual {v6, v7, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v6

    float-to-double v8, v13

    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-virtual {v6, v8, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 531
    iput v13, v4, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->spin:F

    .line 532
    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v6, v6, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v6, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    .line 534
    if-eqz v21, :cond_2d6

    .line 535
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 536
    invoke-static {v6, v4}, Lfr/testudo/spacecorsair/mod/Mod;->addBullet(Ljava/util/List;Ljava/lang/Object;)Z

    .line 537
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v7, :cond_225

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    :cond_225
    move-object v6, v4

    .line 541
    :goto_226
    instance-of v4, v6, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v4, :cond_24c

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    const/4 v4, 0x3

    new-array v8, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v8, v4

    const/4 v4, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v8, v4

    const/4 v9, 0x2

    move-object v4, v6

    check-cast v4, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget v4, v4, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->damage:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v8, v9

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    :cond_24c
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    aput-wide v22, v4, v28

    .line 543
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->muzzle:[J

    move-object/from16 v0, p1

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    aput-wide v6, v4, v28

    .line 544
    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->shots:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p1

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->shots:I

    .line 545
    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p1

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    .line 546
    if-eqz v21, :cond_2dc

    move-object/from16 v0, v21

    iget v14, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletR:F

    :goto_276
    if-eqz v21, :cond_2e1

    move-object/from16 v0, v21

    iget v15, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletG:F

    :goto_27c
    if-eqz v21, :cond_2e6

    move-object/from16 v0, v21

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletB:F

    move/from16 v16, v0

    .line 547
    :goto_284
    const-string v6, "fx_core"

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x430c0000    # 140.0f

    const/high16 v12, 0x41a00000    # 20.0f

    const/high16 v13, 0x42b40000    # 90.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x1

    const/16 v19, 0x1

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    :cond_29f
    move/from16 v4, v26

    move-object/from16 v6, v27

    goto/16 :goto_d3

    .line 525
    :cond_2a5
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v4

    const/4 v6, 0x6

    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    move-object/from16 v0, v20

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move-object/from16 v0, v20

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    aget-object v12, v7, v12

    move-object/from16 v7, p0

    .line 526
    invoke-virtual/range {v4 .. v12}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v4

    .line 527
    const v6, 0x3f933333    # 1.15f

    mul-float v6, v6, v25

    const v7, 0x3dcccccd    # 0.1f

    mul-float v7, v7, v24

    div-float/2addr v6, v7

    float-to-long v6, v6

    iput-wide v6, v4, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    goto/16 :goto_1e9

    .line 539
    :cond_2d6
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v6, v4

    goto/16 :goto_226

    .line 546
    :cond_2dc
    move-object/from16 v0, v20

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    goto :goto_276

    :cond_2e1
    move-object/from16 v0, v20

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    goto :goto_27c

    :cond_2e6
    move-object/from16 v0, v20

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    move/from16 v16, v0

    goto :goto_284

    .line 549
    :cond_2ed
    if-eqz v4, :cond_19

    if-eqz v6, :cond_19

    if-eqz v21, :cond_308

    const-string v4, "gun_medium"

    :goto_2f5
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v5, :cond_30b

    const v5, 0x3eb33333    # 0.35f

    :goto_2fe
    const v6, 0x3faccccd    # 1.35f

    const-wide/16 v8, 0x8c

    invoke-static {v4, v5, v6, v8, v9}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_19

    :cond_308
    const-string v4, "gun_heavy"

    goto :goto_2f5

    :cond_30b
    const/high16 v5, 0x3e800000    # 0.25f

    goto :goto_2fe

    :cond_30e
    move/from16 v26, v4

    move-object/from16 v27, v6

    goto/16 :goto_127
.end method

.method static fireMs()J
    .registers 5

    .prologue
    .line 63
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "resolute.fire_s"

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static flare(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 6

    .prologue
    .line 243
    if-eqz p3, :cond_12

    :try_start_2
    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v0, :cond_12

    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {p0, p1, v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->flareFrom(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 246
    :cond_11
    :goto_11
    return-void

    .line 244
    :cond_12
    if-eqz p2, :cond_11

    if-eq p2, p1, :cond_11

    iget-object v0, p2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v0, :cond_11

    iget-object v0, p2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {p0, p1, v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->flareFrom(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;FF)V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_25} :catch_26

    goto :goto_11

    .line 245
    :catch_26
    move-exception v0

    goto :goto_11
.end method

.method private static flareFrom(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 11

    .prologue
    const/4 v0, 0x0

    .line 230
    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v1, p3, v1

    float-to-double v2, v1

    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v1, p2, v1

    float-to-double v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v4, v2

    .line 231
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->orbit(Lfr/testudo/spacecorsair/mod/ModResolute$St;)F

    move-result v5

    .line 233
    const v1, 0x4479c000    # 999.0f

    move v3, v0

    move v2, v0

    .line 234
    :goto_21
    const/4 v0, 0x6

    if-ge v3, v0, :cond_3b

    .line 235
    mul-int/lit8 v0, v3, 0x3c

    int-to-float v0, v0

    add-float/2addr v0, v5

    sub-float v0, v4, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 236
    cmpg-float v6, v0, v1

    if-gez v6, :cond_42

    move v2, v3

    .line 234
    :goto_37
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_21

    .line 238
    :cond_3b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->flare:[J

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    aput-wide v4, v0, v2

    .line 239
    return-void

    :cond_42
    move v0, v1

    goto :goto_37
.end method

.method static forget(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 2

    .prologue
    .line 206
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static hitBy(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 249
    if-eqz p1, :cond_7

    instance-of v0, p1, Lfr/testudo/spacecorsair/business/world/Mine;

    if-eqz v0, :cond_8

    .line 253
    :cond_7
    :goto_7
    return-void

    .line 250
    :cond_8
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 251
    if-nez v0, :cond_1d

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    const/4 v1, 0x1

    new-array v1, v1, [F

    aput p2, v1, v2

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 252
    :cond_1d
    aget v1, v0, v2

    add-float/2addr v1, p2

    aput v1, v0, v2

    goto :goto_7
.end method

.method static hitIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 7

    .prologue
    .line 339
    if-eqz p2, :cond_9

    if-eqz p0, :cond_9

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_a

    .line 361
    :cond_9
    :goto_9
    return p1

    .line 340
    :cond_a
    :try_start_a
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 341
    if-eqz v0, :cond_25

    iget-object v1, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, v0, :cond_25

    if-eq p0, v0, :cond_25

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_25

    sput-object p0, Lfr/testudo/spacecorsair/mod/ModResolute;->engaged:Lfr/testudo/spacecorsair/business/Element;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModResolute;->engagedAt:J

    .line 343
    :cond_25
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8c

    .line 344
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->shot(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)[Ljava/lang/Object;

    move-result-object v0

    .line 345
    if-eqz v0, :cond_8c

    .line 346
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->clsOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->bossOrTitan(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->bigCut()F

    move-result v3

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->bigFactor(IZF)F

    move-result v1

    mul-float/2addr v1, p1

    .line 347
    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v0, :cond_51

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_56

    :cond_51
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    :cond_56
    :goto_56
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_87

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_87

    .line 351
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 352
    if-eqz v0, :cond_84

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v2

    if-eqz v2, :cond_84

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModResolute;->immune(I)Z

    move-result v2

    if-eqz v2, :cond_84

    .line 353
    iget-object v2, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {p0, v0, v1, v2, p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->soakPolice(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result v0

    .line 354
    sput-object p2, Lfr/testudo/spacecorsair/mod/ModResolute;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    :goto_82
    move p1, v0

    .line 359
    goto :goto_9

    .line 356
    :cond_84
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_87} :catch_89

    :cond_87
    move v0, v1

    goto :goto_82

    .line 360
    :catch_89
    move-exception v0

    goto/16 :goto_9

    :cond_8c
    move v1, p1

    goto :goto_56
.end method

.method static immune(I)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 152
    if-eq p0, v0, :cond_6

    const/4 v1, 0x2

    if-ne p0, v1, :cond_7

    :cond_6
    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method private static log(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 748
    sget v0, Lfr/testudo/spacecorsair/mod/ModResolute;->logs:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModResolute;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_22

    const-string v0, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resolute "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    :cond_22
    return-void
.end method

.method private static logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 722
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 723
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModResolute;->logNext:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_c

    .line 743
    :cond_b
    :goto_b
    return-void

    .line 724
    :cond_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v0

    .line 725
    if-eqz v0, :cond_b

    const-string v4, "log"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 726
    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModResolute;->logNext:J

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "resolute p stage="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " phase="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " left="

    .line 728
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-wide v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " soaked="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mult="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shots="

    .line 729
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hitters="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hull="

    .line 730
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p0, :cond_14f

    move v0, v1

    :goto_93
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p0, :cond_157

    move v0, v1

    :goto_a0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shield="

    .line 731
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p0, :cond_b0

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-nez v0, :cond_15f

    :cond_b0
    move v0, v1

    :goto_b1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 732
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    .line 733
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    monitor-enter v4

    .line 734
    :try_start_bc
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_c6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_169

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 735
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 736
    const-string v2, " | pol phase="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " soaked="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " mult="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " dealt="

    .line 737
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " shots="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " life="

    .line 738
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 739
    const/4 v0, 0x0

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->logShots:I

    goto/16 :goto_c6

    .line 741
    :catchall_14c
    move-exception v0

    monitor-exit v4
    :try_end_14e
    .catchall {:try_start_bc .. :try_end_14e} :catchall_14c

    throw v0

    .line 730
    :cond_14f
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto/16 :goto_93

    :cond_157
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto/16 :goto_a0

    .line 731
    :cond_15f
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto/16 :goto_b1

    .line 741
    :cond_169
    :try_start_169
    monitor-exit v4
    :try_end_16a
    .catchall {:try_start_169 .. :try_end_16a} :catchall_14c

    .line 742
    const-string v0, "CorsairMod"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b
.end method

.method static multFor(F)F
    .registers 2

    .prologue
    .line 110
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_9

    const/high16 v0, 0x40400000    # 3.0f

    :goto_8
    return v0

    :cond_9
    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_12

    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_8

    :cond_12
    const v0, 0x3dcccccd    # 0.1f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_1c

    const/high16 v0, 0x3fc00000    # 1.5f

    goto :goto_8

    :cond_1c
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_8
.end method

.method static orbit(Lfr/testudo/spacecorsair/mod/ModResolute$St;)F
    .registers 4

    .prologue
    const/high16 v2, 0x43b40000    # 360.0f

    .line 473
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    long-to-float v0, v0

    const v1, 0x46bb8000    # 24000.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, v2

    rem-float/2addr v0, v2

    return v0
.end method

.method public static over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const/4 v2, 0x1

    const/4 v7, 0x0

    .line 637
    :try_start_2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    .line 638
    if-ltz v0, :cond_14

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_14

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v1, :cond_15

    .line 652
    :cond_14
    :goto_14
    return-void

    .line 639
    :cond_15
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 640
    if-eqz v1, :cond_14

    iget-object v3, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v3, :cond_14

    .line 641
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->testD(F)F

    move-result v1

    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    .line 642
    sget-object v6, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 643
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_30} :catch_51

    .line 645
    :try_start_30
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    const/4 v3, 0x5

    if-lt v0, v3, :cond_55

    :goto_35
    iget v3, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v4, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v0, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v5, v0, v5

    iget v0, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v6, v0, v6

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModResolute;->draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;ZFFFF)V
    :try_end_4d
    .catchall {:try_start_30 .. :try_end_4d} :catchall_57

    .line 647
    const/4 v0, 0x0

    :try_start_4e
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_50} :catch_51

    goto :goto_14

    .line 649
    :catch_51
    move-exception v0

    .line 650
    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto :goto_14

    :cond_55
    move v2, v7

    .line 645
    goto :goto_35

    .line 647
    :catchall_57
    move-exception v0

    const/4 v1, 0x0

    :try_start_59
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 648
    throw v0
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_5c} :catch_51
.end method

.method static overEnemy(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 8

    .prologue
    .line 657
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 658
    if-eqz v1, :cond_e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v0, :cond_f

    .line 665
    :cond_e
    :goto_e
    return-void

    .line 659
    :cond_f
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 660
    if-eqz v0, :cond_1f

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v2, :cond_1f

    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    .line 661
    :cond_1f
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v2

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModResolute;->draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;ZFFFF)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_31} :catch_32

    goto :goto_e

    .line 662
    :catch_32
    move-exception v0

    goto :goto_e
.end method

.method private static phase(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V
    .registers 14

    .prologue
    .line 451
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->soakMs()J

    move-result-wide v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->fireMs()J

    move-result-wide v6

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v0, :cond_3d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeCdMs()J

    move-result-wide v8

    :goto_10
    move-object v1, p1

    move-wide v2, p2

    invoke-static/range {v1 .. v9}, Lfr/testudo/spacecorsair/mod/ModResolute;->step(Lfr/testudo/spacecorsair/mod/ModResolute$St;JJJJ)I

    move-result v0

    .line 452
    const/4 v1, 0x2

    if-ne v0, v1, :cond_e7

    .line 453
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_42

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v0, v1

    :goto_25
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->multFor(F)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    .line 454
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    .line 455
    const/4 v0, 0x0

    :goto_2f
    const/4 v1, 0x6

    if-ge v0, v1, :cond_44

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    int-to-long v2, v0

    const-wide/16 v4, 0x3c

    mul-long/2addr v2, v4

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 451
    :cond_3d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->cdMs()J

    move-result-wide v8

    goto :goto_10

    .line 453
    :cond_42
    const/4 v0, 0x0

    goto :goto_25

    .line 456
    :cond_44
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    float-to-int v1, v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_da

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 457
    :goto_55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FIRE-BACK"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f59999a    # 0.85f

    const v3, 0x3eb33333    # 0.35f

    invoke-static {p0, v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 458
    const-string v0, "shield_down"

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3fcccccd    # 1.6f

    const-wide/16 v4, 0x1f4

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 459
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v0, :cond_e2

    const-string v0, "police"

    :goto_94
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fire-back soaked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " share="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_e5

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v0, v2

    :goto_ba
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 466
    :cond_d1
    :goto_d1
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d9

    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->fire(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V

    .line 467
    :cond_d9
    return-void

    .line 456
    :cond_da
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_55

    .line 459
    :cond_e2
    const-string v0, "player"

    goto :goto_94

    :cond_e5
    const/4 v0, 0x0

    goto :goto_ba

    .line 460
    :cond_e7
    const/4 v1, 0x3

    if-ne v0, v1, :cond_123

    .line 461
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v0, :cond_120

    const-string v0, "police"

    :goto_f5
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cooldown shots="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->shots:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dealtToPlayer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 462
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->shots:I

    goto :goto_d1

    .line 461
    :cond_120
    const-string v0, "player"

    goto :goto_f5

    .line 463
    :cond_123
    if-nez v0, :cond_d1

    .line 464
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v0, :cond_142

    const-string v0, "police"

    :goto_130
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ready"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    goto :goto_d1

    :cond_142
    const-string v0, "player"

    goto :goto_130
.end method

.method public static playerDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 19

    .prologue
    .line 260
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerTaken(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F

    move-result v2

    .line 262
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-lez v3, :cond_b

    if-nez p0, :cond_c

    .line 287
    :cond_b
    :goto_b
    return v2

    .line 263
    :cond_c
    :try_start_c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v4

    .line 264
    if-ltz v4, :cond_b

    .line 265
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 266
    const/4 v5, 0x5

    if-lt v4, v5, :cond_44

    const/4 v4, 0x1

    .line 267
    :goto_18
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v3, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->flare(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 268
    if-eqz v4, :cond_46

    iget v5, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModResolute;->immune(I)Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-static/range {p2 .. p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->exempt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z

    move-result v5

    if-nez v5, :cond_46

    .line 269
    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_42

    .line 270
    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    add-float/2addr v4, v2

    iput v4, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    .line 271
    move-object/from16 v0, p2

    if-eq v0, p0, :cond_42

    move-object/from16 v0, p2

    invoke-static {v3, v0, v2}, Lfr/testudo/spacecorsair/mod/ModResolute;->hitBy(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;F)V

    .line 273
    :cond_42
    const/4 v2, 0x0

    goto :goto_b

    .line 266
    :cond_44
    const/4 v4, 0x0

    goto :goto_18

    .line 275
    :cond_46
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->dr()F

    move-result v6

    sub-float/2addr v5, v6

    mul-float v14, v2, v5

    .line 276
    if-eqz v4, :cond_c6

    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-nez v4, :cond_c6

    .line 277
    iget-object v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-nez v4, :cond_c9

    const/4 v7, 0x0

    .line 278
    :goto_5a
    iget-wide v4, v3, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    sub-float v6, v14, v7

    iget v8, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->shieldCapOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v9

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->windowMs()J

    move-result-wide v10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->trigHull()F

    move-result v12

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->trigShield()F

    move-result v13

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModResolute;->window(Lfr/testudo/spacecorsair/mod/ModResolute$St;JFFFFJFF)Z

    move-result v4

    if-eqz v4, :cond_c6

    .line 279
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->soakMs()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModResolute;->start(Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V

    .line 280
    const-string v3, "EMITTERS SOAKING"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3ee66666    # 0.45f

    const v5, 0x3f733333    # 0.95f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p0, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 281
    const-string v3, "shield_up"

    const v4, 0x3f0ccccd    # 0.55f

    const/high16 v5, 0x3fa00000    # 1.25f

    const-wide/16 v6, 0x1f4

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 282
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "player soak start hull="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    :cond_c6
    move v2, v14

    .line 285
    goto/16 :goto_b

    .line 277
    :cond_c9
    const/4 v4, 0x0

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v5, v5, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v14, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F
    :try_end_d5
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_d5} :catch_d7

    move-result v7

    goto :goto_5a

    .line 286
    :catch_d7
    move-exception v3

    goto/16 :goto_b
.end method

.method static playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 9

    .prologue
    const/4 v0, -0x1

    .line 162
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 163
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v1, :cond_16

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xc8

    cmp-long v1, v4, v6

    if-gez v1, :cond_16

    sget v0, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    .line 173
    :cond_15
    :goto_15
    return v0

    .line 164
    :cond_16
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedPs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedAt:J

    const/4 v1, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    .line 165
    if-eqz p0, :cond_15

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_15

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v1, :cond_15

    .line 166
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v2

    .line 168
    if-eqz v1, :cond_51

    const-string v3, "force"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_51

    const-string v2, "s4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const/4 v1, 0x4

    :goto_4a
    sput v1, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    goto :goto_15

    :cond_4f
    const/4 v1, 0x5

    goto :goto_4a

    .line 169
    :cond_51
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    .line 170
    if-eqz v1, :cond_6a

    const-string v3, "secret_spartan"

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6a

    const/4 v1, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I

    .line 171
    :cond_6a
    sget v0, Lfr/testudo/spacecorsair/mod/ModResolute;->cachedStage:I
    :try_end_6c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6c} :catch_6d

    goto :goto_15

    .line 172
    :catch_6d
    move-exception v1

    goto :goto_15
.end method

.method static policeCap()F
    .registers 4

    .prologue
    .line 68
    const-string v0, "resolute.police_cap"

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static policeCdMs()J
    .registers 5

    .prologue
    .line 65
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "resolute.police_cd_s"

    const/high16 v2, 0x42200000    # 40.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x43960000    # 300.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static policeDr()F
    .registers 4

    .prologue
    .line 67
    const-string v0, "resolute.police_dr"

    const v1, 0x3f333333    # 0.7f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z
    .registers 4

    .prologue
    .line 189
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->forceS5:Z

    if-nez v0, :cond_b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_d

    :cond_b
    const/4 v0, 0x1

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static policeWindow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FF)V
    .registers 16

    .prologue
    .line 326
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    iget v6, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->shieldCapOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v7

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->windowMs()J

    move-result-wide v8

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->trigHull()F

    move-result v10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->trigShield()F

    move-result v11

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModResolute;->window(Lfr/testudo/spacecorsair/mod/ModResolute$St;JFFFFJFF)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 327
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->soakMs()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->start(Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V

    .line 328
    const-string v0, "EMITTERS SOAKING"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f59999a    # 0.85f

    const v3, 0x3ecccccd    # 0.4f

    invoke-static {p0, v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "police soak start life="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 331
    :cond_61
    return-void
.end method

.method private static shieldCapOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 217
    :try_start_1
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_13

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-nez v0, :cond_e

    move v0, v1

    :goto_c
    move v1, v0

    .line 225
    :cond_d
    :goto_d
    return v1

    .line 217
    :cond_e
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    goto :goto_c

    .line 218
    :cond_13
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV34;->bigShield:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;

    .line 219
    if-eqz v0, :cond_20

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cap:F

    goto :goto_d

    .line 220
    :cond_20
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    if-eqz v0, :cond_d

    .line 221
    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 222
    if-eqz v0, :cond_d

    iget v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2c} :catch_2d

    goto :goto_d

    .line 224
    :catch_2d
    move-exception v0

    goto :goto_d
.end method

.method static shieldTaken(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 368
    cmpg-float v0, p1, v0

    if-lez v0, :cond_13

    if-eqz p0, :cond_13

    :try_start_7
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_13

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 372
    :cond_13
    :goto_13
    return-void

    .line 369
    :cond_14
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    .line 370
    if-eqz v0, :cond_13

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-nez v1, :cond_13

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeWindow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FF)V
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_2c} :catch_2d

    goto :goto_13

    .line 371
    :catch_2d
    move-exception v0

    goto :goto_13
.end method

.method private static shot(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)[Ljava/lang/Object;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 392
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 393
    if-nez v0, :cond_d

    move-object v0, v2

    .line 396
    :cond_c
    :goto_c
    return-object v0

    .line 394
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 395
    iget-wide v6, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    const-wide/16 v8, 0x64

    add-long/2addr v6, v8

    cmp-long v1, v4, v6

    if-lez v1, :cond_c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->SHOTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v2

    goto :goto_c
.end method

.method static soakMs()J
    .registers 5

    .prologue
    .line 62
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "resolute.soak_s"

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static soakPolice(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 7

    .prologue
    .line 317
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 318
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    add-float/2addr v0, p2

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    .line 319
    if-eq p3, p0, :cond_f

    invoke-static {p1, p3, p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->hitBy(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;F)V

    .line 321
    :cond_f
    invoke-static {p1, p0, p3, p4}, Lfr/testudo/spacecorsair/mod/ModResolute;->flare(Lfr/testudo/spacecorsair/mod/ModResolute$St;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 322
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeDr()F

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr v0, p2

    return v0
.end method

.method static start(Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 138
    const/4 v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    iput-wide p1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 139
    const/4 v0, 0x0

    :goto_10
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    array-length v1, v1

    if-ge v0, v1, :cond_1e

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 140
    :cond_1e
    return-void
.end method

.method static step(Lfr/testudo/spacecorsair/mod/ModResolute$St;JJJJ)I
    .registers 14

    .prologue
    .line 127
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-nez v0, :cond_6

    const/4 v0, -0x1

    .line 133
    :goto_5
    return v0

    .line 128
    :cond_6
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    .line 129
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_15

    const/4 v0, -0x1

    goto :goto_5

    .line 130
    :cond_15
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_21

    const/4 v0, 0x2

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    iput-wide p5, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    const/4 v0, 0x2

    goto :goto_5

    .line 131
    :cond_21
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2d

    const/4 v0, 0x3

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    iput-wide p7, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    const/4 v0, 0x3

    goto :goto_5

    .line 132
    :cond_2d
    const/4 v0, 0x0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    .line 133
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static target(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;F)Lfr/testudo/spacecorsair/business/Element;
    .registers 14

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 558
    .line 559
    const/high16 v3, -0x40800000    # -1.0f

    .line 560
    iget-object v7, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    monitor-enter v7

    .line 561
    :try_start_7
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object v4, v6

    :cond_12
    :goto_12
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 562
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/business/Element;

    .line 563
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v9, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    cmpl-float v2, v2, p2

    if-gtz v2, :cond_12

    .line 564
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-eqz v2, :cond_4b

    instance-of v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_4b

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeCap()F

    move-result v9

    iget v10, v1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v9, v10

    cmpl-float v2, v2, v9

    if-gez v2, :cond_12

    .line 565
    :cond_4b
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v9, 0x0

    aget v2, v2, v9

    cmpl-float v2, v2, v3

    if-lez v2, :cond_12b

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    const/4 v2, 0x0

    aget v0, v0, v2

    :goto_61
    move v3, v0

    move-object v4, v1

    .line 566
    goto :goto_12

    .line 567
    :cond_64
    monitor-exit v7

    .line 568
    if-eqz v4, :cond_6b

    .line 585
    :cond_67
    :goto_67
    return-object v4

    .line 567
    :catchall_68
    move-exception v0

    monitor-exit v7
    :try_end_6a
    .catchall {:try_start_7 .. :try_end_6a} :catchall_68

    throw v0

    .line 569
    :cond_6b
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    if-nez v0, :cond_d0

    .line 570
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->engaged:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_95

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModResolute;->engagedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_95

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->engaged:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_95

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModResolute;->engaged:Lfr/testudo/spacecorsair/business/Element;

    goto :goto_67

    .line 571
    :cond_95
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v3, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v1, v5

    .line 573
    :goto_9e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_67

    .line 574
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 575
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_bd

    if-eq v0, p0, :cond_bd

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/world/Mine;

    if-nez v2, :cond_bd

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    const/4 v5, -0x1

    if-eq v2, v5, :cond_c1

    .line 573
    :cond_bd
    :goto_bd
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_9e

    .line 576
    :cond_c1
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 577
    cmpg-float v5, v2, p2

    if-gez v5, :cond_bd

    move p2, v2

    move-object v4, v0

    goto :goto_bd

    .line 581
    :cond_d0
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_ff

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 582
    :goto_d9
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_101

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    cmpg-float v1, v1, p2

    if-gtz v1, :cond_101

    instance-of v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_fc

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeCap()F

    move-result v2

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-gez v1, :cond_101

    :cond_fc
    move-object v4, v0

    goto/16 :goto_67

    :cond_ff
    move-object v0, v6

    .line 581
    goto :goto_d9

    .line 583
    :cond_101
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 584
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_128

    iget-boolean v0, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_128

    iget-object v0, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_128

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeCap()F

    move-result v1

    iget v2, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_67

    :cond_128
    move-object v4, v6

    .line 585
    goto/16 :goto_67

    :cond_12b
    move v0, v3

    move-object v1, v4

    goto/16 :goto_61
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    const v4, 0x3e99999a    # 0.3f

    const v8, 0x3d23d70a    # 0.04f

    .line 689
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v3

    .line 690
    if-eqz v3, :cond_10

    if-nez p0, :cond_11

    .line 719
    :cond_10
    :goto_10
    return-void

    .line 691
    :cond_11
    const-string v0, "god"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_27

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v0, v4

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 692
    :cond_27
    const-string v0, "pol"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 693
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v1, v2

    .line 694
    :goto_38
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_9a

    .line 695
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 696
    instance-of v5, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v5, :cond_5c

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-eqz v5, :cond_5c

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5c

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-eqz v5, :cond_60

    .line 694
    :cond_5c
    :goto_5c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_38

    .line 697
    :cond_60
    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v5

    const v6, 0x451c4000    # 2500.0f

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_5c

    .line 698
    new-instance v5, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    invoke-direct {v5, v7}, Lfr/testudo/spacecorsair/mod/ModResolute$St;-><init>(Z)V

    .line 699
    iput-boolean v7, v5, Lfr/testudo/spacecorsair/mod/ModResolute$St;->forceS5:Z

    .line 700
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v6, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 701
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "test police resolute "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    goto :goto_5c

    .line 704
    :cond_9a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 705
    const-string v4, "polhit"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_12c

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModResolute;->polHitNext:J

    cmp-long v4, v0, v4

    if-ltz v4, :cond_12c

    .line 706
    const-wide/16 v4, 0x3e8

    add-long/2addr v0, v4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModResolute;->polHitNext:J

    .line 708
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    monitor-enter v1

    :try_start_b4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v4

    monitor-exit v1
    :try_end_bf
    .catchall {:try_start_b4 .. :try_end_bf} :catchall_129

    .line 709
    array-length v1, v4

    :goto_c0
    if-ge v2, v1, :cond_12c

    aget-object v0, v4, v2

    .line 710
    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 711
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-eqz v5, :cond_126

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v5

    const v6, 0x453b8000    # 3000.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_126

    .line 712
    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 713
    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v6, v8

    const/4 v7, 0x0

    invoke-virtual {v0, v6, p0, v7}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 714
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "test polhit asked="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " took="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " phase="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 709
    :cond_126
    add-int/lit8 v2, v2, 0x1

    goto :goto_c0

    .line 708
    :catchall_129
    move-exception v0

    :try_start_12a
    monitor-exit v1
    :try_end_12b
    .catchall {:try_start_12a .. :try_end_12b} :catchall_129

    throw v0

    .line 718
    :cond_12c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->testSeen:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    sput-object v3, Lfr/testudo/spacecorsair/mod/ModResolute;->testSeen:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "test switch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    goto/16 :goto_10
.end method

.method private static testD(F)F
    .registers 3

    .prologue
    .line 683
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModResolute;->tv()Ljava/lang/String;

    move-result-object v0

    .line 684
    if-eqz v0, :cond_14

    const-string v1, "big"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/high16 v0, 0x43e60000    # 460.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :cond_14
    return p0
.end method

.method private static tex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 590
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_9

    move-result-object v0

    if-eqz v0, :cond_7

    :goto_6
    return-object p0

    :cond_7
    move-object p0, p1

    goto :goto_6

    :catch_9
    move-exception v0

    move-object p0, p1

    goto :goto_6
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 14

    .prologue
    const-wide/16 v0, 0x0

    const/4 v9, 0x5

    const/4 v8, 0x0

    .line 419
    :try_start_4
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 420
    cmp-long v2, p1, v0

    if-gez v2, :cond_c

    move-wide p1, v0

    .line 421
    :cond_c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    .line 422
    if-ltz v0, :cond_1c

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v1, :cond_1c

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v1, v1, v8

    if-gtz v1, :cond_55

    :cond_1c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-eqz v0, :cond_27

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reset()V

    .line 430
    :cond_27
    :goto_27
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e2

    if-eqz p0, :cond_e2

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_e2

    .line 432
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    monitor-enter v1
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_38} :catch_7a

    :try_start_38
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v3

    monitor-exit v1
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_a6

    .line 433
    :try_start_43
    array-length v4, v3

    const/4 v0, 0x0

    move v2, v0

    :goto_46
    if-ge v2, v4, :cond_e2

    aget-object v0, v3, v2

    .line 434
    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 435
    if-nez v0, :cond_a9

    const/4 v1, 0x0

    .line 436
    :goto_4f
    if-nez v1, :cond_b2

    .line 433
    :cond_51
    :goto_51
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_46

    .line 424
    :cond_55
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    add-long/2addr v2, p1

    iput-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    .line 425
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 426
    if-eqz v1, :cond_72

    iget-object v2, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v2, :cond_72

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->testD(F)F

    move-result v1

    iput v1, v2, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    .line 427
    :cond_72
    if-lt v0, v9, :cond_9a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    invoke-static {p0, v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->phase(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_79} :catch_7a

    goto :goto_27

    .line 445
    :catch_7a
    move-exception v0

    .line 446
    sget v1, Lfr/testudo/spacecorsair/mod/ModResolute;->errLogs:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModResolute;->errLogs:I

    if-ge v1, v9, :cond_99

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tick error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModResolute;->log(Ljava/lang/String;)V

    .line 448
    :cond_99
    :goto_99
    return-void

    .line 428
    :cond_9a
    :try_start_9a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    if-eqz v0, :cond_27

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->P:Lfr/testudo/spacecorsair/mod/ModResolute$St;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reset()V
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_9a .. :try_end_a5} :catch_7a

    goto :goto_27

    .line 432
    :catchall_a6
    move-exception v0

    :try_start_a7
    monitor-exit v1
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a6

    :try_start_a8
    throw v0

    .line 435
    :cond_a9
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;

    goto :goto_4f

    .line 437
    :cond_b2
    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v5, :cond_bc

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v5, v5, v8

    if-gtz v5, :cond_c2

    :cond_bc
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModResolute;->POL:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51

    .line 438
    :cond_c2
    iget-wide v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    add-long/2addr v6, p1

    iput-wide v6, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->clock:J

    .line 439
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v5

    .line 440
    if-eqz v5, :cond_d7

    iget-object v6, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v6, :cond_d7

    iget-object v5, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v5, v1, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    .line 441
    :cond_d7
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModResolute;->policeS5(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;)Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-static {v0, v1, p1, p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->phase(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModResolute$St;J)V

    goto/16 :goto_51

    .line 444
    :cond_e2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_e5
    .catch Ljava/lang/Throwable; {:try_start_a8 .. :try_end_e5} :catch_7a

    goto :goto_99
.end method

.method static trigHull()F
    .registers 4

    .prologue
    .line 59
    const-string v0, "resolute.trig_hull"

    const v1, 0x3d4ccccd    # 0.05f

    const v2, 0x3a83126f    # 0.001f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static trigShield()F
    .registers 4

    .prologue
    .line 60
    const-string v0, "resolute.trig_shield"

    const v1, 0x3e4ccccd    # 0.2f

    const v2, 0x3a83126f    # 0.001f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static tv()Ljava/lang/String;
    .registers 6

    .prologue
    .line 676
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 677
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModResolute;->tvAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_18

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModResolute;->tvAt:J

    const-string v0, "corsair_resolute"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->tvCache:Ljava/lang/String;

    .line 678
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModResolute;->tvCache:Ljava/lang/String;

    return-object v0
.end method

.method static window(Lfr/testudo/spacecorsair/mod/ModResolute$St;JFFFFJFF)Z
    .registers 20

    .prologue
    .line 115
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wi:I

    aput-wide p1, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wh:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wi:I

    aput p3, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->ws:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wi:I

    aput p4, v0, v1

    .line 116
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wi:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wi:I

    .line 117
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 118
    const/4 v0, 0x0

    :goto_1f
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    array-length v3, v3

    if-ge v0, v3, :cond_46

    .line 119
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    aget-wide v4, v3, v0

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_38

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    aget-wide v4, v3, v0

    sub-long v4, p1, v4

    cmp-long v3, v4, p7

    if-ltz v3, :cond_3b

    .line 118
    :cond_38
    :goto_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 120
    :cond_3b
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wh:[F

    aget v3, v3, v0

    add-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->ws:[F

    aget v3, v3, v0

    add-float/2addr v1, v3

    goto :goto_38

    .line 122
    :cond_46
    const/4 v0, 0x0

    cmpl-float v0, p5, v0

    if-lez v0, :cond_51

    mul-float v0, p9, p5

    cmpl-float v0, v2, v0

    if-gez v0, :cond_5c

    :cond_51
    const/4 v0, 0x0

    cmpl-float v0, p6, v0

    if-lez v0, :cond_5e

    mul-float v0, p10, p6

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_5e

    :cond_5c
    const/4 v0, 0x1

    :goto_5d
    return v0

    :cond_5e
    const/4 v0, 0x0

    goto :goto_5d
.end method

.method static windowMs()J
    .registers 5

    .prologue
    .line 61
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "resolute.window_s"

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method
