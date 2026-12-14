.class public final Lfr/testudo/spacecorsair/mod/ModVents;
.super Ljava/lang/Object;
.source "ModVents.java"


# static fields
.field static final ART:Ljava/lang/String; = "ironclad_capital_1"

.field private static final BASE:[Ljava/lang/String;

.field static final CLOSE_S:F = 0.7f

.field static final FRAMES:I = 0x6

.field static final OPEN_S:F = 0.35f

.field private static final POL:[Ljava/lang/String;

.field static final THRUST_ON:F = 0.5f

.field static final VENT:[[F

.field static final VENT_HALF:F = 26.0f

.field private static final ZERO:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final at:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final state:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x2

    .line 27
    const/4 v0, 0x3

    new-array v0, v0, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_4a

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_52

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_5a

    aput-object v1, v0, v2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->VENT:[[F

    .line 41
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModVents;->names(Z)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->BASE:[Ljava/lang/String;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVents;->names(Z)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->POL:[Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->state:Ljava/util/Map;

    .line 64
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 119
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVents;->ZERO:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 27
    :array_4a
    .array-data 4
        0x43cf0000    # 414.0f
        0x44568000    # 858.0f
    .end array-data

    :array_52
    .array-data 4
        0x44000000    # 512.0f
        0x445e4000    # 889.0f
    .end array-data

    :array_5a
    .array-data 4
        0x44188000    # 610.0f
        0x44568000    # 858.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static draw(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFFFFZZJF)V
    .registers 47

    .prologue
    .line 67
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->state:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 68
    if-nez v4, :cond_27

    .line 69
    const/4 v4, 0x3

    new-array v4, v4, [F

    const/4 v5, 0x0

    const/4 v6, 0x0

    aput v6, v4, v5

    const/4 v5, 0x1

    const-wide/32 v6, 0xf4240

    rem-long v6, p9, v6

    long-to-float v6, v6

    aput v6, v4, v5

    const/4 v5, 0x2

    const/4 v6, 0x0

    aput v6, v4, v5

    .line 70
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVents;->state:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v5, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    move-object/from16 v28, v4

    .line 72
    const-wide/32 v4, 0xf4240

    rem-long v4, p9, v4

    long-to-float v4, v4

    .line 73
    const/4 v5, 0x1

    aget v5, v28, v5

    sub-float v5, v4, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 74
    const/4 v6, 0x1

    aput v4, v28, v6

    .line 75
    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v4, p6, v4

    if-ltz v4, :cond_68

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-lez v4, :cond_68

    const/4 v4, 0x1

    move v15, v4

    .line 76
    :goto_4b
    const/4 v4, 0x0

    const/4 v6, 0x0

    aget v6, v28, v6

    invoke-static {v6, v5, v15}, Lfr/testudo/spacecorsair/mod/ModVents;->step(FFZ)F

    move-result v5

    aput v5, v28, v4

    .line 77
    const/4 v4, 0x0

    aget v4, v28, v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVents;->ease(F)F

    move-result v31

    .line 78
    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v4, v31, v4

    if-gtz v4, :cond_6b

    .line 79
    const/4 v4, 0x2

    const/4 v5, 0x0

    aput v5, v28, v4

    .line 117
    :cond_67
    :goto_67
    return-void

    .line 75
    :cond_68
    const/4 v4, 0x0

    move v15, v4

    goto :goto_4b

    .line 82
    :cond_6b
    const-string v4, "pol_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1e1

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->POL:[Ljava/lang/String;

    move-object/from16 v18, v4

    .line 84
    :goto_79
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v19, v31, v4

    .line 85
    move/from16 v0, v19

    float-to-int v5, v0

    .line 86
    int-to-float v4, v5

    sub-float v4, v19, v4

    .line 87
    const/4 v6, 0x6

    if-lt v5, v6, :cond_29c

    const/4 v5, 0x6

    const/4 v4, 0x0

    move/from16 v16, v4

    move/from16 v17, v5

    .line 88
    :goto_8c
    const/4 v4, 0x1

    move/from16 v0, v17

    if-lt v0, v4, :cond_ab

    add-int/lit8 v4, v17, -0x1

    aget-object v4, v18, v4

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 89
    :cond_ab
    const v4, 0x3ca3d70a    # 0.02f

    cmpl-float v4, v16, v4

    if-lez v4, :cond_cf

    const/4 v4, 0x6

    move/from16 v0, v17

    if-ge v0, v4, :cond_cf

    aget-object v4, v18, v17

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v13, v16

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 91
    :cond_cf
    const v4, 0x3f47ae14    # 0.78f

    const v5, 0x3e0f5c29    # 0.14f

    move-wide/from16 v0, p9

    long-to-double v6, v0

    const-wide v8, 0x404b800000000000L    # 55.0

    div-double/2addr v6, v8

    const/high16 v8, 0x40400000    # 3.0f

    mul-float v8, v8, p11

    float-to-double v8, v8

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    const v5, 0x3da3d70a    # 0.08f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float v13, v4, v5

    .line 92
    if-eqz p7, :cond_1e7

    const v11, 0x3f4ccccd    # 0.8f

    :goto_fb
    if-eqz p7, :cond_1eb

    const/high16 v12, 0x3f400000    # 0.75f

    .line 93
    :goto_ff
    const/4 v4, 0x1

    const/4 v5, 0x6

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 94
    add-int/lit8 v4, v4, 0x6

    add-int/lit8 v4, v4, -0x1

    aget-object v4, v18, v4

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 95
    const/16 v4, 0xc

    aget-object v4, v18, v4

    const/high16 v10, 0x3f800000    # 1.0f

    const v5, 0x3ee66666    # 0.45f

    const/high16 v6, 0x3e800000    # 0.25f

    mul-float/2addr v6, v13

    add-float/2addr v5, v6

    mul-float v13, v31, v5

    const/4 v14, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 96
    if-nez p8, :cond_67

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v4

    if-eqz v4, :cond_67

    .line 97
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->POL:[Ljava/lang/String;

    move-object/from16 v0, v18

    if-ne v0, v4, :cond_1ef

    const/4 v4, 0x1

    move v5, v4

    .line 98
    :goto_150
    if-eqz v5, :cond_1f3

    const v4, 0x3f0ccccd    # 0.55f

    move/from16 v30, v4

    :goto_157
    if-eqz v5, :cond_1f9

    const v13, 0x3f47ae14    # 0.78f

    :goto_15c
    if-eqz v5, :cond_200

    const/high16 v14, 0x3f800000    # 1.0f

    .line 100
    :goto_160
    const/4 v4, 0x2

    aget v4, v28, v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-nez v4, :cond_207

    if-eqz v15, :cond_207

    const/4 v4, 0x0

    aget v4, v28, v4

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_207

    .line 101
    const/4 v4, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v28, v4

    .line 102
    sget-object v32, Lfr/testudo/spacecorsair/mod/ModVents;->VENT:[[F

    move-object/from16 v0, v32

    array-length v0, v0

    move/from16 v33, v0

    const/4 v4, 0x0

    move/from16 v29, v4

    :goto_182
    move/from16 v0, v29

    move/from16 v1, v33

    if-ge v0, v1, :cond_207

    aget-object v4, v32, v29

    .line 103
    const/4 v5, 0x0

    aget v5, v4, v5

    const/4 v6, 0x1

    aget v4, v4, v6

    const/high16 v6, 0x40c00000    # 6.0f

    add-float/2addr v4, v6

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v2, p4

    invoke-static {v0, v1, v2, v5, v4}, Lfr/testudo/spacecorsair/mod/ModVents;->local(Lfr/testudo/spacecorsair/business/Element;FFFF)V

    .line 104
    const-string v4, "fx_fire_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v9, 0x3de147ae    # 0.11f

    mul-float v9, v9, p4

    const-wide/16 v10, 0x208

    const/4 v15, 0x1

    move/from16 v12, v30

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 105
    const-string v16, "fx_sparks_sheet"

    const/16 v17, 0x4

    const/16 v18, 0x10

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v19, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v20, v0

    const v4, 0x3da3d70a    # 0.08f

    mul-float v21, p4, v4

    const-wide/16 v22, 0x17c

    const/high16 v24, 0x3f800000    # 1.0f

    const v25, 0x3f59999a    # 0.85f

    const v26, 0x3f0ccccd    # 0.55f

    const/16 v27, 0x1

    invoke-static/range {v16 .. v27}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 102
    add-int/lit8 v4, v29, 0x1

    move/from16 v29, v4

    goto :goto_182

    .line 82
    :cond_1e1
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->BASE:[Ljava/lang/String;

    move-object/from16 v18, v4

    goto/16 :goto_79

    .line 92
    :cond_1e7
    const/high16 v11, 0x3f800000    # 1.0f

    goto/16 :goto_fb

    :cond_1eb
    const/high16 v12, 0x3f800000    # 1.0f

    goto/16 :goto_ff

    .line 97
    :cond_1ef
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_150

    .line 98
    :cond_1f3
    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v30, v4

    goto/16 :goto_157

    :cond_1f9
    const v4, 0x3f1eb852    # 0.62f

    mul-float v13, v4, v11

    goto/16 :goto_15c

    :cond_200
    const v4, 0x3e8f5c29    # 0.28f

    mul-float v14, v4, v12

    goto/16 :goto_160

    .line 109
    :cond_207
    const/4 v4, 0x0

    aget v4, v28, v4

    const v5, 0x3f19999a    # 0.6f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_67

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x3fe199999999999aL    # 0.55

    cmpg-double v4, v4, v6

    if-gez v4, :cond_67

    .line 110
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVents;->VENT:[[F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVents;->VENT:[[F

    array-length v5, v5

    int-to-double v8, v5

    mul-double/2addr v6, v8

    double-to-int v5, v6

    aget-object v4, v4, v5

    .line 111
    const/4 v5, 0x0

    aget v5, v4, v5

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v8

    double-to-float v6, v6

    const/high16 v7, 0x41d00000    # 26.0f

    mul-float/2addr v6, v7

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const/4 v6, 0x1

    aget v4, v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    add-float/2addr v4, v6

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v2, p4

    invoke-static {v0, v1, v2, v5, v4}, Lfr/testudo/spacecorsair/mod/ModVents;->local(Lfr/testudo/spacecorsair/business/Element;FFFF)V

    .line 112
    const/high16 v4, 0x43340000    # 180.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x430c0000    # 140.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 113
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVents;->ZERO:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v6, 0x0

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVents;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, p5

    invoke-static {v5, v0, v6, v4, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 114
    const-string v4, "fx_flame"

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVents;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModVents;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v9, 0x43820000    # 260.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v10, v10

    const/high16 v11, 0x43200000    # 160.0f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    const v10, 0x3d3851ec    # 0.045f

    mul-float v10, v10, p4

    const v11, 0x3dcccccd    # 0.1f

    mul-float v11, v11, p4

    const/high16 v12, 0x3f400000    # 0.75f

    mul-float v15, v12, v31

    const/16 v16, 0x1

    const/16 v17, 0x0

    move/from16 v12, v30

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_67

    :cond_29c
    move/from16 v16, v4

    move/from16 v17, v5

    goto/16 :goto_8c
.end method

.method static ease(F)F
    .registers 4

    .prologue
    .line 61
    mul-float v0, p0, p0

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p0

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method static has(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 45
    const-string v0, "ironclad_capital_1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "pol_ironclad_capital_1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private static local(Lfr/testudo/spacecorsair/business/Element;FFFF)V
    .registers 9

    .prologue
    const/high16 v3, 0x44800000    # 1024.0f

    const/high16 v2, 0x44000000    # 512.0f

    .line 123
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sub-float v1, p3, v2

    div-float/2addr v1, v3

    mul-float/2addr v1, p2

    sub-float v2, p4, v2

    div-float/2addr v2, v3

    mul-float/2addr v2, p2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVents;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, p1, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 124
    return-void
.end method

.method private static names(Z)[Ljava/lang/String;
    .registers 7

    .prologue
    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_5a

    const-string v0, "pol_"

    :goto_9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ironclad_capital_1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 32
    const/16 v0, 0xd

    new-array v2, v0, [Ljava/lang/String;

    .line 33
    const/4 v0, 0x0

    :goto_1c
    const/4 v3, 0x6

    if-ge v0, v3, :cond_5d

    .line 34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_vent_0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 35
    add-int/lit8 v3, v0, 0x6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_ventfire_0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 31
    :cond_5a
    const-string v0, ""

    goto :goto_9

    .line 37
    :cond_5d
    const/16 v0, 0xc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_ventglow"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    .line 38
    return-object v2
.end method

.method static step(FFZ)F
    .registers 7

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3dcccccd    # 0.1f

    const/4 v0, 0x0

    .line 53
    cmpg-float v3, p1, v0

    if-gtz v3, :cond_b

    .line 56
    :goto_a
    return p0

    .line 54
    :cond_b
    cmpl-float v3, p1, v2

    if-lez v3, :cond_10

    move p1, v2

    .line 55
    :cond_10
    if-eqz p2, :cond_1e

    const v2, 0x3eb33333    # 0.35f

    div-float v2, p1, v2

    :goto_17
    add-float/2addr v2, p0

    .line 56
    cmpg-float v3, v2, v0

    if-gez v3, :cond_24

    :goto_1c
    move p0, v0

    goto :goto_a

    .line 55
    :cond_1e
    neg-float v2, p1

    const v3, 0x3f333333    # 0.7f

    div-float/2addr v2, v3

    goto :goto_17

    .line 56
    :cond_24
    cmpl-float v0, v2, v1

    if-lez v0, :cond_2a

    move v0, v1

    goto :goto_1c

    :cond_2a
    move v0, v2

    goto :goto_1c
.end method
