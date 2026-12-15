.class public final Lfr/testudo/spacecorsair/mod/ModMonolith;
.super Ljava/lang/Object;
.source "ModMonolith.java"


# static fields
.field private static final AURA_CORE:[[F

.field static final AURA_DARKEN:F = 0.55f

.field private static final AURA_EDGE:[[F

.field static final BOOST_TAIL_MS:J = 0x9c4L

.field private static D:F = 0.0f

.field static final FULL_AT:F = 0.9f

.field private static final GHOST_AGE:[F

.field private static final GHOST_W:[F

.field private static final HN:I = 0xc

.field static final HOLD_MS:F = 2500.0f

.field private static final HT:F = 2.4414062E-4f

.field static final JOINT_TONE:F = 0.65f

.field static final MAX_ANG:F = 80.0f

.field private static final PLASMA_CORE:[[F

.field private static final PLASMA_EDGE:[[F

.field private static final P_CORE:[F

.field private static final P_EDGE:[F

.field static final S5_REACH:F = 1.12f

.field static final S5_STR:F = 1.35f

.field static final X_OPEN:F = 0.6f

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static ang:F

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static boostT:J

.field private static final c:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final core:[F

.field private static final edge:[F

.field private static flapT:F

.field private static final hAng:[F

.field private static final hDmg:[F

.field private static hNext:I

.field private static final hT:[J

.field private static heat:F

.field private static held:F

.field private static final hist:[F

.field private static histPos:I

.field private static histT:J

.field private static htv:F

.field private static lastT:J

.field private static peak:F

.field private static phase:F

.field private static stage:I

.field private static stoppedSince:J

.field private static vbest:F

.field private static vel:F

.field private static vmax:F


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/16 v6, 0xc

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x3

    .line 41
    const-wide/16 v0, -0x1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->boostT:J

    .line 45
    const v0, 0x3a83126f    # 0.001f

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    .line 47
    const/16 v0, 0x1a

    new-array v0, v0, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    .line 51
    const-wide/16 v0, -0x1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    .line 56
    new-array v0, v6, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    .line 57
    new-array v0, v6, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hAng:[F

    new-array v0, v6, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    .line 60
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 181
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_c8

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_d2

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_dc

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_CORE:[[F

    .line 182
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_e6

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_f0

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_fa

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_EDGE:[[F

    .line 183
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_104

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_10e

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_118

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->PLASMA_CORE:[[F

    .line 184
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_122

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_12c

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_136

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->PLASMA_EDGE:[[F

    .line 185
    new-array v0, v2, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    new-array v0, v2, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    .line 207
    new-array v0, v2, [F

    fill-array-data v0, :array_140

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->P_EDGE:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_14a

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->P_CORE:[F

    .line 318
    const/high16 v0, 0x39800000

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->htv:F

    .line 388
    new-array v0, v2, [F

    fill-array-data v0, :array_154

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_AGE:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_15e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_W:[F

    return-void

    .line 181
    nop

    :array_c8
    .array-data 4
        0x434d0000    # 205.0f
        0x436b0000    # 235.0f
        0x437f0000    # 255.0f
    .end array-data

    :array_d2
    .array-data 4
        0x437f0000    # 255.0f
        0x43700000    # 240.0f
        0x43250000    # 165.0f
    .end array-data

    :array_dc
    .array-data 4
        0x437f0000    # 255.0f
        0x43640000    # 228.0f
        0x43020000    # 130.0f
    .end array-data

    .line 182
    :array_e6
    .array-data 4
        0x42a00000    # 80.0f
        0x43250000    # 165.0f
        0x437f0000    # 255.0f
    .end array-data

    :array_f0
    .array-data 4
        0x437f0000    # 255.0f
        0x43390000    # 185.0f
        0x425c0000    # 55.0f
    .end array-data

    :array_fa
    .array-data 4
        0x437f0000    # 255.0f
        0x42aa0000    # 85.0f
        0x41c80000    # 25.0f
    .end array-data

    .line 183
    :array_104
    .array-data 4
        0x43160000    # 150.0f
        0x43570000    # 215.0f
        0x437f0000    # 255.0f
    .end array-data

    :array_10e
    .array-data 4
        0x437f0000    # 255.0f
        0x43570000    # 215.0f
        0x42dc0000    # 110.0f
    .end array-data

    :array_118
    .array-data 4
        0x437f0000    # 255.0f
        0x433e0000    # 190.0f
        0x42b40000    # 90.0f
    .end array-data

    .line 184
    :array_122
    .array-data 4
        0x42200000    # 40.0f
        0x42f00000    # 120.0f
        0x437f0000    # 255.0f
    .end array-data

    :array_12c
    .array-data 4
        0x437f0000    # 255.0f
        0x43160000    # 150.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_136
    .array-data 4
        0x437f0000    # 255.0f
        0x42340000    # 45.0f
        0x41c80000    # 25.0f
    .end array-data

    .line 207
    :array_140
    .array-data 4
        0x3e23d70a    # 0.16f
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
    .end array-data

    :array_14a
    .array-data 4
        0x3f6b851f    # 0.92f
        0x3f75c28f    # 0.96f
        0x3f800000    # 1.0f
    .end array-data

    .line 388
    :array_154
    .array-data 4
        0x3dbe76c9    # 0.093f
        0x3ea3d70a    # 0.32f
        0x3f3ae148    # 0.73f
    .end array-data

    :array_15e
    .array-data 4
        0x3e74bc6a    # 0.239f
        0x3e624dd3    # 0.221f
        0x3e116873    # 0.142f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active()Z
    .registers 1

    .prologue
    .line 76
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static agitation(J)F
    .registers 10

    .prologue
    .line 146
    const/4 v0, 0x0

    .line 147
    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0xc

    if-ge v1, v2, :cond_33

    .line 148
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v2, v2, v1

    sub-long v2, p0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 149
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v4, v3, v1

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_30

    const/high16 v3, 0x40400000    # 3.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_30

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    aget v3, v3, v1

    neg-float v2, v2

    float-to-double v4, v2

    const-wide/high16 v6, 0x3ff8000000000000L    # 1.5

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 147
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 151
    :cond_33
    return v0
.end method

.method private static angd(FF)F
    .registers 6

    .prologue
    .line 480
    sub-float v0, p0, p1

    float-to-double v0, v0

    .line 481
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private static aura(Ljava/lang/String;FFFFZFF)V
    .registers 31

    .prologue
    .line 346
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, p6

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    .line 347
    float-to-int v3, v2

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 348
    move/from16 v0, v20

    int-to-float v3, v0

    sub-float v18, v2, v3

    .line 349
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    float-to-double v2, v2

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    .line 350
    const/high16 v3, 0x40c00000    # 6.0f

    div-float v3, v2, v3

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 351
    float-to-int v3, v2

    const/4 v4, 0x5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 352
    move/from16 v0, v21

    int-to-float v3, v0

    sub-float v17, v2, v3

    .line 353
    if-eqz p5, :cond_77

    move/from16 v0, p3

    neg-float v5, v0

    .line 354
    :goto_46
    const/4 v2, 0x0

    move/from16 v19, v2

    :goto_49
    const/4 v2, 0x4

    move/from16 v0, v19

    if-ge v0, v2, :cond_16c

    .line 355
    shr-int/lit8 v2, v19, 0x1

    add-int v4, v20, v2

    and-int/lit8 v2, v19, 0x1

    add-int v2, v2, v21

    rem-int/lit8 v6, v2, 0x6

    .line 356
    shr-int/lit8 v2, v19, 0x1

    if-nez v2, :cond_7a

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, v2, v18

    move v3, v2

    :goto_61
    and-int/lit8 v2, v19, 0x1

    if-nez v2, :cond_7d

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, v2, v17

    :goto_69
    mul-float v22, v3, v2

    .line 357
    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v22, v2

    if-gtz v2, :cond_80

    .line 354
    :cond_72
    add-int/lit8 v2, v19, 0x1

    move/from16 v19, v2

    goto :goto_49

    :cond_77
    move/from16 v5, p3

    .line 353
    goto :goto_46

    :cond_7a
    move/from16 v3, v18

    .line 356
    goto :goto_61

    :cond_7d
    move/from16 v2, v17

    goto :goto_69

    .line 358
    :cond_80
    mul-int/lit8 v2, v4, 0x6

    add-int/2addr v2, v6

    .line 359
    rem-int/lit8 v3, v2, 0x5

    int-to-float v3, v3

    const/high16 v4, 0x3e480000    # 0.1953125f

    mul-float v12, v3, v4

    div-int/lit8 v2, v2, 0x5

    int-to-float v2, v2

    const/high16 v3, 0x3e480000    # 0.1953125f

    mul-float v13, v2, v3

    .line 360
    const/high16 v2, 0x3e480000    # 0.1953125f

    add-float v14, v12, v2

    const/high16 v2, 0x3e480000    # 0.1953125f

    add-float v15, v13, v2

    .line 363
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f0ccccd    # 0.55f

    const/high16 v6, 0x3f800000    # 1.0f

    move/from16 v0, p7

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v4, v6

    mul-float v4, v4, v22

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/16 v16, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFFZ)V

    .line 364
    mul-float v2, p7, v22

    move/from16 v16, v2

    :goto_d6
    const v2, 0x3b83126f    # 0.004f

    cmpl-float v2, v16, v2

    if-lez v2, :cond_72

    .line 365
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, v16

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 366
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v4, 0x0

    aget v8, v3, v4

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v4, 0x1

    aget v9, v3, v4

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v4, 0x2

    aget v10, v3, v4

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFF)V

    .line 367
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_ai"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v6, 0x0

    aget v4, v4, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v7, 0x0

    aget v6, v6, v7

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v6, 0x1

    aget v4, v4, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v7, 0x1

    aget v6, v6, v7

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v6, 0x2

    aget v4, v4, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v7, 0x2

    aget v6, v6, v7

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v10

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFF)V

    .line 364
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, v16, v2

    move/from16 v16, v2

    goto/16 :goto_d6

    .line 370
    :cond_16c
    return-void
.end method

.method private static heavyPulse(J)F
    .registers 10

    .prologue
    .line 308
    const/4 v0, 0x0

    .line 309
    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0xc

    if-ge v1, v2, :cond_3d

    .line 310
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v2, v2, v1

    sub-long v2, p0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 311
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v4, v3, v1

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_3a

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    aget v3, v3, v1

    const v4, 0x3f4ccccd    # 0.8f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3a

    const v3, 0x3f19999a    # 0.6f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_3a

    const/high16 v3, 0x3f000000    # 0.5f

    neg-float v2, v2

    float-to-double v4, v2

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 309
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 313
    :cond_3d
    return v0
.end method

.method static hit(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;F)V
    .registers 13

    .prologue
    .line 157
    :try_start_0
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    if-eqz v0, :cond_13

    if-eqz p1, :cond_13

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_14

    .line 169
    :cond_13
    :goto_13
    return-void

    .line 158
    :cond_14
    iget v0, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 159
    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    neg-double v2, v2

    .line 160
    float-to-double v4, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-double/2addr v4, v6

    float-to-double v6, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    double-to-float v4, v4

    float-to-double v6, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    float-to-double v0, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    add-double/2addr v0, v6

    double-to-float v0, v0

    .line 161
    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->hNext:I

    .line 162
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hNext:I

    add-int/lit8 v2, v2, 0x1

    rem-int/lit8 v2, v2, 0xc

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hNext:I

    .line 163
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    aput-wide v6, v2, v1

    .line 164
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hAng:[F

    float-to-double v6, v0

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    double-to-float v0, v4

    aput v0, v2, v1

    .line 165
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    const v2, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3da3d70a    # 0.08f

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v5, v5, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v4, v5

    div-float v4, p2, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v0, v1
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7e} :catch_7f

    goto :goto_13

    .line 166
    :catch_7f
    move-exception v0

    goto :goto_13
.end method

.method private static hits(Lfr/testudo/spacecorsair/business/player/PlayerShip;J[FF)V
    .registers 28

    .prologue
    .line 486
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v3, 0x44800000    # 1024.0f

    div-float v19, v2, v3

    .line 487
    move-object/from16 v0, p3

    array-length v2, v0

    div-int/lit8 v20, v2, 0x4

    .line 488
    const/4 v2, 0x0

    move/from16 v18, v2

    :goto_e
    const/16 v2, 0xc

    move/from16 v0, v18

    if-ge v0, v2, :cond_1a1

    .line 489
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v2, v2, v18

    sub-long v2, p1, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v21, v2, v3

    .line 490
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v2, v2, v18

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_30

    const v2, 0x3f99999a    # 1.2f

    cmpl-float v2, v21, v2

    if-ltz v2, :cond_35

    .line 488
    :cond_30
    :goto_30
    add-int/lit8 v2, v18, 0x1

    move/from16 v18, v2

    goto :goto_e

    .line 491
    :cond_35
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    aget v22, v2, v18

    .line 493
    const/16 v17, 0x0

    .line 494
    const/high16 v3, 0x41100000    # 9.0f

    .line 495
    const/4 v5, 0x0

    :goto_3e
    move/from16 v0, v20

    if-ge v5, v0, :cond_6c

    .line 496
    mul-int/lit8 v2, v5, 0x4

    add-int/lit8 v2, v2, 0x1

    aget v2, p3, v2

    const/high16 v4, 0x44000000    # 512.0f

    sub-float/2addr v2, v4

    float-to-double v6, v2

    mul-int/lit8 v2, v5, 0x4

    aget v2, p3, v2

    const/high16 v4, 0x44000000    # 512.0f

    sub-float/2addr v2, v4

    float-to-double v8, v2

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    double-to-float v2, v6

    .line 497
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->hAng:[F

    aget v4, v4, v18

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->angd(FF)F

    move-result v2

    .line 498
    cmpg-float v4, v2, v3

    if-gez v4, :cond_1a2

    move v4, v5

    .line 495
    :goto_66
    add-int/lit8 v5, v5, 0x1

    move v3, v2

    move/from16 v17, v4

    goto :goto_3e

    .line 500
    :cond_6c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    mul-int/lit8 v3, v17, 0x4

    aget v3, p3, v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v3

    mul-int/lit8 v4, v17, 0x4

    add-int/lit8 v4, v4, 0x1

    aget v4, p3, v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 501
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModMonolith;->toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 502
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v2, v2, v22

    move/from16 v0, v21

    neg-float v3, v0

    const v4, 0x3e99999a    # 0.3f

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float v6, v2, v3

    .line 503
    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x41600000    # 14.0f

    mul-float v3, v3, v22

    add-float/2addr v2, v3

    const v3, 0x4023d70a    # 2.56f

    mul-float/2addr v2, v3

    mul-float v2, v2, v19

    const/high16 v3, 0x40200000    # 2.5f

    mul-float v5, v2, v3

    .line 504
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float v11, v6, p4

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 506
    const v2, 0x40333333    # 2.8f

    mul-float v2, v2, v21

    const v3, 0x40c90fdb

    div-float/2addr v2, v3

    move/from16 v0, v20

    int-to-float v3, v0

    mul-float/2addr v3, v2

    .line 507
    move/from16 v0, v21

    neg-float v2, v0

    const v4, 0x3f333333    # 0.7f

    div-float/2addr v2, v4

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v2, v6

    mul-float v2, v2, v22

    mul-float v15, v2, p4

    .line 508
    const/4 v2, -0x1

    :goto_ed
    const/4 v4, 0x1

    if-gt v2, v4, :cond_149

    .line 509
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-int/2addr v4, v2

    add-int v4, v4, v17

    rem-int v4, v4, v20

    add-int v4, v4, v20

    rem-int v4, v4, v20

    .line 510
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    mul-int/lit8 v7, v4, 0x4

    aget v7, p3, v7

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v7

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x1

    aget v4, p3, v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v4

    invoke-virtual {v6, v7, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 511
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    invoke-static {v0, v4, v6}, Lfr/testudo/spacecorsair/mod/ModMonolith;->toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 512
    const-string v6, "fx_glow"

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v9, v5, v4

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v10, v5, v4

    const/4 v11, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v12, 0x0

    aget v12, v4, v12

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v13, 0x1

    aget v13, v4, v13

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v14, 0x2

    aget v14, v4, v14

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 508
    add-int/lit8 v2, v2, 0x2

    goto :goto_ed

    .line 514
    :cond_149
    const v2, 0x3f4ccccd    # 0.8f

    cmpl-float v2, v22, v2

    if-lez v2, :cond_30

    const v2, 0x3f19999a    # 0.6f

    cmpg-float v2, v21, v2

    if-gez v2, :cond_30

    .line 515
    sget-object v4, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 516
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v21

    const v6, 0x4023d70a    # 2.56f

    mul-float/2addr v5, v6

    const/high16 v6, 0x44800000    # 1024.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    mul-float v6, v2, v3

    .line 517
    const-string v2, "fx_shock"

    iget v3, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v6, v7

    const/4 v7, 0x0

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v9, 0x0

    aget v8, v8, v9

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v10, 0x1

    aget v9, v9, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v11, 0x2

    aget v10, v10, v11

    const/high16 v11, 0x3f000000    # 0.5f

    move/from16 v0, v21

    neg-float v12, v0

    const/high16 v13, 0x3f000000    # 0.5f

    div-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v11, v12

    mul-float v11, v11, p4

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_30

    .line 520
    :cond_1a1
    return-void

    :cond_1a2
    move v2, v3

    move/from16 v4, v17

    goto/16 :goto_66
.end method

.method private static leanOffset(Lfr/testudo/spacecorsair/business/player/PlayerShip;JLfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 15

    .prologue
    const/4 v4, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 374
    .line 375
    const/4 v3, 0x0

    move v0, v4

    move v1, v4

    :goto_6
    const/16 v4, 0xc

    if-ge v3, v4, :cond_4f

    .line 376
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v4, v4, v3

    sub-long v4, p1, v4

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    .line 377
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    aget-wide v6, v5, v3

    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-eqz v5, :cond_24

    const/high16 v5, 0x40400000    # 3.0f

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_27

    .line 375
    :cond_24
    :goto_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 378
    :cond_27
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->hDmg:[F

    aget v5, v5, v3

    neg-float v4, v4

    float-to-double v6, v4

    const-wide/high16 v8, 0x3ff8000000000000L    # 1.5

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v4, v5

    .line 379
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->hAng:[F

    aget v5, v5, v3

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v4

    add-float/2addr v1, v5

    .line 380
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->hAng:[F

    aget v5, v5, v3

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v4, v5

    add-float/2addr v0, v4

    goto :goto_24

    .line 382
    :cond_4f
    mul-float v3, v1, v1

    mul-float v4, v0, v0

    add-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v3, v4

    const/high16 v4, 0x41280000    # 10.5f

    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    mul-float/2addr v4, v5

    const/high16 v5, 0x44800000    # 1024.0f

    div-float/2addr v4, v5

    .line 383
    cmpl-float v5, v3, v2

    if-lez v5, :cond_67

    div-float/2addr v2, v3

    .line 384
    :cond_67
    mul-float/2addr v1, v2

    mul-float/2addr v1, v4

    mul-float/2addr v0, v2

    mul-float/2addr v0, v4

    invoke-virtual {p3, v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 385
    return-void
.end method

.method private static lx(F)F
    .registers 2

    .prologue
    .line 188
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v0

    return v0
.end method

.method private static mask(Ljava/lang/String;FFFFFFFFFFFFF)V
    .registers 29

    .prologue
    .line 323
    const/4 v14, 0x1

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-static/range {v0 .. v14}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFFZ)V

    .line 324
    return-void
.end method

.method private static mask(Ljava/lang/String;FFFFFFFFFFFFFZ)V
    .registers 31

    .prologue
    .line 328
    const v1, 0x3b83126f    # 0.004f

    cmpg-float v1, p9, v1

    if-gtz v1, :cond_8

    .line 333
    :cond_7
    :goto_7
    return-void

    .line 329
    :cond_8
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    .line 330
    if-eqz v1, :cond_7

    .line 331
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 332
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p6

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p7

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p8

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p9

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/high16 v2, 0x39800000

    add-float v12, p10, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->htv:F

    add-float v13, p11, v2

    const/high16 v2, 0x39800000

    sub-float v14, p12, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->htv:F

    sub-float v15, p13, v2

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v11, p14

    invoke-static/range {v1 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_7
.end method

.method public static over(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 16

    .prologue
    .line 448
    :try_start_0
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    if-nez v0, :cond_5

    .line 477
    :cond_4
    :goto_4
    return-void

    .line 449
    :cond_5
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 450
    if-eqz v0, :cond_4

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_4

    .line 451
    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 452
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 453
    const-string v0, "monolith"

    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMonolith;->useParts(Ljava/lang/String;I)Z

    move-result v11

    .line 454
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->strength(I)F

    move-result v14

    .line 455
    sget-object v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 456
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2c} :catch_8c

    .line 458
    if-eqz v11, :cond_92

    :try_start_2e
    const-string v0, "monolith_stage4_hull_hot"

    .line 459
    :goto_30
    if-eqz v0, :cond_52

    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    const v3, 0x3ca3d70a    # 0.02f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_52

    iget v1, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    iget v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    sget v9, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    mul-float/2addr v9, v14

    const/4 v10, 0x0

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 460
    :cond_52
    if-eqz v11, :cond_7e

    .line 461
    sget v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    const/high16 v1, 0x40400000    # 3.0f

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->flapT:F

    float-to-double v4, v4

    mul-double/2addr v2, v4

    const-wide v4, 0x3ffccccccccccccdL    # 1.8

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    const/high16 v3, 0x42a00000    # 80.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 462
    const/4 v1, 0x0

    invoke-static {p0, v12, v13, v0, v1}, Lfr/testudo/spacecorsair/mod/ModMonolith;->plasma(Lfr/testudo/spacecorsair/business/player/PlayerShip;JFZ)V

    .line 464
    :cond_7e
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->shieldFrac(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    :try_end_81
    .catchall {:try_start_2e .. :try_end_81} :catchall_bd

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_94

    .line 472
    const/4 v0, 0x0

    :try_start_88
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_8a} :catch_8c

    goto/16 :goto_4

    .line 474
    :catch_8c
    move-exception v0

    .line 475
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_4

    .line 458
    :cond_92
    const/4 v0, 0x0

    goto :goto_30

    .line 465
    :cond_94
    :try_start_94
    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModMonolith;->agitation(J)F

    move-result v0

    .line 466
    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    .line 467
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_CORE:[[F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 468
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_EDGE:[[F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 469
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonoData;->HULL:[F

    .line 470
    invoke-static {p0, v12, v13, v0, v14}, Lfr/testudo/spacecorsair/mod/ModMonolith;->hits(Lfr/testudo/spacecorsair/business/player/PlayerShip;J[FF)V
    :try_end_b8
    .catchall {:try_start_94 .. :try_end_b8} :catchall_bd

    .line 472
    const/4 v0, 0x0

    :try_start_b9
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_4

    :catchall_bd
    move-exception v0

    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 473
    throw v0
    :try_end_c2
    .catch Ljava/lang/Throwable; {:try_start_b9 .. :try_end_c2} :catch_8c
.end method

.method private static plasma(Lfr/testudo/spacecorsair/business/player/PlayerShip;JFZ)V
    .registers 30

    .prologue
    .line 396
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    const/high16 v7, 0x42a00000    # 80.0f

    div-float/2addr v6, v7

    const v7, 0x3f59999a    # 0.85f

    sub-float/2addr v6, v7

    const v7, 0x3e19999a    # 0.15f

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 397
    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_1e

    .line 431
    :cond_1d
    return-void

    .line 398
    :cond_1e
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->PLASMA_CORE:[[F

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    invoke-static {v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 399
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->PLASMA_EDGE:[[F

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    invoke-static {v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 400
    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v18

    const/high16 v5, 0x3e800000    # 0.25f

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float/2addr v4, v6

    add-float/2addr v4, v5

    .line 401
    const-wide/16 v6, 0x708

    rem-long v6, p1, v6

    long-to-float v5, v6

    const/high16 v6, 0x44e10000    # 1800.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v5, v6

    .line 402
    float-to-int v6, v5

    const/16 v7, 0x11

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v19

    .line 403
    move/from16 v0, v19

    int-to-float v6, v0

    sub-float v14, v5, v6

    .line 404
    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v6, 0x44800000    # 1024.0f

    div-float v20, v5, v6

    .line 405
    const/high16 v5, 0x44160000    # 600.0f

    const v6, 0x44294000    # 677.0f

    .line 406
    const/high16 v7, 0x44480000    # 800.0f

    mul-float v7, v7, v20

    mul-float v13, v7, v4

    const v7, 0x442d8000    # 694.0f

    mul-float v7, v7, v20

    mul-float v8, v7, v4

    .line 408
    const v7, 0x43b68000    # 365.0f

    const v9, 0x43b68000    # 365.0f

    sub-float/2addr v5, v9

    mul-float/2addr v5, v4

    add-float v21, v7, v5

    const/high16 v5, 0x44160000    # 600.0f

    const/high16 v7, 0x44160000    # 600.0f

    sub-float/2addr v6, v7

    mul-float/2addr v4, v6

    add-float v22, v5, v4

    .line 409
    if-eqz p4, :cond_e2

    const v4, 0x3f19999a    # 0.6f

    move v12, v4

    .line 410
    :goto_87
    const v4, 0x4019999a    # 2.4f

    const v5, 0x4099999a    # 4.8f

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v23, v4, v5

    .line 411
    const/4 v4, 0x0

    move/from16 v17, v4

    :goto_98
    const/4 v4, 0x2

    move/from16 v0, v17

    if-ge v0, v4, :cond_1d

    .line 412
    if-nez v17, :cond_e7

    const/4 v4, 0x1

    .line 413
    :goto_a0
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, p3

    invoke-static {v4, v0, v1, v2, v5}, Lfr/testudo/spacecorsair/mod/ModMonolith;->wingPt(ZFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 414
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    invoke-static {v0, v5, v6}, Lfr/testudo/spacecorsair/mod/ModMonolith;->toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 415
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    if-eqz v4, :cond_e9

    move/from16 v5, p3

    :goto_bc
    add-float v9, v6, v5

    if-eqz v4, :cond_ed

    move v7, v13

    .line 416
    :goto_c1
    const/4 v4, 0x0

    move v15, v4

    :goto_c3
    const/4 v4, 0x2

    if-ge v15, v4, :cond_f1

    .line 417
    add-int v4, v19, v15

    rem-int/lit8 v4, v4, 0x12

    .line 418
    if-nez v15, :cond_ef

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v14

    :goto_cf
    mul-float/2addr v5, v12

    mul-float v10, v5, v18

    .line 419
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v11, 0x1

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModMonolith;->plasmaTile(IFFFFFFZ)V

    .line 416
    add-int/lit8 v4, v15, 0x1

    move v15, v4

    goto :goto_c3

    .line 409
    :cond_e2
    const v4, 0x3ecccccd    # 0.4f

    move v12, v4

    goto :goto_87

    .line 412
    :cond_e7
    const/4 v4, 0x0

    goto :goto_a0

    .line 415
    :cond_e9
    move/from16 v0, p3

    neg-float v5, v0

    goto :goto_bc

    :cond_ed
    neg-float v7, v13

    goto :goto_c1

    :cond_ef
    move v5, v14

    .line 418
    goto :goto_cf

    .line 422
    :cond_f1
    if-eqz p4, :cond_15a

    const/high16 v4, 0x3f800000    # 1.0f

    move v15, v4

    .line 423
    :goto_f6
    const/4 v4, 0x0

    move/from16 v16, v4

    :goto_f9
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_AGE:[F

    array-length v4, v4

    move/from16 v0, v16

    if-ge v0, v4, :cond_15f

    .line 424
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_AGE:[F

    aget v4, v4, v16

    mul-float v4, v4, v23

    mul-float v4, v4, v20

    .line 425
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    invoke-virtual {v4, v10, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 426
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_AGE:[F

    aget v4, v4, v16

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v4, v5

    float-to-long v4, v4

    sub-long v4, p1, v4

    const-wide/16 v10, 0x708

    rem-long/2addr v4, v10

    const-wide/16 v10, 0x708

    add-long/2addr v4, v10

    const-wide/16 v10, 0x708

    rem-long/2addr v4, v10

    long-to-float v4, v4

    const/high16 v5, 0x44e10000    # 1800.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    rem-int/lit8 v4, v4, 0x12

    .line 428
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v5, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v6, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->GHOST_W:[F

    aget v10, v10, v16

    mul-float v10, v10, v18

    mul-float/2addr v10, v15

    const/4 v11, 0x0

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModMonolith;->plasmaTile(IFFFFFFZ)V

    .line 423
    add-int/lit8 v4, v16, 0x1

    move/from16 v16, v4

    goto :goto_f9

    .line 422
    :cond_15a
    const v4, 0x3dcccccd    # 0.1f

    move v15, v4

    goto :goto_f6

    .line 411
    :cond_15f
    add-int/lit8 v4, v17, 0x1

    move/from16 v17, v4

    goto/16 :goto_98
.end method

.method private static plasmaTile(IFFFFFFZ)V
    .registers 22

    .prologue
    .line 434
    const v0, 0x3b83126f    # 0.004f

    cmpg-float v0, p6, v0

    if-gtz v0, :cond_8

    .line 443
    :goto_7
    return-void

    .line 435
    :cond_8
    rem-int/lit8 v0, p0, 0x6

    int-to-float v0, v0

    const/high16 v1, 0x3e160000

    mul-float v10, v0, v1

    div-int/lit8 v0, p0, 0x6

    int-to-float v0, v0

    const/high16 v1, 0x3e820000    # 0.25390625f

    mul-float v11, v0, v1

    .line 436
    const/high16 v0, 0x3e160000

    add-float v12, v10, v0

    const/high16 v0, 0x3e820000    # 0.25390625f

    add-float v13, v11, v0

    .line 437
    const/high16 v0, 0x3a000000

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->htv:F

    .line 439
    const-string v0, "mfx_mono_plasma_glow"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v2, 0x0

    aget v6, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v2, 0x1

    aget v7, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v2, 0x2

    aget v8, v1, v2

    const v1, 0x3f99999a    # 1.2f

    mul-float v9, p6, v1

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFF)V

    .line 440
    const-string v0, "mfx_mono_plasma_core"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v2, 0x0

    aget v6, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v2, 0x1

    aget v7, v1, v2

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v2, 0x2

    aget v8, v1, v2

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v9, p6

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFF)V

    .line 441
    if-eqz p7, :cond_7b

    const-string v0, "mfx_mono_plasma_white"

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v9, p6

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModMonolith;->mask(Ljava/lang/String;FFFFFFFFFFFFF)V

    .line 442
    :cond_7b
    const/high16 v0, 0x39800000

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->htv:F

    goto :goto_7
.end method

.method static policeAura(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 14

    .prologue
    .line 214
    if-eqz p0, :cond_7

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_8

    .line 235
    :cond_7
    :goto_7
    return-void

    .line 215
    :cond_8
    sget v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    sget v11, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 216
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, [F

    .line 218
    :try_start_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 219
    sput p1, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 220
    const-wide/16 v2, 0x1964

    rem-long v2, v0, v2

    long-to-double v2, v2

    const-wide v4, 0x40b9640000000000L    # 6500.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    double-to-float v2, v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 221
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->P_CORE:[F

    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-static {v2, v3, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 222
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->P_EDGE:[F

    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-static {v2, v3, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 223
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ca3d70a    # 0.02f

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    const-wide/16 v6, 0x1964

    rem-long/2addr v0, v6

    long-to-double v0, v0

    mul-double/2addr v0, v4

    const-wide v4, 0x40b9640000000000L    # 6500.0

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    .line 224
    const/high16 v1, 0x3fa00000    # 1.25f

    mul-float/2addr v1, p1

    mul-float v3, v1, v0

    .line 225
    const v6, 0x3ee66666    # 0.45f

    const v7, 0x3f4ccccd    # 0.8f

    .line 226
    const-string v0, "mfx_mono_aura_s5"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModMonolith;->aura(Ljava/lang/String;FFFFZFF)V
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_86} :catch_9c
    .catchall {:try_start_1e .. :try_end_86} :catchall_b3

    .line 230
    sput v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 231
    sput v11, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 232
    const/4 v0, 0x0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v8, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 233
    const/4 v0, 0x0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v9, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_7

    .line 227
    :catch_9c
    move-exception v0

    .line 230
    sput v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 231
    sput v11, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 232
    const/4 v0, 0x0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v8, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 233
    const/4 v0, 0x0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v9, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_7

    .line 230
    :catchall_b3
    move-exception v0

    sput v10, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 231
    sput v11, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 232
    const/4 v1, 0x0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-static {v8, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 233
    const/4 v1, 0x0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-static {v9, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 234
    throw v0
.end method

.method private static ramp([[FF[F)[F
    .registers 10

    .prologue
    const/4 v6, 0x1

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v4, 0x3f000000    # 0.5f

    .line 173
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 176
    cmpg-float v1, v0, v4

    if-gtz v1, :cond_2e

    aget-object v2, p0, v3

    aget-object v1, p0, v6

    mul-float/2addr v0, v5

    .line 177
    :goto_1a
    const/4 v4, 0x3

    if-ge v3, v4, :cond_36

    aget v4, v2, v3

    aget v5, v1, v3

    aget v6, v2, v3

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    aput v4, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 176
    :cond_2e
    aget-object v2, p0, v6

    const/4 v1, 0x2

    aget-object v1, p0, v1

    sub-float/2addr v0, v4

    mul-float/2addr v0, v5

    goto :goto_1a

    .line 178
    :cond_36
    return-object p2
.end method

.method private static reset()V
    .registers 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 138
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->lastT:J

    .line 139
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 140
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->hT:[J

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    .line 141
    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->peak:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    .line 142
    const-wide/16 v0, -0x1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    .line 143
    return-void
.end method

.method private static shieldFrac(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 303
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    cmpg-float v1, v1, v0

    if-lez v1, :cond_15

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_16

    .line 304
    :cond_15
    :goto_15
    return v0

    :cond_16
    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v2, v2, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v3, v3, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_15
.end method

.method static stageOf(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 65
    :try_start_1
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_13

    const-string v2, "monolith"

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 70
    :cond_13
    :goto_13
    return v1

    .line 67
    :cond_14
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModV35;->form(Ljava/lang/String;I)I
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_25} :catch_2d

    move-result v0

    .line 68
    const/4 v2, 0x4

    if-lt v0, v2, :cond_2b

    :goto_29
    move v1, v0

    goto :goto_13

    :cond_2b
    move v0, v1

    goto :goto_29

    .line 69
    :catch_2d
    move-exception v0

    goto :goto_13
.end method

.method static strength(I)F
    .registers 2

    .prologue
    .line 86
    const/4 v0, 0x5

    if-ne p0, v0, :cond_7

    const v0, 0x3faccccd    # 1.35f

    :goto_6
    return v0

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_6
.end method

.method private static toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 7

    .prologue
    .line 200
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 201
    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v2, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-virtual {p2, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 202
    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v1, v2

    iget v2, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v0, v2

    invoke-virtual {p2, v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 203
    return-object p2
.end method

.method public static under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 27

    .prologue
    .line 241
    :try_start_0
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->stageOf(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v4

    sput v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    .line 242
    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    if-nez v4, :cond_16

    .line 243
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->lastT:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_15

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModMonolith;->reset()V

    .line 300
    :cond_15
    :goto_15
    return-void

    .line 246
    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    .line 247
    move-object/from16 v0, p0

    move-wide/from16 v1, v24

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModMonolith;->update(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 248
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v4

    .line 249
    if-eqz v4, :cond_15

    iget-object v5, v4, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v5, :cond_15

    .line 250
    iget-object v4, v4, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sput v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    .line 251
    const-string v4, "monolith"

    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModMonolith;->useParts(Ljava/lang/String;I)Z

    move-result v20

    .line 252
    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->strength(I)F

    move-result v23

    .line 253
    if-eqz v20, :cond_168

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    const/high16 v5, 0x40400000    # 3.0f

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    sget v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->flapT:F

    float-to-double v8, v8

    mul-double/2addr v6, v8

    const-wide v8, 0x3ffccccccccccccdL    # 1.8

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    const/high16 v7, 0x42a00000    # 80.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v5, v6

    add-float v21, v4, v5

    .line 254
    :goto_68
    const/4 v4, 0x1

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6b} :catch_19e

    .line 257
    :try_start_6b
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->shieldFrac(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v4

    .line 258
    invoke-static/range {v24 .. v25}, Lfr/testudo/spacecorsair/mod/ModMonolith;->agitation(J)F

    move-result v5

    .line 259
    const/4 v6, 0x0

    cmpl-float v6, v4, v6

    if-lez v6, :cond_197

    .line 260
    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    const v7, 0x3e99999a    # 0.3f

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    .line 261
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_CORE:[[F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->core:[F

    invoke-static {v7, v6, v8}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 262
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->AURA_EDGE:[[F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->edge:[F

    invoke-static {v7, v6, v8}, Lfr/testudo/spacecorsair/mod/ModMonolith;->ramp([[FF[F)[F

    .line 263
    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3ca3d70a    # 0.02f

    const-wide v8, 0x401921fb54442d18L    # 6.283185307179586

    const-wide/16 v10, 0x1964

    rem-long v10, v24, v10

    long-to-double v10, v10

    mul-double/2addr v8, v10

    const-wide v10, 0x40b9640000000000L    # 6500.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    .line 264
    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static/range {v24 .. v25}, Lfr/testudo/spacecorsair/mod/ModMonolith;->heavyPulse(J)F

    move-result v8

    add-float/2addr v7, v8

    mul-float v7, v7, v23

    const v8, 0x3ecccccd    # 0.4f

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v9

    add-float/2addr v4, v8

    mul-float v11, v7, v4

    .line 265
    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v7, 0x3fa00000    # 1.25f

    mul-float/2addr v4, v7

    mul-float/2addr v4, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3d75c28f    # 0.06f

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v6, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    const/4 v7, 0x5

    if-ne v4, v7, :cond_16c

    const v4, 0x3f8f5c29    # 1.12f

    :goto_df
    mul-float v7, v6, v4

    .line 266
    const/high16 v4, 0x3f800000    # 1.0f

    sget v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    const/high16 v8, 0x3e800000    # 0.25f

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v5, v8

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 267
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    move-wide/from16 v1, v24

    invoke-static {v0, v1, v2, v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->leanOffset(Lfr/testudo/spacecorsair/business/player/PlayerShip;JLfr/testudo/spacecorsair/engine/Vector2;)V

    .line 268
    sget-object v6, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 269
    if-eqz v20, :cond_17a

    .line 270
    const-string v4, "mfx_mono_aura_hull"

    iget v5, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v5, v8

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v6, v8

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModMonolith;->aura(Ljava/lang/String;FFFFZFF)V

    .line 271
    const/4 v4, 0x0

    move v6, v4

    :goto_11a
    const/4 v4, 0x2

    if-ge v6, v4, :cond_197

    .line 272
    if-nez v6, :cond_170

    const/4 v4, 0x1

    move v5, v4

    .line 273
    :goto_121
    const/high16 v4, 0x44000000    # 512.0f

    const/high16 v8, 0x44000000    # 512.0f

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, v21

    invoke-static {v5, v4, v8, v0, v9}, Lfr/testudo/spacecorsair/mod/ModMonolith;->wingPt(ZFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 274
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    invoke-static {v0, v4, v8}, Lfr/testudo/spacecorsair/mod/ModMonolith;->toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 275
    const-string v12, "mfx_mono_aura_wing"

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float v13, v4, v8

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float v14, v4, v8

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    if-eqz v5, :cond_173

    move/from16 v4, v21

    :goto_153
    add-float v16, v8, v4

    if-nez v5, :cond_177

    const/16 v17, 0x1

    :goto_159
    const v4, 0x3f266666    # 0.65f

    mul-float v19, v11, v4

    move v15, v7

    move/from16 v18, v10

    invoke-static/range {v12 .. v19}, Lfr/testudo/spacecorsair/mod/ModMonolith;->aura(Ljava/lang/String;FFFFZFF)V

    .line 271
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_11a

    .line 253
    :cond_168
    const/16 v21, 0x0

    goto/16 :goto_68

    .line 265
    :cond_16c
    const/high16 v4, 0x3f800000    # 1.0f

    goto/16 :goto_df

    .line 272
    :cond_170
    const/4 v4, 0x0

    move v5, v4

    goto :goto_121

    .line 275
    :cond_173
    move/from16 v0, v21

    neg-float v4, v0

    goto :goto_153

    :cond_177
    const/16 v17, 0x0

    goto :goto_159

    .line 278
    :cond_17a
    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_1a4

    const-string v4, "mfx_mono_aura_s5"

    :goto_181
    iget v5, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v5, v8

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->c:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v6, v8

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lfr/testudo/spacecorsair/mod/ModMonolith;->aura(Ljava/lang/String;FFFFZFF)V
    :try_end_197
    .catchall {:try_start_6b .. :try_end_197} :catchall_28a

    .line 281
    :cond_197
    if-nez v20, :cond_1a7

    .line 295
    const/4 v4, 0x0

    :try_start_19a
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_19c
    .catch Ljava/lang/Throwable; {:try_start_19a .. :try_end_19c} :catch_19e

    goto/16 :goto_15

    .line 297
    :catch_19e
    move-exception v4

    .line 298
    const/4 v4, 0x0

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_15

    .line 278
    :cond_1a4
    :try_start_1a4
    const-string v4, "mfx_mono_aura_hull"

    goto :goto_181

    .line 282
    :cond_1a7
    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-wide/from16 v1, v24

    move/from16 v3, v21

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModMonolith;->plasma(Lfr/testudo/spacecorsair/business/player/PlayerShip;JFZ)V

    .line 284
    const/4 v4, 0x0

    move/from16 v22, v4

    :goto_1b4
    const/4 v4, 0x2

    move/from16 v0, v22

    if-ge v0, v4, :cond_285

    .line 285
    if-nez v22, :cond_278

    const/4 v4, 0x1

    move v5, v4

    .line 286
    :goto_1bd
    if-eqz v5, :cond_27c

    const-string v4, "monolith_stage4_wingL"

    .line 287
    :goto_1c1
    const/high16 v6, 0x44000000    # 512.0f

    const/high16 v7, 0x44000000    # 512.0f

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, v21

    invoke-static {v5, v6, v7, v0, v8}, Lfr/testudo/spacecorsair/mod/ModMonolith;->wingPt(ZFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 288
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lfr/testudo/spacecorsair/mod/ModMonolith;->toScreen(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 289
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    if-eqz v5, :cond_280

    move/from16 v5, v21

    :goto_1dd
    add-float v9, v6, v5

    .line 290
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 291
    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_22f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_hot"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v13, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    sget v14, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    mul-float v19, v5, v23

    const/16 v20, 0x0

    move v15, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 292
    :cond_22f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_glow_l"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModMonolith;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v7, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModMonolith;->D:F

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f0ccccd    # 0.55f

    const/high16 v14, 0x3e800000    # 0.25f

    move-wide/from16 v0, v24

    long-to-double v0, v0

    move-wide/from16 v16, v0

    const-wide v18, 0x4085e00000000000L    # 700.0

    div-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v15, v0

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    const/4 v14, 0x1

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 284
    add-int/lit8 v4, v22, 0x1

    move/from16 v22, v4

    goto/16 :goto_1b4

    .line 285
    :cond_278
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_1bd

    .line 286
    :cond_27c
    const-string v4, "monolith_stage4_wingR"
    :try_end_27e
    .catchall {:try_start_1a4 .. :try_end_27e} :catchall_28a

    goto/16 :goto_1c1

    .line 289
    :cond_280
    move/from16 v0, v21

    neg-float v5, v0

    goto/16 :goto_1dd

    .line 295
    :cond_285
    const/4 v4, 0x0

    :try_start_286
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_15

    :catchall_28a
    move-exception v4

    const/4 v5, 0x0

    sput-boolean v5, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 296
    throw v4
    :try_end_28f
    .catch Ljava/lang/Throwable; {:try_start_286 .. :try_end_28f} :catch_19e
.end method

.method private static update(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    .line 91
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->lastT:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_c7

    const v0, 0x3c83126f    # 0.016f

    .line 92
    :goto_b
    sput-wide p1, Lfr/testudo/spacecorsair/mod/ModMonolith;->lastT:J

    .line 93
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 97
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-eqz v2, :cond_2c

    sput-wide p1, Lfr/testudo/spacecorsair/mod/ModMonolith;->boostT:J

    .line 98
    :cond_2c
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    if-nez v2, :cond_76

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->boostT:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_48

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->boostT:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    if-gez v2, :cond_48

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->boostT:J

    cmp-long v2, p1, v2

    if-gez v2, :cond_76

    .line 99
    :cond_48
    const/high16 v2, 0x3f000000    # 0.5f

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    mul-float/2addr v2, v3

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5d

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3ca3d70a    # 0.02f

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    .line 100
    :cond_5d
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->vbest:F

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    .line 101
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vbest:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vbest:F

    .line 103
    :cond_76
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f666666    # 0.9f

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->vmax:F

    mul-float/2addr v3, v4

    const v4, 0x3a83126f    # 0.001f

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 104
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->histT:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x64

    cmp-long v1, v4, v6

    if-ltz v1, :cond_a7

    .line 105
    sput-wide p1, Lfr/testudo/spacecorsair/mod/ModMonolith;->histT:J

    .line 106
    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->histPos:I

    add-int/lit8 v1, v1, 0x1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    array-length v2, v2

    rem-int/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->histPos:I

    .line 107
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->histPos:I

    const/4 v4, 0x0

    aput v4, v1, v2

    .line 109
    :cond_a7
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->histPos:I

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    sget v5, Lfr/testudo/spacecorsair/mod/ModMonolith;->histPos:I

    aget v4, v4, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v1, v2

    .line 110
    const/4 v2, 0x0

    .line 111
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->hist:[F

    array-length v5, v4

    const/4 v1, 0x0

    :goto_bc
    if-ge v1, v5, :cond_dd

    aget v6, v4, v1

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_bc

    .line 91
    :cond_c7
    const/4 v0, 0x0

    const v1, 0x3dcccccd    # 0.1f

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->lastT:J

    sub-long v2, p1, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto/16 :goto_b

    .line 112
    :cond_dd
    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    .line 113
    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v3, v1

    if-gez v1, :cond_192

    .line 114
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gez v1, :cond_f0

    sput-wide p1, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    .line 118
    :cond_f0
    :goto_f0
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-ltz v1, :cond_198

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    sub-long v2, p1, v2

    long-to-float v1, v2

    const v2, 0x451c4000    # 2500.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_198

    const/4 v1, 0x0

    :goto_105
    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->peak:F

    .line 119
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v0

    .line 120
    const-string v2, "monolith"

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->stage:I

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModMonolith;->useParts(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1a2

    .line 121
    const/high16 v2, 0x42a00000    # 80.0f

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->peak:F

    const v4, 0x3f19999a    # 0.6f

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    float-to-double v4, v3

    const-wide v6, 0x3fe6666666666666L    # 0.7

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v2, v3

    .line 122
    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    sub-float/2addr v2, v4

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v1

    mul-float/2addr v2, v1

    add-float/2addr v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    .line 123
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    const-wide v4, 0x3fe70a3d70a3d70aL    # 0.72

    float-to-double v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    .line 124
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    add-float/2addr v2, v3

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    .line 125
    const/high16 v2, -0x3f600000    # -5.0f

    const/high16 v3, 0x42b80000    # 92.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    .line 130
    :goto_163
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->heat:F

    .line 131
    invoke-static {p1, p2}, Lfr/testudo/spacecorsair/mod/ModMonolith;->agitation(J)F

    move-result v1

    .line 132
    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    const v3, 0x3f7775f9

    mul-float/2addr v3, v0

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v1, v5

    add-float/2addr v1, v4

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->phase:F

    .line 133
    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->flapT:F

    add-float/2addr v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModMonolith;->flapT:F

    .line 134
    return-void

    .line 116
    :cond_192
    const-wide/16 v2, -0x1

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->stoppedSince:J

    goto/16 :goto_f0

    .line 118
    :cond_198
    sget v1, Lfr/testudo/spacecorsair/mod/ModMonolith;->peak:F

    sget v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->held:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto/16 :goto_105

    .line 127
    :cond_1a2
    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->ang:F

    .line 128
    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModMonolith;->vel:F

    goto :goto_163
.end method

.method static useParts(Ljava/lang/String;I)Z
    .registers 3

    .prologue
    .line 81
    const-string v0, "monolith"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x4

    if-ne p1, v0, :cond_25

    const-string v0, "monolith_stage4_hull"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "monolith_stage4_wingL"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "monolith_stage4_wingR"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    :goto_24
    return v0

    :cond_25
    const/4 v0, 0x0

    goto :goto_24
.end method

.method private static wingPt(ZFFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 10

    .prologue
    .line 192
    if-eqz p0, :cond_34

    const v0, 0x43a1d99a    # 323.7f

    move v2, v0

    :goto_6
    const v3, 0x43958ccd    # 299.1f

    .line 193
    if-nez p0, :cond_10

    const v0, 0x447fc000    # 1023.0f

    sub-float p1, v0, p1

    .line 194
    :cond_10
    sub-float v0, p1, v2

    sub-float v1, p2, v3

    invoke-virtual {p4, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    if-eqz p0, :cond_39

    float-to-double v0, p3

    :goto_1b
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 195
    iget v0, p4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v0, v2

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v0

    iget v1, p4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v1, v3

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMonolith;->lx(F)F

    move-result v1

    invoke-virtual {p4, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 196
    return-object p4

    .line 192
    :cond_34
    const v0, 0x442ed333    # 699.3f

    move v2, v0

    goto :goto_6

    .line 194
    :cond_39
    neg-float v0, p3

    float-to-double v0, v0

    goto :goto_1b
.end method
