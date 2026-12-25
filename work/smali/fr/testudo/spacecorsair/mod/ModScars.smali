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

    .line 181
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 221
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    .line 401
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    .line 508
    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    .line 509
    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    .line 510
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dX:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dY:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dVX:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dVY:[F

    .line 511
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dSize:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dRot:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dSpin:[F

    .line 512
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

    .line 405
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 406
    if-eqz v0, :cond_f

    .line 434
    :goto_e
    return-object v0

    .line 407
    :cond_f
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->interior(Lfr/testudo/spacecorsair/display/Texture;)[B

    move-result-object v7

    .line 408
    if-nez v7, :cond_17

    const/4 v0, 0x0

    goto :goto_e

    .line 409
    :cond_17
    const/16 v8, 0x20

    .line 410
    new-array v9, v14, [I

    move v6, v1

    .line 412
    :goto_1c
    if-ge v6, v14, :cond_60

    .line 413
    const/4 v3, -0x1

    .line 414
    const/4 v2, 0x0

    move v0, v1

    .line 415
    :goto_21
    array-length v4, v7

    if-ge v0, v4, :cond_56

    .line 416
    aget-byte v4, v7, v0

    const/4 v5, 0x2

    if-ge v4, v5, :cond_2c

    .line 415
    :cond_29
    :goto_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 417
    :cond_2c
    const v4, 0x4e6e6b28    # 1.0E9f

    move v5, v1

    .line 418
    :goto_30
    if-ge v5, v6, :cond_4a

    .line 419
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

    .line 420
    mul-float/2addr v10, v10

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    invoke-static {v4, v10}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 418
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 422
    :cond_4a
    if-nez v6, :cond_4f

    aget-byte v4, v7, v0

    int-to-float v4, v4

    .line 423
    :cond_4f
    cmpl-float v5, v4, v2

    if-lez v5, :cond_29

    move v2, v4

    move v3, v0

    goto :goto_29

    .line 425
    :cond_56
    if-ltz v3, :cond_60

    if-lez v6, :cond_81

    const/high16 v0, 0x40800000    # 4.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_81

    .line 428
    :cond_60
    mul-int/lit8 v0, v6, 0x2

    new-array v0, v0, [F

    .line 429
    :goto_64
    if-ge v1, v6, :cond_87

    .line 430
    mul-int/lit8 v2, v1, 0x2

    aget v3, v9, v1

    rem-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v3, v13

    int-to-float v4, v8

    div-float/2addr v3, v4

    aput v3, v0, v2

    .line 431
    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v3, v9, v1

    div-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v3, v13

    int-to-float v4, v8

    div-float/2addr v3, v4

    aput v3, v0, v2

    .line 429
    add-int/lit8 v1, v1, 0x1

    goto :goto_64

    .line 426
    :cond_81
    add-int/lit8 v0, v6, 0x1

    aput v3, v9, v6

    move v6, v0

    .line 427
    goto :goto_1c

    .line 433
    :cond_87
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->ANCHORS:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e
.end method

.method static big(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 141
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_29

    .line 142
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 143
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v2, :cond_d

    .line 148
    :cond_c
    :goto_c
    return v0

    .line 144
    :cond_d
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 145
    if-eqz v2, :cond_22

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 146
    :goto_17
    const/4 v3, 0x4

    if-eq v2, v3, :cond_20

    const/4 v3, 0x6

    if-eq v2, v3, :cond_20

    const/4 v3, 0x5

    if-ne v2, v3, :cond_c

    :cond_20
    move v0, v1

    goto :goto_c

    .line 145
    :cond_22
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v2

    goto :goto_17

    .line 148
    :cond_29
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_32

    :goto_30
    move v0, v1

    goto :goto_c

    :cond_32
    move v1, v0

    goto :goto_30
.end method

.method private static clamp(III)I
    .registers 3

    .prologue
    .line 255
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
    .line 153
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_11

    .line 154
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 155
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    .line 157
    :goto_b
    return v0

    .line 155
    :cond_c
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerClass(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v0

    goto :goto_b

    .line 157
    :cond_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    goto :goto_b
.end method

.method public static damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 101
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 102
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->guard(Lfr/testudo/spacecorsair/business/Element;F)V

    .line 104
    cmpg-float v0, p1, v4

    if-lez v0, :cond_19

    if-eqz p3, :cond_19

    if-eqz p0, :cond_19

    :try_start_f
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_19

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_1a

    .line 124
    :cond_19
    :goto_19
    return-void

    .line 105
    :cond_1a
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-nez v0, :cond_19

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isParticule:Z

    if-nez v0, :cond_19

    .line 106
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_32

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v0, :cond_32

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_19

    :cond_32
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 107
    invoke-static {p3, p2}, Lfr/testudo/spacecorsair/mod/ModScars;->family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    .line 108
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->make(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;

    move-result-object v1

    .line 109
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v3, v0, v2

    add-float/2addr v3, p1

    aput v3, v0, v2

    .line 110
    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    .line 111
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v6

    .line 112
    if-eqz v6, :cond_19

    .line 113
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    .line 114
    const/4 v0, 0x1

    if-lt v5, v0, :cond_19

    .line 115
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_8a

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    .line 116
    :goto_5e
    iget-object v3, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    aget v4, v3, v2

    add-float/2addr v4, p1

    aput v4, v3, v2

    .line 117
    iget-object v3, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, v3, v2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->hitAt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;I)V

    .line 118
    iget-object v3, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    aget v3, v3, v2

    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v0, v4

    cmpg-float v0, v3, v0

    if-ltz v0, :cond_19

    .line 119
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 120
    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScars;->stamp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModScars$State;IFFII)V
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_87} :catch_88

    goto :goto_19

    .line 121
    :catch_88
    move-exception v0

    goto :goto_19

    .line 115
    :cond_8a
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_5e
.end method

.method static debris(Ljava/lang/String;IIIFFFJFF)V
    .registers 18

    .prologue
    .line 517
    sget v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    .line 518
    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x30

    sput v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisNext:I

    .line 519
    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    const/16 v2, 0x30

    if-ge v1, v2, :cond_16

    sget v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    .line 520
    :cond_16
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aput-object p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCols:[I

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dRows:[I

    aput p2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dCell:[I

    aput p3, v1, v0

    .line 521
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

    .line 522
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dRot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    aput v2, v1, v0

    .line 523
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dSpin:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v2, v4

    double-to-float v2, v2

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v2, v3

    aput v2, v1, v0

    .line 524
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dStart:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 525
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->dLife:[J

    aput-wide p7, v1, v0

    .line 526
    return-void
.end method

.method static dimH(Lfr/testudo/spacecorsair/display/Drawable;)F
    .registers 2

    .prologue
    .line 189
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 190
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
    .line 184
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 185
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
    .line 313
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v10

    .line 314
    if-nez p1, :cond_7

    .line 363
    :cond_6
    :goto_6
    return-void

    .line 315
    :cond_7
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v2, :cond_19

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v2, :cond_19

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_6

    :cond_19
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 316
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v7

    .line 317
    const/4 v2, 0x1

    if-lt v7, v2, :cond_6

    .line 318
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_172

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 319
    :goto_43
    const v2, 0x3ecccccd    # 0.4f

    cmpg-float v2, v6, v2

    if-gez v2, :cond_57

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2, v10}, Lfr/testudo/spacecorsair/mod/ModWreck;->prefetchVariant(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;I)V

    .line 320
    :cond_57
    const v2, 0x3f7eb852    # 0.995f

    cmpl-float v2, v6, v2

    if-ltz v2, :cond_7a

    .line 321
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 322
    if-eqz v2, :cond_7a

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-gtz v3, :cond_72

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    if-ltz v3, :cond_7a

    :cond_72
    const/4 v3, 0x0

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModScars;->heal(Lfr/testudo/spacecorsair/mod/ModScars$State;F)V

    .line 324
    :cond_7a
    if-eqz v10, :cond_6

    .line 325
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v4

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    .line 326
    const/4 v2, 0x0

    cmpg-float v2, v4, v2

    if-lez v2, :cond_6

    const/4 v2, 0x0

    cmpg-float v2, v5, v2

    if-lez v2, :cond_6

    .line 327
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/Element;->a:F

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 328
    if-eqz p2, :cond_b0

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    if-nez v2, :cond_b0

    const/4 v2, 0x2

    if-ne v10, v2, :cond_176

    const/4 v9, 0x1

    :goto_a9
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModScars;->drawStages(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFIFZ)V

    :cond_b0
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v7, v8

    .line 329
    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModShipFx;->drawSeams(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFF)V

    .line 330
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 331
    if-eqz v2, :cond_6

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-eqz v3, :cond_6

    .line 332
    invoke-static {v2, v6}, Lfr/testudo/spacecorsair/mod/ModScars;->heal(Lfr/testudo/spacecorsair/mod/ModScars$State;F)V

    .line 333
    iput v6, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    .line 334
    const-string v3, "scar_atlas"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v9

    .line 335
    if-eqz v9, :cond_6

    .line 336
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    .line 337
    const/4 v3, 0x2

    if-ne v10, v3, :cond_179

    const/4 v3, 0x1

    move v7, v3

    .line 338
    :goto_de
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModScars;->FRAME_CAP:[I

    if-eqz v7, :cond_17d

    const/4 v3, 0x1

    :goto_e3
    aget v26, v10, v3

    .line 339
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v27

    .line 340
    const/4 v3, 0x0

    :goto_ea
    iget v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v3, v10, :cond_6

    sget v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    move/from16 v0, v26

    if-ge v10, v0, :cond_6

    .line 341
    sget v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    add-int/lit8 v10, v10, 0x1

    sput v10, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    .line 342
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

    .line 343
    iget-object v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v10, v10, v3

    mul-float v12, v10, v27

    .line 344
    iget-object v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v10, v10, v3

    and-int/lit16 v0, v10, 0xff

    move/from16 v28, v0

    rem-int/lit8 v13, v28, 0x8

    div-int/lit8 v23, v28, 0x8

    .line 345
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

    .line 347
    if-nez v7, :cond_180

    .line 340
    :cond_16e
    :goto_16e
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_ea

    .line 318
    :cond_172
    const/high16 v6, 0x3f800000    # 1.0f

    goto/16 :goto_43

    .line 328
    :cond_176
    const/4 v9, 0x0

    goto/16 :goto_a9

    .line 337
    :cond_179
    const/4 v3, 0x0

    move v7, v3

    goto/16 :goto_de

    .line 338
    :cond_17d
    const/4 v3, 0x0

    goto/16 :goto_e3

    .line 348
    :cond_180
    div-int/lit8 v10, v28, 0x3

    .line 349
    iget-object v11, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v14, v11, v3

    sub-long v14, v24, v14

    .line 350
    const-wide/16 v16, 0x0

    cmp-long v11, v14, v16

    if-ltz v11, :cond_1d3

    sget-object v11, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    aget-wide v16, v11, v10

    cmp-long v11, v14, v16

    if-gez v11, :cond_1d3

    .line 351
    const/high16 v11, 0x3f800000    # 1.0f

    long-to-float v13, v14

    sget-object v14, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    aget-wide v14, v14, v10

    long-to-float v14, v14

    div-float/2addr v13, v14

    sub-float/2addr v11, v13

    .line 352
    sget-object v13, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_RGB:[[F

    aget-object v21, v13, v10

    .line 353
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

    .line 355
    :cond_1d3
    const/4 v11, 0x5

    if-ne v10, v11, :cond_16e

    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v10, v6, v10

    if-gez v10, :cond_16e

    iget-wide v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->nextArc:J

    cmp-long v10, v24, v10

    if-lez v10, :cond_16e

    .line 356
    const-wide/16 v10, 0x190

    add-long v10, v10, v24

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v14

    const-wide v16, 0x408c200000000000L    # 900.0

    mul-double v14, v14, v16

    double-to-long v14, v14

    add-long/2addr v10, v14

    iput-wide v10, v2, Lfr/testudo/spacecorsair/mod/ModScars$State;->nextArc:J

    .line 357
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
    :try_end_216
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_216} :catch_218

    goto/16 :goto_16e

    .line 360
    :catch_218
    move-exception v2

    goto/16 :goto_6
.end method

.method private static drawDebris()V
    .registers 20

    .prologue
    .line 529
    sget v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    if-nez v0, :cond_5

    .line 545
    :cond_4
    return-void

    .line 530
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 531
    const/4 v0, 0x0

    move v15, v0

    :goto_b
    const/16 v0, 0x30

    if-ge v15, v0, :cond_4

    .line 532
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aget-object v0, v0, v15

    if-nez v0, :cond_19

    .line 531
    :cond_15
    :goto_15
    add-int/lit8 v0, v15, 0x1

    move v15, v0

    goto :goto_b

    .line 533
    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dStart:[J

    aget-wide v0, v0, v15

    sub-long v0, v16, v0

    .line 534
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

    .line 535
    :cond_33
    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v5, v2, v3

    .line 536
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

    .line 537
    :goto_5f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    aget-object v0, v0, v15

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 538
    if-eqz v0, :cond_15

    .line 539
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

    .line 540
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

    .line 542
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

    .line 536
    :cond_e0
    const/high16 v9, 0x3f800000    # 1.0f

    goto/16 :goto_5f
.end method

.method static drawMark(FFFFIF)V
    .registers 21

    .prologue
    .line 500
    const-string v0, "scar_atlas"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 501
    if-nez v0, :cond_9

    .line 504
    :goto_8
    return-void

    .line 502
    :cond_9
    rem-int/lit8 v1, p4, 0x8

    div-int/lit8 v2, p4, 0x8

    .line 503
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

.method private static drawStages(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFIFZ)V
    .registers 32

    .prologue
    .line 438
    const/high16 v2, 0x3e800000    # 0.25f

    cmpg-float v2, p4, v2

    if-gez v2, :cond_c

    const/4 v2, 0x3

    move/from16 v18, v2

    .line 439
    :goto_9
    if-nez v18, :cond_24

    .line 459
    :cond_b
    return-void

    .line 438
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

    .line 440
    :cond_24
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->anchors(Lfr/testudo/spacecorsair/display/Texture;)[F

    move-result-object v19

    .line 441
    if-eqz v19, :cond_b

    .line 442
    move-object/from16 v0, v19

    array-length v2, v0

    div-int/lit8 v3, v2, 0x2

    const/4 v2, 0x1

    move/from16 v0, v18

    if-ne v0, v2, :cond_13b

    const/4 v2, 0x2

    :goto_39
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 443
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->FRAME_CAP:[I

    if-eqz p7, :cond_146

    const/4 v2, 0x1

    :goto_42
    aget v2, v3, v2

    .line 444
    sget v3, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    if-ge v3, v2, :cond_b

    .line 445
    sget v2, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    add-int v2, v2, v20

    sput v2, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    .line 446
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 447
    const/high16 v4, 0x41f00000    # 30.0f

    const/4 v2, 0x3

    move/from16 v0, p5

    if-lt v0, v2, :cond_149

    const v2, 0x3df5c28f    # 0.12f

    :goto_5c
    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 448
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 449
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->burns(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v21

    .line 450
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_6c
    move/from16 v0, v17

    move/from16 v1, v20

    if-ge v0, v1, :cond_b

    .line 451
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

    .line 452
    if-eqz v21, :cond_b7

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

    .line 453
    :cond_b7
    const/4 v2, 0x2

    move/from16 v0, v18

    if-lt v0, v2, :cond_135

    rem-int/lit8 v2, v17, 0x2

    if-nez v2, :cond_135

    .line 454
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

    .line 455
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

    .line 456
    if-eqz p7, :cond_135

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

    .line 450
    :cond_135
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_6c

    .line 442
    :cond_13b
    const/4 v2, 0x2

    move/from16 v0, v18

    if-ne v0, v2, :cond_143

    const/4 v2, 0x4

    goto/16 :goto_39

    :cond_143
    const/4 v2, 0x7

    goto/16 :goto_39

    .line 443
    :cond_146
    const/4 v2, 0x0

    goto/16 :goto_42

    .line 447
    :cond_149
    const v2, 0x3e23d70a    # 0.16f

    goto/16 :goto_5c
.end method

.method static family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I
    .registers 7

    .prologue
    const/4 v1, 0x6

    const/4 v4, 0x0

    .line 162
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    .line 177
    :cond_7
    :goto_7
    return v0

    .line 163
    :cond_8
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/16 v0, 0x9

    goto :goto_7

    .line 164
    :cond_11
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/ElectricBullet;

    if-eqz v0, :cond_17

    const/4 v0, 0x5

    goto :goto_7

    .line 165
    :cond_17
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/VortexProjectile;

    if-eqz v0, :cond_1d

    const/4 v0, 0x4

    goto :goto_7

    .line 166
    :cond_1d
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_3c

    move-object v0, p1

    .line 167
    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v0

    .line 168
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

    .line 170
    :cond_3c
    if-eqz p1, :cond_58

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_58

    .line 171
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v0

    .line 172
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

    .line 174
    :cond_58
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v0

    .line 175
    if-ltz v0, :cond_60

    if-lt v0, v1, :cond_7

    .line 176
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

    .line 177
    :cond_72
    const/4 v0, 0x1

    goto :goto_7
.end method

.method static frame()V
    .registers 1

    .prologue
    .line 303
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModScars;->frameDrawn:I

    .line 304
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModScars;->drawDebris()V

    .line 305
    return-void
.end method

.method static heal(Lfr/testudo/spacecorsair/mod/ModScars$State;F)V
    .registers 16

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    .line 367
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    const v2, 0x3a83126f    # 0.001f

    add-float/2addr v0, v2

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_d

    .line 398
    :cond_c
    :goto_c
    return-void

    .line 368
    :cond_d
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

    .line 369
    const v2, 0x3f7eb852    # 0.995f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_33

    .line 371
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([FF)V

    .line 372
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([FF)V

    .line 373
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    move v0, v1

    .line 375
    :cond_33
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-le v2, v0, :cond_c

    .line 377
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 378
    new-array v5, v4, [I

    move v2, v1

    .line 379
    :goto_3c
    if-ge v2, v4, :cond_43

    aput v2, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    .line 380
    :cond_43
    const/4 v2, 0x1

    move v3, v2

    :goto_45
    if-ge v3, v4, :cond_6c

    .line 381
    aget v6, v5, v3

    add-int/lit8 v2, v3, -0x1

    .line 382
    :goto_4b
    if-ltz v2, :cond_64

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget v8, v5, v2

    aget-wide v8, v7, v8

    iget-object v7, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v10, v7, v6

    cmp-long v7, v8, v10

    if-gez v7, :cond_64

    add-int/lit8 v7, v2, 0x1

    aget v8, v5, v2

    aput v8, v5, v7

    add-int/lit8 v2, v2, -0x1

    goto :goto_4b

    .line 383
    :cond_64
    add-int/lit8 v2, v2, 0x1

    aput v6, v5, v2

    .line 380
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_45

    .line 385
    :cond_6c
    new-array v3, v0, [F

    new-array v4, v0, [F

    new-array v6, v0, [F

    new-array v7, v0, [F

    .line 386
    new-array v8, v0, [B

    .line 387
    new-array v9, v0, [J

    move v2, v1

    .line 388
    :goto_79
    if-ge v2, v0, :cond_a4

    .line 389
    aget v10, v5, v2

    .line 390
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

    .line 388
    add-int/lit8 v2, v2, 0x1

    goto :goto_79

    :cond_a4
    move v2, v1

    .line 392
    :goto_a5
    if-ge v2, v0, :cond_d1

    .line 393
    add-int/lit8 v5, v0, -0x1

    sub-int/2addr v5, v2

    .line 394
    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v11, v3, v5

    aput v11, v10, v2

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v11, v4, v5

    aput v11, v10, v2

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v11, v6, v5

    aput v11, v10, v2

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v11, v7, v5

    aput v11, v10, v2

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v11, v8, v5

    aput-byte v11, v10, v2

    iget-object v10, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    aget-wide v12, v9, v5

    aput-wide v12, v10, v2

    .line 392
    add-int/lit8 v2, v2, 0x1

    goto :goto_a5

    .line 396
    :cond_d1
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 397
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->next:I

    goto/16 :goto_c
.end method

.method static killFamily(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 6

    .prologue
    const/4 v2, -0x1

    .line 464
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 465
    if-nez v0, :cond_c

    .line 470
    :cond_b
    :goto_b
    return v2

    .line 466
    :cond_c
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    if-ltz v1, :cond_13

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    goto :goto_b

    .line 468
    :cond_13
    const/4 v1, 0x0

    .line 469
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
    .line 485
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModScars$State;

    .line 486
    if-eqz v0, :cond_e

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-nez v1, :cond_10

    :cond_e
    const/4 v0, 0x0

    .line 495
    :goto_f
    return-object v0

    .line 487
    :cond_10
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    mul-int/lit8 v1, v1, 0x5

    new-array v2, v1, [F

    .line 488
    const/4 v1, 0x0

    :goto_17
    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v1, v3, :cond_51

    .line 489
    mul-int/lit8 v3, v1, 0x5

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 490
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 491
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x2

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 492
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x3

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    aget v4, v4, v1

    aput v4, v2, v3

    .line 493
    mul-int/lit8 v3, v1, 0x5

    add-int/lit8 v3, v3, 0x4

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    aget-byte v4, v4, v1

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    aput v4, v2, v3

    .line 488
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_51
    move-object v0, v2

    .line 495
    goto :goto_f
.end method

.method static onLevel()V
    .registers 3

    .prologue
    .line 90
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    monitor-enter v1

    .line 91
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->STATES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 92
    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v2, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    .line 93
    :catchall_1f
    move-exception v0

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v0

    :cond_22
    :try_start_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_1f

    .line 94
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModScars;->debrisN:I

    .line 95
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->dTex:[Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 96
    return-void
.end method

.method static plateMark(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 10

    .prologue
    .line 129
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v6

    .line 130
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    .line 131
    if-eqz v6, :cond_d

    const/4 v0, 0x1

    if-ge v5, v0, :cond_e

    .line 136
    :cond_d
    :goto_d
    return-void

    .line 132
    :cond_e
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->make(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;

    move-result-object v1

    const/4 v2, 0x7

    move-object v0, p0

    move v3, p1

    move v4, p2

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModScars;->stamp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModScars$State;IFFII)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_d

    .line 133
    :catch_1a
    move-exception v0

    goto :goto_d
.end method

.method private static react(Lfr/testudo/spacecorsair/business/Element;IFFFFFI)V
    .registers 28

    .prologue
    .line 260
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

    .line 261
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScars;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 262
    const/4 v2, 0x2

    move/from16 v0, p7

    if-ne v0, v2, :cond_2b

    const/4 v2, 0x1

    .line 263
    :goto_27
    packed-switch p1, :pswitch_data_130

    .line 296
    :cond_2a
    :goto_2a
    return-void

    .line 262
    :cond_2b
    const/4 v2, 0x0

    goto :goto_27

    .line 266
    :pswitch_2d
    if-eqz v2, :cond_a3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x2

    .line 267
    :goto_39
    const/4 v3, 0x0

    move v14, v3

    :goto_3b
    if-ge v14, v2, :cond_ae

    .line 268
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v16, v4, v10

    .line 269
    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    add-float/2addr v3, v4

    mul-float v13, p6, v3

    .line 270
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

    .line 271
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

    .line 270
    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->chunk(Ljava/lang/String;IIIFFFJFF)V

    .line 267
    add-int/lit8 v3, v14, 0x1

    move v14, v3

    goto :goto_3b

    .line 266
    :cond_a3
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    .line 273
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

    .line 281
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

    .line 285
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

    .line 288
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

    .line 291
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

    .line 263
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
    .line 229
    const/16 v11, 0x20

    .line 230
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

    .line 231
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

    .line 232
    const/4 v6, -0x1

    const/4 v4, 0x0

    .line 233
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 234
    const/4 v3, 0x0

    move v10, v3

    :goto_31
    if-ge v10, v11, :cond_7b

    .line 235
    const/4 v3, 0x0

    move v9, v3

    :goto_35
    if-ge v9, v11, :cond_77

    .line 236
    mul-int v3, v10, v11

    add-int/2addr v3, v9

    aget-byte v5, p0, v3

    .line 237
    if-gtz v5, :cond_42

    .line 235
    :cond_3e
    :goto_3e
    add-int/lit8 v3, v9, 0x1

    move v9, v3

    goto :goto_35

    .line 238
    :cond_42
    sub-int v3, v9, v13

    sub-int v7, v9, v13

    mul-int/2addr v3, v7

    sub-int v7, v10, v14

    sub-int v8, v10, v14

    mul-int/2addr v7, v8

    add-int/2addr v3, v7

    int-to-float v3, v3

    .line 239
    if-lt v5, v12, :cond_72

    const/4 v7, 0x1

    move v8, v7

    :goto_52
    if-lt v4, v12, :cond_75

    const/4 v7, 0x1

    .line 241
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

    .line 242
    :cond_6b
    mul-int v2, v10, v11

    add-int v6, v2, v9

    move v2, v3

    move v4, v5

    .line 244
    goto :goto_3e

    .line 239
    :cond_72
    const/4 v7, 0x0

    move v8, v7

    goto :goto_52

    :cond_75
    const/4 v7, 0x0

    goto :goto_55

    .line 234
    :cond_77
    add-int/lit8 v3, v10, 0x1

    move v10, v3

    goto :goto_31

    .line 248
    :cond_7b
    if-gez v6, :cond_7f

    const/4 v2, 0x0

    .line 251
    :goto_7e
    return v2

    .line 249
    :cond_7f
    const/4 v2, 0x0

    int-to-float v3, v6

    aput v3, p4, v2

    .line 250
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

    .line 251
    const/4 v2, 0x1

    goto :goto_7e
.end method

.method private static stamp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModScars$State;IFFII)V
    .registers 21

    .prologue
    .line 194
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 195
    if-nez v2, :cond_7

    .line 219
    :cond_6
    :goto_6
    return-void

    .line 196
    :cond_7
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v6

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v7

    .line 197
    const/4 v3, 0x0

    cmpg-float v3, v6, v3

    if-lez v3, :cond_6

    const/4 v3, 0x0

    cmpg-float v3, v7, v3

    if-lez v3, :cond_6

    .line 198
    iget-object v2, v2, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->interior(Lfr/testudo/spacecorsair/display/Texture;)[B

    move-result-object v2

    .line 199
    if-eqz v2, :cond_6

    .line 200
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

    .line 201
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

    .line 202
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

    .line 203
    const/16 v2, 0x20

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    float-to-int v3, v3

    .line 204
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScars;->snapOut:[F

    const/4 v5, 0x1

    aget v8, v4, v5

    .line 205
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

    .line 206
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

    .line 207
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

    .line 208
    if-lez v3, :cond_6

    .line 210
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    if-ge v2, v3, :cond_fe

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->n:I

    .line 212
    :goto_ba
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    aput v4, v3, v2

    .line 213
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    aput v5, v3, v2

    .line 214
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    aput v8, v3, v2

    .line 215
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide v12, 0x4076800000000000L    # 360.0

    mul-double/2addr v10, v12

    double-to-float v9, v10

    aput v9, v3, v2

    .line 216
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

    .line 217
    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    aput-wide v10, v3, v2

    .line 218
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v8, v2

    move-object v2, p0

    move/from16 v3, p2

    move/from16 v9, p6

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModScars;->react(Lfr/testudo/spacecorsair/business/Element;IFFFFFI)V

    goto/16 :goto_6

    .line 207
    :cond_fc
    const/4 v2, 0x0

    goto :goto_9f

    .line 211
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

    .line 475
    if-gt p1, v1, :cond_6

    .line 480
    :cond_5
    :goto_5
    return v0

    .line 476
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

    .line 477
    :cond_1b
    if-eqz p0, :cond_5

    const/4 v2, 0x6

    if-eq p0, v2, :cond_5

    const/16 v2, 0x9

    if-eq p0, v2, :cond_5

    .line 478
    const/4 v2, 0x7

    if-eq p0, v2, :cond_29

    if-ne p0, v6, :cond_2c

    :cond_29
    add-int/lit8 v0, p1, -0x1

    goto :goto_5

    .line 479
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

    .line 480
    goto :goto_5
.end method
