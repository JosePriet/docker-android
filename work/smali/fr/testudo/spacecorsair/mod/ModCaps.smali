.class public final Lfr/testudo/spacecorsair/mod/ModCaps;
.super Ljava/lang/Object;
.source "ModCaps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModCaps$Profile;
    }
.end annotation


# static fields
.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static boomTick:I

.field private static damageStage:I

.field private static deadSeen:Z

.field private static engineAt:J

.field private static gazBlanked:Ljava/lang/Object;

.field private static gazField:Ljava/lang/reflect/Field;

.field private static gearChecked:Z

.field private static lastDraw:J

.field private static lastLife:F

.field private static level:Ljava/lang/Object;

.field private static lowHullTest:Z

.field private static now:J

.field private static prof:Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

.field private static repairGlow:I

.field private static repairPulse:I

.field private static repairSound:I

.field private static repairTick:I

.field private static shopTick:I

.field private static smokeTick:I

.field private static sparkTick:I

.field private static testWeapon:Ljava/lang/String;

.field private static thrust:F

.field private static wakeTick:I

.field private static warp:I

.field private static wasThrust:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 99
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModCaps;->lastLife:F

    .line 106
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blankStockGaz()V
    .registers 4

    .prologue
    .line 114
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->gazField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_14

    .line 115
    const-class v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    const-string v1, "gazDrawables"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->gazField:Ljava/lang/reflect/Field;

    .line 116
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->gazField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 118
    :cond_14
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->gazField:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 119
    if-eqz v0, :cond_22

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCaps;->gazBlanked:Ljava/lang/Object;

    if-ne v0, v1, :cond_22

    .line 132
    :goto_21
    return-void

    .line 121
    :cond_22
    if-nez v0, :cond_3e

    .line 122
    const/4 v0, 0x5

    new-array v0, v0, [Lfr/testudo/spacecorsair/display/Drawable;

    .line 123
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCaps;->gazField:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 127
    :goto_2d
    const/4 v1, 0x0

    :goto_2e
    array-length v2, v0

    if-ge v1, v2, :cond_41

    aget-object v2, v0, v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eq v2, v3, :cond_3b

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aput-object v2, v0, v1

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2e

    .line 125
    :cond_3e
    check-cast v0, [Lfr/testudo/spacecorsair/display/Drawable;

    goto :goto_2d

    .line 128
    :cond_41
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->gazBlanked:Ljava/lang/Object;
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_43} :catch_44

    goto :goto_21

    .line 129
    :catch_44
    move-exception v0

    goto :goto_21
.end method

.method public static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 26

    .prologue
    .line 438
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v2, :cond_14

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_14

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v2, :cond_15

    .line 537
    :cond_14
    :goto_14
    return-void

    .line 439
    :cond_15
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    move-result-object v20

    .line 440
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v23

    .line 441
    sget-wide v18, Lfr/testudo/spacecorsair/mod/ModCaps;->now:J

    .line 442
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->skin(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 445
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    if-lez v2, :cond_126

    move-object/from16 v0, v20

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v2, :cond_126

    .line 446
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->DMG:[[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v21, v2, v3

    .line 447
    move-object/from16 v0, v21

    array-length v2, v0

    div-int/lit8 v3, v2, 0x2

    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_11b

    const/4 v2, 0x2

    :goto_3f
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v22

    .line 448
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_46
    move/from16 v0, v17

    move/from16 v1, v22

    if-ge v0, v1, :cond_126

    .line 449
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    mul-int/lit8 v4, v17, 0x2

    aget v4, v21, v4

    mul-float v4, v4, v23

    mul-int/lit8 v5, v17, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v5, v21, v5

    mul-float v5, v5, v23

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 450
    const/high16 v2, 0x42380000    # 46.0f

    const v3, 0x3df5c28f    # 0.12f

    const v4, 0x3cf5c28f    # 0.03f

    rem-int/lit8 v5, v17, 0x3

    int-to-float v5, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float v3, v3, v23

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 451
    const-string v2, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    mul-int/lit8 v7, v17, 0x43

    int-to-float v7, v7

    add-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const/4 v12, 0x0

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 452
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_115

    rem-int/lit8 v2, v17, 0x2

    if-nez v2, :cond_115

    .line 453
    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-wide/from16 v0, v18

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

    add-float v24, v2, v3

    .line 454
    const-string v6, "fx_crack"

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v2, 0x3fa66666    # 1.3f

    mul-float v9, v5, v2

    const v2, 0x3fa66666    # 1.3f

    mul-float v10, v5, v2

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    mul-int/lit8 v3, v17, 0x29

    int-to-float v3, v3

    add-float v11, v2, v3

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const v2, 0x3f19999a    # 0.6f

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, v24

    add-float v15, v2, v3

    const/16 v16, 0x0

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 455
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f666666    # 0.9f

    mul-float v13, v5, v6

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3dcccccd    # 0.1f

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float v11, v5, v24

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 448
    :cond_115
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_46

    .line 447
    :cond_11b
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_123

    const/4 v2, 0x4

    goto/16 :goto_3f

    :cond_123
    const/4 v2, 0x7

    goto/16 :goto_3f

    .line 460
    :cond_126
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 461
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModScars;->draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Z)V

    .line 462
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 463
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 464
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 465
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 466
    const/4 v3, 0x3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModTitan;->heat(I)F

    move-result v3

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModX0;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 467
    if-eqz v2, :cond_157

    const/4 v3, 0x0

    sget v4, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModLive;->living(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;ZFZ)V

    .line 468
    :cond_157
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModShield;->draw(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 469
    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTitan;->drawTurrets(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/mod/ModCaps$Profile;)V

    .line 470
    const/4 v2, 0x3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTitan;->heat(I)F

    move-result v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModX0;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 471
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLevDoom;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 472
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModAnchor;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 473
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModHornet;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 474
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 475
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLevFx;->over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 478
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-nez v2, :cond_186

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_38c

    .line 480
    :cond_186
    move-object/from16 v0, v20

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v2, :cond_30a

    .line 481
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->LIGHTS:[[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v14, v2, v3

    .line 482
    array-length v2, v14

    div-int/lit8 v3, v2, 0x5

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_226

    const/16 v2, 0x8

    :goto_19f
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 483
    const/4 v2, 0x0

    move v13, v2

    :goto_1a5
    if-ge v13, v15, :cond_229

    .line 484
    mul-int/lit8 v6, v13, 0x5

    .line 485
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v18

    long-to-double v4, v0

    const-wide v8, 0x4080400000000000L    # 520.0

    mul-int/lit8 v7, v13, 0x5a

    int-to-double v10, v7

    add-double/2addr v8, v10

    div-double/2addr v4, v8

    int-to-double v8, v13

    const-wide v10, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v8, v10

    add-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v11, v2, v3

    .line 486
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v4, v14, v6

    mul-float v4, v4, v23

    add-int/lit8 v5, v6, 0x1

    aget v5, v14, v5

    mul-float v5, v5, v23

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 487
    const v2, 0x3d0f5c29    # 0.035f

    mul-float v2, v2, v23

    const/high16 v3, 0x41000000    # 8.0f

    add-float v5, v2, v3

    .line 488
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const v8, 0x3ecccccd    # 0.4f

    add-int/lit8 v9, v6, 0x2

    aget v9, v14, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const v9, 0x3ecccccd    # 0.4f

    add-int/lit8 v10, v6, 0x3

    aget v10, v14, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const v10, 0x3ecccccd    # 0.4f

    add-int/lit8 v6, v6, 0x4

    aget v6, v14, v6

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const/high16 v6, 0x3e800000    # 0.25f

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v12

    add-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 483
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_1a5

    .line 482
    :cond_226
    const/4 v2, 0x5

    goto/16 :goto_19f

    .line 491
    :cond_229
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->NAV:[[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v13, v2, v3

    .line 492
    const-wide/16 v2, 0x578

    rem-long v2, v18, v2

    .line 493
    const-wide/16 v4, 0xa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_489

    const/high16 v11, 0x3f800000    # 1.0f

    .line 494
    :goto_23d
    const v2, 0x3cf5c28f    # 0.03f

    mul-float v2, v2, v23

    const/high16 v3, 0x41400000    # 12.0f

    add-float v14, v2, v3

    .line 495
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v4, 0x0

    aget v4, v13, v4

    mul-float v4, v4, v23

    const/4 v5, 0x1

    aget v5, v13, v5

    mul-float v5, v5, v23

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 496
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v5, v11

    mul-float/2addr v5, v14

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v6, v11

    mul-float/2addr v6, v14

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e19999a    # 0.15f

    const v10, 0x3dcccccd    # 0.1f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 497
    const-wide/16 v2, 0x2bc

    add-long v2, v2, v18

    const-wide/16 v4, 0x578

    rem-long/2addr v2, v4

    .line 498
    const-wide/16 v4, 0xa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_48e

    const/high16 v11, 0x3f800000    # 1.0f

    .line 499
    :goto_28b
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v4, 0x2

    aget v4, v13, v4

    mul-float v4, v4, v23

    const/4 v5, 0x3

    aget v5, v13, v5

    mul-float v5, v5, v23

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 500
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v5, v11

    mul-float/2addr v5, v14

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v6, v11

    mul-float/2addr v6, v14

    const/4 v7, 0x0

    const v8, 0x3e19999a    # 0.15f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3e99999a    # 0.3f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 501
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_30a

    const-wide/16 v2, 0x834

    rem-long v2, v18, v2

    const-wide/16 v4, 0x5a

    cmp-long v2, v2, v4

    if-gez v2, :cond_30a

    .line 502
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v4, 0x0

    const v5, 0x3ef0a3d7    # 0.47f

    mul-float v5, v5, v23

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 503
    const-string v2, "fx_streak"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v5, v5, v23

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v6, v6, v23

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v8, 0x42b40000    # 90.0f

    add-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 507
    :cond_30a
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_38c

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v2, :cond_38c

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v2, v2, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_38c

    .line 508
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v2, v2, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v3, v3, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float v11, v2, v3

    .line 509
    move-object/from16 v0, v20

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v2, :cond_493

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->RADIUS:[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget v2, v2, v3

    :goto_33d
    mul-float v6, v2, v23

    .line 510
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v18

    long-to-double v4, v0

    const-wide v8, 0x408c200000000000L    # 900.0

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v12, v2, v3

    .line 511
    const-string v2, "fx_hex"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x40133333    # 2.3f

    mul-float/2addr v5, v6

    const v7, 0x40133333    # 2.3f

    mul-float/2addr v6, v7

    move-wide/from16 v0, v18

    long-to-float v7, v0

    const/high16 v8, 0x42f00000    # 120.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    const v13, 0x3d8f5c29    # 0.07f

    const v14, 0x3d75c28f    # 0.06f

    mul-float/2addr v12, v14

    add-float/2addr v12, v13

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 515
    :cond_38c
    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTitan;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/mod/ModCaps$Profile;)V

    .line 516
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSkill;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 517
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFaction;->draw(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 518
    const/4 v2, 0x1

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->drawParticles(Z)V

    .line 519
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 520
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->draw(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 521
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLance;->draw(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 522
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCaps;->lastDraw:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-nez v2, :cond_498

    const-wide/16 v2, 0x10

    :goto_3b1
    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModWeapons;->drawArcs(J)V

    .line 523
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModCaps;->lastDraw:J

    .line 525
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    if-lez v2, :cond_476

    .line 526
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    int-to-float v2, v2

    const v3, 0x44898000    # 1100.0f

    div-float v11, v2, v3

    .line 527
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v17, v2, v11

    .line 528
    const-string v2, "fx_core"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3fcccccd    # 1.6f

    mul-float v6, v6, v17

    add-float/2addr v5, v6

    mul-float v5, v5, v23

    const v6, 0x3f19999a    # 0.6f

    const v7, 0x3fcccccd    # 1.6f

    mul-float v7, v7, v17

    add-float/2addr v6, v7

    mul-float v6, v6, v23

    const/4 v7, 0x0

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v8, v9

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v9, v10

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v10, v12

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v10, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 529
    const-string v12, "fx_shock"

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v13, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x40266666    # 2.6f

    mul-float v3, v3, v17

    add-float/2addr v2, v3

    mul-float v15, v23, v2

    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x40266666    # 2.6f

    mul-float v3, v3, v17

    add-float/2addr v2, v3

    mul-float v16, v23, v2

    const/high16 v2, 0x42b40000    # 90.0f

    mul-float v17, v17, v2

    move-object/from16 v0, v20

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    move/from16 v18, v0

    move-object/from16 v0, v20

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    move/from16 v19, v0

    move-object/from16 v0, v20

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    move/from16 v20, v0

    const v2, 0x3f666666    # 0.9f

    mul-float v21, v11, v2

    const/16 v22, 0x1

    invoke-static/range {v12 .. v22}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 530
    const-string v2, "fx_streak"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40600000    # 3.5f

    mul-float v5, v5, v23

    const v6, 0x3ecccccd    # 0.4f

    add-float/2addr v6, v11

    mul-float/2addr v5, v6

    const v6, 0x3f19999a    # 0.6f

    mul-float v6, v6, v23

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 532
    :cond_476
    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->drawCallout(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 533
    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    goto/16 :goto_14

    .line 534
    :catch_486
    move-exception v2

    goto/16 :goto_14

    .line 493
    :cond_489
    const v11, 0x3e19999a    # 0.15f

    goto/16 :goto_23d

    .line 498
    :cond_48e
    const v11, 0x3e19999a    # 0.15f

    goto/16 :goto_28b

    .line 509
    :cond_493
    const v2, 0x3ee66666    # 0.45f

    goto/16 :goto_33d

    .line 522
    :cond_498
    const-wide/16 v2, 0x64

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModCaps;->lastDraw:J

    sub-long v6, v4, v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J
    :try_end_4a1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4a1} :catch_486

    move-result-wide v2

    goto/16 :goto_3b1
.end method

.method public static drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 27

    .prologue
    .line 361
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLive;->frame()V

    .line 362
    sget v2, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    const/16 v3, 0x1a4

    if-ge v2, v3, :cond_d

    const/16 v2, 0x1a4

    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->budget:I

    .line 363
    :cond_d
    sget v2, Lfr/testudo/spacecorsair/mod/ModLive;->underDraws:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModLive;->underDraws:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_19

    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModFx;->addArea:F

    .line 364
    :cond_19
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v2, :cond_2d

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_2d

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v2, :cond_2e

    .line 433
    :cond_2d
    :goto_2d
    return-void

    .line 365
    :cond_2e
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    move-result-object v20

    .line 366
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v21

    .line 367
    sget-wide v22, Lfr/testudo/spacecorsair/mod/ModCaps;->now:J

    .line 368
    const/4 v2, 0x0

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->drawParticles(Z)V

    .line 370
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v17

    .line 371
    if-eqz v17, :cond_129

    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v2, :cond_129

    .line 372
    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v17

    iget-object v3, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 373
    sget-object v18, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 375
    const/4 v2, 0x1

    :try_start_5b
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 376
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_83

    const-string v2, "player_titan_signature"

    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v18

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v13

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v6, v13

    const/4 v7, 0x0

    const v8, 0x3eb33333    # 0.35f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f19999a    # 0.6f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 377
    :cond_83
    const-string v2, "marker_friendly"

    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v18

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3ff33333    # 1.9f

    mul-float/2addr v5, v13

    const v6, 0x3ff33333    # 1.9f

    mul-float/2addr v6, v13

    move-wide/from16 v0, v22

    long-to-float v7, v0

    const/high16 v8, 0x42b40000    # 90.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const v8, 0x3e99999a    # 0.3f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3e99999a    # 0.3f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 378
    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 379
    if-eqz v2, :cond_126

    iget v3, v2, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v3, :cond_126

    .line 380
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 381
    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v18

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, v17

    iget-object v5, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const v6, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, v6

    move-object/from16 v0, v17

    iget-object v6, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3f8ccccd    # 1.1f

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3eb33333    # 0.35f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 382
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 383
    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v18

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, v17

    iget-object v5, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const v6, 0x3f866666    # 1.05f

    mul-float/2addr v5, v6

    move-object/from16 v0, v17

    iget-object v6, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3f866666    # 1.05f

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f666666    # 0.9f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V
    :try_end_126
    .catchall {:try_start_5b .. :try_end_126} :catchall_2da

    .line 386
    :cond_126
    const/4 v2, 0x0

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 389
    :cond_129
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 390
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWings;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 391
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 392
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModHornet;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 393
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 394
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 395
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 396
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLevDoom;->drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 397
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLevFx;->under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 398
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModMonolith;->active()Z

    move-result v2

    if-nez v2, :cond_15f

    move-object/from16 v0, v20

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v20

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v20

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    move-object/from16 v2, p0

    move/from16 v3, v21

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModVfx;->shipTrail(Lfr/testudo/spacecorsair/business/Element;FFFFF)V

    .line 399
    :cond_15f
    move-object/from16 v0, v20

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v20

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v20

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCaps;->engineAt:J

    sub-long v8, v22, v2

    move-object/from16 v3, p0

    move/from16 v4, v21

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModShipFx;->engine(Lfr/testudo/spacecorsair/business/player/PlayerShip;FFFFJ)V

    .line 400
    sput-wide v22, Lfr/testudo/spacecorsair/mod/ModCaps;->engineAt:J

    .line 402
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->flames:Z

    if-eqz v2, :cond_2fc

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModMonolith;->active()Z

    move-result v2

    if-nez v2, :cond_2fc

    .line 403
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->ENGINES:[[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v24, v2, v3

    .line 404
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_2df

    const v2, 0x3e75c28f    # 0.24f

    move/from16 v18, v2

    .line 405
    :goto_197
    const/4 v2, 0x0

    move/from16 v19, v2

    :goto_19a
    add-int/lit8 v2, v19, 0x2

    move-object/from16 v0, v24

    array-length v3, v0

    if-ge v2, v3, :cond_2fc

    .line 406
    add-int/lit8 v2, v19, 0x2

    aget v2, v24, v2

    mul-float v2, v2, v21

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v2

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_2f3

    const v2, 0x3d8f5c29    # 0.07f

    :goto_1b4
    mul-float v2, v2, v21

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v25

    .line 407
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v4, v24, v19

    mul-float v4, v4, v21

    add-int/lit8 v5, v19, 0x1

    aget v5, v24, v5

    mul-float v5, v5, v21

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 409
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    const v3, 0x3d23d70a    # 0.04f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2d4

    .line 410
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v5, v5, v25

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v6, v6, v25

    const/4 v7, 0x0

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v11, 0x3f4ccccd    # 0.8f

    sget v12, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 411
    const v2, 0x3f6147ae    # 0.88f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 412
    const/high16 v3, 0x3f000000    # 0.5f

    sget v4, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    mul-float/2addr v3, v4

    add-float v3, v3, v18

    mul-float v3, v3, v21

    mul-float/2addr v3, v2

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-eqz v2, :cond_2f8

    const v2, 0x3faccccd    # 1.35f

    :goto_223
    mul-float v6, v3, v2

    .line 413
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v4, v24, v19

    mul-float v4, v4, v21

    add-int/lit8 v5, v19, 0x1

    aget v5, v24, v5

    mul-float v5, v5, v21

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 414
    const-string v2, "fx_flame"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, v25

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 415
    const-string v7, "fx_glow"

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v2, 0x404ccccd    # 3.2f

    mul-float v10, v25, v2

    const v2, 0x3f666666    # 0.9f

    mul-float v11, v6, v2

    move-object/from16 v0, p0

    iget v12, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    move-object/from16 v0, v20

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v20

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v20

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v2, 0x3eb33333    # 0.35f

    sget v3, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    mul-float v16, v2, v3

    const/16 v17, 0x1

    invoke-static/range {v7 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 416
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v4, v24, v19

    mul-float v4, v4, v21

    add-int/lit8 v5, v19, 0x1

    aget v5, v24, v5

    mul-float v5, v5, v21

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 417
    const-string v2, "fx_flame"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3f333333    # 0.7f

    mul-float v5, v5, v25

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 405
    :cond_2d4
    add-int/lit8 v2, v19, 0x3

    move/from16 v19, v2

    goto/16 :goto_19a

    .line 386
    :catchall_2da
    move-exception v2

    const/4 v3, 0x0

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 387
    throw v2

    .line 404
    :cond_2df
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    if-eqz v2, :cond_2ec

    const v2, 0x3e3851ec    # 0.18f

    move/from16 v18, v2

    goto/16 :goto_197

    :cond_2ec
    const v2, 0x3e051eb8    # 0.13f

    move/from16 v18, v2

    goto/16 :goto_197

    .line 406
    :cond_2f3
    const v2, 0x3d4ccccd    # 0.05f

    goto/16 :goto_1b4

    .line 412
    :cond_2f8
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_223

    .line 421
    :cond_2fc
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-nez v2, :cond_308

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v2, :cond_2d

    .line 422
    :cond_308
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v22

    long-to-double v4, v0

    const-wide v6, 0x4085e00000000000L    # 700.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v14, v2, v3

    .line 423
    move-object/from16 v0, v20

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v2, :cond_3d7

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->RADIUS:[F

    move-object/from16 v0, v20

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget v2, v2, v3

    mul-float v2, v2, v21

    move v13, v2

    .line 426
    :goto_32e
    const-string v2, "fx_glow"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x40266666    # 2.6f

    mul-float/2addr v5, v13

    const v6, 0x40266666    # 2.6f

    mul-float/2addr v6, v13

    const/4 v7, 0x0

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    move-object/from16 v0, v20

    iget-boolean v11, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v11, :cond_3df

    const v11, 0x3e6147ae    # 0.22f

    :goto_35a
    const v12, 0x3d75c28f    # 0.06f

    mul-float/2addr v12, v14

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 427
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-nez v2, :cond_36f

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->alien:Z

    if-eqz v2, :cond_2d

    .line 428
    :cond_36f
    move-wide/from16 v0, v22

    long-to-float v2, v0

    const/high16 v3, 0x42200000    # 40.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float v7, v2, v3

    .line 429
    const-string v2, "fx_shock"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x40166666    # 2.35f

    mul-float/2addr v5, v13

    const v6, 0x40166666    # 2.35f

    mul-float/2addr v6, v13

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    const v11, 0x3e23d70a    # 0.16f

    const v12, 0x3da3d70a    # 0.08f

    mul-float/2addr v12, v14

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 430
    const-string v2, "fx_shock"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x40033333    # 2.05f

    mul-float/2addr v5, v13

    const v6, 0x40033333    # 2.05f

    mul-float/2addr v6, v13

    neg-float v7, v7

    const v8, 0x3fb33333    # 1.4f

    mul-float/2addr v7, v8

    move-object/from16 v0, v20

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    move-object/from16 v0, v20

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    move-object/from16 v0, v20

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    const v11, 0x3df5c28f    # 0.12f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_2d

    .line 423
    :cond_3d7
    const v2, 0x3ee66666    # 0.45f

    mul-float v2, v2, v21

    move v13, v2

    goto/16 :goto_32e

    .line 426
    :cond_3df
    const v11, 0x3e0f5c29    # 0.14f

    goto/16 :goto_35a
.end method

.method private static emitDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/mod/ModCaps$Profile;JF)V
    .registers 25

    .prologue
    .line 314
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->DMG:[[F

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v17, v2, v3

    .line 315
    move-object/from16 v0, v17

    array-length v2, v0

    div-int/lit8 v3, v2, 0x2

    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1bb

    const/4 v2, 0x2

    :goto_13
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v18

    .line 316
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->smokeTick:I

    int-to-long v2, v2

    sub-long v2, v2, p2

    long-to-int v2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->smokeTick:I

    .line 317
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->smokeTick:I

    if-gtz v2, :cond_127

    .line 318
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1c6

    const/16 v2, 0x37

    :goto_2a
    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->smokeTick:I

    .line 319
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    move/from16 v0, v18

    int-to-double v4, v0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    mul-int/lit8 v2, v2, 0x2

    .line 320
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v5, v17, v2

    mul-float v5, v5, p4

    add-int/lit8 v2, v2, 0x1

    aget v2, v17, v2

    mul-float v2, v2, p4

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 321
    const v2, 0x3e3851ec    # 0.18f

    const v3, 0x3ea3d70a    # 0.32f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    .line 322
    const-string v2, "fx_smoke"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float/2addr v5, v6

    const/high16 v6, -0x3e380000    # -25.0f

    const/high16 v7, 0x41c80000    # 25.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v6, v7

    const/high16 v7, -0x3e380000    # -25.0f

    const/high16 v8, 0x41c80000    # 25.0f

    invoke-static {v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    add-float/2addr v6, v7

    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_1d3

    const v7, 0x45098000    # 2200.0f

    :goto_8e
    const v8, 0x3da3d70a    # 0.08f

    mul-float v8, v8, p4

    const/high16 v9, 0x41a00000    # 20.0f

    add-float/2addr v8, v9

    const v9, 0x3e75c28f    # 0.24f

    mul-float v9, v9, p4

    const/high16 v11, 0x42480000    # 50.0f

    add-float/2addr v9, v11

    .line 323
    sget v11, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v12, 0x1

    if-ne v11, v12, :cond_1d7

    const v13, 0x3f0ccccd    # 0.55f

    :goto_a6
    const/4 v14, 0x0

    const/4 v15, 0x1

    move v11, v10

    move v12, v10

    .line 322
    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 324
    const v2, 0x3f99999a    # 1.2f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 325
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_127

    .line 326
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1dc

    const/4 v2, 0x2

    :goto_c2
    move/from16 v0, v18

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, v4

    double-to-int v2, v2

    mul-int/lit8 v2, v2, 0x2

    .line 327
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v5, v17, v2

    mul-float v5, v5, p4

    add-int/lit8 v2, v2, 0x1

    aget v2, v17, v2

    mul-float v2, v2, p4

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 328
    const-string v2, "fx_fire"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, -0x3e600000    # -20.0f

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    const/high16 v6, -0x3e600000    # -20.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    const/high16 v7, 0x44020000    # 520.0f

    const v8, 0x3d4ccccd    # 0.05f

    mul-float v8, v8, p4

    const/high16 v9, 0x41800000    # 16.0f

    add-float/2addr v8, v9

    const v9, 0x3dcccccd    # 0.1f

    mul-float v9, v9, p4

    const/high16 v10, 0x41f00000    # 30.0f

    add-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3ee66666    # 0.45f

    const v12, 0x3f333333    # 0.7f

    invoke-static {v11, v12}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v11

    const v12, 0x3e4ccccd    # 0.2f

    const v13, 0x3f733333    # 0.95f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 331
    :cond_127
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1e3

    .line 332
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->sparkTick:I

    int-to-long v2, v2

    sub-long v2, v2, p2

    long-to-int v2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->sparkTick:I

    .line 333
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->sparkTick:I

    if-gtz v2, :cond_1e3

    .line 334
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1df

    const/16 v2, 0xa0

    :goto_13f
    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->sparkTick:I

    .line 335
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    move/from16 v0, v18

    int-to-double v4, v0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    mul-int/lit8 v2, v2, 0x2

    .line 336
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v5, v17, v2

    mul-float v5, v5, p4

    add-int/lit8 v2, v2, 0x1

    aget v2, v17, v2

    mul-float v2, v2, p4

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 337
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_166
    const/4 v2, 0x4

    move/from16 v0, v16

    if-ge v0, v2, :cond_1e3

    .line 338
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v6, v2, v4

    .line 339
    const/high16 v2, 0x42f00000    # 120.0f

    const/high16 v3, 0x43a00000    # 320.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v8

    .line 340
    const-string v2, "fx_spark"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v5, v10

    mul-float/2addr v5, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v8

    const/high16 v7, 0x43af0000    # 350.0f

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const/high16 v12, 0x3f000000    # 0.5f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 341
    const v2, 0x3d75c28f    # 0.06f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 342
    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 337
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_166

    .line 315
    :cond_1bb
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1c3

    const/4 v2, 0x4

    goto/16 :goto_13

    :cond_1c3
    const/4 v2, 0x7

    goto/16 :goto_13

    .line 318
    :cond_1c6
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1cf

    const/16 v2, 0x5a

    goto/16 :goto_2a

    :cond_1cf
    const/16 v2, 0x96

    goto/16 :goto_2a

    .line 322
    :cond_1d3
    const/high16 v7, 0x44c80000    # 1600.0f

    goto/16 :goto_8e

    .line 323
    :cond_1d7
    const v13, 0x3f4ccccd    # 0.8f

    goto/16 :goto_a6

    .line 326
    :cond_1dc
    const/4 v2, 0x4

    goto/16 :goto_c2

    .line 334
    :cond_1df
    const/16 v2, 0x17c

    goto/16 :goto_13f

    .line 346
    :cond_1e3
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_26f

    .line 347
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->boomTick:I

    int-to-long v2, v2

    sub-long v2, v2, p2

    long-to-int v2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->boomTick:I

    .line 348
    sget v2, Lfr/testudo/spacecorsair/mod/ModCaps;->boomTick:I

    if-gtz v2, :cond_26f

    .line 349
    const/high16 v2, 0x44af0000    # 1400.0f

    const v3, 0x45228000    # 2600.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    float-to-int v2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->boomTick:I

    .line 350
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    move/from16 v0, v18

    int-to-double v4, v0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    mul-int/lit8 v2, v2, 0x2

    .line 351
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v5, v17, v2

    mul-float v5, v5, p4

    add-int/lit8 v2, v2, 0x1

    aget v2, v17, v2

    mul-float v2, v2, p4

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 352
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43960000    # 300.0f

    const v8, 0x3cf5c28f    # 0.03f

    mul-float v8, v8, p4

    const v9, 0x3df5c28f    # 0.12f

    mul-float v9, v9, p4

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3eb33333    # 0.35f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 353
    const-string v2, "fx_fire"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x44160000    # 600.0f

    const v8, 0x3d23d70a    # 0.04f

    mul-float v8, v8, p4

    const v9, 0x3dcccccd    # 0.1f

    mul-float v9, v9, p4

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f000000    # 0.5f

    const v12, 0x3e19999a    # 0.15f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 356
    :cond_26f
    return-void
.end method

.method public static onBayLaunch(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 21

    .prologue
    .line 542
    :try_start_0
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    move-result-object v18

    .line 543
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v19

    .line 544
    const/4 v2, -0x1

    move/from16 v17, v2

    :goto_b
    const/4 v2, 0x1

    move/from16 v0, v17

    if-gt v0, v2, :cond_115

    .line 545
    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v2, :cond_ec

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModFxData;->NAV:[[F

    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v2, v2, v3

    move-object v4, v2

    .line 546
    :goto_1f
    if-nez v4, :cond_f0

    move/from16 v0, v17

    int-to-float v2, v0

    mul-float v2, v2, v19

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    move v3, v2

    .line 547
    :goto_2b
    if-nez v4, :cond_102

    const/4 v2, 0x0

    .line 548
    :goto_2e
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v3, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 549
    const-string v2, "fx_core"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43af0000    # 350.0f

    const v8, 0x3d4ccccd    # 0.05f

    mul-float v8, v8, v19

    const v9, 0x3e3851ec    # 0.18f

    mul-float v9, v9, v19

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f19999a    # 0.6f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 550
    const-string v2, "fx_ring"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43fa0000    # 500.0f

    const v8, 0x3d4ccccd    # 0.05f

    mul-float v8, v8, v19

    const v9, 0x3e99999a    # 0.3f

    mul-float v9, v9, v19

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f19999a    # 0.6f

    const v13, 0x3f4ccccd    # 0.8f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 551
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_8b
    const/4 v2, 0x5

    move/from16 v0, v16

    if-ge v0, v2, :cond_10f

    .line 552
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v2, v3

    mul-int/lit8 v3, v17, 0x5a

    int-to-float v3, v3

    add-float/2addr v2, v3

    const/high16 v3, -0x3e380000    # -25.0f

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 553
    const/high16 v2, 0x43480000    # 200.0f

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v8

    .line 554
    const-string v2, "fx_spark"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v5, v10

    mul-float/2addr v5, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v8

    const/high16 v7, 0x43d20000    # 420.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const v10, 0x3f19999a    # 0.6f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f333333    # 0.7f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 555
    const v2, 0x3d8f5c29    # 0.07f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 556
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 551
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_8b

    .line 545
    :cond_ec
    const/4 v2, 0x0

    move-object v4, v2

    goto/16 :goto_1f

    .line 546
    :cond_f0
    if-gez v17, :cond_fe

    const/4 v2, 0x0

    aget v2, v4, v2

    :goto_f5
    mul-float v2, v2, v19

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    move v3, v2

    goto/16 :goto_2b

    :cond_fe
    const/4 v2, 0x2

    aget v2, v4, v2

    goto :goto_f5

    .line 547
    :cond_102
    if-gez v17, :cond_10b

    const/4 v2, 0x1

    aget v2, v4, v2

    :goto_107
    mul-float v2, v2, v19

    goto/16 :goto_2e

    :cond_10b
    const/4 v2, 0x3

    aget v2, v4, v2

    goto :goto_107

    .line 544
    :cond_10f
    add-int/lit8 v2, v17, 0x2

    move/from16 v17, v2

    goto/16 :goto_b

    .line 559
    :cond_115
    const-string v2, "bay_launch"

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3f800000    # 1.0f

    const-wide/16 v6, 0x190

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_121} :catch_122

    .line 563
    :goto_121
    return-void

    .line 560
    :catch_122
    move-exception v2

    goto :goto_121
.end method

.method static profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;
    .registers 12

    .prologue
    const v10, 0x3ecccccd    # 0.4f

    const v9, 0x3ee66666    # 0.45f

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 31
    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    .line 32
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->prof:Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    if-eqz v0, :cond_19

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->prof:Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-ne v0, v5, :cond_19

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->prof:Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    .line 73
    :goto_18
    return-object v0

    .line 33
    :cond_19
    new-instance v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;-><init>()V

    .line 34
    iput-object v5, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    .line 35
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v6

    .line 36
    iput-object v6, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    .line 39
    if-eqz v6, :cond_c7

    .line 40
    iget-object v3, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    .line 41
    iget v0, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    .line 42
    iget v0, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->tech:I

    .line 43
    iget v5, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->maxModTech(I)I

    move-result v5

    if-lt v0, v5, :cond_c4

    move v0, v1

    :goto_39
    iput-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    move-object v0, v3

    .line 51
    :goto_3c
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFxData;->index(Ljava/lang/String;)I

    move-result v0

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    .line 52
    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    const/4 v3, 0x6

    if-ne v0, v3, :cond_ff

    move v0, v1

    :goto_48
    iput-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    .line 53
    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_5d

    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    const/4 v3, 0x4

    if-eq v0, v3, :cond_5d

    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    const/4 v3, 0x5

    if-eq v0, v3, :cond_5d

    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v0, :cond_102

    :cond_5d
    move v0, v1

    :goto_5e
    iput-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    .line 55
    if-eqz v6, :cond_105

    iget v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v0, :cond_105

    move v0, v1

    :goto_67
    iput-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->flames:Z

    .line 56
    if-nez v6, :cond_108

    const-string v0, ""

    .line 57
    :goto_6d
    const-string v3, "Crimson Reavers"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10c

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    const v0, 0x3e4ccccd    # 0.2f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    iput v9, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    const v0, 0x3e19999a    # 0.15f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    .line 68
    :cond_89
    :goto_89
    if-eqz v6, :cond_215

    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShipStyle;->engine(Ljava/lang/String;)I

    move-result v0

    .line 69
    :goto_91
    if-ltz v0, :cond_af

    shr-int/lit8 v3, v0, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v3, v5

    iput v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    shr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v3, v5

    iput v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v0, v3

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    .line 70
    :cond_af
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModCaps;->prof:Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    .line 71
    sput v2, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    .line 72
    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    if-eqz v0, :cond_c1

    const-string v0, "corsair_lowhull"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModCaps;->lowHullTest:Z

    :cond_c1
    move-object v0, v4

    .line 73
    goto/16 :goto_18

    :cond_c4
    move v0, v2

    .line 43
    goto/16 :goto_39

    .line 45
    :cond_c7
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    if-nez v0, :cond_f4

    const-string v0, ""

    .line 46
    :goto_cd
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v3

    iput v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->cls:I

    .line 47
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->originalTech(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v3

    .line 48
    const/4 v7, 0x3

    if-lt v3, v7, :cond_fb

    move v3, v1

    :goto_db
    iput-boolean v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    .line 49
    iget-object v3, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    sget-object v7, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;->ALIEN_UFO:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    if-eq v3, v7, :cond_ef

    iget-object v3, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    sget-object v7, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;->ALIEN_RAT:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    if-eq v3, v7, :cond_ef

    iget-object v3, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    sget-object v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;->ALIEN_BLATTE:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    if-ne v3, v5, :cond_fd

    :cond_ef
    move v3, v1

    :goto_f0
    iput-boolean v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->alien:Z

    goto/16 :goto_3c

    .line 45
    :cond_f4
    iget-object v0, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_cd

    :cond_fb
    move v3, v2

    .line 48
    goto :goto_db

    :cond_fd
    move v3, v2

    .line 49
    goto :goto_f0

    :cond_ff
    move v0, v2

    .line 52
    goto/16 :goto_48

    :cond_102
    move v0, v2

    .line 53
    goto/16 :goto_5e

    :cond_105
    move v0, v2

    .line 55
    goto/16 :goto_67

    .line 56
    :cond_108
    iget-object v0, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->faction:Ljava/lang/String;

    goto/16 :goto_6d

    .line 58
    :cond_10c
    const-string v3, "Developers"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12a

    const v0, 0x3eb33333    # 0.35f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v0, 0x3e99999a    # 0.3f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v9, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 59
    :cond_12a
    const-string v3, "Varn Syndicate"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_145

    const/high16 v0, 0x3f400000    # 0.75f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    iput v9, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v0, 0x3f333333    # 0.7f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    iput v10, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 60
    :cond_145
    const-string v3, "Ironclad Militia"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_163

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const/high16 v0, 0x3f400000    # 0.75f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    const v0, 0x3eb33333    # 0.35f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const v0, 0x3f4ccccd    # 0.8f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v10, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 61
    :cond_163
    const-string v3, "Helion Combine"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17f

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v0, 0x3f666666    # 0.9f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v9, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const v0, 0x3f59999a    # 0.85f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v10, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 62
    :cond_17f
    iget-boolean v3, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->alien:Z

    if-eqz v3, :cond_191

    const v0, 0x3f333333    # 0.7f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const v0, 0x3eb33333    # 0.35f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 63
    :cond_191
    if-eqz v6, :cond_1b7

    const-string v3, "leviathan"

    iget-object v5, v6, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b7

    const v0, 0x3f19999a    # 0.6f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v0, 0x3f6147ae    # 0.88f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v0, 0x3f0ccccd    # 0.55f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const v0, 0x3f59999a    # 0.85f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 64
    :cond_1b7
    const-string v3, "Spartan Republic"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d7

    const v0, 0x3f4ccccd    # 0.8f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v0, 0x3f6b851f    # 0.92f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const/high16 v0, 0x3f400000    # 0.75f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 65
    :cond_1d7
    const-string v3, "Frontier Authority"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f6

    const v0, 0x3ef0a3d7    # 0.47f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v0, 0x3f4ccccd    # 0.8f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    iput v9, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    const v0, 0x3f266666    # 0.65f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 66
    :cond_1f6
    const-string v3, "Kre\'tari Brood"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    const v0, 0x3f451eb8    # 0.77f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v0, 0x3eb851ec    # 0.36f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    const v0, 0x3f4ccccd    # 0.8f

    iput v0, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ar:F

    iput v10, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ag:F

    iput v8, v4, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->ab:F

    goto/16 :goto_89

    .line 68
    :cond_215
    const/4 v0, -0x1

    goto/16 :goto_91
.end method

.method static size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 2

    .prologue
    .line 135
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v0, v0

    return v0
.end method

.method private static testWeapon(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 4

    .prologue
    .line 84
    const-string v0, "corsair_weapon"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_16

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCaps;->testWeapon:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 94
    :cond_16
    :goto_16
    return-void

    .line 87
    :cond_17
    :try_start_17
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->laser:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 88
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->of(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 89
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->applyGear()V

    .line 90
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->testWeapon:Ljava/lang/String;
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_3b} :catch_3c

    goto :goto_16

    .line 91
    :catch_3c
    move-exception v1

    .line 92
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCaps;->testWeapon:Ljava/lang/String;

    goto :goto_16
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 28

    .prologue
    .line 142
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->boot()V

    .line 143
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->prices()V

    .line 144
    :try_start_6
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->tick()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9} :catch_512

    .line 145
    :goto_9
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->drain()V

    .line 146
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->settleElites()V

    .line 148
    if-eqz p0, :cond_20

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v6, :cond_20

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v7, 0x0

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_46

    :cond_20
    const/4 v6, 0x1

    .line 149
    :goto_21
    if-eqz v6, :cond_48

    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModCaps;->deadSeen:Z

    if-nez v7, :cond_48

    const/4 v6, 0x1

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->deadSeen:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/Mod;->dronesOnDeath()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->playerDied()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerDied()V

    .line 151
    :cond_33
    :goto_33
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModCaps;->now:J

    add-long v6, v6, p1

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModCaps;->now:J

    .line 152
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v6, :cond_45

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-eqz v6, :cond_55

    .line 311
    :cond_45
    :goto_45
    return-void

    .line 148
    :cond_46
    const/4 v6, 0x0

    goto :goto_21

    .line 150
    :cond_48
    if-nez v6, :cond_33

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->deadSeen:Z

    if-eqz v6, :cond_33

    const/4 v6, 0x0

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->deadSeen:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModAlerts;->reset()V

    goto :goto_33

    .line 153
    :cond_55
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->profile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModCaps$Profile;

    move-result-object v21

    .line 154
    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v7, v6, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    .line 155
    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v6, v6, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 156
    sget v8, Lfr/testudo/spacecorsair/mod/ModCaps;->shopTick:I

    int-to-long v8, v8

    sub-long v8, v8, p1

    long-to-int v8, v8

    sput v8, Lfr/testudo/spacecorsair/mod/ModCaps;->shopTick:I

    .line 157
    sget v8, Lfr/testudo/spacecorsair/mod/ModCaps;->shopTick:I

    if-gtz v8, :cond_bf

    .line 158
    const/16 v8, 0x3e8

    sput v8, Lfr/testudo/spacecorsair/mod/ModCaps;->shopTick:I

    .line 159
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWeapons;->stockShops()V

    .line 160
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLance;->slowTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 161
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->testWeapon(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 162
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->testSpawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 163
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDev;->testV30(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 164
    const-string v8, "corsair_doomhold"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v8

    sput-boolean v8, Lfr/testudo/spacecorsair/mod/ModTitan;->holdFire:Z

    .line 165
    const-string v8, "corsair_doomtest"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v8

    move-object/from16 v0, p0

    invoke-static {v0, v8}, Lfr/testudo/spacecorsair/mod/ModTitan;->doomTest(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V

    .line 166
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModFaction;->testTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 167
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModRep;->testTick()V

    .line 169
    const-string v8, "corsair_level"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 170
    if-eqz v8, :cond_bf

    .line 172
    :try_start_a5
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 173
    sget-object v9, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v9, v9, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v9, v9, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v9, v9, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    if-ge v9, v8, :cond_bf

    sget-object v9, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v9, v9, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v9, v9, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iput v8, v9, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_bf} :catch_515

    .line 177
    :cond_bf
    :goto_bf
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModTestMode;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 178
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModPrologue;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 179
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModComms;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 180
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModDerelict;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 181
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModSector;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 182
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModPolice;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 183
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModCcef;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 184
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModElite;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 185
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModResolute;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 186
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 187
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModHelion;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 188
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 189
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 190
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 191
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModLance;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 192
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModRep;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 193
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModAlerts;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 194
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModShield;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 195
    invoke-static/range {p1 .. p2}, Lfr/testudo/spacecorsair/mod/ModGear;->tick(J)V

    .line 196
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCapitals;->checkDestroyed()V

    .line 197
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 198
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCaps;->level:Ljava/lang/Object;

    if-eq v6, v8, :cond_15d

    .line 199
    sput-object v6, Lfr/testudo/spacecorsair/mod/ModCaps;->level:Ljava/lang/Object;

    .line 200
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFx;->clear()V

    .line 201
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->clear()V

    .line 202
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->clear()V

    .line 203
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->clear()V

    .line 204
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->onLevel()V

    .line 205
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCapitals;->onLevel()V

    .line 206
    const/4 v6, 0x1

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModArt;->freeReq:Z

    .line 207
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/Mod;->dronesOnSector(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 208
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->clear()V

    .line 209
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->onLevel()V

    .line 210
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLance;->onLevel()V

    .line 211
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWreck;->onLevel()V

    .line 212
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->onLevel()V

    .line 213
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->resetPlayer(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 214
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDerelict;->onLevel(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 215
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModSector;->onLevel(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 216
    if-nez v7, :cond_15d

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-nez v6, :cond_148

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-eqz v6, :cond_15d

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    if-eqz v6, :cond_15d

    .line 217
    :cond_148
    const/16 v6, 0x44c

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    .line 218
    const-string v8, "warp_in"

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v6, :cond_174

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_156
    const/high16 v9, 0x3f800000    # 1.0f

    const-wide/16 v10, 0x7d0

    invoke-static {v8, v6, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 221
    :cond_15d
    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->flames:Z

    if-eqz v6, :cond_166

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCaps;->blankStockGaz()V

    .line 222
    :cond_166
    if-nez v7, :cond_16e

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-eqz v6, :cond_178

    .line 223
    :cond_16e
    const/4 v6, 0x0

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModSound;->rumble(F)V

    goto/16 :goto_45

    .line 218
    :cond_174
    const v6, 0x3f333333    # 0.7f

    goto :goto_156

    .line 226
    :cond_178
    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->gearChecked:Z

    if-nez v6, :cond_182

    .line 228
    const/4 v6, 0x1

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->gearChecked:Z

    .line 229
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLock;->onShipChanged()V

    .line 231
    :cond_182
    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->lowHullTest:Z

    if-eqz v6, :cond_19e

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_19e

    .line 232
    const/4 v6, 0x0

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->lowHullTest:Z

    .line 233
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v7, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iput v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 235
    :cond_19e
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isPousee:Z

    if-eqz v6, :cond_245

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-eqz v6, :cond_238

    const/high16 v6, 0x3f800000    # 1.0f

    .line 236
    :goto_1ac
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    sub-float/2addr v6, v8

    const/high16 v8, 0x3f800000    # 1.0f

    move-wide/from16 v0, p1

    long-to-float v9, v0

    const/high16 v10, 0x43340000    # 180.0f

    div-float/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v6, v8

    add-float/2addr v6, v7

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    .line 237
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCaps;->size(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v22

    .line 240
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isPousee:Z

    if-eqz v6, :cond_248

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wasThrust:Z

    if-nez v6, :cond_248

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->flames:Z

    if-eqz v6, :cond_248

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-eqz v6, :cond_248

    .line 241
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFxData;->ENGINES:[[F

    move-object/from16 v0, v21

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v23, v6, v7

    .line 242
    const/4 v6, 0x0

    move/from16 v20, v6

    :goto_1e6
    add-int/lit8 v6, v20, 0x2

    move-object/from16 v0, v23

    array-length v7, v0

    if-ge v6, v7, :cond_248

    .line 243
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v8, v23, v20

    mul-float v8, v8, v22

    add-int/lit8 v9, v20, 0x1

    aget v9, v23, v9

    mul-float v9, v9, v22

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v8, v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 244
    const-string v6, "fx_core"

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x43820000    # 260.0f

    const v12, 0x3d75c28f    # 0.06f

    mul-float v12, v12, v22

    const v13, 0x3e23d70a    # 0.16f

    mul-float v13, v13, v22

    move-object/from16 v0, v21

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    move-object/from16 v0, v21

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    move-object/from16 v0, v21

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    move/from16 v16, v0

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x1

    const/16 v19, 0x0

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 242
    add-int/lit8 v6, v20, 0x3

    move/from16 v20, v6

    goto :goto_1e6

    .line 235
    :cond_238
    const v6, 0x3eb33333    # 0.35f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->curPouseePourcentage:F

    const/high16 v8, 0x43200000    # 160.0f

    div-float/2addr v7, v8

    add-float/2addr v6, v7

    goto/16 :goto_1ac

    :cond_245
    const/4 v6, 0x0

    goto/16 :goto_1ac

    .line 247
    :cond_248
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isPousee:Z

    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wasThrust:Z

    .line 250
    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-eqz v6, :cond_4af

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    if-eqz v6, :cond_4af

    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->thrust:F

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v6, :cond_4aa

    const v6, 0x3ee66666    # 0.45f

    :goto_265
    mul-float/2addr v6, v7

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModSound;->rumble(F)V

    .line 254
    :goto_269
    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->flames:Z

    if-eqz v6, :cond_329

    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->top:Z

    if-eqz v6, :cond_329

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6}, Lfr/testudo/spacecorsair/engine/Vector2;->length()F

    move-result v6

    const v7, 0x3f99999a    # 1.2f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_329

    .line 255
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wakeTick:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wakeTick:I

    .line 256
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wakeTick:I

    if-gtz v6, :cond_329

    .line 257
    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v6, :cond_4b5

    const/16 v6, 0x2d

    :goto_298
    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->wakeTick:I

    .line 258
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModFxData;->ENGINES:[[F

    move-object/from16 v0, v21

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v6, v6, v7

    .line 259
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    array-length v7, v6

    div-int/lit8 v7, v7, 0x3

    int-to-double v10, v7

    mul-double/2addr v8, v10

    double-to-int v7, v8

    mul-int/lit8 v7, v7, 0x3

    .line 260
    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v10, v6, v7

    mul-float v10, v10, v22

    add-int/lit8 v7, v7, 0x1

    aget v6, v6, v7

    const v7, 0x3cf5c28f    # 0.03f

    add-float/2addr v6, v7

    mul-float v6, v6, v22

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v8, v9, v10, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 261
    const-string v6, "fx_smoke"

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, -0x3ee00000    # -10.0f

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v10, -0x3ee00000    # -10.0f

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    move-object/from16 v0, v21

    iget-boolean v11, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->titan:Z

    if-eqz v11, :cond_4b9

    const/high16 v11, 0x44c80000    # 1600.0f

    :goto_2eb
    const v12, 0x3d4ccccd    # 0.05f

    mul-float v12, v12, v22

    const v13, 0x3e23d70a    # 0.16f

    mul-float v13, v13, v22

    move-object/from16 v0, v21

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->er:F

    const v15, 0x3f333333    # 0.7f

    mul-float/2addr v14, v15

    const v15, 0x3e99999a    # 0.3f

    add-float/2addr v14, v15

    move-object/from16 v0, v21

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eg:F

    const v16, 0x3f333333    # 0.7f

    mul-float v15, v15, v16

    const v16, 0x3e99999a    # 0.3f

    add-float v15, v15, v16

    move-object/from16 v0, v21

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->eb:F

    move/from16 v16, v0

    const v17, 0x3f333333    # 0.7f

    mul-float v16, v16, v17

    const v17, 0x3e99999a    # 0.3f

    add-float v16, v16, v17

    const v17, 0x3e6147ae    # 0.22f

    const/16 v18, 0x1

    const/16 v19, 0x0

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 267
    :cond_329
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->lastLife:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_34e

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->lastLife:F

    const v8, 0x3c23d70a    # 0.01f

    add-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_34e

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    cmpg-float v6, v6, v7

    if-gez v6, :cond_34e

    const/16 v6, 0x258

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairGlow:I

    .line 268
    :cond_34e
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->lastLife:F

    .line 269
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairGlow:I

    if-lez v6, :cond_455

    .line 270
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairGlow:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairGlow:I

    .line 271
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairTick:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairTick:I

    .line 272
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairPulse:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairPulse:I

    .line 273
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairSound:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairSound:I

    .line 274
    move-object/from16 v0, v21

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    if-eqz v6, :cond_4bd

    const-string v6, "crimson_throne"

    move-object/from16 v0, v21

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->hull:Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    iget-object v7, v7, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4bd

    const/4 v6, 0x1

    .line 275
    :goto_38d
    if-eqz v6, :cond_4c0

    const/high16 v14, 0x3f800000    # 1.0f

    :goto_391
    if-eqz v6, :cond_4c5

    const v15, 0x3f19999a    # 0.6f

    :goto_396
    if-eqz v6, :cond_4c9

    const v16, 0x3e4ccccd    # 0.2f

    .line 276
    :goto_39b
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->repairTick:I

    if-gtz v7, :cond_40f

    move-object/from16 v0, v21

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v7, :cond_40f

    .line 277
    const/16 v7, 0x6e

    sput v7, Lfr/testudo/spacecorsair/mod/ModCaps;->repairTick:I

    .line 278
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModFxData;->DMG:[[F

    move-object/from16 v0, v21

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    aget-object v7, v7, v8

    .line 279
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    array-length v10, v7

    div-int/lit8 v10, v10, 0x2

    int-to-double v10, v10

    mul-double/2addr v8, v10

    double-to-int v8, v8

    mul-int/lit8 v8, v8, 0x2

    .line 280
    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    aget v11, v7, v8

    mul-float v11, v11, v22

    add-int/lit8 v8, v8, 0x1

    aget v7, v7, v8

    mul-float v7, v7, v22

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v9, v10, v11, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 281
    if-eqz v6, :cond_4cd

    const-string v6, "fx_fire"

    :goto_3d8
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCaps;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, -0x3e900000    # -15.0f

    const/high16 v10, 0x41700000    # 15.0f

    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v10, -0x3e900000    # -15.0f

    const/high16 v11, 0x41700000    # 15.0f

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    const/4 v11, 0x0

    add-float/2addr v10, v11

    const/high16 v11, 0x44610000    # 900.0f

    const v12, 0x3ccccccd    # 0.025f

    mul-float v12, v12, v22

    const/high16 v13, 0x41600000    # 14.0f

    add-float/2addr v12, v13

    const v13, 0x3d23d70a    # 0.04f

    mul-float v13, v13, v22

    const/high16 v17, 0x41900000    # 18.0f

    add-float v13, v13, v17

    const v17, 0x3f733333    # 0.95f

    const/16 v18, 0x1

    const/16 v19, 0x1

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 283
    :cond_40f
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairPulse:I

    if-gtz v6, :cond_441

    .line 284
    const/16 v6, 0x5dc

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairPulse:I

    .line 285
    const-string v6, "fx_ring"

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x44610000    # 900.0f

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float v12, v12, v22

    const v13, 0x3f933333    # 1.15f

    mul-float v13, v13, v22

    const v17, 0x3f0ccccd    # 0.55f

    const/16 v18, 0x1

    const/16 v19, 0x1

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 286
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 288
    :cond_441
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairSound:I

    if-gtz v6, :cond_455

    .line 289
    const/16 v6, 0x1194

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->repairSound:I

    .line 290
    const-string v6, "repair"

    const v7, 0x3eb33333    # 0.35f

    const/high16 v8, 0x3f800000    # 1.0f

    const-wide/16 v10, 0xbb8

    invoke-static {v6, v7, v8, v10, v11}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 295
    :cond_455
    move-object/from16 v0, v21

    iget-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->big:Z

    if-eqz v6, :cond_50e

    move-object/from16 v0, v21

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModCaps$Profile;->data:I

    if-ltz v6, :cond_50e

    .line 296
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const/4 v7, 0x0

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_4d1

    const/high16 v6, 0x3f800000    # 1.0f

    move v8, v6

    .line 297
    :goto_46d
    const/high16 v6, 0x3e800000    # 0.25f

    cmpg-float v6, v8, v6

    if-gez v6, :cond_4dc

    const/4 v6, 0x3

    .line 298
    :goto_474
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    if-le v6, v7, :cond_4ee

    .line 299
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    if-ltz v7, :cond_48b

    const/4 v7, 0x2

    if-lt v6, v7, :cond_48b

    const-string v7, "hull_breach"

    const v8, 0x3f19999a    # 0.6f

    const/high16 v9, 0x3f800000    # 1.0f

    const-wide/16 v10, 0x5dc

    invoke-static {v7, v8, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 300
    :cond_48b
    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    .line 305
    :cond_48d
    :goto_48d
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    if-lez v6, :cond_49c

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-wide/from16 v2, p1

    move/from16 v4, v22

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModCaps;->emitDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/mod/ModCaps$Profile;JF)V

    .line 310
    :cond_49c
    :goto_49c
    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    if-lez v6, :cond_45

    sget v6, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    int-to-long v6, v6

    sub-long v6, v6, p1

    long-to-int v6, v6

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->warp:I

    goto/16 :goto_45

    .line 250
    :cond_4aa
    const v6, 0x3e99999a    # 0.3f

    goto/16 :goto_265

    .line 251
    :cond_4af
    const/4 v6, 0x0

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModSound;->rumble(F)V

    goto/16 :goto_269

    .line 257
    :cond_4b5
    const/16 v6, 0x50

    goto/16 :goto_298

    .line 261
    :cond_4b9
    const/high16 v11, 0x447a0000    # 1000.0f

    goto/16 :goto_2eb

    .line 274
    :cond_4bd
    const/4 v6, 0x0

    goto/16 :goto_38d

    .line 275
    :cond_4c0
    const v14, 0x3eb33333    # 0.35f

    goto/16 :goto_391

    :cond_4c5
    const/high16 v15, 0x3f800000    # 1.0f

    goto/16 :goto_396

    :cond_4c9
    const/high16 v16, 0x3f000000    # 0.5f

    goto/16 :goto_39b

    .line 281
    :cond_4cd
    const-string v6, "fx_plus"

    goto/16 :goto_3d8

    .line 296
    :cond_4d1
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    div-float/2addr v6, v7

    move v8, v6

    goto :goto_46d

    .line 297
    :cond_4dc
    const/high16 v6, 0x3f000000    # 0.5f

    cmpg-float v6, v8, v6

    if-gez v6, :cond_4e4

    const/4 v6, 0x2

    goto :goto_474

    :cond_4e4
    const/high16 v6, 0x3f400000    # 0.75f

    cmpg-float v6, v8, v6

    if-gez v6, :cond_4ec

    const/4 v6, 0x1

    goto :goto_474

    :cond_4ec
    const/4 v6, 0x0

    goto :goto_474

    .line 301
    :cond_4ee
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    if-ge v6, v7, :cond_48d

    .line 302
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v9, 0x3

    if-ne v7, v9, :cond_501

    const v7, 0x3e99999a    # 0.3f

    .line 303
    :goto_4fa
    cmpl-float v7, v8, v7

    if-ltz v7, :cond_48d

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    goto :goto_48d

    .line 302
    :cond_501
    sget v7, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    const/4 v9, 0x2

    if-ne v7, v9, :cond_50a

    const v7, 0x3f0ccccd    # 0.55f

    goto :goto_4fa

    :cond_50a
    const v7, 0x3f4ccccd    # 0.8f

    goto :goto_4fa

    .line 307
    :cond_50e
    const/4 v6, 0x0

    sput v6, Lfr/testudo/spacecorsair/mod/ModCaps;->damageStage:I

    goto :goto_49c

    .line 144
    :catch_512
    move-exception v6

    goto/16 :goto_9

    .line 174
    :catch_515
    move-exception v8

    goto/16 :goto_bf
.end method
