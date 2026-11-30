.class public final Lfr/testudo/spacecorsair/mod/ModScars;
.super Ljava/lang/Object;
.source "ModScars.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModScars$State;
    }
.end annotation


# static fields
.field private static final ANCHORS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/display/Texture;",
            "[F>;"
        }
    .end annotation
.end field

.field static final ARC:I = 0x5

.field static final ARTY:I = 0x2

.field static final AUTO:I = 0x1

.field static final BLAST:I = 0x3

.field static final CAP:[[I

.field static final DEBRIS:I = 0x30

.field static final DISINT:I = 0x4

.field static final FACTION_FAMILY:[I

.field static final FAM_SCALE:[F

.field static final FLAK:I = 0x8

.field static final FRAME_CAP:[I

.field static final HOT_MS:[J

.field static final HOT_RGB:[[F

.field static final LANCE:I = 0x9

.field static final LASER:I = 0x6

.field static final MAXM:I = 0x10

.field static final MISSILE:I = 0x7

.field static final NFAM:I = 0xb

.field static final RAIL:I = 0x0

.field static final RESKIN_FAMILY:[I

.field static final SIZE:[F

.field static final SPINES:I = 0xa

.field static final STAMP_FRAC:F = 0.03f

.field private static final STATES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModScars$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final dCell:[I

.field private static final dCols:[I

.field private static final dLife:[J

.field private static final dRot:[F

.field private static final dRows:[I

.field private static final dSize:[F

.field private static final dSpin:[F

.field private static final dStart:[J

.field private static final dTex:[Ljava/lang/String;

.field private static final dVX:[F

.field private static final dVY:[F

.field private static final dX:[F

.field private static final dY:[F

.field private static debrisN:I

.field private static debrisNext:I

.field private static frameDrawn:I

.field private static final snapOut:[F

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tmp2:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/16 v7, 0xb

    const/4 v6, 0x4

    const/4 v5, 0x2

    const/16 v4, 0x30

    const/4 v3, 0x3

    .line 42
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_100

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->FACTION_FAMILY:[I

    .line 43
    new-array v0, v3, [I

    fill-array-data v0, :array_112

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->RESKIN_FAMILY:[I

    .line 48
    new-array v0, v5, [[I

    const/4 v1, 0x0

    new-array v2, v6, [I

    fill-array-data v2, :array_11c

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-array v2, v6, [I

    fill-array-data v2, :array_128

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->CAP:[[I

    .line 50
    new-array v0, v5, [I

    fill-array-data v0, :array_134

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->FRAME_CAP:[I

    .line 52
    new-array v0, v6, [F

    fill-array-data v0, :array_13c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->SIZE:[F

    .line 53
    new-array v0, v7, [F

    fill-array-data v0, :array_148

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->FAM_SCALE:[F

    .line 55
    new-array v0, v7, [J

    fill-array-data v0, :array_162

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    .line 56
    new-array v0, v7, [[F

    const/4 v1, 0x0

    new-array v2, v3, [F

    fill-array-data v2, :array_192

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-array v2, v3, [F

    fill-array-data v2, :array_19c

    aput-object v2, v0, v1

    new-array v1, v3, [F

    fill-array-data v1, :array_1a6

    aput-object v1, v0, v5

    new-array v1, v3, [F

    fill-array-data v1, :array_1b0

    aput-object v1, v0, v3

    new-array v1, v3, [F

    fill-array-data v1, :array_1ba

    aput-object v1, v0, v6

    const/4 v1, 0x5

    new-array v2, v3, [F

    fill-array-data v2, :array_1c4

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [F

    fill-array-data v2, :array_1ce

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [F

    fill-array-data v2, :array_1d8

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v3, [F

    fill-array-data v2, :array_1e2

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v3, [F

    fill-array-data v2, :array_1ec

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v3, [F

    fill-array-data v2, :array_1f6

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_RGB:[[F

    .line 73
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    .line 150
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 190
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    .line 358
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    .line 461
    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    .line 462
    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    .line 463
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dX:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dY:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dVX:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dVY:[F

    .line 464
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dSize:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dRot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dSpin:[F

    .line 465
    new-array v0, v4, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dStart:[J

    new-array v0, v4, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    return-void

    .line 42
    nop

    :array_100
    .array-data 4
        0x0
        0x8
        0xa
        0x4
        0x2
        0x3
        0x5
    .end array-data

    .line 43
    :array_112
    .array-data 4
        0x8
        0x9
        0xa
    .end array-data

    .line 48
    :array_11c
    .array-data 4
        0x0
        0x3
        0x6
        0xa
    .end array-data

    :array_128
    .array-data 4
        0x0
        0x5
        0xa
        0x10
    .end array-data

    .line 50
    :array_134
    .array-data 4
        0x78
        0xc8
    .end array-data

    .line 52
    :array_13c
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3e6147ae    # 0.22f
        0x3e23d70a    # 0.16f
    .end array-data

    .line 53
    :array_148
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
        0x3fa66666    # 1.3f
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3fa66666    # 1.3f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    .line 55
    :array_162
    .array-data 8
        0xbb8
        0x0
        0x5dc
        0x1f40
        0x1f40
        0x0
        0xbb8
        0x5dc
        0x0
        0xfa0
        0x7d0
    .end array-data

    .line 56
    :array_192
    .array-data 4
        0x3f800000    # 1.0f
        0x3f0ccccd    # 0.55f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_19c
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1a6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e19999a    # 0.15f
    .end array-data

    :array_1b0
    .array-data 4
        0x3f800000    # 1.0f
        0x3ee66666    # 0.45f
        0x3df5c28f    # 0.12f
    .end array-data

    :array_1ba
    .array-data 4
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
        0x3e19999a    # 0.15f
    .end array-data

    :array_1c4
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1ce
    .array-data 4
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3e800000    # 0.25f
    .end array-data

    :array_1d8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3e19999a    # 0.15f
    .end array-data

    :array_1e2
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1ec
    .array-data 4
        0x3f800000    # 1.0f
        0x3f59999a    # 0.85f
        0x3eb33333    # 0.35f
    .end array-data

    :array_1f6
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static anchors(Lfr/testudo/spacecorsair/display/Texture;)[F
    .registers 16

    .prologue
    const/4 v14, 0x7

    const/high16 v13, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    .line 362
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 363
    if-eqz v0, :cond_f

    .line 391
    :goto_e
    return-object v0

    .line 364
    :cond_f
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->interior(Lfr/testudo/spacecorsair/display/Texture;)[B

    move-result-object v7

    .line 365
    if-nez v7, :cond_17

    const/4 v0, 0x0

    goto :goto_e

    .line 366
    :cond_17
    const/16 v8, 0x20

    .line 367
    new-array v9, v14, [I

    move v6, v1

    .line 369
    :goto_1c
    if-ge v6, v14, :cond_60

    .line 370
    const/4 v3, -0x1

    .line 371
    const/4 v2, 0x0

    move v0, v1

    .line 372
    :goto_21
    array-length v4, v7

    if-ge v0, v4, :cond_56

    .line 373
    aget-byte v4, v7, v0

    const/4 v5, 0x2

    if-ge v4, v5, :cond_2c

    .line 372
    :cond_29
    :goto_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 374
    :cond_2c
    const v4, 0x4e6e6b28    # 1.0E9f

    move v5, v1

    .line 375
    :goto_30
    if-ge v5, v6, :cond_4a

    .line 376
    rem-int v10, v0, v8

    aget v11, v9, v5

    rem-int/2addr v11, v8

    sub-int/2addr v10, v11

    int-to-float v10, v10

    div-int v11, v0, v8

    aget v12, v9, v5

    div-int/2addr v12, v8

    sub-int/2addr v11, v12

    int-to-float v11, v11

    .line 377
    mul-float/2addr v10, v10

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    invoke-static {v4, v10}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 375
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 379
    :cond_4a
    if-nez v6, :cond_4f

    aget-byte v4, v7, v0

    int-to-float v4, v4

    .line 380
    :cond_4f
    cmpl-float v5, v4, v2

    if-lez v5, :cond_29

    move v2, v4

    move v3, v0

    goto :goto_29

    .line 382
    :cond_56
    if-ltz v3, :cond_60

    if-lez v6, :cond_81

    const/high16 v0, 0x40800000    # 4.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_81

    .line 385
    :cond_60
    mul-int/lit8 v0, v6, 0x2

    new-array v0, v0, [F

    .line 386
    :goto_64
    if-ge v1, v6, :cond_87

    .line 387
    mul-int/lit8 v2, v1, 0x2

    aget v3, v9, v1

    rem-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v3, v13

    int-to-float v4, v8

    div-float/2addr v3, v4

    aput v3, v0, v2

    .line 388
    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v3, v9, v1

    div-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v3, v13

    int-to-float v4, v8

    div-float/2addr v3, v4

    aput v3, v0, v2

    .line 386
    add-int/lit8 v1, v1, 0x1

    goto :goto_64

    .line 383
    :cond_81
    add-int/lit8 v0, v6, 0x1

    aput v3, v9, v6

    move v6, v0

    .line 384
    goto :goto_1c

    .line 390
    :cond_87
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e
.end method

.method private static clamp(III)I
    .registers 3

    .prologue
    .line 224
    if-ge p0, p1, :cond_3

    :goto_2
    return p1

    :cond_3
    if-le p0, p2, :cond_7

    move p1, p2

    goto :goto_2

    :cond_7
    move p1, p0

    goto :goto_2
.end method

.method static cls(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 2

    .prologue
    .line 122
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_11

    .line 123
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 124
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    .line 126
    :goto_b
    return v0

    .line 124
    :cond_c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerClass(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    goto :goto_b

    .line 126
    :cond_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    goto :goto_b
.end method

.method public static damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 99
    cmpg-float v0, p1, v4

    if-lez v0, :cond_13

    if-eqz p3, :cond_13

    if-eqz p0, :cond_13

    :try_start_9
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_13

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_14

    .line 118
    :cond_13
    :goto_13
    return-void

    .line 100
    :cond_14
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-nez v0, :cond_13

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v0, :cond_13

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isParticule:Z

    if-nez v0, :cond_13

    .line 101
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_2c

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v0, :cond_2c

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_13

    :cond_2c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 102
    invoke-static {p3, p2}, Lfr/testudo/spacecorsair/mod/ModScars;->family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    .line 103
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->make(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;

    move-result-object v1

    .line 104
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v3, v0, v2

    add-float/2addr v3, p1

    aput v3, v0, v2

    .line 105
    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    .line 106
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v6

    .line 107
    if-eqz v6, :cond_13

    .line 108
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    .line 109
    const/4 v0, 0x1

    if-lt v5, v0, :cond_13

    .line 110
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_7f

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    .line 111
    :goto_58
    iget-object v3, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    aget v4, v3, v2

    add-float/2addr v4, p1

    aput v4, v3, v2

    .line 112
    iget-object v3, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    aget v3, v3, v2

    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v0, v4

    cmpg-float v0, v3, v0

    if-ltz v0, :cond_13

    .line 113
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 114
    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScars;->stamp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModScars$State;IFFII)V
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_7c} :catch_7d

    goto :goto_13

    .line 115
    :catch_7d
    move-exception v0

    goto :goto_13

    .line 110
    :cond_7f
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_58
.end method

.method static debris(Ljava/lang/String;IIIFFFJFF)V
    .registers 18

    .prologue
    .line 470
    sget v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    .line 471
    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x30

    sput v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    .line 472
    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    const/16 v2, 0x30

    if-ge v1, v2, :cond_16

    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    .line 473
    :cond_16
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aput-object p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    aput p2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    aput p3, v1, v0

    .line 474
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dX:[F

    aput p4, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dY:[F

    aput p5, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dVX:[F

    aput p9, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dVY:[F

    aput p10, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dSize:[F

    aput p6, v1, v0

    .line 475
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dRot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    aput v2, v1, v0

    .line 476
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dSpin:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v2, v4

    double-to-float v2, v2

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v2, v3

    aput v2, v1, v0

    .line 477
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dStart:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 478
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aput-wide p7, v1, v0

    .line 479
    return-void
.end method

.method static dimH(Lfr/testudo/spacecorsair/display/Drawable;)F
    .registers 2

    .prologue
    .line 158
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 159
    :goto_8
    return v0

    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_8

    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_8
.end method

.method static dimW(Lfr/testudo/spacecorsair/display/Drawable;)F
    .registers 2

    .prologue
    .line 153
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 154
    :goto_8
    return v0

    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_8

    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto :goto_8
.end method

.method static draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Z)V
    .registers 32

    .prologue
    .line 282
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v10

    .line 283
    if-eqz v10, :cond_8

    if-nez p1, :cond_9

    .line 326
    :cond_8
    :goto_8
    return-void

    .line 284
    :cond_9
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v2, :cond_1b

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v2, :cond_1b

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_8

    :cond_1b
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 285
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v7

    .line 286
    const/4 v2, 0x1

    if-lt v7, v2, :cond_8

    .line 287
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v4

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    .line 288
    const/4 v2, 0x0

    cmpg-float v2, v4, v2

    if-lez v2, :cond_8

    const/4 v2, 0x0

    cmpg-float v2, v5, v2

    if-lez v2, :cond_8

    .line 289
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_143

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v6, v8

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 290
    :goto_57
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/Element;->a:F

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 291
    const v2, 0x3ecccccd    # 0.4f

    cmpg-float v2, v6, v2

    if-gez v2, :cond_7a

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->prefetchVariant(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;)V

    .line 292
    :cond_7a
    if-eqz p2, :cond_89

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    if-nez v2, :cond_89

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v8}, Lfr/testudo/spacecorsair/mod/ModScars;->drawStages(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFIF)V

    .line 293
    :cond_89
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 294
    if-eqz v2, :cond_8

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-eqz v3, :cond_8

    .line 295
    invoke-static {v2, v6}, Lfr/testudo/spacecorsair/mod/ModScars;->heal(Lfr/testudo/spacecorsair/mod/ModScars$State;F)V

    .line 296
    iput v6, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    .line 297
    const-string v3, "scar_atlas"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v9

    .line 298
    if-eqz v9, :cond_8

    .line 299
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    .line 300
    const/4 v3, 0x2

    if-ne v10, v3, :cond_147

    const/4 v3, 0x1

    move v7, v3

    .line 301
    :goto_af
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModScars;->FRAME_CAP:[I

    if-eqz v7, :cond_14b

    const/4 v3, 0x1

    :goto_b4
    aget v26, v10, v3

    .line 302
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v27

    .line 303
    const/4 v3, 0x0

    :goto_bb
    iget v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v3, v10, :cond_8

    sget v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    move/from16 v0, v26

    if-ge v10, v0, :cond_8

    .line 304
    sget v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    add-int/lit8 v10, v10, 0x1

    sput v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    .line 305
    move-object/from16 v0, p0

    iget-object v10, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iget-object v12, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v12, v12, v3

    const/high16 v13, 0x3f000000    # 0.5f

    sub-float/2addr v12, v13

    mul-float/2addr v12, v4

    iget-object v13, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v13, v13, v3

    const/high16 v14, 0x3f000000    # 0.5f

    sub-float/2addr v13, v14

    mul-float/2addr v13, v5

    sget-object v14, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v10, v11, v12, v13, v14}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 306
    iget-object v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v10, v10, v3

    mul-float v12, v10, v27

    .line 307
    iget-object v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v10, v10, v3

    and-int/lit16 v0, v10, 0xff

    move/from16 v28, v0

    rem-int/lit8 v13, v28, 0x8

    div-int/lit8 v23, v28, 0x8

    .line 308
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v11, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v11, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v14, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iget-object v15, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v15, v15, v3

    add-float/2addr v14, v15

    const v15, 0x3f6b851f    # 0.92f

    const v16, 0x3f666666    # 0.9f

    const v17, 0x3f6147ae    # 0.88f

    const v18, 0x3f733333    # 0.95f

    mul-float v18, v18, v8

    const/16 v19, 0x0

    int-to-float v0, v13

    move/from16 v20, v0

    const/high16 v21, 0x41000000    # 8.0f

    div-float v20, v20, v21

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v21, v0

    const/high16 v22, 0x41000000    # 8.0f

    div-float v21, v21, v22

    add-int/lit8 v13, v13, 0x1

    int-to-float v13, v13

    const/high16 v22, 0x41000000    # 8.0f

    div-float v22, v13, v22

    add-int/lit8 v13, v23, 0x1

    int-to-float v13, v13

    const/high16 v23, 0x41000000    # 8.0f

    div-float v23, v13, v23

    move v13, v12

    invoke-static/range {v9 .. v23}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 310
    if-nez v7, :cond_14e

    .line 303
    :cond_13f
    :goto_13f
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_bb

    .line 289
    :cond_143
    const/high16 v6, 0x3f800000    # 1.0f

    goto/16 :goto_57

    .line 300
    :cond_147
    const/4 v3, 0x0

    move v7, v3

    goto/16 :goto_af

    .line 301
    :cond_14b
    const/4 v3, 0x0

    goto/16 :goto_b4

    .line 311
    :cond_14e
    div-int/lit8 v10, v28, 0x3

    .line 312
    iget-object v11, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v14, v11, v3

    sub-long v14, v24, v14

    .line 313
    const-wide/16 v16, 0x0

    cmp-long v11, v14, v16

    if-ltz v11, :cond_1a1

    sget-object v11, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    aget-wide v16, v11, v10

    cmp-long v11, v14, v16

    if-gez v11, :cond_1a1

    .line 314
    const/high16 v11, 0x3f800000    # 1.0f

    long-to-float v13, v14

    sget-object v14, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    aget-wide v14, v14, v10

    long-to-float v14, v14

    div-float/2addr v13, v14

    sub-float/2addr v11, v13

    .line 315
    sget-object v13, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_RGB:[[F

    aget-object v21, v13, v10

    .line 316
    const-string v13, "fx_glow"

    sget-object v14, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v14, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v15, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v15, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v16, 0x3f0ccccd    # 0.55f

    mul-float v16, v16, v12

    const v17, 0x3f0ccccd    # 0.55f

    mul-float v17, v17, v12

    const/16 v18, 0x0

    const/16 v19, 0x0

    aget v19, v21, v19

    const/16 v20, 0x1

    aget v20, v21, v20

    const/16 v22, 0x2

    aget v21, v21, v22

    const/high16 v22, 0x3f400000    # 0.75f

    mul-float v22, v22, v11

    mul-float v11, v11, v22

    mul-float v22, v11, v8

    const/16 v23, 0x1

    invoke-static/range {v13 .. v23}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 318
    :cond_1a1
    const/4 v11, 0x5

    if-ne v10, v11, :cond_13f

    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v10, v6, v10

    if-gez v10, :cond_13f

    iget-wide v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->nextArc:J

    cmp-long v10, v24, v10

    if-lez v10, :cond_13f

    .line 319
    const-wide/16 v10, 0x190

    add-long v10, v10, v24

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v14

    const-wide v16, 0x408c200000000000L    # 900.0

    mul-double v14, v14, v16

    double-to-long v14, v14

    add-long/2addr v10, v14

    iput-wide v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->nextArc:J

    .line 320
    const-string v10, "fx_sparks_sheet"

    const/4 v11, 0x4

    const/16 v22, 0x10

    sget-object v13, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v13, v13, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v14, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v14, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v15, 0x3f0ccccd    # 0.55f

    mul-float/2addr v15, v12

    const-wide/16 v16, 0x17c

    const v18, 0x3f0ccccd    # 0.55f

    const/high16 v19, 0x3f400000    # 0.75f

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x1

    move/from16 v12, v22

    invoke-static/range {v10 .. v21}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V
    :try_end_1e4
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e4} :catch_1e6

    goto/16 :goto_13f

    .line 323
    :catch_1e6
    move-exception v2

    goto/16 :goto_8
.end method

.method private static drawDebris()V
    .registers 20

    .prologue
    .line 482
    sget v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    if-nez v0, :cond_5

    .line 498
    :cond_4
    return-void

    .line 483
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 484
    const/4 v0, 0x0

    move v15, v0

    :goto_b
    const/16 v0, 0x30

    if-ge v15, v0, :cond_4

    .line 485
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aget-object v0, v0, v15

    if-nez v0, :cond_19

    .line 484
    :cond_15
    :goto_15
    add-int/lit8 v0, v15, 0x1

    move v15, v0

    goto :goto_b

    .line 486
    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dStart:[J

    aget-wide v0, v0, v15

    sub-long v0, v16, v0

    .line 487
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_2d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aget-wide v2, v2, v15

    cmp-long v2, v0, v2

    if-ltz v2, :cond_33

    :cond_2d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v1, v0, v15

    goto :goto_15

    .line 488
    :cond_33
    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v5, v2, v3

    .line 489
    long-to-float v2, v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aget-wide v6, v3, v15

    long-to-float v3, v6

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-lez v2, :cond_e0

    const/high16 v2, 0x3f800000    # 1.0f

    long-to-float v0, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aget-wide v6, v1, v15

    long-to-float v1, v6

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v1, v3

    sub-float/2addr v0, v1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aget-wide v6, v1, v15

    long-to-float v1, v6

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v3

    div-float/2addr v0, v1

    sub-float v9, v2, v0

    .line 490
    :goto_5f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aget-object v0, v0, v15

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 491
    if-eqz v0, :cond_15

    .line 492
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    aget v1, v1, v15

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aget v2, v2, v15

    rem-int v13, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    aget v1, v1, v15

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aget v2, v2, v15

    div-int v14, v1, v2

    .line 493
    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aget v2, v2, v15

    int-to-float v2, v2

    div-float v18, v1, v2

    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    aget v2, v2, v15

    int-to-float v2, v2

    div-float v19, v1, v2

    .line 495
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dX:[F

    aget v1, v1, v15

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dVX:[F

    aget v2, v2, v15

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->dY:[F

    aget v2, v2, v15

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->dVY:[F

    aget v3, v3, v15

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->dSize:[F

    aget v3, v3, v15

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScars;->dSize:[F

    aget v4, v4, v15

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aget v6, v6, v15

    int-to-float v6, v6

    mul-float/2addr v4, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    aget v6, v6, v15

    int-to-float v6, v6

    div-float/2addr v4, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModScars;->dRot:[F

    aget v6, v6, v15

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModScars;->dSpin:[F

    aget v7, v7, v15

    mul-float/2addr v5, v7

    add-float/2addr v5, v6

    const v6, 0x3f333333    # 0.7f

    const v7, 0x3f2e147b    # 0.68f

    const v8, 0x3f28f5c3    # 0.66f

    const/4 v10, 0x0

    int-to-float v11, v13

    mul-float v11, v11, v18

    int-to-float v12, v14

    mul-float v12, v12, v19

    add-int/lit8 v13, v13, 0x1

    int-to-float v13, v13

    mul-float v13, v13, v18

    add-int/lit8 v14, v14, 0x1

    int-to-float v14, v14

    mul-float v14, v14, v19

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto/16 :goto_15

    .line 489
    :cond_e0
    const/high16 v9, 0x3f800000    # 1.0f

    goto/16 :goto_5f
.end method

.method static drawMark(FFFFIF)V
    .registers 21

    .prologue
    .line 453
    const-string v0, "scar_atlas"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 454
    if-nez v0, :cond_9

    .line 457
    :goto_8
    return-void

    .line 455
    :cond_9
    rem-int/lit8 v1, p4, 0x8

    div-int/lit8 v2, p4, 0x8

    .line 456
    const v6, 0x3f4ccccd    # 0.8f

    const v7, 0x3f47ae14    # 0.78f

    const v8, 0x3f428f5c    # 0.76f

    const v3, 0x3f733333    # 0.95f

    mul-float v9, v3, p5

    const/4 v10, 0x0

    int-to-float v3, v1

    const/high16 v4, 0x41000000    # 8.0f

    div-float v11, v3, v4

    int-to-float v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    div-float v12, v3, v4

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    const/high16 v3, 0x41000000    # 8.0f

    div-float v13, v1, v3

    add-int/lit8 v1, v2, 0x1

    int-to-float v1, v1

    const/high16 v2, 0x41000000    # 8.0f

    div-float v14, v1, v2

    move v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_8
.end method

.method private static drawStages(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFIF)V
    .registers 31

    .prologue
    .line 395
    const/high16 v2, 0x3e800000    # 0.25f

    cmpg-float v2, p4, v2

    if-gez v2, :cond_c

    const/4 v2, 0x3

    move/from16 v18, v2

    .line 396
    :goto_9
    if-nez v18, :cond_24

    .line 412
    :cond_b
    return-void

    .line 395
    :cond_c
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, p4, v2

    if-gez v2, :cond_16

    const/4 v2, 0x2

    move/from16 v18, v2

    goto :goto_9

    :cond_16
    const/high16 v2, 0x3f400000    # 0.75f

    cmpg-float v2, p4, v2

    if-gez v2, :cond_20

    const/4 v2, 0x1

    move/from16 v18, v2

    goto :goto_9

    :cond_20
    const/4 v2, 0x0

    move/from16 v18, v2

    goto :goto_9

    .line 397
    :cond_24
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->anchors(Lfr/testudo/spacecorsair/display/Texture;)[F

    move-result-object v19

    .line 398
    if-eqz v19, :cond_b

    .line 399
    move-object/from16 v0, v19

    array-length v2, v0

    div-int/lit8 v3, v2, 0x2

    const/4 v2, 0x1

    move/from16 v0, v18

    if-ne v0, v2, :cond_122

    const/4 v2, 0x2

    :goto_39
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 400
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 401
    const/high16 v4, 0x41f00000    # 30.0f

    const/4 v2, 0x3

    move/from16 v0, p5

    if-lt v0, v2, :cond_12d

    const v2, 0x3df5c28f    # 0.12f

    :goto_4b
    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 402
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 403
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_57
    move/from16 v0, v17

    move/from16 v1, v20

    if-ge v0, v1, :cond_b

    .line 404
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v4, v17, 0x2

    aget v4, v19, v4

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v4, v6

    mul-float v4, v4, p2

    mul-int/lit8 v6, v17, 0x2

    add-int/lit8 v6, v6, 0x1

    aget v6, v19, v6

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v6, v7

    mul-float v6, v6, p3

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 405
    const-string v2, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v7, v17, 0x43

    int-to-float v7, v7

    add-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v6, 0x3f59999a    # 0.85f

    mul-float v11, v6, p6

    const/4 v12, 0x0

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 406
    const/4 v2, 0x2

    move/from16 v0, v18

    if-lt v0, v2, :cond_11c

    rem-int/lit8 v2, v17, 0x2

    if-nez v2, :cond_11c

    .line 407
    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-wide/from16 v0, v22

    long-to-double v6, v0

    const-wide v8, 0x4060400000000000L    # 130.0

    div-double/2addr v6, v8

    move/from16 v0, v17

    int-to-double v8, v0

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 408
    const-string v6, "fx_crack"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x3fa66666    # 1.3f

    mul-float v9, v5, v3

    const v3, 0x3fa66666    # 1.3f

    mul-float v10, v5, v3

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v4, v17, 0x29

    int-to-float v4, v4

    add-float v11, v3, v4

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const v3, 0x3f19999a    # 0.6f

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    mul-float v15, v3, p6

    const/16 v16, 0x0

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 409
    const-string v6, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x3f666666    # 0.9f

    mul-float v9, v5, v3

    const v3, 0x3f666666    # 0.9f

    mul-float v10, v5, v3

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3ee66666    # 0.45f

    const v14, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    mul-float v15, v2, p6

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 403
    :cond_11c
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_57

    .line 399
    :cond_122
    const/4 v2, 0x2

    move/from16 v0, v18

    if-ne v0, v2, :cond_12a

    const/4 v2, 0x4

    goto/16 :goto_39

    :cond_12a
    const/4 v2, 0x7

    goto/16 :goto_39

    .line 401
    :cond_12d
    const v2, 0x3e23d70a    # 0.16f

    goto/16 :goto_4b
.end method

.method static family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I
    .registers 7

    .prologue
    const/4 v1, 0x6

    const/4 v4, 0x0

    .line 131
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    .line 146
    :cond_7
    :goto_7
    return v0

    .line 132
    :cond_8
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/16 v0, 0x9

    goto :goto_7

    .line 133
    :cond_11
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/ElectricBullet;

    if-eqz v0, :cond_17

    const/4 v0, 0x5

    goto :goto_7

    .line 134
    :cond_17
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/VortexProjectile;

    if-eqz v0, :cond_1d

    const/4 v0, 0x4

    goto :goto_7

    .line 135
    :cond_1d
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_3c

    move-object v0, p1

    .line 136
    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v0

    .line 137
    if-ltz v0, :cond_3c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->RESKIN_FAMILY:[I

    array-length v2, v2

    if-ge v0, v2, :cond_3c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_3c

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->RESKIN_FAMILY:[I

    aget v0, v1, v0

    goto :goto_7

    .line 139
    :cond_3c
    if-eqz p1, :cond_58

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_58

    .line 140
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v0

    .line 141
    aget v2, v0, v4

    if-ltz v2, :cond_58

    aget v2, v0, v4

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->FACTION_FAMILY:[I

    array-length v3, v3

    if-ge v2, v3, :cond_58

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->FACTION_FAMILY:[I

    aget v0, v0, v4

    aget v0, v1, v0

    goto :goto_7

    .line 143
    :cond_58
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v0

    .line 144
    if-ltz v0, :cond_60

    if-lt v0, v1, :cond_7

    .line 145
    :cond_60
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyLaser;

    if-nez v0, :cond_70

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-nez v0, :cond_70

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeamBullet;

    if-nez v0, :cond_70

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/AlienLaser;

    if-eqz v0, :cond_72

    :cond_70
    move v0, v1

    goto :goto_7

    .line 146
    :cond_72
    const/4 v0, 0x1

    goto :goto_7
.end method

.method static frame()V
    .registers 1

    .prologue
    .line 272
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    .line 273
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModScars;->drawDebris()V

    .line 274
    return-void
.end method

.method static heal(Lfr/testudo/spacecorsair/mod/ModScars$State;F)V
    .registers 14

    .prologue
    const/4 v1, 0x0

    .line 330
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    const v2, 0x3a83126f    # 0.001f

    add-float/2addr v0, v2

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_c

    .line 355
    :cond_b
    :goto_b
    return-void

    .line 331
    :cond_c
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    const v2, 0x3cf5c28f    # 0.03f

    div-float/2addr v0, v2

    const v2, 0x3c23d70a    # 0.01f

    sub-float/2addr v0, v2

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    .line 332
    const v2, 0x3f7eb852    # 0.995f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_25

    move v0, v1

    .line 333
    :cond_25
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-le v2, v0, :cond_b

    .line 335
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 336
    new-array v5, v4, [I

    move v2, v1

    .line 337
    :goto_2e
    if-ge v2, v4, :cond_35

    aput v2, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 338
    :cond_35
    const/4 v2, 0x1

    move v3, v2

    :goto_37
    if-ge v3, v4, :cond_5e

    .line 339
    aget v6, v5, v3

    add-int/lit8 v2, v3, -0x1

    .line 340
    :goto_3d
    if-ltz v2, :cond_56

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget v8, v5, v2

    aget-wide v8, v7, v8

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v10, v7, v6

    cmp-long v7, v8, v10

    if-gez v7, :cond_56

    add-int/lit8 v7, v2, 0x1

    aget v8, v5, v2

    aput v8, v5, v7

    add-int/lit8 v2, v2, -0x1

    goto :goto_3d

    .line 341
    :cond_56
    add-int/lit8 v2, v2, 0x1

    aput v6, v5, v2

    .line 338
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_37

    .line 343
    :cond_5e
    new-array v3, v0, [F

    new-array v4, v0, [F

    new-array v6, v0, [F

    new-array v7, v0, [F

    .line 344
    new-array v8, v0, [B

    .line 345
    new-array v9, v0, [J

    move v2, v1

    .line 346
    :goto_6b
    if-ge v2, v0, :cond_96

    .line 347
    aget v10, v5, v2

    .line 348
    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v11, v11, v10

    aput v11, v3, v2

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v11, v11, v10

    aput v11, v4, v2

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v11, v11, v10

    aput v11, v6, v2

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v11, v11, v10

    aput v11, v7, v2

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v11, v11, v10

    aput-byte v11, v8, v2

    iget-object v11, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v10, v11, v10

    aput-wide v10, v9, v2

    .line 346
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    :cond_96
    move v2, v1

    .line 350
    :goto_97
    if-ge v2, v0, :cond_c0

    .line 351
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v10, v3, v2

    aput v10, v5, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v10, v4, v2

    aput v10, v5, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v10, v6, v2

    aput v10, v5, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v10, v7, v2

    aput v10, v5, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v10, v8, v2

    aput-byte v10, v5, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v10, v9, v2

    aput-wide v10, v5, v2

    .line 350
    add-int/lit8 v2, v2, 0x1

    goto :goto_97

    .line 353
    :cond_c0
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 354
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->next:I

    goto/16 :goto_b
.end method

.method static killFamily(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 6

    .prologue
    const/4 v2, -0x1

    .line 417
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 418
    if-nez v0, :cond_c

    .line 423
    :cond_b
    :goto_b
    return v2

    .line 419
    :cond_c
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    if-ltz v1, :cond_13

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    goto :goto_b

    .line 421
    :cond_13
    const/4 v1, 0x0

    .line 422
    const/4 v3, 0x0

    :goto_15
    const/16 v4, 0xb

    if-ge v3, v4, :cond_b

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v4, v4, v3

    cmpl-float v4, v4, v1

    if-lez v4, :cond_26

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v1, v1, v3

    move v2, v3

    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_15
.end method

.method private static make(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;
    .registers 3

    .prologue
    .line 80
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 81
    if-nez v0, :cond_14

    .line 82
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModScars$State;-><init>()V

    .line 83
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_14
    return-object v0
.end method

.method static marks(Lfr/testudo/spacecorsair/business/Element;)[F
    .registers 6

    .prologue
    .line 438
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 439
    if-eqz v0, :cond_e

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-nez v1, :cond_10

    :cond_e
    const/4 v0, 0x0

    .line 448
    :goto_f
    return-object v0

    .line 440
    :cond_10
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    mul-int/lit8 v1, v1, 0x5

    new-array v2, v1, [F

    .line 441
    const/4 v1, 0x0

    :goto_17
    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v1, v3, :cond_51

    .line 442
    mul-int/lit8 v3, v1, 0x5

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 443
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 444
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x2

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 445
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x3

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 446
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x4

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v4, v4, v1

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    aput v4, v2, v3

    .line 441
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_51
    move-object v0, v2

    .line 448
    goto :goto_f
.end method

.method static onLevel()V
    .registers 2

    .prologue
    .line 90
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 91
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    .line 92
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    return-void
.end method

.method private static react(Lfr/testudo/spacecorsair/business/Element;IFFFFFI)V
    .registers 28

    .prologue
    .line 229
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float v4, p2, v4

    mul-float v4, v4, p4

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float v5, p3, v5

    mul-float v5, v5, p5

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 230
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 231
    const/4 v2, 0x2

    move/from16 v0, p7

    if-ne v0, v2, :cond_2b

    const/4 v2, 0x1

    .line 232
    :goto_27
    packed-switch p1, :pswitch_data_130

    .line 265
    :cond_2a
    :goto_2a
    return-void

    .line 231
    :cond_2b
    const/4 v2, 0x0

    goto :goto_27

    .line 235
    :pswitch_2d
    if-eqz v2, :cond_a3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x2

    .line 236
    :goto_39
    const/4 v3, 0x0

    move v14, v3

    :goto_3b
    if-ge v14, v2, :cond_ae

    .line 237
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v16, v4, v10

    .line 238
    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    add-float/2addr v3, v4

    mul-float v13, p6, v3

    .line 239
    const-string v3, "debris_sheet"

    const/4 v4, 0x4

    const/4 v5, 0x4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v18, 0x4030000000000000L    # 16.0

    mul-double v10, v10, v18

    double-to-int v6, v10

    const v9, 0x3e3851ec    # 0.18f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3df5c28f    # 0.12f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float v9, v9, p6

    const-wide/16 v10, 0x708

    move-object/from16 v0, p0

    iget-object v12, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float/2addr v12, v15

    .line 240
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v15, v0

    mul-float/2addr v15, v13

    add-float/2addr v12, v15

    move-object/from16 v0, p0

    iget-object v15, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v15, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v18, 0x42c80000    # 100.0f

    mul-float v15, v15, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v0, v0

    move/from16 v16, v0

    mul-float v13, v13, v16

    add-float/2addr v13, v15

    .line 239
    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->chunk(Ljava/lang/String;IIIFFFJFF)V

    .line 236
    add-int/lit8 v3, v14, 0x1

    move v14, v3

    goto :goto_3b

    .line 235
    :cond_a3
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    .line 242
    :cond_ae
    const-string v4, "fx_smoke_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v2, 0x3f666666    # 0.9f

    mul-float v9, p6, v2

    const-wide/16 v10, 0x44c

    const v12, 0x3eb33333    # 0.35f

    const v13, 0x3ea8f5c3    # 0.33f

    const v14, 0x3ea3d70a    # 0.32f

    const/4 v15, 0x0

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_2a

    .line 250
    :pswitch_c9
    const-string v4, "fx_sparks_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v9, p6, v2

    const-wide/16 v10, 0x17c

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f4ccccd    # 0.8f

    const v14, 0x3ee66666    # 0.45f

    const/4 v15, 0x1

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_2a

    .line 254
    :pswitch_e2
    if-eqz v2, :cond_2a

    const-string v4, "fx_sparks_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v2, 0x3ee66666    # 0.45f

    mul-float v9, p6, v2

    const-wide/16 v10, 0x258

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f000000    # 0.5f

    const v14, 0x3e4ccccd    # 0.2f

    const/4 v15, 0x1

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_2a

    .line 257
    :pswitch_fd
    const-string v4, "fx_sparks_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v2, 0x3f19999a    # 0.6f

    mul-float v9, p6, v2

    const-wide/16 v10, 0x1c2

    const v12, 0x3f0ccccd    # 0.55f

    const/high16 v13, 0x3f400000    # 0.75f

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x1

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_2a

    .line 260
    :pswitch_116
    const-string v4, "fx_smoke_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v2, 0x3f19999a    # 0.6f

    mul-float v9, p6, v2

    const-wide/16 v10, 0x384

    const v12, 0x3ee66666    # 0.45f

    const/high16 v13, 0x3f800000    # 1.0f

    const v14, 0x3eb33333    # 0.35f

    const/4 v15, 0x1

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_2a

    .line 232
    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_c9
        :pswitch_c9
        :pswitch_2d
        :pswitch_e2
        :pswitch_e2
        :pswitch_fd
        :pswitch_c9
        :pswitch_2d
        :pswitch_c9
        :pswitch_c9
        :pswitch_116
    .end packed-switch
.end method

.method static snap([BFFF[F)Z
    .registers 21

    .prologue
    .line 198
    const/16 v11, 0x20

    .line 199
    const/4 v2, 0x1

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p3

    int-to-float v4, v11

    mul-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 200
    int-to-float v2, v11

    mul-float v2, v2, p1

    float-to-int v2, v2

    const/4 v3, 0x0

    const/16 v4, 0x1f

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModScars;->clamp(III)I

    move-result v13

    int-to-float v2, v11

    mul-float v2, v2, p2

    float-to-int v2, v2

    const/4 v3, 0x0

    const/16 v4, 0x1f

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModScars;->clamp(III)I

    move-result v14

    .line 201
    const/4 v6, -0x1

    const/4 v4, 0x0

    .line 202
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 203
    const/4 v3, 0x0

    move v10, v3

    :goto_31
    if-ge v10, v11, :cond_7b

    .line 204
    const/4 v3, 0x0

    move v9, v3

    :goto_35
    if-ge v9, v11, :cond_77

    .line 205
    mul-int v3, v10, v11

    add-int/2addr v3, v9

    aget-byte v5, p0, v3

    .line 206
    if-gtz v5, :cond_42

    .line 204
    :cond_3e
    :goto_3e
    add-int/lit8 v3, v9, 0x1

    move v9, v3

    goto :goto_35

    .line 207
    :cond_42
    sub-int v3, v9, v13

    sub-int v7, v9, v13

    mul-int/2addr v3, v7

    sub-int v7, v10, v14

    sub-int v8, v10, v14

    mul-int/2addr v7, v8

    add-int/2addr v3, v7

    int-to-float v3, v3

    .line 208
    if-lt v5, v12, :cond_72

    const/4 v7, 0x1

    move v8, v7

    :goto_52
    if-lt v4, v12, :cond_75

    const/4 v7, 0x1

    .line 210
    :goto_55
    if-ltz v6, :cond_6b

    if-eqz v8, :cond_5f

    if-eqz v7, :cond_6b

    cmpg-float v15, v3, v2

    if-ltz v15, :cond_6b

    :cond_5f
    if-nez v8, :cond_3e

    if-nez v7, :cond_3e

    if-gt v5, v4, :cond_6b

    if-ne v5, v4, :cond_3e

    cmpg-float v7, v3, v2

    if-gez v7, :cond_3e

    .line 211
    :cond_6b
    mul-int v2, v10, v11

    add-int v6, v2, v9

    move v2, v3

    move v4, v5

    .line 213
    goto :goto_3e

    .line 208
    :cond_72
    const/4 v7, 0x0

    move v8, v7

    goto :goto_52

    :cond_75
    const/4 v7, 0x0

    goto :goto_55

    .line 203
    :cond_77
    add-int/lit8 v3, v10, 0x1

    move v10, v3

    goto :goto_31

    .line 217
    :cond_7b
    if-gez v6, :cond_7f

    const/4 v2, 0x0

    .line 220
    :goto_7e
    return v2

    .line 218
    :cond_7f
    const/4 v2, 0x0

    int-to-float v3, v6

    aput v3, p4, v2

    .line 219
    const/4 v2, 0x1

    if-ge v4, v12, :cond_9a

    const v3, 0x3d4ccccd    # 0.05f

    int-to-float v4, v4

    const v5, 0x3e99999a    # 0.3f

    int-to-float v6, v11

    mul-float/2addr v5, v6

    div-float/2addr v4, v5

    move/from16 v0, p3

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result p3

    :cond_9a
    aput p3, p4, v2

    .line 220
    const/4 v2, 0x1

    goto :goto_7e
.end method

.method private static stamp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModScars$State;IFFII)V
    .registers 21

    .prologue
    .line 163
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 164
    if-nez v2, :cond_7

    .line 188
    :cond_6
    :goto_6
    return-void

    .line 165
    :cond_7
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v6

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v7

    .line 166
    const/4 v3, 0x0

    cmpg-float v3, v6, v3

    if-lez v3, :cond_6

    const/4 v3, 0x0

    cmpg-float v3, v7, v3

    if-lez v3, :cond_6

    .line 167
    iget-object v2, v2, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->interior(Lfr/testudo/spacecorsair/display/Texture;)[B

    move-result-object v2

    .line 168
    if-eqz v2, :cond_6

    .line 169
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v4, p3, v4

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v5, p4, v5

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 170
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v3, v6

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScars;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float/2addr v4, v7

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    .line 171
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModScars;->SIZE:[F

    const/4 v8, 0x3

    move/from16 v0, p5

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v8

    aget v5, v5, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModScars;->FAM_SCALE:[F

    aget v8, v8, p2

    mul-float/2addr v5, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    invoke-static {v2, v3, v4, v5, v8}, Lfr/testudo/spacecorsair/mod/ModScars;->snap([BFFF[F)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 172
    const/16 v2, 0x20

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    float-to-int v3, v3

    .line 173
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    const/4 v5, 0x1

    aget v8, v4, v5

    .line 174
    rem-int v4, v3, v2

    int-to-float v4, v4

    const/high16 v5, 0x3e800000    # 0.25f

    add-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v5, v9

    add-float/2addr v4, v5

    int-to-float v5, v2

    div-float/2addr v4, v5

    .line 175
    div-int/2addr v3, v2

    int-to-float v3, v3

    const/high16 v5, 0x3e800000    # 0.25f

    add-float/2addr v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v5, v9

    add-float/2addr v3, v5

    int-to-float v2, v2

    div-float v5, v3, v2

    .line 176
    const/16 v3, 0x10

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModScars;->CAP:[[I

    const/4 v2, 0x2

    move/from16 v0, p6

    if-ne v0, v2, :cond_fc

    const/4 v2, 0x1

    :goto_9f
    aget-object v2, v9, v2

    const/4 v9, 0x3

    move/from16 v0, p5

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v9

    aget v2, v2, v9

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 177
    if-lez v3, :cond_6

    .line 179
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v2, v3, :cond_fe

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 181
    :goto_ba
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aput v4, v3, v2

    .line 182
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aput v5, v3, v2

    .line 183
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aput v8, v3, v2

    .line 184
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide v12, 0x4076800000000000L    # 360.0

    mul-double/2addr v10, v12

    double-to-float v9, v10

    aput v9, v3, v2

    .line 185
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    mul-int/lit8 v9, p2, 0x3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    mul-double/2addr v10, v12

    double-to-int v10, v10

    add-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v3, v2

    .line 186
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    aput-wide v10, v3, v2

    .line 187
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v8, v2

    move-object v2, p0

    move/from16 v3, p2

    move/from16 v9, p6

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModScars;->react(Lfr/testudo/spacecorsair/business/Element;IFFFFFI)V

    goto/16 :goto_6

    .line 176
    :cond_fc
    const/4 v2, 0x0

    goto :goto_9f

    .line 180
    :cond_fe
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->next:I

    rem-int/2addr v2, v3

    iget v9, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->next:I

    add-int/lit8 v9, v9, 0x1

    rem-int v3, v9, v3

    iput v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->next:I

    goto :goto_ba
.end method

.method static state(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;
    .registers 2

    .prologue
    .line 76
    if-nez p0, :cond_4

    const/4 v0, 0x0

    :goto_3
    return-object v0

    :cond_4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    goto :goto_3
.end method

.method static variantFor(II)I
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 428
    if-gt p1, v1, :cond_6

    .line 433
    :cond_5
    :goto_5
    return v0

    .line 429
    :cond_6
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fd3333333333333L    # 0.3

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1b

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    int-to-double v2, p1

    mul-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_5

    .line 430
    :cond_1b
    if-eqz p0, :cond_5

    const/4 v2, 0x6

    if-eq p0, v2, :cond_5

    const/16 v2, 0x9

    if-eq p0, v2, :cond_5

    .line 431
    const/4 v2, 0x7

    if-eq p0, v2, :cond_29

    if-ne p0, v6, :cond_2c

    :cond_29
    add-int/lit8 v0, p1, -0x1

    goto :goto_5

    .line 432
    :cond_2c
    if-ne p1, v6, :cond_3a

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_5

    move v0, v1

    goto :goto_5

    :cond_3a
    move v0, v1

    .line 433
    goto :goto_5
.end method
