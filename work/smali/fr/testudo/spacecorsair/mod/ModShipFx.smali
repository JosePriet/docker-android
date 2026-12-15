.class public final Lfr/testudo/spacecorsair/mod/ModShipFx;
.super Ljava/lang/Object;
.source "ModShipFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;
    }
.end annotation


# static fields
.field static final BREAK_MS:J = 0x28aL

.field static final BURN_SHARE:F = 0.25f

.field static final COAST_MS:J = 0xbb8L

.field static final CONT_MS:J = 0x1c2L

.field static final EMERGENCY:F = 0.25f

.field private static final EMG:[F

.field static final FAULT:F = 0.12f

.field private static final HEAT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field static final HEAT_SHOW:F = 0.28f

.field static final HEAT_STEP:F = 0.12f

.field static final HEAT_TAU:F = 1200.0f

.field private static final HIT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field static final LEARN_MS:J = 0x5dcL

.field static final MAX_SEAMS:I = 0x6

.field static final MOUNTS:I = 0x4

.field static final OVER:F = 1.08f

.field private static final RGB_ACID:[F

.field private static final RGB_ARC:[F

.field private static final RGB_KIN:[F

.field private static final RGB_REAVER:[F

.field static final RIM_N:I = 0xc

.field static final RIPPLE_MS:J = 0x208L

.field private static final SEAMS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field private static final SH:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModV34$Sh;",
            "Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;",
            ">;"
        }
    .end annotation
.end field

.field private static final TURN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static cap:F

.field private static capSpec:Ljava/lang/Object;

.field private static lastV:F

.field private static learnt:J

.field private static popped:Z

.field private static sinceBoost:J

.field private static final tv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tv2:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x3

    .line 30
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 42
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->SH:Ljava/util/Map;

    .line 128
    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    .line 190
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->TURN:Ljava/util/Map;

    .line 230
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_6e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->EMG:[F

    .line 260
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->SEAMS:Ljava/util/HashMap;

    .line 300
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->HIT:Ljava/util/Map;

    .line 328
    new-array v0, v2, [F

    fill-array-data v0, :array_7a

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_REAVER:[F

    .line 329
    new-array v0, v2, [F

    fill-array-data v0, :array_84

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_ARC:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_8e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_ACID:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_98

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_KIN:[F

    .line 372
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->HEAT:Ljava/util/Map;

    return-void

    .line 230
    :array_6e
    .array-data 4
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
        0x3e19999a    # 0.15f
        0x0
    .end array-data

    .line 328
    :array_7a
    .array-data 4
        0x3f800000    # 1.0f
        0x3df5c28f    # 0.12f
        0x3d75c28f    # 0.06f
    .end array-data

    .line 329
    :array_84
    .array-data 4
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data

    :array_8e
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
        0x3eb33333    # 0.35f
    .end array-data

    :array_98
    .array-data 4
        0x3f666666    # 0.9f
        0x3e99999a    # 0.3f
        0x3e19999a    # 0.15f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static age(FJ)F
    .registers 6

    .prologue
    .line 379
    invoke-static {p1, p2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->stamp(J)F

    move-result v0

    sub-float/2addr v0, p0

    .line 380
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_e

    const v1, 0x49742400    # 1000000.0f

    add-float/2addr v0, v1

    :cond_e
    return v0
.end method

.method static breakAt(FF)F
    .registers 4

    .prologue
    .line 70
    sub-float v0, p0, p1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    const v1, 0x44228000    # 650.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method static burns(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 256
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->heatShare(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v0

    const/high16 v1, 0x3e800000    # 0.25f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method static drawSeams(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;FFFF)V
    .registers 28

    .prologue
    .line 340
    const v2, 0x3f19999a    # 0.6f

    cmpl-float v2, p4, v2

    if-ltz v2, :cond_8

    .line 364
    :cond_7
    :goto_7
    return-void

    .line 341
    :cond_8
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->seams(Ljava/lang/String;)[F

    move-result-object v17

    .line 342
    move-object/from16 v0, v17

    array-length v2, v0

    if-eqz v2, :cond_7

    .line 343
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->HIT:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 344
    if-nez v2, :cond_83

    const/high16 v3, 0x3f000000    # 0.5f

    move/from16 v16, v3

    :goto_29
    if-nez v2, :cond_89

    const/high16 v3, 0x3f000000    # 0.5f

    move v15, v3

    .line 345
    :goto_2e
    if-nez v2, :cond_8e

    const/4 v2, -0x1

    .line 346
    :goto_31
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->reaverHot(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-eqz v3, :cond_93

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_REAVER:[F

    move-object v13, v2

    .line 347
    :goto_3a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 348
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3cb43958    # 0.022f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 349
    sget-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 350
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 352
    const/4 v2, 0x0

    move v14, v2

    :goto_53
    add-int/lit8 v2, v14, 0x3

    :try_start_55
    move-object/from16 v0, v17

    array-length v3, v0

    if-ge v2, v3, :cond_119

    .line 353
    aget v2, v17, v14

    add-int/lit8 v3, v14, 0x2

    aget v3, v17, v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-int/lit8 v3, v14, 0x1

    aget v3, v17, v3

    add-int/lit8 v4, v14, 0x3

    aget v4, v17, v4

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 354
    move/from16 v0, p4

    move/from16 v1, v16

    invoke-static {v0, v2, v3, v1, v15}, Lfr/testudo/spacecorsair/mod/ModShipFx;->seamK(FFFFF)F
    :try_end_77
    .catchall {:try_start_55 .. :try_end_77} :catchall_115

    move-result v11

    .line 355
    const v2, 0x3ca3d70a    # 0.02f

    cmpg-float v2, v11, v2

    if-gtz v2, :cond_99

    .line 352
    :goto_7f
    add-int/lit8 v2, v14, 0x4

    move v14, v2

    goto :goto_53

    .line 344
    :cond_83
    const/4 v3, 0x0

    aget v3, v2, v3

    move/from16 v16, v3

    goto :goto_29

    :cond_89
    const/4 v3, 0x1

    aget v3, v2, v3

    move v15, v3

    goto :goto_2e

    .line 345
    :cond_8e
    const/4 v3, 0x2

    aget v2, v2, v3

    float-to-int v2, v2

    goto :goto_31

    .line 346
    :cond_93
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->seamRgb(I)[F

    move-result-object v2

    move-object v13, v2

    goto :goto_3a

    .line 356
    :cond_99
    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x3e800000    # 0.25f

    move-wide/from16 v0, v18

    long-to-double v4, v0

    const-wide v8, 0x4065400000000000L    # 170.0

    div-double/2addr v4, v8

    int-to-double v8, v14

    add-double/2addr v4, v8

    :try_start_a8
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v12, v2, v3

    .line 357
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    aget v4, v17, v14

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    mul-float v4, v4, p2

    add-int/lit8 v5, v14, 0x1

    aget v5, v17, v5

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v5, v6

    mul-float v5, v5, p3

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 358
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    add-int/lit8 v4, v14, 0x2

    aget v4, v17, v4

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    mul-float v4, v4, p2

    add-int/lit8 v5, v14, 0x3

    aget v5, v17, v5

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v5, v6

    mul-float v5, v5, p3

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 359
    const-string v2, "fx_beam"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v8, 0x0

    aget v8, v13, v8

    const/4 v9, 0x1

    aget v9, v13, v9

    const/4 v10, 0x2

    aget v10, v13, v10

    const v21, 0x3f0ccccd    # 0.55f

    mul-float v11, v11, v21

    mul-float/2addr v11, v12

    mul-float v11, v11, p5

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_113
    .catchall {:try_start_a8 .. :try_end_113} :catchall_115

    goto/16 :goto_7f

    .line 362
    :catchall_115
    move-exception v2

    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 363
    throw v2

    .line 362
    :cond_119
    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_7
.end method

.method static emergency(FJF)[F
    .registers 13

    .prologue
    .line 233
    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_8

    const/4 v0, 0x0

    .line 235
    :goto_7
    return-object v0

    .line 234
    :cond_8
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->EMG:[F

    const/4 v1, 0x3

    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x3eb33333    # 0.35f

    long-to-double v4, p1

    const-wide v6, 0x407a400000000000L    # 420.0

    div-double/2addr v4, v6

    float-to-double v6, p3

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 235
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->EMG:[F

    goto :goto_7
.end method

.method static engine(Lfr/testudo/spacecorsair/business/player/PlayerShip;FFFFJ)V
    .registers 24

    .prologue
    .line 164
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->capSpec:Ljava/lang/Object;

    if-eq v2, v3, :cond_15

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->capSpec:Ljava/lang/Object;

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->resetEngine()V

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    .line 165
    :cond_15
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v2, :cond_39

    const/4 v2, 0x0

    .line 166
    :goto_1c
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    const-wide/16 v4, 0x64

    const-wide/16 v6, 0x0

    move-wide/from16 v0, p5

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModShipFx;->speedStep(FZJ)Z

    move-result v2

    .line 167
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v3

    if-nez v3, :cond_5b

    .line 187
    :goto_38
    return-void

    .line 165
    :cond_39
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    goto :goto_1c

    .line 168
    :cond_5b
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v5, 0x0

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v6, v6, p1

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 169
    sget-boolean v16, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 170
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z
    :try_end_72
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_72} :catch_c4

    .line 172
    if-eqz v2, :cond_c7

    .line 173
    :try_start_74
    const-string v2, "fx_ring"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float v5, v5, p1

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float v6, v6, p1

    const/high16 v7, 0x43f00000    # 480.0f

    const/4 v8, 0x3

    new-array v8, v8, [F

    const/4 v9, 0x0

    aput p2, v8, v9

    const/4 v9, 0x1

    aput p3, v8, v9

    const/4 v9, 0x2

    aput p4, v8, v9

    const v9, 0x3f59999a    # 0.85f

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->particleRing(Ljava/lang/String;FFFFF[FF)V

    .line 174
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43820000    # 260.0f

    const v8, 0x3ecccccd    # 0.4f

    mul-float v8, v8, p1

    const v9, 0x3f666666    # 0.9f

    mul-float v9, v9, p1

    const v13, 0x3f19999a    # 0.6f

    const/4 v14, 0x1

    const/4 v15, 0x0

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v12, p4

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_c0
    .catchall {:try_start_74 .. :try_end_c0} :catchall_147

    .line 182
    :cond_c0
    :goto_c0
    :try_start_c0
    sput-boolean v16, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z
    :try_end_c2
    .catch Ljava/lang/Throwable; {:try_start_c0 .. :try_end_c2} :catch_c4

    goto/16 :goto_38

    .line 184
    :catch_c4
    move-exception v2

    goto/16 :goto_38

    .line 175
    :cond_c7
    :try_start_c7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->overCap()Z

    move-result v2

    if-eqz v2, :cond_c0

    .line 176
    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v6, 0x4056800000000000L    # 90.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v13, v2, v3

    .line 177
    const-string v2, "fx_ring"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3eae147b    # 0.34f

    mul-float v5, v5, p1

    const v6, 0x3eae147b    # 0.34f

    mul-float v6, v6, p1

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3e8f5c29    # 0.28f

    mul-float v11, v8, v13

    const/4 v12, 0x1

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 178
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v4, 0x0

    const v5, 0x3f1eb852    # 0.62f

    mul-float v5, v5, p1

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 179
    const-string v2, "fx_ring"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3e6147ae    # 0.22f

    mul-float v5, v5, p1

    const v6, 0x3e6147ae    # 0.22f

    mul-float v6, v6, p1

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3e3851ec    # 0.18f

    mul-float v11, v8, v13

    const/4 v12, 0x1

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_145
    .catchall {:try_start_c7 .. :try_end_145} :catchall_147

    goto/16 :goto_c0

    .line 182
    :catchall_147
    move-exception v2

    :try_start_148
    sput-boolean v16, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 183
    throw v2
    :try_end_14b
    .catch Ljava/lang/Throwable; {:try_start_148 .. :try_end_14b} :catch_c4
.end method

.method static heat(I)Z
    .registers 5

    .prologue
    .line 240
    if-ltz p0, :cond_16

    const/16 v0, 0xb

    if-ge p0, v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_MS:[J

    aget-wide v0, v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    const/16 v0, 0xa

    if-eq p0, v0, :cond_16

    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method static heatAfter(FF)F
    .registers 4

    .prologue
    .line 385
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    neg-float v0, v0

    const/high16 v1, 0x44960000    # 1200.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p0

    .line 386
    const/high16 v1, 0x43e10000    # 450.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1a

    const v1, 0x3df5c28f    # 0.12f

    add-float/2addr v0, v1

    .line 387
    :cond_1a
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method static heatShare(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 245
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->state(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModScars$State;

    move-result-object v4

    .line 246
    if-nez v4, :cond_8

    .line 249
    :goto_7
    return v1

    .line 248
    :cond_8
    const/4 v2, 0x0

    move v3, v1

    move v0, v1

    :goto_b
    const/16 v5, 0xb

    if-ge v2, v5, :cond_22

    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v5, v5, v2

    add-float/2addr v3, v5

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->heat(I)Z

    move-result v5

    if-eqz v5, :cond_1f

    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    aget v5, v5, v2

    add-float/2addr v0, v5

    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 249
    :cond_22
    cmpl-float v2, v3, v1

    if-lez v2, :cond_29

    div-float/2addr v0, v3

    :goto_27
    move v1, v0

    goto :goto_7

    :cond_29
    move v0, v1

    goto :goto_27
.end method

.method static hitAt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;I)V
    .registers 14

    .prologue
    const v10, 0x3e99999a    # 0.3f

    const/4 v9, 0x1

    const/4 v8, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 304
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 305
    if-eqz v0, :cond_10

    if-nez p1, :cond_11

    .line 316
    :cond_10
    :goto_10
    return-void

    .line 306
    :cond_11
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v0

    .line 307
    cmpg-float v2, v1, v6

    if-lez v2, :cond_10

    cmpg-float v2, v0, v6

    if-lez v2, :cond_10

    .line 308
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, v4

    iget v4, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-virtual {v2, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 309
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float v1, v2, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v0, v2, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v0, v2

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 310
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->HIT:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 311
    if-nez v0, :cond_7f

    const/4 v0, 0x4

    new-array v0, v0, [F

    aput v1, v0, v8

    aput v2, v0, v9

    const/4 v3, 0x2

    int-to-float v4, p2

    aput v4, v0, v3

    const/4 v3, 0x3

    aput v6, v0, v3

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->HIT:Ljava/util/Map;

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    :cond_7f
    aget v3, v0, v8

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    mul-float/2addr v1, v10

    add-float/2addr v1, v3

    aput v1, v0, v8

    .line 313
    aget v1, v0, v9

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v1, v3

    mul-float/2addr v2, v10

    add-float/2addr v1, v2

    aput v1, v0, v9

    .line 314
    const/4 v1, 0x2

    int-to-float v2, p2

    aput v2, v0, v1

    .line 315
    const/4 v1, 0x3

    aget v2, v0, v1

    add-float/2addr v2, v7

    aput v2, v0, v1

    goto/16 :goto_10
.end method

.method static npcHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;F)V
    .registers 10

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 75
    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_b

    .line 81
    :cond_a
    :goto_a
    return-void

    .line 76
    :cond_b
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->shell(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;

    move-result-object v0

    .line 77
    if-eqz v0, :cond_a

    .line 78
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->getAngularWithInRad(Lfr/testudo/spacecorsair/engine/Vector2;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr v1, v2

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr v1, v2

    invoke-static {v1}, Lfr/testudo/spacecorsair/business/Element;->normalizeSpin(F)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitDeg:F

    .line 79
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitAt:J

    .line 80
    const/high16 v1, 0x3e800000    # 0.25f

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v2, v3

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float v2, p2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->strength:F

    goto :goto_a
.end method

.method static npcShield(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 25

    .prologue
    .line 85
    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShipFx;->shell(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;

    move-result-object v16

    .line 86
    if-nez v16, :cond_a

    .line 118
    :cond_9
    :goto_9
    return-void

    .line 87
    :cond_a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long v18, v4, v6

    .line 88
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, v16

    move/from16 v1, p2

    move-wide/from16 v2, v18

    invoke-virtual {v0, v1, v4, v2, v3}, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->update(FFJ)V

    .line 89
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 90
    const v4, 0x3f933333    # 1.15f

    mul-float v4, v4, p1

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v17, v4, v5

    .line 91
    sget-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 92
    const/4 v4, 0x1

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 94
    const/4 v4, 0x0

    cmpl-float v4, p2, v4

    if-lez v4, :cond_b4

    :try_start_39
    move-object/from16 v0, v16

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->ripple(J)Z

    move-result v4

    if-eqz v4, :cond_b4

    .line 95
    move-object/from16 v0, v16

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitAt:J

    sub-long v4, v18, v4

    long-to-float v4, v4

    const/high16 v5, 0x44020000    # 520.0f

    div-float v13, v4, v5

    .line 96
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v5, 0x0

    move/from16 v0, v17

    neg-float v6, v0

    const v7, 0x3f7851ec    # 0.97f

    mul-float/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, v16

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitDeg:F

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 97
    const-string v4, "shield_ripple"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e99999a    # 0.3f

    const v8, 0x3e3851ec    # 0.18f

    mul-float/2addr v8, v13

    add-float/2addr v7, v8

    mul-float v7, v7, p1

    const v8, 0x3e99999a    # 0.3f

    const v9, 0x3e3851ec    # 0.18f

    mul-float/2addr v9, v13

    add-float/2addr v8, v9

    mul-float v8, v8, p1

    move-object/from16 v0, v16

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitDeg:F

    const v10, 0x3ee66666    # 0.45f

    const/high16 v11, 0x3f400000    # 0.75f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v13

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v13, v15, v13

    mul-float/2addr v13, v14

    const/high16 v14, 0x3f000000    # 0.5f

    const v15, 0x3ee66666    # 0.45f

    move-object/from16 v0, v16

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->strength:F

    move/from16 v21, v0

    mul-float v15, v15, v21

    add-float/2addr v14, v15

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 100
    :cond_b4
    const/4 v4, 0x0

    cmpg-float v4, p2, v4

    if-gtz v4, :cond_154

    move-object/from16 v0, v16

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breaking(J)Z

    move-result v4

    if-eqz v4, :cond_154

    .line 101
    move-object/from16 v0, v16

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakAt:J

    sub-long v4, v18, v4

    long-to-float v0, v4

    move/from16 v18, v0

    .line 102
    const/4 v4, 0x0

    move v15, v4

    :goto_ce
    const/16 v4, 0xc

    if-ge v15, v4, :cond_154

    .line 103
    move-object/from16 v0, v16

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakDeg:F

    int-to-float v5, v15

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float/2addr v5, v6

    add-float v9, v4, v5

    .line 104
    move-object/from16 v0, v16

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakDeg:F

    invoke-static {v9, v4}, Lfr/testudo/spacecorsair/mod/ModShipFx;->breakAt(FF)F

    move-result v4

    .line 105
    sub-float v4, v18, v4

    .line 106
    const v5, -0x3bdd8000    # -650.0f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_f1

    .line 102
    :cond_ed
    :goto_ed
    add-int/lit8 v4, v15, 0x1

    move v15, v4

    goto :goto_ce

    .line 107
    :cond_f1
    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    if-gez v5, :cond_13f

    const v13, 0x3eb33333    # 0.35f

    .line 108
    :goto_f9
    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v4, v13, v4

    if-lez v4, :cond_ed

    .line 109
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v5, 0x0

    move/from16 v0, v17

    neg-float v6, v0

    invoke-virtual {v4, v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    float-to-double v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 110
    const-string v4, "shield_ripple"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3e99999a    # 0.3f

    mul-float v7, v7, p1

    const v8, 0x3e99999a    # 0.3f

    mul-float v8, v8, p1

    const v10, 0x3ee66666    # 0.45f

    const/high16 v11, 0x3f400000    # 0.75f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_139
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_139} :catch_13a
    .catchall {:try_start_39 .. :try_end_139} :catchall_158

    goto :goto_ed

    .line 113
    :catch_13a
    move-exception v4

    .line 116
    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_9

    .line 107
    :cond_13f
    const/high16 v5, 0x43200000    # 160.0f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_152

    const v5, 0x3f666666    # 0.9f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x43200000    # 160.0f

    div-float/2addr v4, v7

    sub-float v4, v6, v4

    mul-float v13, v5, v4

    goto :goto_f9

    :cond_152
    const/4 v13, 0x0

    goto :goto_f9

    .line 116
    :cond_154
    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_9

    :catchall_158
    move-exception v4

    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 117
    throw v4
.end method

.method static on()Z
    .registers 1

    .prologue
    .line 33
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static onLevel()V
    .registers 1

    .prologue
    .line 134
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    .line 135
    return-void
.end method

.method static over(Lfr/testudo/spacecorsair/business/Element;FJF)V
    .registers 21

    .prologue
    .line 416
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz p0, :cond_d

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_e

    .line 444
    :cond_d
    :goto_d
    return-void

    .line 417
    :cond_e
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_a9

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

    move-result v2

    .line 418
    :goto_2b
    sget-boolean v15, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 419
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 421
    const v3, 0x3df5c28f    # 0.12f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_97

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_97

    .line 422
    :try_start_3c
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    .line 423
    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    mul-float v2, v2, p1

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v3

    .line 424
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move/from16 v0, p1

    neg-float v5, v0

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v5, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v2, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 425
    const-wide/16 v2, 0x104

    div-long v2, p2, v2

    const-wide/16 v4, 0x2

    rem-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_ac

    const/4 v2, 0x1

    .line 426
    :goto_71
    if-eqz v2, :cond_97

    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3df5c28f    # 0.12f

    mul-float v5, v5, p1

    const v6, 0x3df5c28f    # 0.12f

    mul-float v6, v6, p1

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3dcccccd    # 0.1f

    const v11, 0x3f59999a    # 0.85f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 428
    :cond_97
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->HEAT:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, [F

    move-object v13, v0
    :try_end_a3
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_a3} :catch_144
    .catchall {:try_start_3c .. :try_end_a3} :catchall_14d

    .line 429
    if-nez v13, :cond_ae

    .line 442
    sput-boolean v15, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_d

    .line 417
    :cond_a9
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_2b

    .line 425
    :cond_ac
    const/4 v2, 0x0

    goto :goto_71

    .line 430
    :cond_ae
    const/4 v2, 0x0

    move v14, v2

    :goto_b0
    const/4 v2, 0x4

    if-ge v14, v2, :cond_149

    .line 431
    mul-int/lit8 v2, v14, 0x4

    add-int/lit8 v2, v2, 0x3

    :try_start_b7
    aget v2, v13, v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_c2

    .line 430
    :cond_be
    :goto_be
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_b0

    .line 432
    :cond_c2
    mul-int/lit8 v2, v14, 0x4

    add-int/lit8 v2, v2, 0x2

    aget v2, v13, v2

    mul-int/lit8 v3, v14, 0x4

    add-int/lit8 v3, v3, 0x3

    aget v3, v13, v3

    move-wide/from16 v0, p2

    invoke-static {v3, v0, v1}, Lfr/testudo/spacecorsair/mod/ModShipFx;->age(FJ)F

    move-result v3

    neg-float v3, v3

    const/high16 v4, 0x44960000    # 1200.0f

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v2, v3

    .line 433
    const v3, 0x3e8f5c29    # 0.28f

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_be

    .line 434
    const v3, 0x3e8f5c29    # 0.28f

    sub-float/2addr v2, v3

    const v3, 0x3f3851ec    # 0.72f

    div-float v6, v2, v3

    .line 435
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v4, v14, 0x4

    aget v4, v13, v4

    mul-int/lit8 v5, v14, 0x4

    add-int/lit8 v5, v5, 0x1

    aget v5, v13, v5

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 436
    const/high16 v2, 0x41600000    # 14.0f

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    mul-float v5, v2, v3

    .line 437
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e99999a    # 0.3f

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v10, v6

    add-float/2addr v9, v10

    const v10, 0x3dcccccd    # 0.1f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v6

    mul-float/2addr v11, v6

    add-float/2addr v10, v11

    const v11, 0x3eb33333    # 0.35f

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v6, v12

    add-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_142
    .catch Ljava/lang/Throwable; {:try_start_b7 .. :try_end_142} :catch_144
    .catchall {:try_start_b7 .. :try_end_142} :catchall_14d

    goto/16 :goto_be

    .line 439
    :catch_144
    move-exception v2

    .line 442
    sput-boolean v15, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_d

    :cond_149
    sput-boolean v15, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_d

    :catchall_14d
    move-exception v2

    sput-boolean v15, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 443
    throw v2
.end method

.method static overCap()Z
    .registers 3

    .prologue
    .line 154
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    if-eqz v0, :cond_1a

    sget v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1a

    sget v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->lastV:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    const v2, 0x3f8a3d71    # 1.08f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static resetEngine()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 158
    sput v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->lastV:F

    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->learnt:J

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    .line 159
    return-void
.end method

.method static seamK(FFFFF)F
    .registers 12

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    const v2, 0x3f19999a    # 0.6f

    const/4 v0, 0x0

    .line 320
    cmpl-float v1, p0, v2

    if-ltz v1, :cond_b

    .line 324
    :goto_a
    return v0

    .line 321
    :cond_b
    sub-float v1, v2, p0

    const v2, 0x3ee66666    # 0.45f

    div-float/2addr v1, v2

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 322
    sub-float v2, p1, p3

    sub-float v3, p2, p4

    .line 323
    mul-float/2addr v2, v2

    mul-float/2addr v3, v3

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 324
    const v3, 0x3e99999a    # 0.3f

    const v4, 0x3f333333    # 0.7f

    const v5, 0x3f0ccccd    # 0.55f

    div-float/2addr v2, v5

    sub-float v2, v6, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v3

    mul-float/2addr v0, v1

    goto :goto_a
.end method

.method static seamRgb(I)[F
    .registers 2

    .prologue
    .line 332
    const/4 v0, 0x5

    if-ne p0, v0, :cond_6

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_ARC:[F

    .line 335
    :goto_5
    return-object v0

    .line 333
    :cond_6
    const/16 v0, 0xa

    if-ne p0, v0, :cond_d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_ACID:[F

    goto :goto_5

    .line 334
    :cond_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->heat(I)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModScars;->HOT_RGB:[[F

    aget-object v0, v0, p0

    goto :goto_5

    .line 335
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->RGB_KIN:[F

    goto :goto_5
.end method

.method static seams(Ljava/lang/String;)[F
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 265
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->wreckArt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 266
    if-nez v1, :cond_a

    new-array v0, v2, [F

    .line 272
    :cond_9
    :goto_9
    return-object v0

    .line 267
    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->SEAMS:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 268
    if-nez v0, :cond_9

    .line 269
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    .line 270
    if-nez v0, :cond_26

    new-array v0, v2, [F

    .line 271
    :goto_20
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->SEAMS:Ljava/util/HashMap;

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 270
    :cond_26
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->seamsOf([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;)[F

    move-result-object v0

    goto :goto_20
.end method

.method static seamsOf([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;)[F
    .registers 16

    .prologue
    .line 277
    const/16 v0, 0x18

    new-array v8, v0, [F

    .line 278
    const/4 v1, 0x0

    .line 279
    array-length v9, p0

    const/4 v0, 0x0

    move v7, v0

    :goto_8
    if-ge v7, v9, :cond_e4

    aget-object v10, p0, v7

    .line 280
    const/4 v0, 0x0

    :goto_d
    array-length v2, v10

    if-ge v0, v2, :cond_df

    const/4 v2, 0x6

    if-ge v1, v2, :cond_df

    add-int/lit8 v2, v0, 0x1

    :goto_15
    array-length v3, v10

    if-ge v2, v3, :cond_db

    const/4 v3, 0x6

    if-ge v1, v3, :cond_db

    .line 281
    aget-object v3, v10, v0

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    aget-object v4, v10, v2

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    .line 282
    const/4 v5, 0x0

    aget v5, v3, v5

    const/4 v6, 0x0

    aget v6, v4, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x1

    aget v6, v3, v6

    const/4 v11, 0x1

    aget v11, v4, v11

    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const/4 v11, 0x2

    aget v11, v3, v11

    const/4 v12, 0x2

    aget v12, v4, v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/4 v12, 0x3

    aget v3, v3, v12

    const/4 v12, 0x3

    aget v4, v4, v12

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 283
    cmpg-float v3, v11, v5

    if-lez v3, :cond_53

    cmpg-float v3, v4, v6

    if-gtz v3, :cond_56

    .line 280
    :cond_53
    :goto_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 284
    :cond_56
    add-float v3, v5, v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v3, v12

    add-float v3, v6, v4

    const/high16 v13, 0x40000000    # 2.0f

    div-float v13, v3, v13

    .line 285
    sub-float v3, v11, v5

    sub-float v14, v4, v6

    cmpl-float v3, v3, v14

    if-ltz v3, :cond_bc

    const/4 v3, 0x4

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v5, v3, v4

    const/4 v4, 0x1

    aput v13, v3, v4

    const/4 v4, 0x2

    aput v11, v3, v4

    const/4 v4, 0x3

    aput v13, v3, v4

    .line 286
    :goto_79
    const/4 v6, 0x0

    .line 287
    const/4 v4, 0x0

    move v5, v4

    :goto_7c
    if-ge v5, v1, :cond_ce

    if-nez v6, :cond_ce

    .line 288
    mul-int/lit8 v4, v5, 0x4

    aget v4, v8, v4

    mul-int/lit8 v6, v5, 0x4

    add-int/lit8 v6, v6, 0x2

    aget v6, v8, v6

    add-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    mul-int/lit8 v6, v5, 0x4

    add-int/lit8 v6, v6, 0x1

    aget v6, v8, v6

    mul-int/lit8 v11, v5, 0x4

    add-int/lit8 v11, v11, 0x3

    aget v11, v8, v11

    add-float/2addr v6, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v6, v11

    .line 289
    sub-float/2addr v4, v12

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v11, 0x3d75c28f    # 0.06f

    cmpg-float v4, v4, v11

    if-gez v4, :cond_cc

    sub-float v4, v6, v13

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v6, 0x3d75c28f    # 0.06f

    cmpg-float v4, v4, v6

    if-gez v4, :cond_cc

    const/4 v4, 0x1

    .line 287
    :goto_b8
    add-int/lit8 v5, v5, 0x1

    move v6, v4

    goto :goto_7c

    .line 285
    :cond_bc
    const/4 v3, 0x4

    new-array v3, v3, [F

    const/4 v5, 0x0

    aput v12, v3, v5

    const/4 v5, 0x1

    aput v6, v3, v5

    const/4 v5, 0x2

    aput v12, v3, v5

    const/4 v5, 0x3

    aput v4, v3, v5

    goto :goto_79

    .line 289
    :cond_cc
    const/4 v4, 0x0

    goto :goto_b8

    .line 291
    :cond_ce
    if-nez v6, :cond_53

    .line 292
    const/4 v4, 0x0

    mul-int/lit8 v5, v1, 0x4

    const/4 v6, 0x4

    invoke-static {v3, v4, v8, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 293
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_53

    .line 280
    :cond_db
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_d

    .line 279
    :cond_df
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto/16 :goto_8

    .line 296
    :cond_e4
    mul-int/lit8 v0, v1, 0x4

    invoke-static {v8, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    return-object v0
.end method

.method static shell(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;
    .registers 5

    .prologue
    .line 61
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV34;->bigShield:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;

    .line 62
    if-nez v0, :cond_c

    const/4 v1, 0x0

    .line 65
    :cond_b
    :goto_b
    return-object v1

    .line 63
    :cond_c
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->SH:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;

    .line 64
    if-nez v1, :cond_b

    if-eqz p1, :cond_b

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;-><init>()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->SH:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b
.end method

.method static shot(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 15

    .prologue
    .line 392
    if-eqz p0, :cond_6

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_7

    .line 412
    :cond_6
    :goto_6
    return-void

    .line 393
    :cond_7
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->HEAT:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 394
    if-nez v0, :cond_29

    const/16 v0, 0x10

    new-array v0, v0, [F

    const/4 v1, 0x0

    :goto_16
    const/4 v2, 0x4

    if-ge v1, v2, :cond_24

    mul-int/lit8 v2, v1, 0x4

    add-int/lit8 v2, v2, 0x3

    const/high16 v3, -0x40800000    # -1.0f

    aput v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_24
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->HEAT:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    :cond_29
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v2, p1, v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v3, p2, v3

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    neg-double v2, v2

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 396
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 397
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 398
    const/4 v3, -0x1

    const/4 v6, -0x1

    const/4 v5, 0x0

    .line 399
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 400
    const/4 v4, 0x0

    :goto_59
    const/4 v1, 0x4

    if-ge v4, v1, :cond_9c

    .line 401
    mul-int/lit8 v1, v4, 0x4

    add-int/lit8 v1, v1, 0x3

    aget v1, v0, v1

    const/4 v9, 0x0

    cmpg-float v1, v1, v9

    if-gez v1, :cond_6d

    if-gez v6, :cond_6a

    move v6, v4

    .line 400
    :cond_6a
    :goto_6a
    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    .line 402
    :cond_6d
    mul-int/lit8 v1, v4, 0x4

    aget v1, v0, v1

    sub-float/2addr v1, v7

    mul-int/lit8 v9, v4, 0x4

    add-int/lit8 v9, v9, 0x1

    aget v9, v0, v9

    sub-float/2addr v9, v8

    mul-float/2addr v1, v1

    mul-float/2addr v9, v9

    add-float/2addr v1, v9

    .line 403
    cmpg-float v9, v1, v2

    if-gez v9, :cond_ee

    move v3, v4

    .line 404
    :goto_81
    mul-int/lit8 v2, v4, 0x4

    add-int/lit8 v2, v2, 0x3

    aget v2, v0, v2

    invoke-static {v2, v10, v11}, Lfr/testudo/spacecorsair/mod/ModShipFx;->age(FJ)F

    move-result v2

    mul-int/lit8 v9, v5, 0x4

    add-int/lit8 v9, v9, 0x3

    aget v9, v0, v9

    invoke-static {v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModShipFx;->age(FJ)F

    move-result v9

    cmpl-float v2, v2, v9

    if-lez v2, :cond_eb

    move v2, v1

    move v5, v4

    goto :goto_6a

    .line 406
    :cond_9c
    if-ltz v3, :cond_dc

    const/high16 v1, 0x44610000    # 900.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_dc

    const/4 v1, 0x1

    move v2, v1

    .line 407
    :goto_a6
    if-eqz v2, :cond_df

    .line 408
    :goto_a8
    if-eqz v2, :cond_e5

    mul-int/lit8 v1, v3, 0x4

    add-int/lit8 v1, v1, 0x3

    aget v1, v0, v1

    invoke-static {v1, v10, v11}, Lfr/testudo/spacecorsair/mod/ModShipFx;->age(FJ)F

    move-result v1

    .line 409
    :goto_b4
    mul-int/lit8 v4, v3, 0x4

    aput v7, v0, v4

    mul-int/lit8 v4, v3, 0x4

    add-int/lit8 v4, v4, 0x1

    aput v8, v0, v4

    .line 410
    mul-int/lit8 v4, v3, 0x4

    add-int/lit8 v4, v4, 0x2

    if-eqz v2, :cond_e9

    mul-int/lit8 v2, v3, 0x4

    add-int/lit8 v2, v2, 0x2

    aget v2, v0, v2

    :goto_ca
    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModShipFx;->heatAfter(FF)F

    move-result v1

    aput v1, v0, v4

    .line 411
    mul-int/lit8 v1, v3, 0x4

    add-int/lit8 v1, v1, 0x3

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModShipFx;->stamp(J)F

    move-result v2

    aput v2, v0, v1

    goto/16 :goto_6

    .line 406
    :cond_dc
    const/4 v1, 0x0

    move v2, v1

    goto :goto_a6

    .line 407
    :cond_df
    if-ltz v6, :cond_e3

    move v3, v6

    goto :goto_a8

    :cond_e3
    move v3, v5

    goto :goto_a8

    .line 408
    :cond_e5
    const v1, 0x47c34f80    # 99999.0f

    goto :goto_b4

    .line 410
    :cond_e9
    const/4 v2, 0x0

    goto :goto_ca

    :cond_eb
    move v2, v1

    goto/16 :goto_6a

    :cond_ee
    move v1, v2

    goto :goto_81
.end method

.method static speedStep(FZJ)Z
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 139
    sput p0, Lfr/testudo/spacecorsair/mod/ModShipFx;->lastV:F

    .line 140
    if-nez p1, :cond_28

    .line 141
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    add-long/2addr v2, p2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    .line 142
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    const-wide/16 v4, 0xbb8

    cmp-long v1, v2, v4

    if-gez v1, :cond_16

    .line 150
    :cond_15
    :goto_15
    return v0

    .line 143
    :cond_16
    sget v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    cmpl-float v1, p0, v1

    if-lez v1, :cond_1e

    sput p0, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    .line 144
    :cond_1e
    cmpl-float v1, p0, v6

    if-lez v1, :cond_15

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->learnt:J

    add-long/2addr v2, p2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->learnt:J

    goto :goto_15

    .line 147
    :cond_28
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->sinceBoost:J

    .line 148
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    if-nez v2, :cond_15

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->learnt:J

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-ltz v2, :cond_15

    sget v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    cmpg-float v2, v2, v6

    if-lez v2, :cond_15

    .line 149
    sget v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->cap:F

    const v3, 0x3f8a3d71    # 1.08f

    mul-float/2addr v2, v3

    cmpl-float v2, p0, v2

    if-lez v2, :cond_15

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->popped:Z

    move v0, v1

    goto :goto_15
.end method

.method private static stamp(J)F
    .registers 4

    .prologue
    .line 375
    const-wide/32 v0, 0xf4240

    rem-long v0, p0, v0

    long-to-float v0, v0

    return v0
.end method

.method static steer(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 13

    .prologue
    const/4 v9, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v8, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x0

    .line 199
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShipFx;->TURN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 200
    if-nez v0, :cond_19

    new-array v0, v9, [F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->TURN:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    :cond_19
    aget v1, v0, v4

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    mul-float v2, p2, v8

    add-float/2addr v1, v2

    aput v1, v0, v4

    .line 202
    aget v1, v0, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3eb33333    # 0.35f

    sub-float/2addr v1, v2

    const v2, 0x3fcccccd    # 1.6f

    div-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 203
    cmpg-float v1, v6, v5

    if-lez v1, :cond_40

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v1

    if-nez v1, :cond_41

    .line 216
    :cond_40
    :goto_40
    return-void

    .line 204
    :cond_41
    aget v0, v0, v4

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_7d

    .line 205
    :goto_47
    const v0, 0x3d75c28f    # 0.06f

    const v1, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v6

    add-float/2addr v0, v1

    mul-float v4, p1, v0

    const/high16 v0, 0x40400000    # 3.0f

    const v1, 0x3c83126f    # 0.016f

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 206
    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 207
    sput-boolean v9, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 209
    mul-float v0, v3, p1

    mul-float v1, v0, v8

    neg-float v0, p1

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v0

    move-object v0, p0

    :try_start_69
    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModShipFx;->thruster(Lfr/testudo/spacecorsair/business/Element;FFFFFF)V

    .line 210
    neg-float v0, v3

    mul-float/2addr v0, p1

    mul-float v1, v0, v8

    const v0, 0x3e99999a    # 0.3f

    mul-float v2, p1, v0

    neg-float v3, v3

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModShipFx;->thruster(Lfr/testudo/spacecorsair/business/Element;FFFFFF)V
    :try_end_7a
    .catch Ljava/lang/Throwable; {:try_start_69 .. :try_end_7a} :catch_80
    .catchall {:try_start_69 .. :try_end_7a} :catchall_84

    .line 214
    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_40

    .line 204
    :cond_7d
    const/high16 v3, -0x40800000    # -1.0f

    goto :goto_47

    .line 211
    :catch_80
    move-exception v0

    .line 214
    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_40

    :catchall_84
    move-exception v0

    sput-boolean v7, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 215
    throw v0
.end method

.method static steers(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 194
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private static thruster(Lfr/testudo/spacecorsair/business/Element;FFFFFF)V
    .registers 18

    .prologue
    .line 219
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, p1, p2, v2}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 220
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-float v2, p3, p4

    add-float/2addr v2, p1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, p2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 221
    const v0, 0x3f4ccccd    # 0.8f

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float v5, v0, v1

    .line 222
    const-string v0, "fx_tail_laser_strip"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_52

    const-string v0, "fx_tail_laser_strip"

    .line 223
    :goto_2d
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShipFx;->tv2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f333333    # 0.7f

    const v7, 0x3f59999a    # 0.85f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f0ccccd    # 0.55f

    mul-float v9, v9, p6

    mul-float/2addr v9, v5

    const/4 v10, 0x1

    move/from16 v5, p5

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 224
    return-void

    .line 222
    :cond_52
    const-string v0, "fx_beam"

    goto :goto_2d
.end method
