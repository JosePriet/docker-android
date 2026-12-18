.class final Lfr/testudo/spacecorsair/mod/ModLaunchArt;
.super Ljava/lang/Object;
.source "ModLaunchArt.java"


# direct methods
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

    .line 106
    const-string v0, "ui/splash_emblem.webp"

    const/16 v1, 0x400

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 107
    if-eqz v0, :cond_1c

    move v8, v9

    .line 108
    :goto_e
    if-nez v8, :cond_18

    const-string v0, "orig_player_ship_corvette"

    const/16 v1, 0x140

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 109
    :cond_18
    if-nez v0, :cond_1e

    const/4 v0, 0x0

    .line 125
    :cond_1b
    return-object v0

    :cond_1c
    move v8, v2

    .line 107
    goto :goto_e

    .line 110
    :cond_1e
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 111
    mul-int v1, v3, v7

    new-array v1, v1, [I

    mul-int v4, v3, v7

    new-array v10, v4, [I

    move v4, v2

    move v5, v2

    move v6, v3

    .line 112
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v0, v2

    .line 113
    :goto_35
    array-length v4, v1

    if-ge v0, v4, :cond_60

    .line 114
    aget v4, v1, v0

    .line 115
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->red(I)Z

    move-result v5

    if-eqz v5, :cond_48

    const v4, -0xc6d9

    aput v4, v10, v0

    .line 113
    :cond_45
    :goto_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 116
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

    .line 118
    :cond_60
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v4, v2

    move v5, v2

    move v6, v3

    .line 119
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 120
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v3, v7, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 121
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 122
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 123
    int-to-float v3, v3

    const v6, 0x3d3851ec    # 0.045f

    mul-float/2addr v3, v6

    const v6, -0xeb00

    invoke-virtual {v5, v3, v11, v11, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 124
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

.method static model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 19

    .prologue
    .line 50
    :try_start_0
    const-string v2, "poi_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "emblem_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "debris_sheet"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 51
    :cond_1e
    const/16 v2, 0x300

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 78
    :goto_28
    return-object v2

    .line 52
    :cond_29
    const-string v2, "cap_"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    .line 53
    if-eqz v7, :cond_5d

    const/4 v2, 0x4

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 54
    :goto_3a
    if-eqz v7, :cond_60

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModCapitalData;->mounts(Ljava/lang/String;)[F

    move-result-object v2

    .line 55
    :goto_40
    if-nez v7, :cond_16a

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShips;->HULLS:[Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    array-length v6, v5

    const/4 v3, 0x0

    :goto_46
    if-ge v3, v6, :cond_16a

    aget-object v8, v5, v3

    .line 56
    if-eqz v8, :cond_5a

    iget-boolean v9, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    if-nez v9, :cond_5a

    iget-object v9, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_62

    .line 55
    :cond_5a
    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    .line 53
    :cond_5d
    const-string v4, "spartan"

    goto :goto_3a

    .line 54
    :cond_60
    const/4 v2, 0x0

    goto :goto_40

    .line 57
    :cond_62
    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->mounts(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)[F

    move-result-object v3

    .line 58
    const/4 v5, 0x0

    move-object v2, v4

    :goto_68
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    array-length v4, v4

    if-ge v5, v4, :cond_81

    .line 59
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScene;->EN:[Ljava/lang/String;

    aget-object v4, v4, v5

    iget-object v6, v8, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->faction:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModScene;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v5

    .line 58
    :cond_7d
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_68

    :cond_81
    move-object v5, v3

    move-object v6, v2

    .line 62
    :goto_83
    if-nez v5, :cond_cd

    const/4 v2, 0x0

    .line 63
    :goto_86
    if-nez v2, :cond_167

    if-eqz v5, :cond_167

    if-nez v7, :cond_167

    .line 64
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

    .line 65
    :goto_aa
    if-nez v3, :cond_f0

    const/4 v2, 0x0

    move-object v4, v2

    .line 66
    :goto_ae
    if-nez v4, :cond_10f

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

    goto/16 :goto_28

    .line 62
    :cond_cd
    if-eqz v7, :cond_da

    move-object/from16 v2, p1

    :goto_d1
    const/16 v3, 0x280

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModArt;->decode(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_86

    :cond_da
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

    goto :goto_d1

    .line 65
    :cond_f0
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

    goto :goto_ae

    .line 67
    :cond_10f
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x1

    invoke-virtual {v3, v2, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 68
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 69
    new-instance v8, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 70
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v9, v2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v10, v2

    .line 71
    if-eqz v7, :cond_158

    const v2, 0x3d3851ec    # 0.045f

    :goto_130
    mul-float v7, v9, v2

    .line 72
    const/4 v2, 0x0

    :goto_133
    array-length v11, v5

    if-ge v2, v11, :cond_15c

    .line 73
    const/high16 v11, 0x3f000000    # 0.5f

    aget v12, v5, v2

    add-float/2addr v11, v12

    mul-float/2addr v11, v9

    const/high16 v12, 0x3f000000    # 0.5f

    add-int/lit8 v13, v2, 0x1

    aget v13, v5, v13

    add-float/2addr v12, v13

    mul-float/2addr v12, v10

    .line 74
    const/4 v13, 0x0

    new-instance v14, Landroid/graphics/RectF;

    sub-float v15, v11, v7

    sub-float v16, v12, v7

    add-float/2addr v11, v7

    add-float/2addr v12, v7

    move/from16 v0, v16

    invoke-direct {v14, v15, v0, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v6, v4, v13, v14, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_155
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_155} :catch_15f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_155} :catch_163

    .line 72
    add-int/lit8 v2, v2, 0x2

    goto :goto_133

    .line 71
    :cond_158
    const v2, 0x3d75c28f    # 0.06f

    goto :goto_130

    :cond_15c
    move-object v2, v3

    .line 76
    goto/16 :goto_28

    .line 77
    :catch_15f
    move-exception v2

    const/4 v2, 0x0

    goto/16 :goto_28

    .line 78
    :catch_163
    move-exception v2

    const/4 v2, 0x0

    goto/16 :goto_28

    :cond_167
    move-object v3, v2

    goto/16 :goto_aa

    :cond_16a
    move-object v5, v2

    move-object v6, v4

    goto/16 :goto_83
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

    .line 101
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 102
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

    .line 82
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModContent;->safeName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 97
    :cond_7
    :goto_7
    return-object v0

    .line 84
    :cond_8
    :try_start_8
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 85
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 86
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_13} :catch_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_13} :catch_42

    move-result-object v2

    .line 87
    if-eqz v2, :cond_7

    .line 88
    const/4 v3, 0x0

    :try_start_17
    invoke-static {v2, v3, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_3d

    :try_start_1a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 89
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 90
    if-lez v2, :cond_7

    const/16 v3, 0x2000

    if-gt v2, v3, :cond_7

    .line 91
    const/4 v3, 0x1

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 92
    :goto_2e
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int v3, v2, v3

    if-le v3, p2, :cond_44

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v3, v3, 0x2

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_2e

    .line 96
    :catch_3b
    move-exception v1

    goto :goto_7

    .line 88
    :catchall_3d
    move-exception v1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw v1

    .line 97
    :catch_42
    move-exception v1

    goto :goto_7

    .line 93
    :cond_44
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 94
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_4a} :catch_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1a .. :try_end_4a} :catch_42

    move-result-object v2

    .line 95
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
