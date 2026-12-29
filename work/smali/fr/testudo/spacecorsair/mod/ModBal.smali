.class public final Lfr/testudo/spacecorsair/mod/ModBal;
.super Ljava/lang/Object;
.source "ModBal.java"


# static fields
.field static final POLICE_GAP:F = 500.0f

.field private static final VMAX:F = 3.0f

.field private static off:Z

.field private static poll:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static holdRange(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    .line 77
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModBal;->refresh()V

    .line 78
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModBal;->off:Z

    if-nez v0, :cond_d

    if-eqz p1, :cond_d

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v0, :cond_e

    .line 118
    :cond_d
    :goto_d
    return-void

    .line 79
    :cond_e
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 80
    const/4 v0, 0x0

    .line 81
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_32

    .line 82
    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModCapitals;->indexOf(Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;)I

    move-result v1

    .line 83
    if-ltz v1, :cond_3c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    aget-object v2, v2, v1

    array-length v3, v2

    const/4 v1, 0x0

    :goto_25
    if-ge v1, v3, :cond_3c

    aget-object v4, v2, v1

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 85
    :cond_32
    const-string v2, "reaver"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cf

    const/high16 v0, 0x45160000    # 2400.0f

    .line 88
    :cond_3c
    :goto_3c
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLive;->titanHostile(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 89
    iget-object v1, p2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v3, v1, v2

    iget-object v1, p2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v4, v1, v2

    .line 90
    mul-float v1, v3, v3

    mul-float v2, v4, v4

    add-float/2addr v1, v2

    float-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 91
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v5, v1

    if-ltz v1, :cond_d

    .line 95
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v1

    const/high16 v2, 0x44160000    # 600.0f

    add-float v6, v1, v2

    .line 96
    cmpl-float v1, v5, v6

    if-lez v1, :cond_91

    .line 97
    sub-float v1, v5, v6

    const/high16 v2, 0x40000000    # 2.0f

    long-to-float v7, p3

    mul-float/2addr v2, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 98
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float v8, v3, v5

    mul-float/2addr v8, v1

    add-float/2addr v7, v8

    iput v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 99
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v8, v4, v5

    mul-float/2addr v1, v8

    add-float/2addr v1, v7

    iput v1, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 102
    :cond_91
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_e8

    const/4 v2, 0x0

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v6

    .line 110
    :goto_9b
    const/high16 v6, 0x3f800000    # 1.0f

    long-to-float v7, p3

    const/high16 v8, 0x43c80000    # 400.0f

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 112
    cmpl-float v1, v5, v1

    if-lez v1, :cond_14b

    div-float v0, v3, v5

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    div-float v0, v4, v5

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    .line 116
    :goto_b3
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v1, v4

    mul-float/2addr v1, v6

    add-float/2addr v1, v3

    iput v1, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 117
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, v6

    add-float/2addr v0, v2

    iput v0, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto/16 :goto_d

    .line 86
    :cond_cf
    const-string v2, "kretari"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dc

    const v0, 0x45228000    # 2600.0f

    goto/16 :goto_3c

    .line 87
    :cond_dc
    const-string v2, "varn"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    const/high16 v0, 0x45160000    # 2400.0f

    goto/16 :goto_3c

    .line 102
    :cond_e8
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v1, :cond_f5

    .line 103
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModBal;->policeLo(F)F

    move-result v2

    .line 104
    invoke-static {v0, v6}, Lfr/testudo/spacecorsair/mod/ModBal;->policeHi(FF)F

    move-result v1

    goto :goto_9b

    .line 106
    :cond_f5
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v1, :cond_12e

    const-string v1, "hold.police_lo"

    const v2, 0x3ecccccd    # 0.4f

    const v7, 0x3dcccccd    # 0.1f

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v1, v2, v7, v8}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    :goto_107
    mul-float v2, v0, v1

    .line 107
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v1, :cond_13c

    const-string v1, "hold.police_hi"

    const v7, 0x3f266666    # 0.65f

    const v8, 0x3dcccccd    # 0.1f

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v1, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    :goto_11b
    mul-float/2addr v1, v0

    const v7, 0x3f59999a    # 0.85f

    mul-float/2addr v6, v7

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 108
    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v1

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    goto/16 :goto_9b

    .line 106
    :cond_12e
    const-string v1, "hold.flag_lo"

    const/high16 v2, 0x3f000000    # 0.5f

    const v7, 0x3dcccccd    # 0.1f

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v1, v2, v7, v8}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    goto :goto_107

    .line 107
    :cond_13c
    const-string v1, "hold.flag_hi"

    const v7, 0x3f4ccccd    # 0.8f

    const v8, 0x3dcccccd    # 0.1f

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v1, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    goto :goto_11b

    .line 113
    :cond_14b
    cmpg-float v1, v5, v2

    if-gez v1, :cond_15b

    neg-float v0, v3

    div-float/2addr v0, v5

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    neg-float v0, v4

    div-float/2addr v0, v5

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    goto/16 :goto_b3

    .line 114
    :cond_15b
    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_d

    .line 115
    neg-float v0, v4

    div-float/2addr v0, v5

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v0

    div-float v0, v3, v5

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v2

    goto/16 :goto_b3
