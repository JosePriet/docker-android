.class public final Lfr/testudo/spacecorsair/mod/ModShield;
.super Ljava/lang/Object;
.source "ModShield.java"


# static fields
.field static final BREAK_MS:J = 0x28aL

.field static final BUBBLE:F = 1.1f

.field static final BULGE:F = 0.02f

.field static final DENT:F = 0.07f

.field private static final DIM_ORDER:[I

.field static final FIZZLE_MS:J = 0x2bcL

.field static final HIT_MS:J = 0x208L

.field private static final PULSE:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field private static final PULSE2:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final REBOOT_MS:I = 0x514

.field static final RING_FRACTION:F = 0.9003906f

.field private static final RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field private static final SEG:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final SEGMENTS:I = 0xc

.field private static final SEG_FL:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field static final SLOW:F = 0.5f

.field private static final SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field private static final at:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static breakDeg:F

.field private static fNoRegen:Ljava/lang/reflect/Field;

.field private static fRemaining:Ljava/lang/reflect/Field;

.field private static fizzleAt:J

.field private static hidden:Lfr/testudo/spacecorsair/display/Drawable;

.field private static last:F

.field private static lastFlash:I

.field private static lastShield:Lfr/testudo/spacecorsair/business/player/Shield;

.field private static logMs:J

.field private static final off:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static rebootLeft:J

.field private static reflectFailed:Z

.field private static regen:Z

.field private static final ripAng:[F

.field private static final ripAt:[J

.field private static final ripK:[F

.field private static ripNext:I

.field private static final shardDone:[Z

.field private static slow:Z

.field private static stockTex:Lfr/testudo/spacecorsair/display/Texture;

.field private static testMs:J

.field private static testWas:Z

.field private static used:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v1, 0x0

    const/16 v5, 0xc

    const/4 v4, 0x1

    .line 38
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    .line 213
    new-array v0, v5, [I

    fill-array-data v0, :array_b0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->DIM_ORDER:[I

    .line 214
    new-array v0, v5, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SEG:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 215
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE2:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 216
    new-array v0, v6, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v0, 0x6

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 217
    new-array v0, v6, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->ripAng:[F

    new-array v0, v6, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->ripK:[F

    .line 223
    new-array v0, v5, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->shardDone:[Z

    .line 224
    new-array v0, v5, [Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SEG_FL:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move v0, v1

    .line 225
    :goto_3c
    if-ge v0, v5, :cond_50

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->SEG_FL:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v3}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v3, v2, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->SEG_FL:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v2, v2, v0

    iput-boolean v4, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 226
    :cond_50
    new-array v0, v6, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->ripAt:[J

    .line 228
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    move v0, v1

    .line 230
    :goto_5c
    if-ge v0, v5, :cond_70

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->SEG:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v3}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v3, v2, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->SEG:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v2, v2, v0

    iput-boolean v4, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_5c

    :cond_70
    move v0, v1

    .line 231
    :goto_71
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    if-ge v0, v2, :cond_88

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v3}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v3, v2, v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v2, v2, v0

    iput-boolean v4, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 232
    :cond_88
    :goto_88
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v0, v0

    if-ge v1, v0, :cond_9f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    aput-object v2, v0, v1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v0, v0, v1

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_88

    .line 233
    :cond_9f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 234
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE2:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 287
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 213
    nop

    :array_b0
    .array-data 4
        0x6
        0x5
        0x7
        0x4
        0x8
        0x3
        0x9
        0x2
        0xa
        0x1
        0xb
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static allowed(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 3

    .prologue
    .line 119
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_14

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_14

    const/4 v0, 0x2

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x1

    goto :goto_13
.end method

.method static curve(F)F
    .registers 6

    .prologue
    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f400000    # 0.75f

    const/high16 v2, 0x3e800000    # 0.25f

    .line 71
    cmpg-float v1, p0, v2

    if-gtz v1, :cond_d

    .line 74
    :goto_c
    return v0

    .line 72
    :cond_d
    cmpg-float v1, p0, v4

    if-gtz v1, :cond_16

    sub-float v1, p0, v2

    mul-float/2addr v1, v0

    sub-float/2addr v0, v1

    goto :goto_c

    .line 73
    :cond_16
    cmpg-float v0, p0, v3

    if-gtz v0, :cond_23

    sub-float v0, p0, v4

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    sub-float v0, v3, v0

    goto :goto_c

    .line 74
    :cond_23
    const v0, 0x3f0ccccd    # 0.55f

    sub-float v1, p0, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    goto :goto_c
.end method

.method static dent(FJ[F[J[F)F
    .registers 15

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 253
    .line 254
    const/4 v0, 0x0

    move v1, v2

    :goto_4
    array-length v3, p3

    if-ge v0, v3, :cond_4f

    .line 255
    aget-wide v4, p4, v0

    sub-long v4, p1, v4

    .line 256
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-ltz v3, :cond_17

    const-wide/16 v6, 0x208

    cmp-long v3, v4, v6

    if-ltz v3, :cond_1a

    .line 254
    :cond_17
    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 257
    :cond_1a
    long-to-float v3, v4

    const/high16 v4, 0x44020000    # 520.0f

    div-float/2addr v3, v4

    sub-float v3, v2, v3

    .line 258
    aget v4, p3, v0

    sub-float v4, p0, v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 259
    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_43

    const v5, 0x3d8f5c29    # 0.07f

    aget v6, p5, v0

    mul-float/2addr v5, v6

    mul-float/2addr v5, v3

    mul-float/2addr v3, v5

    mul-float/2addr v3, v4

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    goto :goto_17

    .line 260
    :cond_43
    const v5, 0x3ca3d70a    # 0.02f

    aget v6, p5, v0

    mul-float/2addr v5, v6

    mul-float/2addr v5, v3

    mul-float/2addr v3, v5

    mul-float/2addr v3, v4

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    goto :goto_17

    .line 262
    :cond_4f
    return v1
.end method

.method static draw(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 4

    .prologue
    .line 411
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 412
    if-eqz v0, :cond_e

    iget v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModShield;->drawShell(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/player/Shield;)V

    .line 413
    :cond_e
    return-void
.end method

.method private static drawShell(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/player/Shield;)V
    .registers 32

    .prologue
    .line 306
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v2, :cond_a

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    sget-object v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    if-eq v2, v3, :cond_b

    .line 384
    :cond_a
    return-void

    .line 307
    :cond_b
    sget-object v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDimension:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v29, v0

    .line 308
    const v2, 0x3f668000

    div-float v20, v29, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v16, v29, v2

    .line 309
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 310
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldFlash:I

    .line 311
    sput v3, Lfr/testudo/spacecorsair/mod/ModShield;->lastFlash:I

    .line 312
    const/high16 v2, 0x3e800000    # 0.25f

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/Shield;->r:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const/high16 v2, 0x3e800000    # 0.25f

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/Shield;->g:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v2, 0x3e800000    # 0.25f

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/Shield;->b:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 313
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    const/4 v6, 0x0

    cmpl-float v2, v2, v6

    if-lez v2, :cond_195

    const/4 v2, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    iget v7, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    move-object/from16 v0, p1

    iget v8, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move/from16 v28, v2

    .line 314
    :goto_61
    if-lez v3, :cond_19a

    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float v3, v3

    const/high16 v6, 0x43c80000    # 400.0f

    div-float/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 315
    :goto_6d
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_19d

    const/4 v3, 0x1

    move/from16 v27, v3

    .line 316
    :goto_78
    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModShield;->regen:Z

    if-eqz v3, :cond_1a2

    const v3, 0x3f7fbe77    # 0.999f

    cmpg-float v3, v28, v3

    if-gez v3, :cond_1a2

    const/4 v3, 0x1

    move/from16 v23, v3

    .line 318
    :goto_86
    const v6, 0x3ea3d70a    # 0.32f

    if-eqz v23, :cond_1a7

    const v3, 0x3e4ccccd    # 0.2f

    :goto_8e
    add-float/2addr v3, v6

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v6

    add-float v24, v3, v2

    .line 319
    const/4 v2, 0x0

    cmpl-float v2, v28, v2

    if-lez v2, :cond_1aa

    const/high16 v2, 0x3e800000    # 0.25f

    cmpg-float v2, v28, v2

    if-gez v2, :cond_1aa

    const/4 v2, 0x1

    .line 320
    :goto_a1
    const/high16 v3, 0x41400000    # 12.0f

    mul-float v25, v28, v3

    .line 321
    const/4 v3, 0x0

    move/from16 v22, v3

    :goto_a8
    const/16 v3, 0xc

    move/from16 v0, v22

    if-ge v0, v3, :cond_1e7

    .line 322
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->DIM_ORDER:[I

    aget v26, v3, v22

    .line 323
    const/4 v3, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    rsub-int/lit8 v7, v22, 0xb

    int-to-float v7, v7

    sub-float v7, v25, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 324
    const v6, 0x3d75c28f    # 0.06f

    const v7, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v7

    add-float/2addr v3, v6

    mul-float v3, v3, v24

    .line 325
    if-eqz v2, :cond_dc

    const v6, 0x3f0ccccd    # 0.55f

    const v7, 0x3ee66666    # 0.45f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v3, v6

    .line 326
    :cond_dc
    if-eqz v27, :cond_359

    .line 327
    const/high16 v3, 0x3f800000    # 1.0f

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    long-to-float v6, v6

    const v7, 0x44a28000    # 1300.0f

    div-float/2addr v6, v7

    sub-float/2addr v3, v6

    .line 328
    move/from16 v0, v26

    int-to-float v6, v0

    const/high16 v7, 0x41400000    # 12.0f

    div-float/2addr v6, v7

    cmpg-float v3, v6, v3

    if-gez v3, :cond_1ad

    const v3, 0x3ee66666    # 0.45f

    :goto_f5
    move v10, v3

    .line 330
    :goto_f6
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    move/from16 v0, v26

    int-to-float v6, v0

    const/high16 v7, 0x41f00000    # 30.0f

    mul-float/2addr v6, v7

    add-float v9, v3, v6

    .line 331
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v3

    if-eqz v3, :cond_1b2

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v3, v9

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->ripAng:[F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShield;->ripAt:[J

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModShield;->ripK:[F

    invoke-static/range {v3 .. v8}, Lfr/testudo/spacecorsair/mod/ModShield;->dent(FJ[F[J[F)F

    move-result v3

    mul-float v3, v3, v20

    .line 332
    :goto_117
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    sub-long v6, v4, v6

    .line 333
    const-wide/16 v14, 0x0

    cmp-long v8, v6, v14

    if-ltz v8, :cond_1be

    const-wide/16 v14, 0x32a

    cmp-long v8, v6, v14

    if-gez v8, :cond_1be

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v8

    if-eqz v8, :cond_1be

    .line 336
    const/high16 v8, 0x41700000    # 15.0f

    add-float/2addr v8, v9

    sget v14, Lfr/testudo/spacecorsair/mod/ModShield;->breakDeg:F

    invoke-static {v8, v14}, Lfr/testudo/spacecorsair/mod/ModShipFx;->breakAt(FF)F

    move-result v8

    .line 337
    long-to-float v6, v6

    sub-float v14, v6, v8

    .line 338
    const/4 v6, 0x0

    cmpg-float v6, v14, v6

    if-gez v6, :cond_1b6

    const v21, 0x3ed70a3d    # 0.42f

    .line 339
    :goto_141
    const/4 v6, 0x0

    cmpl-float v6, v14, v6

    if-ltz v6, :cond_181

    const/high16 v6, 0x43200000    # 160.0f

    cmpg-float v6, v14, v6

    if-gez v6, :cond_181

    .line 340
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->SEG_FL:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v6, v6, v26

    const-string v7, "shield_segment"

    const v8, 0x3f828f5c    # 1.02f

    mul-float/2addr v8, v3

    const v10, 0x3f733333    # 0.95f

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v17, 0x43200000    # 160.0f

    div-float v14, v14, v17

    sub-float v14, v15, v14

    mul-float/2addr v10, v14

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v6 .. v15}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    .line 341
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->shardDone:[Z

    aget-boolean v6, v6, v26

    if-nez v6, :cond_181

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->shardDone:[Z

    const/4 v7, 0x1

    aput-boolean v7, v6, v26

    const/high16 v6, 0x41700000    # 15.0f

    add-float v15, v9, v6

    move-object/from16 v14, p0

    move/from16 v17, v11

    move/from16 v18, v12

    move/from16 v19, v13

    invoke-static/range {v14 .. v19}, Lfr/testudo/spacecorsair/mod/ModShield;->shards(Lfr/testudo/spacecorsair/business/player/PlayerShip;FFFFF)V

    :cond_181
    move/from16 v10, v21

    .line 346
    :cond_183
    :goto_183
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->SEG:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v6, v6, v26

    const-string v7, "shield_segment"

    const/4 v14, 0x0

    const/4 v15, 0x0

    move v8, v3

    invoke-static/range {v6 .. v15}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    .line 321
    add-int/lit8 v3, v22, 0x1

    move/from16 v22, v3

    goto/16 :goto_a8

    .line 313
    :cond_195
    const/4 v2, 0x0

    move/from16 v28, v2

    goto/16 :goto_61

    .line 314
    :cond_19a
    const/4 v2, 0x0

    goto/16 :goto_6d

    .line 315
    :cond_19d
    const/4 v3, 0x0

    move/from16 v27, v3

    goto/16 :goto_78

    .line 316
    :cond_1a2
    const/4 v3, 0x0

    move/from16 v23, v3

    goto/16 :goto_86

    .line 318
    :cond_1a7
    const/4 v3, 0x0

    goto/16 :goto_8e

    .line 319
    :cond_1aa
    const/4 v2, 0x0

    goto/16 :goto_a1

    .line 328
    :cond_1ad
    const v3, 0x3cf5c28f    # 0.03f

    goto/16 :goto_f5

    :cond_1b2
    move/from16 v3, v20

    .line 331
    goto/16 :goto_117

    .line 338
    :cond_1b6
    if-eqz v27, :cond_1bb

    move/from16 v21, v10

    goto :goto_141

    :cond_1bb
    const/16 v21, 0x0

    goto :goto_141

    .line 343
    :cond_1be
    const/4 v8, 0x0

    cmpg-float v8, v28, v8

    if-gtz v8, :cond_183

    if-nez v27, :cond_183

    .line 344
    const-wide/16 v14, 0x0

    cmp-long v8, v6, v14

    if-ltz v8, :cond_1e5

    const-wide/16 v14, 0x2bc

    cmp-long v8, v6, v14

    if-gez v8, :cond_1e5

    const v8, 0x3f19999a    # 0.6f

    const/high16 v10, 0x3f800000    # 1.0f

    long-to-float v6, v6

    const/high16 v7, 0x442f0000    # 700.0f

    div-float/2addr v6, v7

    sub-float v6, v10, v6

    mul-float/2addr v6, v8

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v14

    double-to-float v7, v14

    mul-float/2addr v6, v7

    :goto_1e3
    move v10, v6

    goto :goto_183

    :cond_1e5
    const/4 v6, 0x0

    goto :goto_1e3

    .line 349
    :cond_1e7
    if-nez v27, :cond_1eb

    if-eqz v23, :cond_246

    .line 350
    :cond_1eb
    if-eqz v27, :cond_266

    const v3, 0x44a28000    # 1300.0f

    .line 351
    :goto_1f0
    if-eqz v27, :cond_269

    const/high16 v3, 0x3f800000    # 1.0f

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    long-to-float v6, v6

    const v7, 0x44a28000    # 1300.0f

    div-float/2addr v6, v7

    sub-float/2addr v3, v6

    .line 352
    :goto_1fc
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v7, 0x43b40000    # 360.0f

    mul-float/2addr v3, v7

    add-float v9, v6, v3

    .line 353
    move/from16 v0, v16

    invoke-static {v9, v0}, Lfr/testudo/spacecorsair/mod/ModShield;->rim(FF)V

    .line 354
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 355
    const/high16 v3, 0x42700000    # 60.0f

    const v6, 0x3ed70a3d    # 0.42f

    mul-float v6, v6, v29

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 356
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const-string v7, "shield_pulse"

    if-eqz v27, :cond_270

    const v10, 0x3f733333    # 0.95f

    :goto_226
    invoke-static/range {v6 .. v15}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    .line 357
    if-eqz v27, :cond_246

    sget-object v17, Lfr/testudo/spacecorsair/mod/ModShield;->PULSE2:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const-string v18, "shield_pulse"

    const v3, 0x3f19999a    # 0.6f

    mul-float v19, v8, v3

    const v21, 0x3f666666    # 0.9f

    const/high16 v22, 0x3f800000    # 1.0f

    const/high16 v23, 0x3f800000    # 1.0f

    const/high16 v24, 0x3f800000    # 1.0f

    move/from16 v20, v9

    move/from16 v25, v14

    move/from16 v26, v15

    invoke-static/range {v17 .. v26}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    .line 360
    :cond_246
    const/4 v3, 0x0

    :goto_247
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v6, v6

    if-ge v3, v6, :cond_2b4

    .line 361
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->ripAt:[J

    aget-wide v6, v6, v3

    sub-long v6, v4, v6

    .line 362
    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-ltz v8, :cond_263

    const-wide/16 v8, 0x208

    cmp-long v8, v6, v8

    if-gez v8, :cond_263

    const/4 v8, 0x0

    cmpg-float v8, v28, v8

    if-gtz v8, :cond_274

    .line 360
    :cond_263
    :goto_263
    add-int/lit8 v3, v3, 0x1

    goto :goto_247

    .line 350
    :cond_266
    const/high16 v3, 0x44c80000    # 1600.0f

    goto :goto_1f0

    .line 351
    :cond_269
    float-to-long v6, v3

    rem-long v6, v4, v6

    long-to-float v6, v6

    div-float v3, v6, v3

    goto :goto_1fc

    .line 356
    :cond_270
    const v10, 0x3f19999a    # 0.6f

    goto :goto_226

    .line 363
    :cond_274
    long-to-float v6, v6

    const/high16 v7, 0x44020000    # 520.0f

    div-float v10, v6, v7

    .line 364
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->ripAng:[F

    aget v6, v6, v3

    const v7, 0x3f7851ec    # 0.97f

    mul-float v7, v7, v16

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModShield;->rim(FF)V

    .line 365
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 366
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v6, v6, v3

    const-string v7, "shield_ripple"

    const v8, 0x3ea3d70a    # 0.32f

    const v9, 0x3e3851ec    # 0.18f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    mul-float v8, v8, v29

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModShield;->ripAng:[F

    aget v9, v9, v3

    const/high16 v17, 0x3f800000    # 1.0f

    sub-float v17, v17, v10

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v10, v18, v10

    mul-float v10, v10, v17

    const v17, 0x3f733333    # 0.95f

    mul-float v10, v10, v17

    invoke-static/range {v6 .. v15}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    goto :goto_263

    .line 369
    :cond_2b4
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShipFx;->on()Z

    move-result v3

    if-eqz v3, :cond_2f0

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-ltz v3, :cond_2ed

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x32a

    cmp-long v3, v4, v6

    if-gez v3, :cond_2ed

    const/4 v3, 0x1

    move v4, v3

    .line 371
    :goto_2cf
    if-nez v2, :cond_2d3

    if-eqz v4, :cond_a

    .line 372
    :cond_2d3
    if-eqz v4, :cond_306

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    .line 373
    :goto_2d8
    const/4 v3, 0x0

    :goto_2d9
    if-ge v3, v2, :cond_a

    .line 374
    if-nez v4, :cond_308

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x3fe3333333333333L    # 0.6

    cmpg-double v5, v6, v8

    if-gez v5, :cond_308

    .line 373
    :goto_2ea
    add-int/lit8 v3, v3, 0x1

    goto :goto_2d9

    .line 369
    :cond_2ed
    const/4 v3, 0x0

    move v4, v3

    goto :goto_2cf

    .line 370
    :cond_2f0
    const/4 v3, 0x0

    cmpg-float v3, v28, v3

    if-gtz v3, :cond_303

    if-nez v27, :cond_303

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x2bc

    cmp-long v3, v4, v6

    if-gez v3, :cond_303

    const/4 v3, 0x1

    move v4, v3

    goto :goto_2cf

    :cond_303
    const/4 v3, 0x0

    move v4, v3

    goto :goto_2cf

    .line 372
    :cond_306
    const/4 v2, 0x2

    goto :goto_2d8

    .line 375
    :cond_308
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x4076800000000000L    # 360.0

    mul-double/2addr v6, v8

    double-to-float v9, v6

    .line 376
    move/from16 v0, v16

    invoke-static {v9, v0}, Lfr/testudo/spacecorsair/mod/ModShield;->rim(FF)V

    .line 377
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v15, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 378
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v18, 0x4030000000000000L    # 16.0

    mul-double v6, v6, v18

    double-to-int v5, v6

    .line 379
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShield;->SPUT:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    aget-object v6, v6, v3

    .line 380
    rem-int/lit8 v7, v5, 0x4

    int-to-float v7, v7

    const/high16 v8, 0x3e800000    # 0.25f

    mul-float/2addr v7, v8

    iput v7, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    div-int/lit8 v5, v5, 0x4

    int-to-float v5, v5

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v5, v7

    iput v5, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    iget v5, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    const/high16 v7, 0x3e800000    # 0.25f

    add-float/2addr v5, v7

    iput v5, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    iget v5, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    const/high16 v7, 0x3e800000    # 0.25f

    add-float/2addr v5, v7

    iput v5, v6, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 381
    const-string v7, "shield_sputter_sheet"

    const v5, 0x3e6147ae    # 0.22f

    mul-float v8, v29, v5

    const v10, 0x3f666666    # 0.9f

    invoke-static/range {v6 .. v15}, Lfr/testudo/spacecorsair/mod/ModShield;->q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V

    goto :goto_2ea

    :cond_359
    move v10, v3

    goto/16 :goto_f6
.end method

.method private static fields()Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 44
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->fNoRegen:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_7

    .line 56
    :goto_6
    return v0

    .line 45
    :cond_7
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModShield;->reflectFailed:Z

    if-eqz v2, :cond_d

    move v0, v1

    goto :goto_6

    .line 47
    :cond_d
    :try_start_d
    const-class v2, Lfr/testudo/spacecorsair/business/player/Shield;

    const-string v3, "isInNoRegenerationTime"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 48
    const-class v3, Lfr/testudo/spacecorsair/business/player/Shield;

    const-string v4, "remainingNoRegenrationTime"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 49
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 50
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 51
    sput-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->fRemaining:Ljava/lang/reflect/Field;

    .line 52
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->fNoRegen:Ljava/lang/reflect/Field;
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_29} :catch_2a

    goto :goto_6

    .line 54
    :catch_2a
    move-exception v2

    .line 55
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->reflectFailed:Z

    move v0, v1

    .line 56
    goto :goto_6
.end method

.method private static hideStock()V
    .registers 4

    .prologue
    .line 271
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModArt;->blank()Lfr/testudo/spacecorsair/display/Texture;

    .line 272
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    .line 273
    if-eqz v1, :cond_48

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShield;->shellReady()Z

    move-result v0

    if-eqz v0, :cond_48

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_48

    const/4 v0, 0x1

    .line 274
    :goto_16
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v2, :cond_39

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    if-ne v2, v1, :cond_20

    if-nez v0, :cond_39

    .line 275
    :cond_20
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v2, v2, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v2, :cond_30

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v2, v2, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModArt;->blank()Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    if-ne v2, v3, :cond_36

    :cond_30
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->stockTex:Lfr/testudo/spacecorsair/display/Texture;

    iput-object v3, v2, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 276
    :cond_36
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    .line 278
    :cond_39
    if-eqz v0, :cond_47

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    if-nez v0, :cond_47

    .line 279
    iget-object v0, v1, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->stockTex:Lfr/testudo/spacecorsair/display/Texture;

    .line 280
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->stockTex:Lfr/testudo/spacecorsair/display/Texture;

    if-nez v0, :cond_4a

    .line 285
    :cond_47
    :goto_47
    return-void

    .line 273
    :cond_48
    const/4 v0, 0x0

    goto :goto_16

    .line 281
    :cond_4a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModArt;->blank()Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-lez v0, :cond_47

    .line 282
    sput-object v1, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    .line 283
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModArt;->blank()Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    iput-object v0, v1, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_47
.end method

.method private static hold(Lfr/testudo/spacecorsair/business/player/Shield;F)V
    .registers 4

    .prologue
    .line 62
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->fNoRegen:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 63
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->fRemaining:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_c

    .line 67
    :goto_b
    return-void

    .line 64
    :catch_c
    move-exception v0

    goto :goto_b
.end method

.method static impact(FF)V
    .registers 7

    .prologue
    .line 243
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->ripNext:I

    .line 244
    sget v1, Lfr/testudo/spacecorsair/mod/ModShield;->ripNext:I

    add-int/lit8 v1, v1, 0x1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->RIP:[Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    array-length v2, v2

    rem-int/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModShield;->ripNext:I

    .line 245
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShield;->ripAng:[F

    aput p0, v1, v0

    .line 246
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShield;->ripK:[F

    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v0

    .line 247
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShield;->ripAt:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 248
    sput p0, Lfr/testudo/spacecorsair/mod/ModShield;->breakDeg:F

    .line 249
    return-void
.end method

.method public static onRepair()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 113
    sput v2, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    .line 114
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    .line 115
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    .line 116
    return-void
.end method

.method private static q(Lfr/testudo/spacecorsair/mod/ModFx$Sprite;Ljava/lang/String;FFFFFFFF)V
    .registers 22

    .prologue
    .line 296
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    .line 297
    if-eqz v2, :cond_d

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v3, p4, v3

    if-gtz v3, :cond_e

    .line 303
    :cond_d
    :goto_d
    return-void

    .line 298
    :cond_e
    iput-object v2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 299
    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 300
    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 301
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move/from16 v0, p8

    move/from16 v1, p9

    invoke-virtual {v2, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 302
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShield;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v4, 0x1

    const/4 v7, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v0, p4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    move-object v5, p0

    move v6, p3

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    invoke-virtual/range {v2 .. v11}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;FZFFFF)V

    goto :goto_d
.end method

.method public static rate(Lfr/testudo/spacecorsair/business/player/Shield;F)F
    .registers 4

    .prologue
    .line 87
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModShield;->rate0(Lfr/testudo/spacecorsair/business/player/Shield;F)F

    move-result v0

    .line 88
    if-nez p0, :cond_7

    :goto_6
    return v0

    :cond_7
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->holder:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->shieldMult(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_6
.end method

.method private static rate0(Lfr/testudo/spacecorsair/business/player/Shield;F)F
    .registers 6

    .prologue
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v0, 0x0

    .line 93
    if-eqz p0, :cond_b

    :try_start_5
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_c

    .line 107
    :cond_b
    :goto_b
    return p1

    .line 94
    :cond_c
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float/2addr v1, v2

    .line 95
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShield;->curve(F)F

    move-result v2

    .line 96
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->isPlayerShield:Z

    if-eqz v1, :cond_41

    .line 97
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPolice;->regenStopped()Z

    move-result v1

    if-eqz v1, :cond_21

    move p1, v0

    goto :goto_b

    .line 98
    :cond_21
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->ionStopped()Z

    move-result v1

    if-eqz v1, :cond_29

    move p1, v0

    goto :goto_b

    .line 99
    :cond_29
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCcef;->shieldRate(F)F

    move-result v1

    .line 100
    cmpl-float v0, v1, v0

    if-ltz v0, :cond_33

    move p1, v1

    goto :goto_b

    .line 101
    :cond_33
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    if-eqz v0, :cond_58

    mul-float v0, v2, v3

    .line 102
    :goto_39
    mul-float/2addr v0, p1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->levelShield()F

    move-result v1

    mul-float p1, v0, v1

    goto :goto_b

    .line 104
    :cond_41
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_51

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/Shield;->holder:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShield;->regenFromZero(Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_4c} :catch_56

    move-result v1

    if-nez v1, :cond_51

    move p1, v0

    goto :goto_b

    .line 105
    :cond_51
    mul-float v0, p1, v2

    mul-float p1, v0, v3

    goto :goto_b

    .line 106
    :catch_56
    move-exception v0

    goto :goto_b

    :cond_58
    move v0, v2

    goto :goto_39
.end method

.method static regenFromZero(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 79
    if-eqz p0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static rim(FF)V
    .registers 6

    .prologue
    .line 291
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v1, 0x0

    neg-float v2, p1

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    float-to-double v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 292
    return-void
.end method

.method private static shards(Lfr/testudo/spacecorsair/business/player/PlayerShip;FFFFF)V
    .registers 24

    .prologue
    .line 388
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOk()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_15

    .line 407
    :cond_14
    :goto_14
    return-void

    .line 389
    :cond_15
    sget-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 390
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 392
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_1d
    const/4 v2, 0x3

    move/from16 v0, v16

    if-ge v0, v2, :cond_b4

    .line 393
    :try_start_22
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4038000000000000L    # 24.0

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    sub-double/2addr v2, v4

    double-to-float v2, v2

    add-float v2, v2, p1

    .line 394
    move/from16 v0, p2

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModShield;->rim(FF)V

    .line 395
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShield;->off:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v2, v5, v5

    mul-float v3, v6, v6

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v7, v2

    .line 396
    const/high16 v2, 0x430c0000    # 140.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    double-to-float v3, v8

    const/high16 v4, 0x43200000    # 160.0f

    mul-float/2addr v3, v4

    add-float v8, v2, v3

    .line 397
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fx_armour_chip_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v16, :cond_a9

    const-string v2, "01"

    :goto_62
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 398
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    if-nez v3, :cond_72

    const-string v2, "fx_spark"

    .line 399
    :cond_72
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v3, v5

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v4, v6

    div-float/2addr v5, v7

    mul-float/2addr v5, v8

    div-float/2addr v6, v7

    mul-float/2addr v6, v8

    const/high16 v7, 0x44020000    # 520.0f

    const v8, 0x3e23d70a    # 0.16f

    mul-float v8, v8, p2

    const v9, 0x3d4ccccd    # 0.05f

    mul-float v9, v9, p2

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 400
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 392
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto/16 :goto_1d

    .line 397
    :cond_a9
    const/4 v2, 0x1

    move/from16 v0, v16

    if-ne v0, v2, :cond_b1

    const-string v2, "07"

    goto :goto_62

    :cond_b1
    const-string v2, "13"
    :try_end_b3
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_b3} :catch_b8
    .catchall {:try_start_22 .. :try_end_b3} :catchall_bd

    goto :goto_62

    .line 405
    :cond_b4
    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_14

    .line 402
    :catch_b8
    move-exception v2

    .line 405
    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_14

    :catchall_bd
    move-exception v2

    sput-boolean v17, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 406
    throw v2
.end method

.method private static shellReady()Z
    .registers 1

    .prologue
    .line 238
    const-string v0, "shield_segment"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    const/4 v2, 0x1

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const-wide/16 v10, 0x0

    const/4 v8, 0x0

    .line 124
    iget-object v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 125
    if-eqz v4, :cond_11

    iget v0, v4, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    cmpg-float v0, v0, v8

    if-gtz v0, :cond_12

    .line 200
    :cond_11
    :goto_11
    return-void

    .line 127
    :cond_12
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v0, :cond_143

    .line 129
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSizeOfShield:I

    int-to-float v0, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v1, v1

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 130
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v5

    .line 131
    if-eqz v5, :cond_54

    iget-object v1, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_54

    .line 132
    iget-object v1, v5, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModArt;->extent(Lfr/testudo/spacecorsair/display/Texture;)F

    move-result v1

    .line 133
    iget-object v6, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v7, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 134
    cmpl-float v7, v1, v8

    if-lez v7, :cond_154

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr v0, v6

    mul-float/2addr v1, v6

    const v6, 0x3f8f5c29    # 1.12f

    mul-float/2addr v1, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 136
    :cond_54
    :goto_54
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->logMs:J

    sub-long/2addr v6, p1

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->logMs:J

    cmp-long v1, v6, v10

    if-gtz v1, :cond_f6

    const-string v1, "corsair_titans"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f6

    .line 137
    const-wide/16 v6, 0xbb8

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->logMs:J

    .line 138
    const-string v6, "ModShield"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "spec="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v7, v7, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " dimStatic="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v7, Lfr/testudo/spacecorsair/business/player/PlayerShip;->drawableDimension:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " hd="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 139
    if-nez v5, :cond_15e

    const/high16 v1, -0x40800000    # -1.0f

    :goto_96
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " ext="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-nez v5, :cond_164

    const/high16 v1, -0x3ef00000    # -9.0f

    :goto_a4
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " d="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " stockShieldDim="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 140
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    if-nez v1, :cond_16c

    const/high16 v1, -0x40800000    # -1.0f

    :goto_be
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " hidden="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShield;->hidden:Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v1, :cond_174

    move v1, v2

    :goto_cd
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " img="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget-object v5, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->image:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec$Image;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " basicTex="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->BASIC_TEXTURE:Lfr/testudo/spacecorsair/display/Texture;

    .line 141
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModArt;->extent(Lfr/testudo/spacecorsair/display/Texture;)F

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    :cond_f6
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDimension:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_103

    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDimension:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 144
    :cond_103
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    if-eqz v1, :cond_120

    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDimension:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eq v1, v5, :cond_120

    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_120

    .line 145
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 146
    :cond_120
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->physicSizeWithoutShield:I

    int-to-float v1, v1

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v5, v5, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->physicSizeWithShield:I

    int-to-float v5, v5

    const v6, 0x3f6b851f    # 0.92f

    mul-float/2addr v0, v6

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 147
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->physicDimensionWithShield:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_143

    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->physicDimensionWithShield:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 149
    :cond_143
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShield;->hideStock()V

    .line 150
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->lastShield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eq v4, v0, :cond_177

    .line 151
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModShield;->lastShield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 152
    iget v0, v4, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    .line 153
    sput-wide v10, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    goto/16 :goto_11

    .line 134
    :cond_154
    const v1, 0x3f933333    # 1.15f

    mul-float/2addr v1, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto/16 :goto_54

    .line 139
    :cond_15e
    iget-object v1, v5, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto/16 :goto_96

    :cond_164
    iget-object v1, v5, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModArt;->extent(Lfr/testudo/spacecorsair/display/Texture;)F

    move-result v1

    goto/16 :goto_a4

    .line 140
    :cond_16c
    sget-object v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shieldDrawable:Lfr/testudo/spacecorsair/display/Drawable;

    iget-object v1, v1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto/16 :goto_be

    :cond_174
    move v1, v3

    goto/16 :goto_cd

    .line 156
    :cond_177
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_181

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShield;->fields()Z

    move-result v0

    if-nez v0, :cond_187

    .line 157
    :cond_181
    iget v0, v4, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    goto/16 :goto_11

    .line 161
    :cond_187
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->testMs:J

    sub-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->testMs:J

    .line 162
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->testMs:J

    cmp-long v0, v0, v10

    if-gtz v0, :cond_1a8

    .line 163
    const-wide/16 v0, 0x1f4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->testMs:J

    .line 164
    const-string v0, "corsair_shieldbreak"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    .line 165
    if-eqz v0, :cond_1a6

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModShield;->testWas:Z

    if-nez v1, :cond_1a6

    .line 166
    iput v8, v4, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    .line 167
    iput v8, v4, Lfr/testudo/spacecorsair/business/player/Shield;->valueInPourc:F

    .line 169
    :cond_1a6
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->testWas:Z

    .line 171
    :cond_1a8
    iget v1, v4, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    .line 172
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_1bf

    cmpg-float v0, v1, v8

    if-gtz v0, :cond_1bf

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShield;->shardDone:[Z

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([ZZ)V

    .line 173
    :cond_1bf
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    const v5, 0x38d1b717    # 1.0E-4f

    add-float/2addr v0, v5

    cmpl-float v0, v1, v0

    if-lez v0, :cond_24c

    move v0, v2

    :goto_1ca
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->regen:Z

    .line 174
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_204

    cmpg-float v0, v1, v8

    if-gtz v0, :cond_204

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    cmp-long v0, v6, v10

    if-gtz v0, :cond_204

    .line 175
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShield;->allowed(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v5

    if-ge v0, v5, :cond_24f

    .line 176
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    .line 177
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    .line 178
    const-wide/16 v6, 0x514

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    .line 179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModShield;->fizzleAt:J

    .line 180
    const-string v0, "SHIELDS REBOOTING"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x3f000000    # 0.5f

    const v5, 0x3f59999a    # 0.85f

    invoke-static {p0, v0, v2, v5, v9}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 186
    :cond_204
    :goto_204
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    if-eqz v0, :cond_22e

    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShield;->allowed(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v2

    if-ge v0, v2, :cond_22e

    .line 187
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    .line 188
    sget v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->used:I

    .line 189
    cmpg-float v0, v1, v8

    if-gtz v0, :cond_22e

    .line 190
    const-wide/16 v0, 0x514

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    .line 191
    const-string v0, "SHIELDS REBOOTING"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3f59999a    # 0.85f

    invoke-static {p0, v0, v1, v2, v9}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 194
    :cond_22e
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    cmp-long v0, v0, v10

    if-lez v0, :cond_246

    .line 195
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    sub-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    .line 196
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    cmp-long v0, v0, v10

    if-lez v0, :cond_265

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShield;->rebootLeft:J

    add-long/2addr v0, p1

    long-to-float v0, v0

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModShield;->hold(Lfr/testudo/spacecorsair/business/player/Shield;F)V

    .line 199
    :cond_246
    :goto_246
    iget v0, v4, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModShield;->last:F

    goto/16 :goto_11

    :cond_24c
    move v0, v3

    .line 173
    goto/16 :goto_1ca

    .line 181
    :cond_24f
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    if-nez v0, :cond_204

    .line 182
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModShield;->slow:Z

    .line 183
    const-string v0, "SHIELD EMITTERS DAMAGED - HALF RECHARGE UNTIL REPAIRED"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v2, 0x3f0ccccd    # 0.55f

    const v5, 0x3e99999a    # 0.3f

    invoke-static {p0, v0, v9, v2, v5}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    goto :goto_204

    .line 197
    :cond_265
    invoke-static {v4, v8}, Lfr/testudo/spacecorsair/mod/ModShield;->hold(Lfr/testudo/spacecorsair/business/player/Shield;F)V

    goto :goto_246
.end method
