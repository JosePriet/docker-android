.class public final Lfr/testudo/spacecorsair/mod/ModNebula;
.super Ljava/lang/Object;
.source "ModNebula.java"


# static fields
.field static final ALPHA:[F

.field private static final PALETTE:[[F

.field static final PARALLAX:[F

.field static final SIZE:F = 1.25f

.field static final TEX:[Ljava/lang/String;

.field static final TILE:[F

.field private static levelHash:I

.field private static levelName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x2

    const/4 v2, 0x3

    .line 17
    new-array v0, v3, [F

    fill-array-data v0, :array_54

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNebula;->PARALLAX:[F

    .line 18
    new-array v0, v3, [F

    fill-array-data v0, :array_5c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNebula;->TILE:[F

    .line 19
    new-array v0, v3, [F

    fill-array-data v0, :array_64

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNebula;->ALPHA:[F

    .line 21
    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "bg_nebula_1"

    aput-object v1, v0, v4

    const-string v1, "bg_nebula_2"

    aput-object v1, v0, v5

    const-string v1, "bg_nebula_3"

    aput-object v1, v0, v3

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNebula;->TEX:[Ljava/lang/String;

    .line 22
    const/4 v0, 0x5

    new-array v0, v0, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_6c

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_76

    aput-object v1, v0, v5

    new-array v1, v2, [F

    fill-array-data v1, :array_80

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_8a

    aput-object v1, v0, v2

    const/4 v1, 0x4

    new-array v2, v2, [F

    fill-array-data v2, :array_94

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNebula;->PALETTE:[[F

    return-void

    .line 17
    nop

    :array_54
    .array-data 4
        0x3e19999a    # 0.15f
        0x3eb33333    # 0.35f
    .end array-data

    .line 18
    :array_5c
    .array-data 4
        0x45bb8000    # 6000.0f
        0x45834000    # 4200.0f
    .end array-data

    .line 19
    :array_64
    .array-data 4
        0x3e851eb8    # 0.26f
        0x3e3851ec    # 0.18f
    .end array-data

    .line 22
    :array_6c
    .array-data 4
        0x3e800000    # 0.25f
        0x3ec28f5c    # 0.38f
        0x3f59999a    # 0.85f
    .end array-data

    :array_76
    .array-data 4
        0x3f051eb8    # 0.52f
        0x3e851eb8    # 0.26f
        0x3f47ae14    # 0.78f
    .end array-data

    :array_80
    .array-data 4
        0x3e3851ec    # 0.18f
        0x3f1eb852    # 0.62f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_8a
    .array-data 4
        0x3f400000    # 0.75f
        0x3e75c28f    # 0.24f
        0x3e8f5c29    # 0.28f
    .end array-data

    :array_94
    .array-data 4
        0x3f400000    # 0.75f
        0x3ef5c28f    # 0.48f
        0x3e6147ae    # 0.22f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static base()I
    .registers 2

    .prologue
    .line 86
    sget v0, Lfr/testudo/spacecorsair/mod/ModNebula;->levelHash:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModNebula;->PALETTE:[[F

    array-length v1, v1

    rem-int/2addr v0, v1

    return v0
.end method

.method static draw()V
    .registers 7

    .prologue
    const/4 v0, 0x2

    const/4 v1, 0x0

    const v6, 0x400ccccd    # 2.2f

    .line 34
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v3

    .line 35
    if-nez v3, :cond_c

    .line 49
    :cond_b
    :goto_b
    return-void

    .line 37
    :cond_c
    :try_start_c
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_b

    .line 38
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->camera:Lfr/testudo/spacecorsair/engine/Camera;

    iget-object v4, v2, Lfr/testudo/spacecorsair/engine/Camera;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 39
    if-eqz v4, :cond_b

    .line 40
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/levels/Level;->name:Ljava/lang/String;

    .line 41
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModNebula;->levelName:Ljava/lang/String;

    if-eq v2, v5, :cond_2f

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModNebula;->levelName:Ljava/lang/String;

    if-nez v2, :cond_44

    move v2, v1

    :goto_2d
    sput v2, Lfr/testudo/spacecorsair/mod/ModNebula;->levelHash:I

    .line 42
    :cond_2f
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v2

    const v5, 0x3f59999a    # 0.85f

    div-float/2addr v2, v5

    .line 43
    mul-float v5, v2, v6

    mul-float/2addr v2, v6

    .line 44
    if-ne v3, v0, :cond_49

    .line 45
    :goto_3c
    if-ge v1, v0, :cond_b

    invoke-static {v1, v4, v5, v2}, Lfr/testudo/spacecorsair/mod/ModNebula;->layer(ILfr/testudo/spacecorsair/engine/Vector2;FF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    .line 41
    :cond_44
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_47} :catch_4b

    move-result v2

    goto :goto_2d

    .line 44
    :cond_49
    const/4 v0, 0x1

    goto :goto_3c

    .line 46
    :catch_4b
    move-exception v0

    goto :goto_b
.end method

.method private static hash(III)I
    .registers 5

    .prologue
    .line 90
    sget v0, Lfr/testudo/spacecorsair/mod/ModNebula;->levelHash:I

    const v1, 0x466f45d

    mul-int/2addr v1, p0

    xor-int/2addr v0, v1

    const v1, 0x127409f

    mul-int/2addr v1, p1

    xor-int/2addr v0, v1

    const v1, 0x4f9ffb7

    mul-int/2addr v1, p2

    xor-int/2addr v0, v1

    .line 91
    ushr-int/lit8 v1, v0, 0xd

    xor-int/2addr v0, v1

    .line 92
    const v1, 0x5bd1e995

    mul-int/2addr v0, v1

    .line 93
    ushr-int/lit8 v1, v0, 0xf

    xor-int/2addr v0, v1

    .line 94
    return v0
.end method

.method private static layer(ILfr/testudo/spacecorsair/engine/Vector2;FF)V
    .registers 29

    .prologue
    .line 52
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModNebula;->PARALLAX:[F

    aget v4, v4, p0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModNebula;->TILE:[F

    aget v21, v5, p0

    const/high16 v5, 0x3fa00000    # 1.25f

    mul-float v22, v21, v5

    .line 54
    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float v23, v5, v4

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v24, v5, v4

    .line 55
    sub-float v4, v23, p2

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v22, v5

    sub-float/2addr v4, v5

    div-float v4, v4, v21

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v7, v4

    add-float v4, v23, p2

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v22, v5

    add-float/2addr v4, v5

    div-float v4, v4, v21

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v6, v4

    .line 56
    sub-float v4, v24, p3

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v22, v5

    sub-float/2addr v4, v5

    div-float v4, v4, v21

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v5, v4

    add-float v4, v24, p3

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v22, v8

    add-float/2addr v4, v8

    div-float v4, v4, v21

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v4, v8

    .line 58
    sub-int v8, v6, v7

    add-int/lit8 v8, v8, 0x1

    sub-int v9, v4, v5

    add-int/lit8 v9, v9, 0x1

    mul-int/2addr v9, v8

    .line 59
    const/16 v8, 0x10

    if-le v9, v8, :cond_6f

    const/high16 v8, 0x41800000    # 16.0f

    int-to-float v10, v9

    div-float/2addr v8, v10

    move/from16 v20, v8

    .line 60
    :goto_67
    const v8, 0x3e19999a    # 0.15f

    cmpg-float v8, v20, v8

    if-gez v8, :cond_74

    .line 83
    :cond_6e
    return-void

    .line 59
    :cond_6f
    const/high16 v8, 0x3f800000    # 1.0f

    move/from16 v20, v8

    goto :goto_67

    .line 61
    :cond_74
    const/16 v8, 0x10

    if-le v9, v8, :cond_1a4

    .line 62
    div-float v8, v23, v21

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    add-int/lit8 v8, v8, -0x2

    div-float v9, v24, v21

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    .line 63
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/lit8 v8, v8, 0x3

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 64
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v8, v9, 0x3

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v15, v4

    move/from16 v16, v5

    move/from16 v17, v6

    :goto_a1
    move/from16 v19, v7

    .line 66
    :goto_a3
    move/from16 v0, v19

    move/from16 v1, v17

    if-gt v0, v1, :cond_6e

    move/from16 v18, v16

    .line 67
    :goto_ab
    move/from16 v0, v18

    if-gt v0, v15, :cond_19e

    .line 68
    move/from16 v0, v19

    move/from16 v1, v18

    move/from16 v2, p0

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModNebula;->hash(III)I

    move-result v8

    .line 69
    and-int/lit8 v4, v8, 0x7

    const/4 v5, 0x2

    if-ge v4, v5, :cond_c3

    .line 67
    :cond_be
    :goto_be
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_ab

    .line 70
    :cond_c3
    ushr-int/lit8 v4, v8, 0x3

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    ushr-int/lit8 v5, v8, 0xb

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v5, v6

    .line 71
    move/from16 v0, v19

    int-to-float v6, v0

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v4, v7

    add-float/2addr v4, v6

    mul-float v4, v4, v21

    move/from16 v0, v18

    int-to-float v6, v0

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v5, v7

    add-float/2addr v5, v6

    mul-float v6, v5, v21

    .line 72
    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v4, v4, v23

    add-float/2addr v5, v4

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v6, v6, v24

    add-float/2addr v6, v4

    .line 73
    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v4, v5, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v22, v7

    add-float v7, v7, p2

    cmpl-float v4, v4, v7

    if-gtz v4, :cond_be

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v4, v6, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v22, v7

    add-float v7, v7, p3

    cmpl-float v4, v4, v7

    if-gtz v4, :cond_be

    .line 74
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModNebula;->PALETTE:[[F

    ushr-int/lit8 v4, v8, 0x13

    and-int/lit8 v4, v4, 0x1

    if-nez v4, :cond_182

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNebula;->base()I

    move-result v4

    :goto_133
    aget-object v12, v7, v4

    .line 75
    ushr-int/lit8 v4, v8, 0x14

    and-int/lit16 v4, v4, 0x1ff

    int-to-float v4, v4

    const/high16 v7, 0x3f340000    # 0.703125f

    mul-float v9, v4, v7

    .line 76
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModNebula;->ALPHA:[F

    aget v4, v4, p0

    mul-float v4, v4, v20

    const v7, 0x3f333333    # 0.7f

    const v10, 0x3e99999a    # 0.3f

    ushr-int/lit8 v11, v8, 0x18

    and-int/lit8 v11, v11, 0xf

    int-to-float v11, v11

    const/high16 v13, 0x41700000    # 15.0f

    div-float/2addr v11, v13

    mul-float/2addr v10, v11

    add-float/2addr v7, v10

    mul-float v13, v4, v7

    .line 77
    const v4, 0x3f59999a    # 0.85f

    const v7, 0x3e99999a    # 0.3f

    ushr-int/lit8 v10, v8, 0x1c

    and-int/lit8 v10, v10, 0x7

    int-to-float v10, v10

    const/high16 v11, 0x40e00000    # 7.0f

    div-float/2addr v10, v11

    mul-float/2addr v7, v10

    add-float/2addr v4, v7

    mul-float v7, v22, v4

    .line 79
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModNebula;->TEX:[Ljava/lang/String;

    if-nez p0, :cond_18d

    ushr-int/lit8 v4, v8, 0x10

    and-int/lit8 v4, v4, 0x1

    :goto_170
    aget-object v4, v10, v4

    .line 80
    const/4 v8, 0x0

    aget v10, v12, v8

    const/4 v8, 0x1

    aget v11, v12, v8

    const/4 v8, 0x2

    aget v12, v12, v8

    const/4 v14, 0x1

    move v8, v7

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_be

    .line 74
    :cond_182
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNebula;->base()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModNebula;->PALETTE:[[F

    array-length v9, v9

    rem-int/2addr v4, v9

    goto :goto_133

    .line 79
    :cond_18d
    ushr-int/lit8 v4, v8, 0x10

    and-int/lit8 v11, v4, 0x1

    ushr-int/lit8 v4, v8, 0x11

    and-int/lit8 v4, v4, 0x3

    if-nez v4, :cond_19c

    const/4 v4, 0x1

    :goto_198
    mul-int/2addr v4, v11

    rsub-int/lit8 v4, v4, 0x2

    goto :goto_170

    :cond_19c
    const/4 v4, 0x0

    goto :goto_198

    .line 66
    :cond_19e
    add-int/lit8 v7, v19, 0x1

    move/from16 v19, v7

    goto/16 :goto_a3

    :cond_1a4
    move v15, v4

    move/from16 v16, v5

    move/from16 v17, v6

    goto/16 :goto_a1
.end method