.end method

.method static maxDrones(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;I)I
    .registers 3

    .prologue
    .line 38
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModBal;->refresh()V

    .line 39
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModBal;->off:Z

    if-eqz v0, :cond_8

    .line 41
    :cond_7
    :goto_7
    return p1

    .line 40
    :cond_8
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    .line 41
    if-eqz v0, :cond_7

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v0, :cond_7

    const/4 v0, 0x3

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_7
.end method

.method private static policeHi(FF)F
    .registers 6

    .prologue
    .line 59
    const-string v0, "hold.police_hi"

    const v1, 0x3f266666    # 0.65f

    const v2, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    mul-float/2addr v0, p0

    const v1, 0x443b8000    # 750.0f

    add-float/2addr v0, v1

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private static policeLo(F)F
    .registers 6

    .prologue
    .line 63
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v0

    const/high16 v1, 0x44160000    # 600.0f

    add-float/2addr v0, v1

    .line 64
    const-string v1, "hold.police_lo"

    const v2, 0x3ecccccd    # 0.4f

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v1, p0

    const v2, 0x443b8000    # 750.0f

    add-float/2addr v1, v2

    .line 65
    const/4 v2, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModBal;->policeHi(FF)F

    move-result v0

    const/high16 v3, 0x43fa0000    # 500.0f

    sub-float/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static policeNear(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)F
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 70
    if-eqz p0, :cond_7

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v1, :cond_8

    .line 72
    :cond_7
    :goto_7
    return v0

    .line 71
    :cond_8
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBal;->policeRange(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)F

    move-result v1

    .line 72
    cmpl-float v2, v1, v0

    if-lez v2, :cond_7

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModBal;->policeLo(F)F

    move-result v0

    goto :goto_7
.end method

.method private static policeRange(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)F
    .registers 6

    .prologue
    .line 52
    const/4 v0, 0x0

    .line 53
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModCapitals;->indexOf(Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;)I

    move-result v1

    .line 54
    if-ltz v1, :cond_1c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    aget-object v2, v2, v1

    array-length v3, v2

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v3, :cond_1c

    aget-object v4, v2, v1

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 55
    :cond_1c
    return v0
.end method

.method private static refresh()V
    .registers 6

    .prologue
    .line 22
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 23
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModBal;->poll:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 26
    :goto_e
    return-void

    .line 24
    :cond_f
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModBal;->poll:J

    .line 25
    const-string v0, "corsair_bal_off"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModBal;->off:Z

    goto :goto_e
.end method

.method static shotMult(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)F
    .registers 4

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 31
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModBal;->refresh()V

    .line 32
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModBal;->off:Z

    if-nez v1, :cond_f

    if-eqz p0, :cond_f

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v1, :cond_10

    .line 33
    :cond_f
    :goto_f
    return v0

    :cond_10
    const-string v1, "warden"

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_f
.end method
