.class final Lfr/testudo/spacecorsair/mod/ModLaunchArt;
.super Ljava/lang/Object;
.source "ModLaunchArt.java"


# static fields
.field private static final BREAKS:[[F

.field private static final DRIFT:[[F


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x3

    .line 83
    new-array v0, v2, [[F

    const/16 v1, 0x10

    new-array v1, v1, [F

    fill-array-data v1, :array_3e

    aput-object v1, v0, v3

    const/16 v1, 0x1a

    new-array v1, v1, [F

    fill-array-data v1, :array_62

    aput-object v1, v0, v4

    const/16 v1, 0xe

    new-array v1, v1, [F

    fill-array-data v1, :array_9a

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->BREAKS:[[F

    .line 87
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_ba

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_c4

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_ce

    aput-object v1, v0, v5

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->DRIFT:[[F

    return-void

    .line 83
    nop

    :array_3e
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3eb851ec    # 0.36f
        0x3f1eb852    # 0.62f
        0x3ecccccd    # 0.4f
        0x3f0ccccd    # 0.55f
        0x3eeb851f    # 0.46f
        0x3ee147ae    # 0.44f
        0x3ed1eb85    # 0.41f
        0x3eb851ec    # 0.36f
        0x3ef0a3d7    # 0.47f
        0x0
        0x3edc28f6    # 0.43f
    .end array-data

    :array_62
    .array-data 4
        0x0
        0x3edc28f6    # 0.43f
        0x3eb851ec    # 0.36f
        0x3ef0a3d7    # 0.47f
        0x3ee147ae    # 0.44f
        0x3ed1eb85    # 0.41f
        0x3f0ccccd    # 0.55f
        0x3eeb851f    # 0.46f
        0x3f1eb852    # 0.62f
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
        0x3eb851ec    # 0.36f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f0f5c29    # 0.56f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3f51eb85    # 0.82f
        0x3ee66666    # 0.45f
        0x3f3d70a4    # 0.74f
        0x3ecccccd    # 0.4f
        0x3f19999a    # 0.6f
        0x3e99999a    # 0.3f
        0x3f1eb852    # 0.62f
        0x0
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_9a
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3e99999a    # 0.3f
        0x3f1eb852    # 0.62f
        0x3ecccccd    # 0.4f
        0x3f19999a    # 0.6f
        0x3ee66666    # 0.45f
        0x3f3d70a4    # 0.74f
        0x3f000000    # 0.5f
        0x3f51eb85    # 0.82f
        0x3f0f5c29    # 0.56f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data

    .line 87
    :array_ba
    .array-data 4
        0x41900000    # 18.0f
        -0x3d740000    # -70.0f
        0x41100000    # 9.0f
    .end array-data

    :array_c4
    .array-data 4
        0x42500000    # 52.0f
        0x42200000    # 40.0f
        -0x3f000000    # -8.0f
    .end array-data

    :array_ce
    .array-data 4
        -0x3d900000    # -60.0f
        0x42500000    # 52.0f
        0x41400000    # 12.0f
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static emblem(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .registers 13

    .prologue
    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v2, 0x0

    .line 143
    const-string v0, "ui/splash_emblem.webp"

    const/16 v1, 0x400

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 144
    if-eqz v0, :cond_1c

    move v8, v9

    .line 145
    :goto_e
    if-nez v8, :cond_18

    const-string v0, "orig_player_ship_corvette"

    const/16 v1, 0x140

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 146
    :cond_18
    if-nez v0, :cond_1e

    const/4 v0, 0x0

    .line 162
    :cond_1b
    return-object v0

    :cond_1c
    move v8, v2

    .line 144
    goto :goto_e

    .line 147
    :cond_1e
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 148
    mul-int v1, v3, v7

    new-array v1, v1, [I

    mul-int v4, v3, v7

    new-array v10, v4, [I

    move v4, v2

    move v5, v2

    move v6, v3

    .line 149
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v0, v2

    .line 150
    :goto_35
    array-length v4, v1

    if-ge v0, v4, :cond_60

    .line 151
    aget v4, v1, v0

    .line 152
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->red(I)Z

    move-result v5

    if-eqz v5, :cond_48

    const v4, -0xc6d9

    aput v4, v10, v0

    .line 150
    :cond_45
    :goto_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 153
    :cond_48
    if-nez v8, :cond_45

    const/high16 v5, -0x1000000

    and-int/2addr v5, v4

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    const/16 v6, 0x46

    if-le v4, v6, :cond_5c

    const v4, 0xc6deef

    :goto_58
    or-int/2addr v4, v5

    aput v4, v1, v0

    goto :goto_45

    :cond_5c
    const v4, 0x344b64

    goto :goto_58

    .line 155
    :cond_60
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v4, v2

    move v5, v2

    move v6, v3

    .line 156
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 157
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v3, v7, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 158
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 159
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 160
    int-to-float v3, v3

    const v6, 0x3d3851ec    # 0.045f

    mul-float/2addr v3, v6

    const v6, -0xeb00

    invoke-virtual {v5, v3, v11, v11, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 161
    :goto_87
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1b

    invoke-virtual {v4, v1, v11, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_87
.end method

.method static formation(Landroid/content/Context;Z)Landroid/graphics/Bitmap;
    .registers 13

    .prologue
    .line 11
    if-nez p1, :cond_a

    const-string v0, "leviathan_stage5"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->hasAtlas(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    :cond_a
    const-string v0, "poi_base_spartan"

    :goto_c
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 12
    if-eqz v0, :cond_1a

    const-string v1, "mantis_stage5"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->hasAtlas(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    .line 23
    :cond_1a
    :goto_1a
    return-object v0

    .line 11
    :cond_1b
    const-string v0, "leviathan"

    goto :goto_c

    .line 13
    :cond_1e
    const-string v1, "mantis"

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 14
    if-eqz v2, :cond_1a

    .line 16
    const/16 v1, 0x3c0

    const/16 v3, 0x3c0

    :try_start_2a
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 17
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 18
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 19
    const/4 v5, 0x0

    new-instance v6, Landroid/graphics/RectF;

    const/high16 v7, 0x428c0000    # 70.0f

    const/4 v8, 0x0

    const v9, 0x445e8000    # 890.0f

    const/high16 v10, 0x444d0000    # 820.0f

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v0, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 20
    const/4 v5, 0x0

    new-instance v6, Landroid/graphics/RectF;

    const/4 v7, 0x0

    const/high16 v8, 0x44160000    # 600.0f

    const/high16 v9, 0x43960000    # 300.0f

    const/high16 v10, 0x44610000    # 900.0f

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v2, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 21
    const/4 v5, 0x0

    new-instance v6, Landroid/graphics/RectF;

    const/high16 v7, 0x44250000    # 660.0f

    const/high16 v8, 0x44160000    # 600.0f

    const/high16 v9, 0x44700000    # 960.0f

    const/high16 v10, 0x44610000    # 900.0f

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v2, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_6d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2a .. :try_end_6d} :catch_6f

    move-object v0, v1

    .line 22
    goto :goto_1a

    .line 23
    :catch_6f
    move-exception v1

    goto :goto_1a
.end method

.method private static lost(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .registers 13

    .prologue
    .line 91
    const-string v0, "orig_player_ship_corvette"

    const/16 v1, 0x200

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 92
    if-nez v8, :cond_c

    const/4 v0, 0x0

    .line 115
    :goto_b
    return-object v0

    .line 93
    :cond_c
    const/16 v0, 0x300

    const/16 v1, 0x300

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 94
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 95
    new-instance v10, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {v10, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 96
    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 v1, 0x43c00000    # 384.0f

    const/high16 v2, 0x43c00000    # 384.0f

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x4

    new-array v4, v4, [I

    fill-array-data v4, :array_c2

    const/4 v5, 0x4

    new-array v5, v5, [F

    fill-array-data v5, :array_ce

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 98
    const/high16 v0, 0x43c00000    # 384.0f

    const/high16 v1, 0x43c00000    # 384.0f

    const/high16 v2, 0x43b40000    # 360.0f

    invoke-virtual {v9, v0, v1, v2, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 99
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v8, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 100
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v3, v0

    .line 101
    const/4 v0, 0x0

    :goto_5d
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->BREAKS:[[F

    array-length v1, v1

    if-ge v0, v1, :cond_be

    .line 102
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->BREAKS:[[F

    aget-object v4, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->DRIFT:[[F

    aget-object v5, v1, v0

    .line 103
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 104
    const/4 v1, 0x0

    aget v1, v4, v1

    mul-float/2addr v1, v2

    const/4 v8, 0x1

    aget v8, v4, v8

    mul-float/2addr v8, v3

    invoke-virtual {v6, v1, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 105
    const/4 v1, 0x2

    :goto_7b
    array-length v8, v4

    if-ge v1, v8, :cond_8c

    aget v8, v4, v1

    mul-float/2addr v8, v2

    add-int/lit8 v11, v1, 0x1

    aget v11, v4, v11

    mul-float/2addr v11, v3

    invoke-virtual {v6, v8, v11}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_7b

    .line 106
    :cond_8c
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 107
    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    .line 108
    const/4 v1, 0x0

    aget v1, v5, v1

    const/4 v4, 0x1

    aget v4, v5, v4

    invoke-virtual {v9, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 109
    const/4 v1, 0x2

    aget v1, v5, v1

    const/high16 v4, 0x43c00000    # 384.0f

    const/high16 v5, 0x43c00000    # 384.0f

    invoke-virtual {v9, v1, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 110
    const/high16 v1, 0x43000000    # 128.0f

    const/high16 v4, 0x43000000    # 128.0f

    invoke-virtual {v9, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 111
    const/high16 v1, 0x44000000    # 512.0f

    div-float/2addr v1, v2

    const/high16 v4, 0x44000000    # 512.0f

    div-float/2addr v4, v3

    invoke-virtual {v9, v1, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 112
    invoke-virtual {v9, v6, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 113
    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V

    .line 101
    add-int/lit8 v0, v0, 0x1

    goto :goto_5d

    :cond_be
    move-object v0, v7

    .line 115
    goto/16 :goto_b

    .line 96
    nop

    :array_c2
    .array-data 4
        -0x1950
        -0x190075d4
        0x70c83210
        0xc83210
    .end array-data

    :array_ce
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 19

    .prologue
    .line 50
    :try_start_0
    const-string v2, "corvette_lost"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->lost(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 79
    :goto_e
    return-object v2

    .line 51
    :cond_f
    const-string v2, "poi_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "emblem_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 52
    :cond_23
    const/16 v2, 0x300

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_e

    .line 53
    :cond_2e
    const-string v2, "cap_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    .line 54
    if-eqz v7, :cond_62

    const/4 v2, 0x4

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 55
    :goto_3f
    if-eqz v7, :cond_65

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModCapitalData;->mounts(Ljava/lang/String;)[F

    move-result-object v2

    .line 56
    :goto_45
    if-nez v7, :cond_16f

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShips;->HULLS:[Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    array-length v6, v5

    const/4 v3, 0x0

    :goto_4b
    if-ge v3, v6, :cond_16f

    aget-object v8, v5, v3

    .line 57
    if-eqz v8, :cond_5f

    iget-boolean v9, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    if-nez v9, :cond_5f

    iget-object v9, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_67

    .line 56
    :cond_5f
    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    .line 54
    :cond_62
    const-string v4, "spartan"

    goto :goto_3f

    .line 55
    :cond_65
    const/4 v2, 0x0

    goto :goto_45

    .line 58
    :cond_67
    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->mounts(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)[F

    move-result-object v3

    .line 59
    const/4 v5, 0x0

    move-object v2, v4

    :goto_6d
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    array-length v4, v4

    if-ge v5, v4, :cond_86

    .line 60
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    aget-object v4, v4, v5

    iget-object v6, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->faction:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_82

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScene;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v5

    .line 59
    :cond_82
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_6d

    :cond_86
    move-object v5, v3

    move-object v6, v2

    .line 63
    :goto_88
    if-nez v5, :cond_d2

    const/4 v2, 0x0

    .line 64
    :goto_8b
    if-nez v2, :cond_16c

    if-eqz v5, :cond_16c

    if-nez v7, :cond_16c

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_stage5_armoured"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x280

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v3, v2

    .line 66
    :goto_af
    if-nez v3, :cond_f5

    const/4 v2, 0x0

    move-object v4, v2

    .line 67
    :goto_b3
    if-nez v4, :cond_114

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "emblem_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x190

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    goto/16 :goto_e

    .line 63
    :cond_d2
    if-eqz v7, :cond_df

    move-object/from16 v2, p1

    :goto_d6
    const/16 v3, 0x280

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_8b

    :cond_df
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_stage5"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_d6

    .line 66
    :cond_f5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hw_turret_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x60

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v4, v2

    goto :goto_b3

    .line 68
    :cond_114
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x1

    invoke-virtual {v3, v2, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 69
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 70
    new-instance v8, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 71
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v9, v2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v10, v2

    .line 72
    if-eqz v7, :cond_15d

    const v2, 0x3d3851ec    # 0.045f

    :goto_135
    mul-float v7, v9, v2

    .line 73
    const/4 v2, 0x0

    :goto_138
    array-length v11, v5

    if-ge v2, v11, :cond_161

    .line 74
    const/high16 v11, 0x3f000000    # 0.5f

    aget v12, v5, v2

    add-float/2addr v11, v12

    mul-float/2addr v11, v9

    const/high16 v12, 0x3f000000    # 0.5f

    add-int/lit8 v13, v2, 0x1

    aget v13, v5, v13

    add-float/2addr v12, v13

    mul-float/2addr v12, v10

    .line 75
    const/4 v13, 0x0

    new-instance v14, Landroid/graphics/RectF;

    sub-float v15, v11, v7

    sub-float v16, v12, v7

    add-float/2addr v11, v7

    add-float/2addr v12, v7

    move/from16 v0, v16

    invoke-direct {v14, v15, v0, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v6, v4, v13, v14, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_15a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_15a} :catch_164
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_15a} :catch_168

    .line 73
    add-int/lit8 v2, v2, 0x2

    goto :goto_138

    .line 72
    :cond_15d
    const v2, 0x3d75c28f    # 0.06f

    goto :goto_135

    :cond_161
    move-object v2, v3

    .line 77
    goto/16 :goto_e

    .line 78
    :catch_164
    move-exception v2

    const/4 v2, 0x0

    goto/16 :goto_e

    .line 79
    :catch_168
    move-exception v2

    const/4 v2, 0x0

    goto/16 :goto_e

    :cond_16c
    move-object v3, v2

    goto/16 :goto_af

    :cond_16f
    move-object v5, v2

    move-object v6, v4

    goto/16 :goto_88
.end method

.method static mounts(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)[F
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 28
    const/4 v1, 0x5

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModV38;->pads(Lfr/testudo/spacecorsair/mod/ModShips$Hull;I)[Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v5

    .line 29
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->size:I

    int-to-float v2, v1

    .line 31
    if-eqz v5, :cond_16

    array-length v1, v5

    move v3, v1

    move v4, v2

    .line 38
    :goto_e
    const/4 v1, 0x0

    cmpg-float v1, v4, v1

    if-lez v1, :cond_15

    if-gtz v3, :cond_35

    .line 45
    :cond_15
    :goto_15
    return-object v0

    .line 33
    :cond_16
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonPos:[Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_15

    .line 34
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget-object v5, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonPos:[Lfr/testudo/spacecorsair/engine/Vector2;

    .line 35
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->canonCount:I

    array-length v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 36
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->spec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v2, v2, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I

    int-to-float v2, v2

    move v3, v1

    move v4, v2

    goto :goto_e

    .line 39
    :cond_35
    mul-int/lit8 v1, v3, 0x2

    new-array v1, v1, [F

    .line 40
    const/4 v2, 0x0

    :goto_3a
    if-ge v2, v3, :cond_57

    .line 41
    aget-object v6, v5, v2

    if-eqz v6, :cond_15

    .line 42
    mul-int/lit8 v6, v2, 0x2

    aget-object v7, v5, v2

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v7, v4

    aput v7, v1, v6

    .line 43
    mul-int/lit8 v6, v2, 0x2

    add-int/lit8 v6, v6, 0x1

    aget-object v7, v5, v2

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float/2addr v7, v4

    aput v7, v1, v6

    .line 40
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_57
    move-object v0, v1

    .line 45
    goto :goto_15
.end method

.method static red(I)Z
    .registers 5

    .prologue
    const v3, 0x3fb9999a    # 1.45f

    .line 138
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 139
    ushr-int/lit8 v1, p0, 0x18

    const/16 v2, 0x5a

    if-le v1, v2, :cond_27

    const/16 v1, 0x3c

    if-le v0, v1, :cond_27

    int-to-float v1, v0

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_27

    int-to-float v0, v0

    and-int/lit16 v1, p0, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v3

    cmpl-float v0, v0, v1

    if-lez v0, :cond_27

    const/4 v0, 0x1

    :goto_26
    return v0

    :cond_27
    const/4 v0, 0x0

    goto :goto_26
.end method

.method static slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 119
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModContent;->safeName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 134
    :cond_7
    :goto_7
    return-object v0

    .line 121
    :cond_8
    :try_start_8
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 122
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 123
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_13} :catch_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_13} :catch_42

    move-result-object v2

    .line 124
    if-eqz v2, :cond_7

    .line 125
    const/4 v3, 0x0

    :try_start_17
    invoke-static {v2, v3, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_3d

    :try_start_1a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 126
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 127
    if-lez v2, :cond_7

    const/16 v3, 0x2000

    if-gt v2, v3, :cond_7

    .line 128
    const/4 v3, 0x1

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 129
    :goto_2e
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int v3, v2, v3

    if-le v3, p2, :cond_44

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v3, v3, 0x2

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_2e

    .line 133
    :catch_3b
    move-exception v1

    goto :goto_7

    .line 125
    :catchall_3d
    move-exception v1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw v1

    .line 134
    :catch_42
    move-exception v1

    goto :goto_7

    .line 130
    :cond_44
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 131
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_4a} :catch_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1a .. :try_end_4a} :catch_42

    move-result-object v2

    .line 132
    const/4 v3, 0x0

    :try_start_4c
    invoke-static {v2, v3, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_55

    move-result-object v1

    :try_start_50
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    move-object v0, v1

    goto :goto_7

    :catchall_55
    move-exception v1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw v1
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_5a} :catch_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_50 .. :try_end_5a} :catch_42
.end method
