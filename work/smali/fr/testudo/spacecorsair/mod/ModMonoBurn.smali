.class public final Lfr/testudo/spacecorsair/mod/ModMonoBurn;
.super Ljava/lang/Object;
.source "ModMonoBurn.java"


# static fields
.field static final FAR_K:F = 1.5f

.field static final LINGER_MS:J = 0x7d0L

.field static final NEAR_K:F = 0.65f

.field static final PCT_FAR:F = 1.4f

.field static final PCT_NEAR:F = 2.55f

.field static final STACK_ADD:F = 0.25f

.field static final STACK_MAX:I = 0x3

.field static final STACK_MS:J = 0x1388L

.field static final TITAN_MULT:F = 0.15f

.field private static final burn:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static dpsAt:J

.field private static dpsCache:F

.field private static fxAt:J

.field private static final v:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    .line 41
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static embers(Lfr/testudo/spacecorsair/business/Element;[F)V
    .registers 24

    .prologue
    .line 129
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v17

    .line 130
    const/4 v2, 0x3

    const/4 v3, 0x0

    aget v3, p1, v3

    const v4, 0x459c4000    # 5000.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v18

    .line 131
    const/4 v2, 0x1

    aget v2, p1, v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_b2

    const v13, 0x3ee66666    # 0.45f

    .line 132
    :goto_1c
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_1f
    move/from16 v0, v16

    move/from16 v1, v18

    if-gt v0, v1, :cond_b7

    .line 133
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v20, v2, v4

    .line 134
    const v2, 0x3e99999a    # 0.3f

    const v3, 0x3f19999a    # 0.6f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float v2, v2, v17

    .line 135
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 136
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43d20000    # 420.0f

    const v8, 0x3eb33333    # 0.35f

    mul-float v8, v8, v17

    const v9, 0x3f666666    # 0.9f

    mul-float v9, v9, v17

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3ee66666    # 0.45f

    const v12, 0x3dcccccd    # 0.1f

    move/from16 v0, v18

    int-to-float v14, v0

    mul-float/2addr v12, v14

    add-float/2addr v11, v12

    const v12, 0x3df5c28f    # 0.12f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 137
    const-string v2, "fx_core"

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x42700000    # 60.0f

    mul-float/2addr v5, v6

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v6, v7

    const/high16 v7, 0x43960000    # 300.0f

    const v8, 0x3e19999a    # 0.15f

    mul-float v8, v8, v17

    const v9, 0x3ecccccd    # 0.4f

    mul-float v9, v9, v17

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3ecccccd    # 0.4f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 132
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto/16 :goto_1f

    .line 131
    :cond_b2
    const v13, 0x3f59999a    # 0.85f

    goto/16 :goto_1c

    .line 139
    :cond_b7
    return-void
.end method

.method static pct(FF)F
    .registers 7

    .prologue
    .line 45
    const v0, 0x3f266666    # 0.65f

    mul-float/2addr v0, p1

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, p1

    .line 46
    cmpl-float v2, p0, v1

    if-lez v2, :cond_d

    const/4 v0, 0x0

    .line 48
    :goto_c
    return v0

    .line 47
    :cond_d
    cmpg-float v2, p0, v0

    if-gtz v2, :cond_15

    const v0, 0x40233333    # 2.55f

    goto :goto_c

    .line 48
    :cond_15
    const v2, 0x3fb33333    # 1.4f

    const v3, 0x3f933333    # 1.15f

    sub-float v4, v1, p0

    mul-float/2addr v3, v4

    sub-float v0, v1, v0

    div-float v0, v3, v0

    add-float/2addr v0, v2

    goto :goto_c
.end method

.method private static radiusOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/high16 v0, 0x42200000    # 40.0f

    .line 78
    :try_start_2
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    .line 79
    if-nez v1, :cond_9

    .line 81
    :goto_8
    return v0

    .line 79
    :cond_9
    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_15

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    goto :goto_8

    .line 80
    :catch_15
    move-exception v1

    goto :goto_8
.end method

.method static stackMult(F)F
    .registers 4

    .prologue
    .line 53
    const/4 v0, 0x3

    const v1, 0x459c4000    # 5000.0f

    div-float v1, p0, v1

    float-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 54
    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3e800000    # 0.25f

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    const/high16 v12, 0x44fa0000    # 2000.0f

    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 88
    if-eqz p0, :cond_1c

    :try_start_7
    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v3, :cond_1c

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v3, v3, v2

    if-lez v3, :cond_1c

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v3, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->earnedStage(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v3

    const/4 v4, 0x5

    if-eq v3, v4, :cond_22

    .line 89
    :cond_1c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 125
    :cond_21
    :goto_21
    return-void

    .line 92
    :cond_22
    const-wide/16 v4, 0x0

    cmp-long v3, p1, v4

    if-lez v3, :cond_21

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 94
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v8

    invoke-static {p0, v6, v7}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->turretDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)F

    move-result v9

    .line 95
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->fxAt:J

    sub-long v4, v6, v4

    const-wide/16 v10, 0x8c

    cmp-long v3, v4, v10

    if-gtz v3, :cond_44

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->fxAt:J

    cmp-long v3, v6, v4

    if-gez v3, :cond_69

    :cond_44
    move v5, v0

    .line 96
    :goto_45
    if-eqz v5, :cond_49

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->fxAt:J

    .line 98
    :cond_49
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_53
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    const/4 v4, 0x1

    aget v6, v0, v4

    long-to-float v7, p1

    add-float/2addr v6, v7

    aput v6, v0, v4

    goto :goto_53

    .line 122
    :catch_67
    move-exception v0

    goto :goto_21

    :cond_69
    move v5, v1

    .line 95
    goto :goto_45

    .line 99
    :cond_6b
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v4, v1

    .line 100
    :goto_74
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_f8

    .line 101
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 102
    if-eqz v0, :cond_96

    if-eq v0, p0, :cond_96

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_96

    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v1, v1, v2

    if-lez v1, :cond_96

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_96

    instance-of v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v1, :cond_9a

    .line 100
    :cond_96
    :goto_96
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_74

    .line 103
    :cond_9a
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_96

    .line 104
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    sub-float/2addr v1, v3

    .line 105
    invoke-static {v1, v8}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->pct(FF)F

    move-result v7

    .line 106
    cmpg-float v1, v7, v2

    if-lez v1, :cond_96

    .line 107
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 108
    if-nez v1, :cond_c8

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    const/4 v1, 0x3

    new-array v1, v1, [F

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c8
    move-object v3, v1

    .line 109
    const/4 v10, 0x0

    const/4 v1, 0x1

    aget v1, v3, v1

    cmpl-float v1, v1, v12

    if-lez v1, :cond_ef

    move v1, v2

    :goto_d2
    aput v1, v3, v10

    .line 110
    const/4 v1, 0x1

    const/4 v10, 0x0

    aput v10, v3, v1

    .line 111
    const/4 v1, 0x2

    mul-float/2addr v7, v9

    const/4 v10, 0x0

    aget v10, v3, v10

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->stackMult(F)F

    move-result v10

    mul-float/2addr v7, v10

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->titanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_f5

    const v0, 0x3e19999a    # 0.15f

    :goto_eb
    mul-float/2addr v0, v7

    aput v0, v3, v1

    goto :goto_96

    .line 109
    :cond_ef
    const/4 v1, 0x0

    aget v1, v3, v1

    long-to-float v11, p1

    add-float/2addr v1, v11

    goto :goto_d2

    .line 111
    :cond_f5
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_eb

    .line 113
    :cond_f8
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->burn:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_102
    :goto_102
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 114
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 115
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/business/Element;

    .line 116
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 117
    if-eqz v1, :cond_12d

    iget-boolean v4, v1, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_12d

    iget v4, v1, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v4, v4, v2

    if-lez v4, :cond_12d

    const/4 v4, 0x1

    aget v4, v0, v4

    cmpl-float v4, v4, v12

    if-lez v4, :cond_131

    :cond_12d
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_102

    .line 118
    :cond_131
    const/4 v4, 0x2

    aget v4, v0, v4

    long-to-float v6, p1

    mul-float/2addr v4, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v4, v6

    .line 119
    cmpl-float v6, v4, v2

    if-lez v6, :cond_141

    const/4 v6, 0x1

    invoke-static {v1, p0, v4, v6}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    .line 120
    :cond_141
    if-eqz v5, :cond_102

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->embers(Lfr/testudo/spacecorsair/business/Element;[F)V
    :try_end_146
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_146} :catch_67

    goto :goto_102
.end method

.method static titanClass(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 59
    :try_start_1
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->isPoliceTitan(Ljava/lang/Object;)Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    const/4 v0, 0x1

    .line 61
    :cond_e
    :goto_e
    return v0

    .line 60
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method private static turretDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)F
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 66
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->dpsAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x3e8

    cmp-long v0, v2, v4

    if-gtz v0, :cond_11

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->dpsAt:J

    cmp-long v0, p1, v2

    if-gez v0, :cond_25

    .line 67
    :cond_11
    sput-wide p1, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->dpsAt:J

    .line 69
    :try_start_13
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFitting;->fittedDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_16} :catch_28

    move-result v0

    .line 70
    :goto_17
    cmpl-float v2, v0, v1

    if-gtz v2, :cond_1f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v0

    .line 71
    :cond_1f
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->dpsCache:F

    .line 73
    :cond_25
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonoBurn;->dpsCache:F

    return v0

    .line 69
    :catch_28
    move-exception v0

    move v0, v1

    goto :goto_17
.end method
