.class public final Lfr/testudo/spacecorsair/mod/ModVfx;
.super Ljava/lang/Object;
.source "ModVfx.java"


# static fields
.field static final BOOM_MEDIUM:Ljava/lang/String; = "fx_boom_medium_sheet"

.field static final BOOM_SMALL:Ljava/lang/String; = "fx_boom_small_sheet"

.field static final DEBRIS:Ljava/lang/String; = "fx_debris_sheet"

.field private static final DN:I = 0x20

.field static final FAINT:F = 0.55f

.field private static final FAMILY_KEY:[Ljava/lang/String;

.field static final FLASH_A:[F

.field static final FLASH_S:[F

.field public static final HIGH:I = 0x2

.field static final HITSTOP_GAP:J = 0x5dcL

.field static final HITSTOP_MS:J = 0x3cL

.field static final HITSTOP_SCALE:F = 0.08f

.field public static final LOW:I = 0x0

.field public static final MEDIUM:I = 0x1

.field public static MP_PROMPT:Z = false

.field static final MUZZLE:[Ljava/lang/String;

.field static final REAVER_HALO:F = 0.6f

.field static final RING_A:[F

.field static final SLOW_FPS:F = 30.0f

.field static final SLOW_GAP:J = 0x1770L

.field static final SLOW_MS:J = 0x2710L

.field static final SLOW_SCALE:F = 0.35f

.field static final SPARKS_HIGH:[I

.field static final SPARKS_MED:[I

.field static final TAIL:[Ljava/lang/String;

.field static final TN:I = 0xa

.field static final TRAIL_STEP:J = 0x2dL

.field private static volatile ask:Z

.field private static budgetCheap:I

.field private static budgetDeath:I

.field private static budgetFancy:I

.field private static budgetImpact:I

.field private static budgetMissile:I

.field private static budgetMuzzle:I

.field private static budgetRibbon:I

.field private static budgetTrail:I

.field private static final dAt:[J

.field private static dNext:I

.field private static final dOn:[Z

.field private static final dS:[F

.field private static final dX:[F

.field private static final dY:[F

.field private static fancyAt:J

.field private static final fancyOf:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final hasArt:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static lastE:Lfr/testudo/spacecorsair/business/Element;

.field private static lastFrame:J

.field private static lastK:F

.field private static volatile lastSlow:J

.field private static volatile lastStop:J

.field private static loaded:Z

.field private static volatile prompting:Z

.field private static volatile quality:I

.field private static final shown:[Z

.field private static volatile slowLen:J

.field private static slowMs:J

.field private static volatile slowUntil:J

.field private static volatile stopUntil:J

.field private static testAt:J

.field private static testBoom:Ljava/lang/String;

.field private static testForce:Z

.field private static testLog:I

.field private static testMode:I

.field private static testQ:Ljava/lang/String;

.field private static volatile timeFx:Z

.field private static timeLoaded:Z

.field private static final trails:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static final tv:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static winMs:J

.field private static winN:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/16 v5, 0x20

    const/4 v4, 0x1

    const/4 v3, 0x4

    .line 45
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->MP_PROMPT:Z

    .line 51
    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 52
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    .line 147
    new-array v0, v7, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    .line 149
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    .line 310
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    .line 364
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "spartan"

    aput-object v2, v0, v1

    const-string v1, "helion"

    aput-object v1, v0, v4

    const-string v1, "ironclad"

    aput-object v1, v0, v6

    const-string v1, "kretari"

    aput-object v1, v0, v7

    const-string v1, "varn"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "warden_arc"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FAMILY_KEY:[Ljava/lang/String;

    .line 367
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "fx_tail_rail_strip"

    aput-object v2, v0, v1

    const-string v1, "fx_tail_laser_strip"

    aput-object v1, v0, v4

    const-string v1, "fx_tail_plasma_strip"

    aput-object v1, v0, v6

    const-string v1, "fx_tail_plasma_strip"

    aput-object v1, v0, v7

    const-string v1, "fx_tail_plasma_strip"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "fx_tail_laser_strip"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "fx_tail_laser_strip"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    .line 371
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "fx_muzzle_ring"

    aput-object v2, v0, v1

    const-string v1, "fx_muzzle_cone"

    aput-object v1, v0, v4

    const-string v1, "fx_muzzle_cone"

    aput-object v1, v0, v6

    const-string v1, "fx_muzzle_star"

    aput-object v1, v0, v7

    const-string v1, "fx_muzzle_ring"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "fx_muzzle_star"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "fx_muzzle_star"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    .line 375
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->hasArt:Ljava/util/HashMap;

    .line 541
    new-array v0, v5, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    .line 542
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    .line 543
    new-array v0, v5, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    .line 553
    new-array v0, v3, [F

    fill-array-data v0, :array_d0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_A:[F

    .line 554
    new-array v0, v3, [F

    fill-array-data v0, :array_dc

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_S:[F

    .line 555
    new-array v0, v3, [F

    fill-array-data v0, :array_e8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->RING_A:[F

    .line 556
    new-array v0, v3, [I

    fill-array-data v0, :array_f4

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_HIGH:[I

    new-array v0, v3, [I

    fill-array-data v0, :array_100

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_MED:[I

    .line 657
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    .line 697
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 779
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    return-void

    .line 553
    :array_d0
    .array-data 4
        0x3ee66666    # 0.45f
        0x3f19999a    # 0.6f
        0x3f333333    # 0.7f
        0x3f000000    # 0.5f
    .end array-data

    .line 554
    :array_dc
    .array-data 4
        0x3fa66666    # 1.3f
        0x3fcccccd    # 1.6f
        0x3ff33333    # 1.9f
        0x3fcccccd    # 1.6f
    .end array-data

    .line 555
    :array_e8
    .array-data 4
        0x3e99999a    # 0.3f
        0x3ecccccd    # 0.4f
        0x3f000000    # 0.5f
        0x3f000000    # 0.5f
    .end array-data

    .line 556
    :array_f4
    .array-data 4
        0x3
        0x5
        0x7
        0x8
    .end array-data

    :array_100
    .array-data 4
        0x1
        0x2
        0x3
        0x4
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Z)V
    .registers 1

    .prologue
    .line 39
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->done(Z)V

    return-void
.end method

.method static synthetic access$100()[Z
    .registers 1

    .prologue
    .line 39
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    return-object v0
.end method

.method private static art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 379
    if-nez p0, :cond_4

    .line 383
    :goto_3
    return-object v2

    .line 380
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fx_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 381
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->hasArt:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 382
    if-nez v0, :cond_35

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_44

    const/4 v0, 0x1

    :goto_2c
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->hasArt:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    :cond_35
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_46

    move-object v0, v1

    :goto_42
    move-object v2, v0

    goto :goto_3

    .line 382
    :cond_44
    const/4 v0, 0x0

    goto :goto_2c

    :cond_46
    move-object v0, v2

    .line 383
    goto :goto_42
.end method

.method private static byStage(I)F
    .registers 2

    .prologue
    .line 351
    const/4 v0, 0x5

    if-lt p0, v0, :cond_6

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x4

    if-ne p0, v0, :cond_d

    const v0, 0x3f0ccccd    # 0.55f

    goto :goto_5

    :cond_d
    const/4 v0, 0x0

    goto :goto_5
.end method

.method static clear()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    move v0, v1

    .line 650
    :goto_4
    const/16 v2, 0x20

    if-ge v0, v2, :cond_f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    aput-boolean v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 651
    :cond_f
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    monitor-enter v1

    :try_start_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_1d

    .line 652
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 653
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 654
    return-void

    .line 651
    :catchall_1d
    move-exception v0

    :try_start_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method private static col(F)F
    .registers 3

    .prologue
    const v0, 0x3d4ccccd    # 0.05f

    .line 412
    cmpg-float v1, p0, v0

    if-gtz v1, :cond_8

    :goto_7
    return v0

    :cond_8
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_7
.end method

.method static death(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 3

    .prologue
    .line 548
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 549
    return-void
.end method

.method static death(Lfr/testudo/spacecorsair/business/Element;FI)V
    .registers 24

    .prologue
    .line 561
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_11

    if-eqz p0, :cond_11

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-lez v2, :cond_11

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    if-gtz v2, :cond_12

    .line 627
    :cond_11
    :goto_11
    return-void

    .line 563
    :cond_12
    :try_start_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 564
    move/from16 v0, p1

    invoke-static {v3, v4, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 565
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 566
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_113

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 567
    :goto_34
    const/high16 v2, 0x45160000    # 2400.0f

    move/from16 v0, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v19

    .line 568
    const/4 v2, 0x0

    const/4 v5, 0x3

    move/from16 v0, p2

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 569
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    mul-int/lit8 v7, v20, 0x1e

    add-int/lit16 v7, v7, 0xa0

    int-to-float v7, v7

    const v8, 0x3f19999a    # 0.6f

    mul-float v8, v8, v19

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_S:[F

    aget v9, v9, v20

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3f19999a    # 0.6f

    sget-object v13, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_A:[F

    aget v13, v13, v20

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 570
    const/4 v2, 0x2

    move/from16 v0, v20

    if-lt v0, v2, :cond_118

    const-string v2, "fx_ring_shock"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_118

    const-string v2, "fx_ring_shock"

    .line 571
    :goto_7c
    const/4 v5, 0x0

    const/4 v6, 0x0

    mul-int/lit8 v7, v20, 0x3c

    add-int/lit16 v7, v7, 0x12c

    int-to-float v7, v7

    const v8, 0x3e99999a    # 0.3f

    mul-float v8, v8, v19

    const v9, 0x3f99999a    # 1.2f

    const v10, 0x3eb33333    # 0.35f

    move/from16 v0, v20

    int-to-float v11, v0

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    sget-object v13, Lfr/testudo/spacecorsair/mod/ModVfx;->RING_A:[F

    aget v13, v13, v20

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 572
    if-eqz v18, :cond_11c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_HIGH:[I

    aget v2, v2, v20

    move/from16 v16, v2

    .line 573
    :goto_ad
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_b0
    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_123

    .line 574
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 575
    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v5, 0x44610000    # 900.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v7, 0x43480000    # 200.0f

    div-float v7, v19, v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float v7, v2, v5

    .line 576
    const-string v2, "fx_spark"

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v7

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v6, v7

    mul-int/lit8 v7, v20, 0x28

    add-int/lit16 v7, v7, 0x12c

    int-to-float v7, v7

    mul-int/lit8 v8, v20, 0x3

    add-int/lit8 v8, v8, 0xe

    int-to-float v8, v8

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ee66666    # 0.45f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 577
    const v2, 0x3d23d70a    # 0.04f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 578
    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 573
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto :goto_b0

    .line 566
    :cond_113
    const/4 v2, 0x0

    move/from16 v18, v2

    goto/16 :goto_34

    .line 570
    :cond_118
    const-string v2, "fx_ring"

    goto/16 :goto_7c

    .line 572
    :cond_11c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_MED:[I

    aget v2, v2, v20

    move/from16 v16, v2

    goto :goto_ad

    .line 581
    :cond_123
    if-nez v18, :cond_12a

    const/4 v2, 0x2

    move/from16 v0, v20

    if-lt v0, v2, :cond_1ba

    .line 582
    :cond_12a
    const/4 v2, 0x2

    move/from16 v0, v20

    if-lt v0, v2, :cond_2aa

    const-string v6, "fx_boom_medium_sheet"

    .line 583
    :goto_131
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_2ae

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_2ae

    .line 584
    const/4 v2, 0x4

    new-array v2, v2, [F

    fill-array-data v2, :array_3a6

    .line 585
    const/4 v5, 0x4

    new-array v5, v5, [J

    fill-array-data v5, :array_3b2

    .line 586
    const/16 v7, 0x8

    const/16 v8, 0x40

    aget v2, v2, v20

    mul-float v11, v19, v2

    aget-wide v12, v5, v20

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f733333    # 0.95f

    const v16, 0x3f666666    # 0.9f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 587
    const/4 v2, 0x3

    move/from16 v0, v20

    if-ne v0, v2, :cond_17c

    if-eqz v18, :cond_17c

    const v2, 0x3fa66666    # 1.3f

    mul-float v5, v19, v2

    const v6, 0x44548000    # 850.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3f19999a    # 0.6f

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V

    .line 591
    :cond_17c
    :goto_17c
    if-eqz v18, :cond_1ba

    const/4 v2, 0x1

    move/from16 v0, v20

    if-lt v0, v2, :cond_1ba

    const-string v2, "fx_debris_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1ba

    const-string v2, "fx_debris_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1ba

    .line 592
    const-string v6, "fx_debris_sheet"

    const/16 v7, 0x8

    const/16 v8, 0x40

    const v2, 0x3f8ccccd    # 1.1f

    const v5, 0x3e4ccccd    # 0.2f

    move/from16 v0, v20

    int-to-float v9, v0

    mul-float/2addr v5, v9

    add-float/2addr v2, v5

    mul-float v11, v19, v2

    mul-int/lit8 v2, v20, 0x64

    add-int/lit16 v2, v2, 0x2bc

    int-to-long v12, v2

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f1eb852    # 0.62f

    const v16, 0x3e99999a    # 0.3f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 595
    :cond_1ba
    const/4 v2, 0x3

    move/from16 v0, v20

    if-lt v0, v2, :cond_1c6

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop(Lfr/testudo/spacecorsair/business/Element;F)V

    .line 596
    :cond_1c6
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v20

    .line 597
    const/4 v2, 0x0

    cmpg-float v2, v20, v2

    if-lez v2, :cond_11

    .line 598
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    if-nez v2, :cond_1f0

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_1f0

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_2d1

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_2d1

    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v2, v19, v2

    if-lez v2, :cond_2d1

    :cond_1f0
    const/4 v2, 0x1

    move/from16 v17, v2

    .line 600
    :goto_1f3
    if-eqz v17, :cond_2d6

    const-string v2, "fx_ring_blast"

    .line 601
    :goto_1f7
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v5

    if-nez v5, :cond_1ff

    const-string v2, "fx_shock"

    .line 602
    :cond_1ff
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x442f0000    # 700.0f

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v8, v8, v19

    const/high16 v9, 0x40200000    # 2.5f

    const/high16 v10, 0x3fc00000    # 1.5f

    mul-float v10, v10, v20

    add-float/2addr v9, v10

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3f266666    # 0.65f

    const v13, 0x3f19999a    # 0.6f

    mul-float v13, v13, v20

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 603
    if-eqz v17, :cond_252

    const-string v2, "fx_ring_streak"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_252

    .line 604
    const-string v2, "fx_ring_streak"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x44020000    # 520.0f

    const v8, 0x3ecccccd    # 0.4f

    mul-float v8, v8, v19

    const/high16 v9, 0x40000000    # 2.0f

    const v10, 0x3f99999a    # 1.2f

    mul-float v10, v10, v20

    add-float/2addr v9, v10

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f666666    # 0.9f

    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3ee66666    # 0.45f

    mul-float v13, v13, v20

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 605
    :cond_252
    if-eqz v18, :cond_2da

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v5, v5, v20

    add-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 606
    :goto_25f
    const/4 v5, 0x0

    :goto_260
    if-ge v5, v2, :cond_2dc

    .line 607
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    const v7, 0x3dcccccd    # 0.1f

    const v8, 0x3ee66666    # 0.45f

    invoke-static {v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    mul-float v7, v7, v19

    .line 608
    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v7

    add-float/2addr v8, v3

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v6, v10

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    const v7, 0x3ee66666    # 0.45f

    const v9, 0x3f59999a    # 0.85f

    invoke-static {v7, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    mul-float v7, v7, v19

    const/16 v9, 0x3e8

    const/4 v10, 0x1

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/2addr v9, v10

    mul-int/2addr v9, v5

    add-int/lit8 v9, v9, 0x78

    int-to-long v10, v9

    invoke-static {v8, v6, v7, v10, v11}, Lfr/testudo/spacecorsair/mod/ModVfx;->later(FFFJ)V

    .line 606
    add-int/lit8 v5, v5, 0x1

    goto :goto_260

    .line 582
    :cond_2aa
    const-string v6, "fx_boom_small_sheet"

    goto/16 :goto_131

    .line 588
    :cond_2ae
    if-eqz v18, :cond_17c

    .line 589
    const/high16 v2, 0x3f800000    # 1.0f

    const v5, 0x3e19999a    # 0.15f

    move/from16 v0, v20

    int-to-float v6, v0

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    mul-float v5, v19, v2

    mul-int/lit8 v2, v20, 0x46

    add-int/lit16 v2, v2, 0x226

    int-to-float v6, v2

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3f19999a    # 0.6f

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V

    goto/16 :goto_17c

    .line 624
    :catch_2ce
    move-exception v2

    goto/16 :goto_11

    .line 598
    :cond_2d1
    const/4 v2, 0x0

    move/from16 v17, v2

    goto/16 :goto_1f3

    .line 600
    :cond_2d6
    const-string v2, "fx_ring_shock"

    goto/16 :goto_1f7

    .line 605
    :cond_2da
    const/4 v2, 0x2

    goto :goto_25f

    .line 610
    :cond_2dc
    if-eqz v18, :cond_33c

    const/16 v2, 0xe

    :goto_2e0
    int-to-float v2, v2

    mul-float v2, v2, v20

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v18

    .line 611
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_2ea
    move/from16 v0, v16

    move/from16 v1, v18

    if-ge v0, v1, :cond_33e

    .line 612
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 613
    const/high16 v2, 0x43960000    # 300.0f

    const v5, 0x44898000    # 1100.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 614
    const-string v2, "fx_fire"

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v7

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v6, v7

    const/high16 v7, 0x44610000    # 900.0f

    const v8, 0x3da3d70a    # 0.08f

    mul-float v8, v8, v19

    const v9, 0x3ca3d70a    # 0.02f

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f19999a    # 0.6f

    const/high16 v12, 0x3e800000    # 0.25f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 615
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 611
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_2ea

    .line 610
    :cond_33c
    const/4 v2, 0x6

    goto :goto_2e0

    .line 617
    :cond_33e
    if-eqz v17, :cond_36d

    .line 618
    const-string v2, "fx_boom_hero_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_391

    const-string v2, "fx_boom_hero_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_391

    .line 619
    const-string v6, "fx_boom_hero_sheet"

    const/16 v7, 0x8

    const/16 v8, 0x40

    const v2, 0x40133333    # 2.3f

    mul-float v11, v19, v2

    const-wide/16 v12, 0x640

    const v14, 0x3f4ccccd    # 0.8f

    const v15, 0x3f333333    # 0.7f

    const v16, 0x3f19999a    # 0.6f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 622
    :cond_36d
    :goto_36d
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 623
    if-eqz v2, :cond_11

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const v3, 0x451c4000    # 2500.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_11

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3eb33333    # 0.35f

    mul-float v3, v3, v20

    add-float/2addr v2, v3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    goto/16 :goto_11

    .line 620
    :cond_391
    const v2, 0x400ccccd    # 2.2f

    mul-float v5, v19, v2

    const v6, 0x44a28000    # 1300.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3f0ccccd    # 0.55f

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V
    :try_end_3a4
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_3a4} :catch_2ce

    goto :goto_36d

    .line 584
    nop

    :array_3a6
    .array-data 4
        0x3fb33333    # 1.4f
        0x3fcccccd    # 1.6f
        0x3fe66666    # 1.8f
        0x3fd9999a    # 1.7f
    .end array-data

    .line 585
    :array_3b2
    .array-data 8
        0x258
        0x2ee
        0x3b6
        0x44c
    .end array-data
.end method

.method private static done(Z)V
    .registers 5

    .prologue
    const-wide/16 v2, 0x0

    const/4 v0, 0x0

    .line 300
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModArt;->hold:Z

    .line 301
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    .line 302
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 303
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    .line 304
    if-eqz p0, :cond_10

    .line 305
    :try_start_d
    invoke-static {}, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->resume()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_11

    .line 307
    :cond_10
    :goto_10
    return-void

    .line 305
    :catch_11
    move-exception v0

    goto :goto_10
.end method

.method static fancy(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 9

    .prologue
    const-wide/16 v6, 0x3e8

    const/4 v1, 0x0

    .line 317
    if-nez p0, :cond_6

    .line 330
    :goto_5
    return v1

    .line 318
    :cond_6
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastE:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyAt:J

    sub-long/2addr v2, v4

    cmp-long v0, v2, v6

    if-gtz v0, :cond_18

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->lastK:F

    goto :goto_5

    .line 319
    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 320
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyAt:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v6

    if-lez v0, :cond_2e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyAt:J

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastE:Lfr/testudo/spacecorsair/business/Element;

    .line 321
    :cond_2e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 322
    if-nez v0, :cond_45

    .line 324
    :try_start_38
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyNow(Lfr/testudo/spacecorsair/business/Element;)F
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_52

    move-result v0

    .line 325
    :goto_3c
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 326
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    :cond_45
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastE:Lfr/testudo/spacecorsair/business/Element;

    .line 329
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->lastK:F

    .line 330
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_5

    .line 324
    :catch_52
    move-exception v0

    move v0, v1

    goto :goto_3c
.end method

.method private static fancyNow(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 334
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_49

    move-object v0, p0

    .line 335
    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 336
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v2, :cond_e

    move v0, v1

    .line 347
    :goto_d
    return v0

    .line 337
    :cond_e
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 338
    if-eqz v2, :cond_29

    iget v0, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 339
    :goto_18
    const/4 v2, 0x4

    if-eq v0, v2, :cond_30

    const/4 v2, 0x6

    if-eq v0, v2, :cond_30

    const/4 v2, 0x5

    if-eq v0, v2, :cond_30

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->bigFx(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_30

    move v0, v1

    goto :goto_d

    .line 338
    :cond_29
    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v0

    goto :goto_18

    .line 340
    :cond_30
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eq p0, v0, :cond_38

    move v0, v1

    goto :goto_d

    .line 341
    :cond_38
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->byStage(I)F

    move-result v0

    goto :goto_d

    .line 343
    :cond_49
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_51

    move v0, v1

    goto :goto_d

    .line 344
    :cond_51
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-nez v0, :cond_5d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_60

    :cond_5d
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_d

    .line 345
    :cond_60
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_66

    move v0, v1

    goto :goto_d

    .line 346
    :cond_66
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_75

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModResolute;->bigFx(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_75

    move v0, v1

    goto :goto_d

    .line 347
    :cond_75
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->byStage(I)F

    move-result v0

    goto :goto_d
.end method

.method private static fancyQ(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 356
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v0

    .line 357
    cmpg-float v2, v0, v1

    if-gtz v2, :cond_a

    .line 358
    :goto_9
    return v1

    :cond_a
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_11

    :goto_f
    move v1, v0

    goto :goto_9

    :cond_11
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1a

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    goto :goto_f

    :cond_1a
    move v0, v1

    goto :goto_f
.end method

.method private static fireMark(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 1

    .prologue
    .line 741
    if-eqz p0, :cond_5

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLive;->fired(Lfr/testudo/spacecorsair/business/Element;)V

    .line 742
    :cond_5
    return-void
.end method

.method static frame()V
    .registers 2

    .prologue
    const/16 v1, 0x18

    .line 177
    const/16 v0, 0xa0

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    .line 178
    const/16 v0, 0x30

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    .line 179
    const/16 v0, 0x28

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    .line 180
    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    .line 181
    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    .line 182
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 183
    const/16 v0, 0xe

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    .line 184
    const/16 v0, 0x10

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    .line 186
    :try_start_1d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->watch()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_21

    .line 190
    :goto_20
    return-void

    .line 187
    :catch_21
    move-exception v0

    goto :goto_20
.end method

.method static hitStop()V
    .registers 6

    .prologue
    .line 815
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeAllowed()Z

    move-result v0

    if-nez v0, :cond_7

    .line 821
    :cond_6
    :goto_6
    return-void

    .line 816
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 817
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastStop:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 818
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastStop:J

    .line 819
    const-wide/16 v2, 0x3c

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 820
    const-string v0, "vfx"

    const-string v1, "hitstop"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6
.end method

.method static hitStop(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 4

    .prologue
    .line 805
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 806
    if-eqz v0, :cond_1d

    if-eqz p0, :cond_1d

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    const v1, 0x451c4000    # 2500.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeAllowed()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 812
    :cond_1d
    :goto_1d
    return-void

    .line 807
    :cond_1e
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop()V

    .line 808
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-nez v0, :cond_2d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_1d

    :cond_2d
    const-wide/16 v0, 0x2bc

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMo(J)V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_32} :catch_33

    goto :goto_1d

    .line 809
    :catch_33
    move-exception v0

    goto :goto_1d
.end method

.method static hullDecals(Lfr/testudo/spacecorsair/business/Element;FFJ)V
    .registers 28

    .prologue
    .line 747
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v19

    .line 748
    if-eqz v19, :cond_12

    const v2, 0x3f19999a    # 0.6f

    cmpl-float v2, p2, v2

    if-gez v2, :cond_12

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_13

    .line 768
    :cond_12
    :goto_12
    return-void

    .line 750
    :cond_13
    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_11f

    const/4 v2, 0x3

    move/from16 v18, v2

    .line 751
    :goto_1d
    :try_start_1d
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v20

    .line 752
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_24
    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_12

    .line 753
    mul-int/lit8 v2, v20, 0x1f

    move/from16 v0, v17

    mul-int/lit16 v3, v0, 0x1eef

    add-int v6, v2, v3

    .line 754
    ushr-int/lit8 v2, v6, 0x3

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    mul-float v2, v2, p1

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    .line 755
    ushr-int/lit8 v3, v6, 0xb

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    mul-float v3, v3, p1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    .line 756
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v2, v3, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 757
    const/high16 v2, 0x41d00000    # 26.0f

    const v3, 0x3e0f5c29    # 0.14f

    const v4, 0x3cf5c28f    # 0.03f

    move/from16 v0, v17

    int-to-float v5, v0

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 758
    const-string v2, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v8, v17, 0x43

    int-to-float v8, v8

    add-float/2addr v7, v8

    and-int/lit8 v6, v6, 0x3f

    int-to-float v6, v6

    add-float/2addr v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/4 v12, 0x0

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 759
    const v2, 0x3e99999a    # 0.3f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_119

    const/4 v2, 0x2

    move/from16 v0, v19

    if-ne v0, v2, :cond_119

    .line 760
    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-wide/from16 v0, p3

    long-to-double v6, v0

    const-wide v8, 0x4060400000000000L    # 130.0

    div-double/2addr v6, v8

    move/from16 v0, v17

    int-to-double v8, v0

    add-double/2addr v6, v8

    move/from16 v0, v20

    int-to-double v8, v0

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v3, v4

    add-float v21, v2, v3

    .line 761
    const-string v6, "fx_crack"

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v2, 0x3f99999a    # 1.2f

    mul-float v9, v5, v2

    const v2, 0x3f99999a    # 1.2f

    mul-float v10, v5, v2

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v3, v17, 0x29

    int-to-float v3, v3

    add-float v11, v2, v3

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, v21

    add-float v15, v2, v3

    const/16 v16, 0x0

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 762
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f4ccccd    # 0.8f

    mul-float v13, v5, v6

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3dcccccd    # 0.1f

    const v5, 0x3e6147ae    # 0.22f

    mul-float v11, v5, v21

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_119
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_119} :catch_130

    .line 752
    :cond_119
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_24

    .line 750
    :cond_11f
    const v2, 0x3ecccccd    # 0.4f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_12b

    const/4 v2, 0x2

    move/from16 v18, v2

    goto/16 :goto_1d

    :cond_12b
    const/4 v2, 0x1

    move/from16 v18, v2

    goto/16 :goto_1d

    .line 765
    :catch_130
    move-exception v2

    goto/16 :goto_12
.end method

.method static impact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;I)V
    .registers 22

    .prologue
    .line 502
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_c

    if-eqz p0, :cond_c

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    if-gtz v2, :cond_d

    .line 532
    :cond_c
    :goto_c
    return-void

    .line 504
    :cond_d
    :try_start_d
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_c

    .line 505
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 506
    const/high16 v2, 0x43480000    # 200.0f

    invoke-static {v3, v4, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 507
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    .line 508
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_a2

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 509
    :goto_37
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->r:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v10

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->g:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v11

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->b:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v12

    .line 510
    if-eqz v18, :cond_a6

    const/4 v2, 0x3

    move/from16 v16, v2

    .line 511
    :goto_54
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_57
    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_aa

    .line 512
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 513
    const/high16 v2, 0x437a0000    # 250.0f

    const v5, 0x44228000    # 650.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 514
    const-string v2, "fx_spark"

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v7

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v6, v7

    const/high16 v7, 0x43700000    # 240.0f

    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v9, 0x40800000    # 4.0f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 515
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 516
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 511
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto :goto_57

    .line 508
    :cond_a2
    const/4 v2, 0x0

    move/from16 v18, v2

    goto :goto_37

    .line 510
    :cond_a6
    const/4 v2, 0x2

    move/from16 v16, v2

    goto :goto_54

    .line 518
    :cond_aa
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x42f00000    # 120.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x42b40000    # 90.0f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 519
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v16

    .line 520
    if-nez v18, :cond_cb

    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-lez v2, :cond_11e

    :cond_cb
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move/from16 v0, p2

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "_impact"

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModVfx;->art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 521
    :goto_db
    if-eqz v2, :cond_12a

    .line 522
    const/4 v5, 0x0

    cmpl-float v5, v16, v5

    if-lez v5, :cond_120

    const/high16 v5, 0x43160000    # 150.0f

    const/high16 v6, 0x42b40000    # 90.0f

    mul-float v6, v6, v16

    add-float v9, v5, v6

    .line 523
    :goto_ea
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    cmpl-float v7, v16, v7

    if-lez v7, :cond_123

    const/high16 v7, 0x43960000    # 300.0f

    :goto_f3
    const v8, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v9

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    cmpl-float v13, v16, v13

    if-lez v13, :cond_126

    const v13, 0x3f666666    # 0.9f

    :goto_105
    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 524
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    goto/16 :goto_c

    .line 529
    :catch_11b
    move-exception v2

    goto/16 :goto_c

    .line 520
    :cond_11e
    const/4 v2, 0x0

    goto :goto_db

    .line 522
    :cond_120
    const/high16 v9, 0x428c0000    # 70.0f

    goto :goto_ea

    .line 523
    :cond_123
    const/high16 v7, 0x43480000    # 200.0f

    goto :goto_f3

    :cond_126
    const v13, 0x3f333333    # 0.7f

    goto :goto_105

    .line 525
    :cond_12a
    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-lez v2, :cond_c

    .line 526
    const-string v2, "fx_ring"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43820000    # 260.0f

    const/high16 v8, 0x41a00000    # 20.0f

    const/high16 v9, 0x432a0000    # 170.0f

    mul-float v9, v9, v16

    const v13, 0x3f19999a    # 0.6f

    mul-float v13, v13, v16

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 527
    const-string v2, "fx_core"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43200000    # 160.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x42dc0000    # 110.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f4ccccd    # 0.8f

    mul-float v13, v13, v16

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_15f
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_15f} :catch_11b

    goto/16 :goto_c
.end method

.method private static indexOf(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 535
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_16

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v1, v1, v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 536
    :goto_12
    return v0

    .line 535
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 536
    :cond_16
    const/4 v0, -0x1

    goto :goto_12
.end method

.method private static keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 388
    .line 389
    if-eqz p0, :cond_19

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_19

    .line 390
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    .line 391
    if-eqz v1, :cond_34

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v2, :cond_34

    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 397
    :cond_19
    :goto_19
    if-ltz v0, :cond_41

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_41

    .line 398
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v0, v1, v0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 399
    const-string v1, "warden"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/4 v1, 0x5

    if-ne p1, v1, :cond_33

    const-string v0, "warden_arc"

    .line 401
    :cond_33
    :goto_33
    return-object v0

    .line 393
    :cond_34
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v1

    .line 394
    if-eqz v1, :cond_19

    array-length v2, v1

    if-lez v2, :cond_19

    const/4 v0, 0x0

    aget v0, v1, v0

    goto :goto_19

    .line 401
    :cond_41
    if-ltz p1, :cond_4d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FAMILY_KEY:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_4d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FAMILY_KEY:[Ljava/lang/String;

    aget-object v0, v0, p1

    goto :goto_33

    :cond_4d
    const/4 v0, 0x0

    goto :goto_33
.end method

.method private static later(FFFJ)V
    .registers 10

    .prologue
    .line 630
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    .line 631
    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x20

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    .line 632
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    add-long/2addr v2, p3

    aput-wide v2, v1, v0

    .line 633
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    aput p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    aput p2, v1, v0

    .line 634
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 635
    return-void
.end method

.method private static load()V
    .registers 4

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x2

    .line 56
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->loaded:Z

    if-eqz v0, :cond_7

    .line 63
    :cond_6
    :goto_6
    return-void

    .line 57
    :cond_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 58
    if-eqz v2, :cond_6

    .line 59
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModVfx;->loaded:Z

    .line 60
    const-string v0, "visualQuality"

    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v0

    .line 61
    if-ltz v0, :cond_19

    if-le v0, v1, :cond_1a

    :cond_19
    move v0, v1

    :cond_1a
    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 62
    const-string v0, "visualAsk"

    invoke-static {v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    goto :goto_6
.end method

.method private static maybePrompt(F)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 234
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 235
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 236
    if-lez v2, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    aget-boolean v0, v0, v2

    if-nez v0, :cond_1a

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    if-eqz v0, :cond_1a

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-ne v0, v1, :cond_1b

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    if-nez v0, :cond_1b

    .line 241
    :cond_1a
    :goto_1a
    return-void

    .line 237
    :cond_1b
    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    .line 238
    if-eqz v3, :cond_23

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->MP_PROMPT:Z

    if-eqz v0, :cond_1a

    .line 239
    :cond_23
    const-string v4, "vfx"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "slow frames "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " fps: prompt at quality "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v3, :cond_58

    const-string v0, " (linked, no pause)"

    :goto_46
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    if-nez v3, :cond_5b

    move v0, v1

    :goto_54
    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->prompt(IZ)V

    goto :goto_1a

    .line 239
    :cond_58
    const-string v0, ""

    goto :goto_46

    .line 240
    :cond_5b
    const/4 v0, 0x0

    goto :goto_54
.end method

.method static missile(Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 12

    .prologue
    .line 680
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShots;->missile(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 695
    :cond_6
    :goto_6
    return-void

    .line 681
    :cond_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    if-eqz p0, :cond_6

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->removed:Z

    if-nez v0, :cond_6

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    if-lez v0, :cond_6

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_6

    .line 683
    :try_start_24
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 684
    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 685
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 686
    mul-float v0, v3, v3

    mul-float v5, v4, v4

    add-float/2addr v0, v5

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 687
    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v5, v0

    if-lez v0, :cond_72

    const-string v0, "fx_tail_missile_strip"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_72

    .line 688
    const/high16 v6, 0x43160000    # 150.0f

    .line 689
    const-string v0, "fx_tail_missile_strip"

    div-float/2addr v3, v5

    mul-float/2addr v3, v6

    sub-float v3, v1, v3

    div-float/2addr v4, v5

    mul-float/2addr v4, v6

    sub-float v4, v2, v4

    const/high16 v5, 0x42380000    # 46.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f400000    # 0.75f

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f59999a    # 0.85f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 691
    :cond_72
    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3e99999a    # 0.3f

    const v7, 0x3ee66666    # 0.45f

    const-string v8, "fx_beam"

    const/high16 v9, 0x44610000    # 900.0f

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;F)V
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_87} :catch_89

    goto/16 :goto_6

    .line 692
    :catch_89
    move-exception v0

    goto/16 :goto_6
.end method

.method static name(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 84
    if-nez p0, :cond_9

    const-string v0, "Low"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_8
    return-object v0

    :cond_9
    const/4 v0, 0x1

    if-ne p0, v0, :cond_13

    const-string v0, "Medium"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_13
    const-string v0, "High"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method private static near(FFF)Z
    .registers 9

    .prologue
    const/4 v0, 0x1

    const v5, 0x3fe66666    # 1.8f

    .line 405
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 406
    if-nez v1, :cond_b

    .line 408
    :cond_a
    :goto_a
    return v0

    .line 407
    :cond_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v2

    const v3, 0x3f59999a    # 0.85f

    div-float/2addr v2, v3

    add-float/2addr v2, p2

    .line 408
    iget-object v3, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float v4, v2, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_31

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    mul-float/2addr v2, v5

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_a

    :cond_31
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static particleRing(Ljava/lang/String;FFFFF[FF)V
    .registers 22

    .prologue
    .line 734
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_32

    move-object v0, p0

    .line 735
    :goto_7
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v1, 0x0

    aget v8, p6, v1

    const/4 v1, 0x1

    aget v9, p6, v1

    const/4 v1, 0x2

    aget v10, p6, v1

    const/4 v12, 0x1

    const/4 v13, 0x1

    move v1, p1

    move/from16 v2, p2

    move/from16 v5, p5

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v11, p7

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 736
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x4076800000000000L    # 360.0

    mul-double/2addr v0, v2

    double-to-float v0, v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 737
    return-void

    .line 734
    :cond_32
    const-string v0, "fx_ring"

    goto :goto_7
.end method

.method private static prompt(IZ)V
    .registers 4

    .prologue
    .line 244
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 245
    if-nez v0, :cond_7

    .line 297
    :goto_6
    return-void

    .line 246
    :cond_7
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    .line 248
    :try_start_a
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModVfx$5;

    invoke-direct {v1, v0, p0, p1}, Lfr/testudo/spacecorsair/mod/ModVfx$5;-><init>(Lfr/testudo/spacecorsair/activity/Main;IZ)V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_12} :catch_13

    goto :goto_6

    .line 294
    :catch_13
    move-exception v0

    .line 295
    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->done(Z)V

    goto :goto_6
.end method

.method public static quality()I
    .registers 1

    .prologue
    .line 65
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    return v0
.end method

.method private static ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;F)V
    .registers 25

    .prologue
    .line 702
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 703
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 704
    if-nez v0, :cond_16

    const/16 v0, 0x17

    new-array v0, v0, [F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    move-object v14, v0

    .line 705
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_dc

    .line 706
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_df

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    .line 707
    :goto_22
    const-wide/32 v2, 0xf4240

    rem-long/2addr v0, v2

    long-to-float v2, v0

    .line 708
    const/4 v0, 0x0

    aget v0, v14, v0

    float-to-int v0, v0

    const/4 v1, 0x1

    aget v1, v14, v1

    float-to-int v1, v1

    .line 709
    if-lez v1, :cond_5d

    .line 710
    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x3

    aget v3, v14, v3

    mul-int/lit8 v4, v0, 0x2

    add-int/lit8 v4, v4, 0x4

    aget v4, v14, v4

    .line 711
    sub-float v3, p1, v3

    sub-float v4, p2, v4

    .line 712
    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v3, v4

    mul-float v4, p9, p9

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_5c

    const/4 v3, 0x2

    aget v3, v14, v3

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_5c

    const/4 v3, 0x2

    aget v3, v14, v3

    sub-float v3, v2, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_5d

    :cond_5c
    const/4 v1, 0x0

    .line 714
    :cond_5d
    if-eqz v1, :cond_6a

    const/4 v3, 0x2

    aget v3, v14, v3

    sub-float v3, v2, v3

    const/high16 v4, 0x42340000    # 45.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_8c

    .line 715
    :cond_6a
    if-nez v1, :cond_e5

    const/4 v0, 0x0

    .line 716
    :goto_6d
    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x3

    aput p1, v14, v3

    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x4

    aput p2, v14, v3

    .line 717
    const/16 v3, 0xa

    add-int/lit8 v1, v1, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 718
    const/4 v3, 0x0

    int-to-float v4, v0

    aput v4, v14, v3

    const/4 v3, 0x1

    int-to-float v4, v1

    aput v4, v14, v3

    const/4 v3, 0x2

    aput v2, v14, v3

    :cond_8c
    move v11, v1

    move v12, v0

    .line 722
    const/4 v0, 0x0

    move v13, v0

    move/from16 v2, p2

    move/from16 v1, p1

    :goto_94
    if-ge v13, v11, :cond_ea

    .line 723
    sub-int v0, v12, v13

    add-int/lit8 v0, v0, 0xa

    rem-int/lit8 v0, v0, 0xa

    .line 724
    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x3

    aget v3, v14, v3

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x4

    aget v4, v14, v0

    .line 725
    const/high16 v0, 0x3f800000    # 1.0f

    int-to-float v5, v13

    const/high16 v6, 0x41200000    # 10.0f

    div-float/2addr v5, v6

    sub-float/2addr v0, v5

    .line 726
    sub-float v5, v3, v1

    sub-float v6, v4, v2

    .line 727
    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    const/high16 v6, 0x40800000    # 4.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_d6

    const v5, 0x3eb33333    # 0.35f

    const v6, 0x3f266666    # 0.65f

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    mul-float v5, v5, p3

    mul-float v6, p7, v0

    mul-float v9, v6, v0

    const/4 v10, 0x1

    move-object/from16 v0, p8

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 722
    :cond_d6
    add-int/lit8 v0, v13, 0x1

    move v13, v0

    move v2, v4

    move v1, v3

    goto :goto_94

    .line 705
    :catchall_dc
    move-exception v0

    :try_start_dd
    monitor-exit v1
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    throw v0

    .line 706
    :cond_df
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto/16 :goto_22

    .line 715
    :cond_e5
    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0xa

    goto :goto_6d

    .line 730
    :cond_ea
    return-void
.end method

.method static setAsk(Z)V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 76
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 77
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    .line 78
    if-eqz p0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    const/4 v2, 0x1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    const/4 v4, 0x2

    aput-boolean v5, v3, v4

    aput-boolean v5, v1, v2

    aput-boolean v5, v0, v5

    .line 79
    :cond_16
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 80
    if-eqz v0, :cond_29

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualAsk"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 81
    :cond_29
    return-void
.end method

.method static setQuality(I)V
    .registers 4

    .prologue
    .line 68
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 69
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 70
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 71
    if-eqz v0, :cond_24

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualQuality"

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    :cond_24
    const-string v0, "vfx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "quality "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method static setTimeFx(Z)V
    .registers 5

    .prologue
    const-wide/16 v2, 0x0

    .line 791
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    .line 792
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    .line 793
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 794
    if-eqz v0, :cond_1a

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualTime"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 795
    :cond_1a
    if-nez p0, :cond_20

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 796
    :cond_20
    return-void
.end method

.method static settingsRow(Landroid/app/Activity;)Landroid/view/View;
    .registers 10

    .prologue
    const v8, 0x5c100

    const/4 v0, 0x0

    const/4 v7, -0x1

    .line 89
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 90
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 93
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    const-string v3, "Visual quality (effects)"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 98
    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_d2

    .line 99
    :goto_33
    array-length v4, v3

    if-ge v0, v4, :cond_59

    .line 100
    new-instance v4, Landroid/widget/RadioButton;

    invoke-direct {v4, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 101
    aget v5, v3, v0

    add-int/2addr v5, v8

    invoke-virtual {v4, v5}, Landroid/widget/RadioButton;->setId(I)V

    .line 102
    aget v5, v3, v0

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModVfx;->name(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 103
    invoke-virtual {v4, v7}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 104
    const/4 v5, 0x2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/RadioButton;->setTextSize(IF)V

    .line 105
    invoke-virtual {v2, v4}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 99
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 107
    :cond_59
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    add-int/2addr v0, v8

    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 108
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModVfx$1;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModVfx$1;-><init>()V

    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 114
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v2, "Offer lower quality when the game runs slowly"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 117
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 118
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 119
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$2;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$2;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 122
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 125
    const-string v2, "Skill cut-in banners"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 126
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 127
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIns()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 128
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$3;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$3;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 131
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 133
    const-string v2, "Hit-stop and slow motion on big hits (single player)"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 135
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 136
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$4;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$4;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 139
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    return-object v1

    .line 98
    :array_d2
    .array-data 4
        0x2
        0x1
        0x0
    .end array-data
.end method

.method static shipTrail(Lfr/testudo/spacecorsair/business/Element;FFFFF)V
    .registers 16

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 665
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    .line 666
    if-eqz v2, :cond_16

    if-eqz p0, :cond_16

    cmpg-float v0, p1, v0

    if-lez v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_17

    .line 676
    :cond_16
    :goto_16
    return-void

    .line 667
    :cond_17
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_6d

    move v0, v1

    .line 668
    :goto_1e
    if-ne v2, v1, :cond_22

    if-eqz v0, :cond_16

    .line 669
    :cond_22
    if-nez v0, :cond_2c

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    add-int/lit8 v2, v1, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    if-lez v1, :cond_16

    .line 671
    :cond_2c
    :try_start_2c
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v3, 0x0

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, p1

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v1, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 672
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    if-eqz v0, :cond_6f

    const v0, 0x3e23d70a    # 0.16f

    :goto_47
    mul-float v3, p1, v0

    const v0, 0x3e3851ec    # 0.18f

    const v4, 0x3e99999a    # 0.3f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, p5}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v4, v5

    add-float v7, v0, v4

    const-string v8, "fx_beam"

    const/high16 v0, 0x40400000    # 3.0f

    mul-float v9, p1, v0

    move-object v0, p0

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v0 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;F)V
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_6a} :catch_6b

    goto :goto_16

    .line 673
    :catch_6b
    move-exception v0

    goto :goto_16

    .line 667
    :cond_6d
    const/4 v0, 0x0

    goto :goto_1e

    .line 672
    :cond_6f
    const v0, 0x3df5c28f    # 0.12f

    goto :goto_47
.end method

.method static shot(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;)V
    .registers 28

    .prologue
    .line 417
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_16

    if-eqz p0, :cond_16

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->removed:Z

    if-nez v2, :cond_16

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v2, :cond_17

    .line 452
    :cond_16
    :goto_16
    return-void

    .line 419
    :cond_17
    :try_start_17
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    if-lez v2, :cond_16

    .line 420
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    .line 421
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v26

    .line 422
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1a7

    const/high16 v2, 0x428c0000    # 70.0f

    move/from16 v25, v2

    .line 423
    :goto_3a
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->r:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v8

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->g:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v9

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->b:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v10

    .line 424
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 425
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_1ad

    const/4 v2, 0x1

    move/from16 v24, v2

    .line 426
    :goto_66
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v13

    .line 427
    const/4 v2, 0x0

    cmpl-float v2, v26, v2

    if-lez v2, :cond_1b2

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2, v13}, Lfr/testudo/spacecorsair/mod/ModVfx;->keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v2

    .line 428
    :goto_79
    const-string v2, "reaver"

    move-object/from16 v0, v23

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b7

    const v2, 0x3f19999a    # 0.6f

    move/from16 v22, v2

    .line 429
    :goto_88
    const-string v2, "fx_glow"

    const v5, 0x4019999a    # 2.4f

    mul-float v5, v5, v25

    const v6, 0x4019999a    # 2.4f

    mul-float v6, v6, v25

    const/4 v7, 0x0

    if-eqz v24, :cond_1bd

    const v11, 0x3e99999a    # 0.3f

    :goto_9a
    mul-float v11, v11, v22

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 430
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 431
    mul-float v2, v5, v5

    mul-float v7, v6, v6

    add-float/2addr v2, v7

    float-to-double v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    double-to-float v7, v14

    .line 432
    if-eqz v24, :cond_f5

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v7, v2

    if-lez v2, :cond_f5

    .line 434
    const v2, 0x40266666    # 2.6f

    mul-float v11, v25, v2

    .line 435
    sget-object v12, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    if-ltz v13, :cond_1c2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    array-length v2, v2

    if-ge v13, v2, :cond_1c2

    move v2, v13

    :goto_cf
    aget-object v2, v12, v2

    .line 436
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v12

    if-eqz v12, :cond_1c9

    div-float/2addr v5, v7

    mul-float/2addr v5, v11

    const v12, 0x3fa66666    # 1.3f

    mul-float/2addr v5, v12

    sub-float v5, v3, v5

    div-float/2addr v6, v7

    mul-float/2addr v6, v11

    const v7, 0x3fa66666    # 1.3f

    mul-float/2addr v6, v7

    sub-float v6, v4, v6

    const v7, 0x3f666666    # 0.9f

    mul-float v7, v7, v25

    const v11, 0x3f0ccccd    # 0.55f

    mul-float v11, v11, v22

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 439
    :cond_f5
    :goto_f5
    const/4 v2, 0x0

    cmpg-float v2, v26, v2

    if-lez v2, :cond_16

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    if-lez v2, :cond_16

    .line 440
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    .line 441
    const-string v2, "fx_glow"

    const v5, 0x408ccccd    # 4.4f

    mul-float v5, v5, v25

    const v6, 0x408ccccd    # 4.4f

    mul-float v6, v6, v25

    const/4 v7, 0x0

    const v11, 0x3ea3d70a    # 0.32f

    mul-float v11, v11, v26

    mul-float v11, v11, v22

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 442
    const-string v11, "fx_core"

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v14, v25, v2

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v15, v25, v2

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, 0x3f800000    # 1.0f

    const v2, 0x3f266666    # 0.65f

    mul-float v20, v2, v26

    const/16 v21, 0x1

    move v12, v3

    move v13, v4

    invoke-static/range {v11 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 443
    const-string v2, "_shot"

    move-object/from16 v0, v23

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 444
    if-eqz v11, :cond_173

    const v2, 0x400ccccd    # 2.2f

    mul-float v14, v25, v2

    const v2, 0x400ccccd    # 2.2f

    mul-float v15, v25, v2

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->spin:F

    move/from16 v16, v0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, 0x3f800000    # 1.0f

    const v2, 0x3f666666    # 0.9f

    mul-float v5, v2, v26

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v22, v2

    if-gez v2, :cond_1e1

    const v2, 0x3f4ccccd    # 0.8f

    :goto_16a
    mul-float v20, v5, v2

    const/16 v21, 0x1

    move v12, v3

    move v13, v4

    invoke-static/range {v11 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 445
    :cond_173
    if-eqz v24, :cond_16

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    if-lez v2, :cond_16

    .line 446
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    .line 447
    const-string v11, "fx_glow"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/high16 v16, 0x43820000    # 260.0f

    const v2, 0x3fa66666    # 1.3f

    mul-float v17, v25, v2

    const v2, 0x3e99999a    # 0.3f

    mul-float v18, v25, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v22, v2, v26

    const/16 v23, 0x1

    const/16 v24, 0x0

    move v12, v3

    move v13, v4

    move/from16 v19, v8

    move/from16 v20, v9

    move/from16 v21, v10

    invoke-static/range {v11 .. v24}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_16

    .line 449
    :catch_1a4
    move-exception v2

    goto/16 :goto_16

    .line 422
    :cond_1a7
    const/high16 v2, 0x42200000    # 40.0f

    move/from16 v25, v2

    goto/16 :goto_3a

    .line 425
    :cond_1ad
    const/4 v2, 0x0

    move/from16 v24, v2

    goto/16 :goto_66

    .line 427
    :cond_1b2
    const/4 v2, 0x0

    move-object/from16 v23, v2

    goto/16 :goto_79

    .line 428
    :cond_1b7
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v22, v2

    goto/16 :goto_88

    .line 429
    :cond_1bd
    const v11, 0x3e4ccccd    # 0.2f

    goto/16 :goto_9a

    .line 435
    :cond_1c2
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_cf

    .line 437
    :cond_1c9
    const-string v2, "fx_streak"

    div-float/2addr v5, v7

    mul-float/2addr v5, v11

    sub-float v5, v3, v5

    div-float/2addr v6, v7

    mul-float/2addr v6, v11

    sub-float v6, v4, v6

    const v7, 0x3f19999a    # 0.6f

    mul-float v7, v7, v25

    const v11, 0x3ecccccd    # 0.4f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_1df
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1df} :catch_1a4

    goto/16 :goto_f5

    .line 444
    :cond_1e1
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_16a
.end method

.method static slowMo(J)V
    .registers 8

    .prologue
    .line 824
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeAllowed()Z

    move-result v0

    if-nez v0, :cond_7

    .line 831
    :cond_6
    :goto_6
    return-void

    .line 825
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 826
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastSlow:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1770

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 827
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastSlow:J

    .line 828
    sput-wide p0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowLen:J

    .line 829
    add-long/2addr v0, p0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 830
    const-string v0, "vfx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "slowmo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6
.end method

.method static spawned(Ljava/util/List;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 456
    if-eqz p0, :cond_e

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_f

    .line 498
    :cond_e
    :goto_e
    return-void

    .line 458
    :cond_f
    :try_start_f
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_e

    .line 459
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3f

    const/4 v2, 0x1

    move/from16 v27, v2

    .line 460
    :goto_1f
    const/4 v2, 0x0

    move/from16 v28, v2

    :goto_22
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v0, v28

    if-ge v0, v2, :cond_e

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    if-lez v2, :cond_e

    .line 461
    move-object/from16 v0, p0

    move/from16 v1, v28

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 462
    instance-of v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    if-nez v3, :cond_43

    .line 460
    :cond_3a
    :goto_3a
    add-int/lit8 v2, v28, 0x1

    move/from16 v28, v2

    goto :goto_22

    .line 459
    :cond_3f
    const/4 v2, 0x0

    move/from16 v27, v2

    goto :goto_1f

    .line 463
    :cond_43
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-object/from16 v16, v0

    .line 464
    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->owns(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 465
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_3a

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fireMark(Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_3a

    .line 495
    :catch_6a
    move-exception v2

    goto :goto_e

    .line 468
    :cond_6c
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v29

    .line 469
    if-nez v27, :cond_7b

    const/4 v2, 0x0

    cmpg-float v2, v29, v2

    if-lez v2, :cond_3a

    .line 470
    :cond_7b
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 471
    const/high16 v2, 0x43480000    # 200.0f

    invoke-static {v3, v4, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 472
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    .line 473
    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->r:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v10

    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->g:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v11

    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->b:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->col(F)F

    move-result v12

    .line 474
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x42dc0000    # 110.0f

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x42b40000    # 90.0f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 475
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fireMark(Lfr/testudo/spacecorsair/business/Element;)V

    .line 477
    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v2

    .line 478
    const/4 v5, 0x0

    cmpl-float v5, v29, v5

    if-lez v5, :cond_1a8

    const-string v13, "fx_muzzle_heavy"

    .line 479
    :goto_d1
    invoke-static {v13}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_16d

    .line 480
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 481
    mul-float v2, v8, v8

    mul-float v5, v9, v9

    add-float/2addr v2, v5

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 482
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_1bb

    div-float v2, v8, v5

    move v7, v2

    :goto_f8
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_1bf

    div-float v2, v9, v5

    move v6, v2

    .line 483
    :goto_102
    const/4 v2, 0x0

    cmpl-float v2, v29, v2

    if-lez v2, :cond_1c4

    const/high16 v2, 0x43160000    # 150.0f

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v29

    add-float v20, v2, v5

    .line 484
    :goto_10f
    float-to-double v14, v6

    float-to-double v0, v7

    move-wide/from16 v16, v0

    invoke-static/range {v14 .. v17}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v14

    double-to-float v2, v14

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v2, v5

    .line 485
    const-string v5, "fx_muzzle_cone"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    .line 486
    if-eqz v30, :cond_1c8

    const v5, 0x3eb33333    # 0.35f

    mul-float v5, v5, v20

    .line 487
    :goto_12c
    mul-float/2addr v7, v5

    add-float v14, v3, v7

    mul-float/2addr v5, v6

    add-float v15, v4, v5

    const v5, 0x3e19999a    # 0.15f

    mul-float v16, v8, v5

    const v5, 0x3e19999a    # 0.15f

    mul-float v17, v9, v5

    const/4 v5, 0x0

    cmpl-float v5, v29, v5

    if-lez v5, :cond_1cb

    const/high16 v18, 0x432a0000    # 170.0f

    :goto_143
    const v5, 0x3f19999a    # 0.6f

    mul-float v19, v20, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v10

    const/high16 v6, 0x3f000000    # 0.5f

    add-float v21, v5, v6

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v11

    const/high16 v6, 0x3f000000    # 0.5f

    add-float v22, v5, v6

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v12

    const/high16 v6, 0x3f000000    # 0.5f

    add-float v23, v5, v6

    const v24, 0x3f733333    # 0.95f

    const/16 v25, 0x1

    const/16 v26, 0x1

    invoke-static/range {v13 .. v26}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 488
    if-eqz v30, :cond_1cf

    :goto_169
    const/4 v5, 0x0

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 490
    :cond_16d
    const/4 v2, 0x0

    cmpl-float v2, v29, v2

    if-lez v2, :cond_3a

    .line 491
    const-string v13, "fx_core"

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/high16 v18, 0x43160000    # 150.0f

    const/high16 v19, 0x42480000    # 50.0f

    const/high16 v20, 0x430c0000    # 140.0f

    const/high16 v21, 0x3f800000    # 1.0f

    const/high16 v22, 0x3f800000    # 1.0f

    const/high16 v23, 0x3f800000    # 1.0f

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v24, v2, v29

    const/16 v25, 0x1

    const/16 v26, 0x1

    move v14, v3

    move v15, v4

    invoke-static/range {v13 .. v26}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 492
    const-string v2, "fx_ring"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x435c0000    # 220.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x43480000    # 200.0f

    const v13, 0x3f0ccccd    # 0.55f

    mul-float v13, v13, v29

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_3a

    .line 478
    :cond_1a8
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    if-ltz v2, :cond_1b5

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    array-length v6, v6

    if-ge v2, v6, :cond_1b5

    :goto_1b1
    aget-object v13, v5, v2

    goto/16 :goto_d1

    :cond_1b5
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_1b1

    .line 482
    :cond_1bb
    const/4 v2, 0x0

    move v7, v2

    goto/16 :goto_f8

    :cond_1bf
    const/high16 v2, 0x3f800000    # 1.0f

    move v6, v2

    goto/16 :goto_102

    .line 483
    :cond_1c4
    const/high16 v20, 0x42b40000    # 90.0f

    goto/16 :goto_10f

    .line 486
    :cond_1c8
    const/4 v5, 0x0

    goto/16 :goto_12c

    .line 487
    :cond_1cb
    const/high16 v18, 0x42f00000    # 120.0f

    goto/16 :goto_143

    .line 488
    :cond_1cf
    invoke-static {}, Ljava/lang/Math;->random()D
    :try_end_1d2
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_1d2} :catch_6a

    move-result-wide v6

    const-wide v8, 0x4076800000000000L    # 360.0

    mul-double/2addr v6, v8

    double-to-float v2, v6

    goto :goto_169
.end method

.method private static testBoom(Z)V
    .registers 11

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 155
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 156
    if-nez v6, :cond_9

    .line 171
    :goto_8
    return-void

    .line 157
    :cond_9
    const/4 v1, 0x0

    .line 158
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v7, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v3

    .line 159
    :goto_13
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_5f

    .line 160
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 161
    if-eqz v0, :cond_5d

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_5d

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v4, :cond_5d

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-eqz v4, :cond_34

    move-object v0, v1

    .line 159
    :cond_30
    :goto_30
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_13

    .line 162
    :cond_34
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    if-eqz v4, :cond_45

    move v4, v5

    .line 163
    :goto_3b
    if-ne p0, v4, :cond_5d

    if-nez v4, :cond_47

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v4, :cond_47

    move-object v0, v1

    goto :goto_30

    :cond_45
    move v4, v3

    .line 162
    goto :goto_3b

    .line 164
    :cond_47
    if-eqz v1, :cond_30

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v8, v6, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v4

    iget-object v8, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v9, v6, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v8, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v8

    cmpg-float v4, v4, v8

    if-ltz v4, :cond_30

    :cond_5d
    move-object v0, v1

    goto :goto_30

    .line 166
    :cond_5f
    if-nez v1, :cond_69

    const-string v0, "vfx"

    const-string v1, "boom preview: none"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 167
    :cond_69
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 168
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 169
    if-nez v0, :cond_ac

    const/high16 v0, 0x43960000    # 300.0f

    :goto_79
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 170
    const-string v2, "vfx"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "boom preview "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p0, :cond_b1

    const-string v0, "flagship"

    :goto_91
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " fancy="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 169
    :cond_ac
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v0

    goto :goto_79

    .line 170
    :cond_b1
    const-string v0, "ship"

    goto :goto_91
.end method

.method static tick(J)V
    .registers 18

    .prologue
    .line 639
    const/4 v0, 0x0

    move v14, v0

    :goto_2
    const/16 v0, 0x20

    if-ge v14, v0, :cond_76

    .line 640
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    aget-boolean v0, v0, v14

    if-eqz v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    aget-wide v0, v0, v14

    cmp-long v0, p0, v0

    if-gez v0, :cond_18

    .line 639
    :cond_14
    :goto_14
    add-int/lit8 v0, v14, 0x1

    move v14, v0

    goto :goto_2

    .line 641
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v14

    .line 642
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    aget-wide v0, v0, v14

    sub-long v0, p0, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_14

    .line 643
    const-string v0, "fx_explosion_big_sheet"

    const/16 v1, 0x8

    const/16 v2, 0x40

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    aget v3, v3, v14

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    aget v4, v4, v14

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    aget v5, v5, v14

    const-wide/16 v6, 0x384

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f400000    # 0.75f

    const v10, 0x3ee66666    # 0.45f

    const/4 v11, 0x1

    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 644
    const-string v0, "fx_glow"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    aget v1, v1, v14

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    aget v2, v2, v14

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43340000    # 180.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    aget v6, v6, v14

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v7

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    aget v7, v7, v14

    const v8, 0x3f99999a    # 1.2f

    mul-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f4ccccd    # 0.8f

    const/high16 v10, 0x3f000000    # 0.5f

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto :goto_14

    .line 646
    :cond_76
    return-void
.end method

.method private static timeAllowed()Z
    .registers 1

    .prologue
    .line 799
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-eqz v0, :cond_1a

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static timeFx()Z
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 783
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    if-nez v0, :cond_15

    .line 784
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 785
    if-eqz v0, :cond_15

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    const-string v1, "visualTime"

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    .line 787
    :cond_15
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    return v0
.end method

.method static warp(J)J
    .registers 12

    .prologue
    const v7, 0x3ecccccd    # 0.4f

    const-wide/16 v8, 0x0

    .line 835
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 836
    cmp-long v4, v0, v8

    if-nez v4, :cond_12

    cmp-long v4, v2, v8

    if-nez v4, :cond_12

    .line 853
    :goto_11
    return-wide p0

    .line 838
    :cond_12
    :try_start_12
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 839
    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v6, :cond_1e

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    if-nez v6, :cond_2d

    :cond_1e
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_26} :catch_27

    goto :goto_11

    .line 849
    :catch_27
    move-exception v0

    .line 850
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 851
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    goto :goto_11

    .line 840
    :cond_2d
    cmp-long v0, v4, v0

    if-gez v0, :cond_41

    const/4 v0, 0x1

    long-to-float v1, p0

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v2

    :try_start_37
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long p0, v0

    goto :goto_11

    .line 841
    :cond_41
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 842
    cmp-long v0, v4, v2

    if-gez v0, :cond_74

    .line 844
    sub-long v0, v2, v4

    long-to-float v0, v0

    const-wide/16 v2, 0x1

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->slowLen:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-float v1, v2

    div-float/2addr v0, v1

    .line 845
    cmpl-float v1, v0, v7

    if-lez v1, :cond_6a

    const v0, 0x3eb33333    # 0.35f

    .line 846
    :goto_5d
    const/4 v1, 0x1

    long-to-float v2, p0

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long p0, v0

    goto :goto_11

    .line 845
    :cond_6a
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f266666    # 0.65f

    div-float/2addr v0, v7

    mul-float/2addr v0, v2

    sub-float v0, v1, v0

    goto :goto_5d

    .line 848
    :cond_74
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_78} :catch_27

    goto :goto_11
.end method

.method private static watch()V
    .registers 14

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    const-wide/16 v12, 0x3e8

    const-wide/16 v2, 0x0

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 194
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_95

    move-wide v0, v2

    .line 195
    :goto_11
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    .line 196
    sget v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-gez v4, :cond_22

    const-string v4, "corsair_nodialog"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9b

    move v4, v5

    :goto_20
    sput v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    .line 197
    :cond_22
    sget v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-ne v4, v5, :cond_74

    sget-wide v10, Lfr/testudo/spacecorsair/mod/ModVfx;->testAt:J

    sub-long v10, v8, v10

    cmp-long v4, v10, v12

    if-lez v4, :cond_74

    .line 198
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->testAt:J

    .line 199
    const-string v4, "corsair_vfx_prompt"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v4

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    .line 200
    const-string v4, "corsair_vfx_boom"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 201
    if-eqz v4, :cond_57

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_57

    .line 202
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom:Ljava/lang/String;

    .line 203
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v7, "flagship"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom(Z)V

    .line 205
    :cond_57
    const-string v4, "corsair_vfx_q"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 206
    if-eqz v4, :cond_74

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->testQ:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_74

    .line 207
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testQ:Ljava/lang/String;

    .line 208
    :try_start_69
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->setQuality(I)V
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_69 .. :try_end_74} :catch_129

    .line 211
    :cond_74
    :goto_74
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v4, v4, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    .line 212
    cmp-long v7, v0, v2

    if-lez v7, :cond_88

    cmp-long v7, v0, v12

    if-gtz v7, :cond_88

    if-nez v4, :cond_88

    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    if-eqz v7, :cond_9d

    .line 213
    :cond_88
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 214
    cmp-long v0, v0, v12

    if-gtz v0, :cond_92

    if-eqz v4, :cond_94

    :cond_92
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 231
    :cond_94
    :goto_94
    return-void

    .line 194
    :cond_95
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    sub-long v0, v8, v0

    goto/16 :goto_11

    :cond_9b
    move v4, v6

    .line 196
    goto :goto_20

    .line 217
    :cond_9d
    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    .line 218
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 219
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    cmp-long v0, v0, v12

    if-ltz v0, :cond_94

    .line 220
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    long-to-float v1, v8

    div-float v4, v0, v1

    .line 221
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-ne v0, v5, :cond_fb

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testLog:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testLog:I

    rem-int/lit8 v0, v0, 0x5

    if-nez v0, :cond_fb

    const-string v0, "vfx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fps "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " slow "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " q "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v5, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    :cond_fb
    const/high16 v0, 0x41f00000    # 30.0f

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_105

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    if-eqz v0, :cond_123

    :cond_105
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 224
    :goto_10c
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    .line 225
    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 226
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    if-eqz v0, :cond_126

    const-wide/16 v0, 0xbb8

    .line 227
    :goto_116
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    cmp-long v0, v6, v0

    if-lez v0, :cond_94

    .line 228
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 229
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->maybePrompt(F)V

    goto/16 :goto_94

    .line 223
    :cond_123
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    goto :goto_10c

    .line 226
    :cond_126
    const-wide/16 v0, 0x2710

    goto :goto_116

    .line 208
    :catch_129
    move-exception v4

    goto/16 :goto_74
.end method
