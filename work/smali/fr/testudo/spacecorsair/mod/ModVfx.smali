.class public final Lfr/testudo/spacecorsair/mod/ModVfx;
.super Ljava/lang/Object;
.source "ModVfx.java"


# static fields
.field static final BOOM_MEDIUM:Ljava/lang/String; = "fx_boom_medium_sheet"

.field static final BOOM_SMALL:Ljava/lang/String; = "fx_boom_small_sheet"

.field static final CAP_LOADED:F = 2.0f

.field static final CAP_SCREENS:F = 3.0f

.field static final CHIP_GAP:J = 0x8cL

.field static final DEBRIS:Ljava/lang/String; = "fx_debris_sheet"

.field private static final DN:I = 0x20

.field static final FAINT:F = 0.55f

.field private static final FAMILY_KEY:[Ljava/lang/String;

.field static final FEATURE_HOLD:J = 0x5dcL

.field static final FLASH_A:[F

.field static final FLASH_S:[F

.field public static final HIGH:I = 0x2

.field static final HITSTOP_GAP:J = 0x5dcL

.field static final HITSTOP_MS:J = 0x3cL

.field static final HITSTOP_SCALE:F = 0.08f

.field static final LARGE_HOLD:I = 0x2d

.field static final LOAD_FPS:F = 45.0f

.field static final LOAD_WIN:I = 0x2

.field public static final LOW:I = 0x0

.field public static final MEDIUM:I = 0x1

.field public static MP_PROMPT:Z = false

.field static final MUZZLE:[Ljava/lang/String;

.field static final OK_FPS:F = 50.0f

.field static final OK_WIN:I = 0x3

.field static final REAVER_HALO:F = 0.6f

.field static final RING_A:[F

.field static final SLOW_FPS:F = 30.0f

.field static final SLOW_GAP:J = 0x1770L

.field static final SLOW_MS:J = 0x2710L

.field static final SLOW_SCALE:F = 0.35f

.field static final SOFT_LOADED:F = 1.4f

.field static final SOFT_SCREENS:F = 2.1f

.field static final SPARKS_HIGH:[I

.field static final SPARKS_MED:[I

.field static final TAIL:[Ljava/lang/String;

.field static final TN:I = 0xa

.field static final TRAIL_BUDGET:I = 0xe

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

.field private static chipAt:J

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

.field private static featured:Lfr/testudo/spacecorsair/business/Element;

.field private static featuredAt:J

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

.field private static largeHold:I

.field private static largeOff:Z

.field private static lastE:Lfr/testudo/spacecorsair/business/Element;

.field private static lastFrame:J

.field private static lastK:F

.field private static lastScreens:F

.field private static volatile lastSlow:J

.field private static volatile lastStop:J

.field private static loadN:I

.field private static loaded:Z

.field private static okN:I

.field private static pressure:I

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

    .line 49
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->MP_PROMPT:Z

    .line 55
    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 56
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    .line 151
    new-array v0, v7, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    .line 153
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    .line 367
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    .line 422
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

    .line 425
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

    .line 429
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

    .line 433
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->hasArt:Ljava/util/HashMap;

    .line 659
    new-array v0, v5, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    .line 660
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    .line 661
    new-array v0, v5, [Z

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    .line 672
    new-array v0, v3, [F

    fill-array-data v0, :array_d0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_A:[F

    .line 673
    new-array v0, v3, [F

    fill-array-data v0, :array_dc

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->FLASH_S:[F

    .line 674
    new-array v0, v3, [F

    fill-array-data v0, :array_e8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->RING_A:[F

    .line 675
    new-array v0, v3, [I

    fill-array-data v0, :array_f4

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_HIGH:[I

    new-array v0, v3, [I

    fill-array-data v0, :array_100

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_MED:[I

    .line 778
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    .line 829
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 922
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    return-void

    .line 672
    :array_d0
    .array-data 4
        0x3e800000    # 0.25f
        0x3eb33333    # 0.35f
        0x3f000000    # 0.5f
        0x3f000000    # 0.5f
    .end array-data

    .line 673
    :array_dc
    .array-data 4
        0x3f800000    # 1.0f
        0x3f99999a    # 1.2f
        0x3fc00000    # 1.5f
        0x3fcccccd    # 1.6f
    .end array-data

    .line 674
    :array_e8
    .array-data 4
        0x3e19999a    # 0.15f
        0x3e800000    # 0.25f
        0x3ecccccd    # 0.4f
        0x3f000000    # 0.5f
    .end array-data

    .line 675
    :array_f4
    .array-data 4
        0x2
        0x3
        0x5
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
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Z)V
    .registers 1

    .prologue
    .line 43
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->done(Z)V

    return-void
.end method

.method static synthetic access$100()[Z
    .registers 1

    .prologue
    .line 43
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    return-object v0
.end method

.method private static art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 437
    if-nez p0, :cond_4

    .line 441
    :goto_3
    return-object v2

    .line 438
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

    .line 439
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->hasArt:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 440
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

    .line 441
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

    .line 440
    :cond_44
    const/4 v0, 0x0

    goto :goto_2c

    :cond_46
    move-object v0, v2

    .line 441
    goto :goto_42
.end method

.method private static byStage(I)F
    .registers 2

    .prologue
    .line 408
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

.method static capFrame()V
    .registers 3

    .prologue
    const/4 v0, 0x1

    const v2, 0x40066666    # 2.1f

    .line 272
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModFx;->addScreens()F

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->lastScreens:F

    .line 273
    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->lastScreens:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2c

    const/16 v1, 0x2d

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->largeHold:I

    .line 275
    :cond_14
    :goto_14
    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    if-ge v1, v0, :cond_1c

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->largeHold:I

    if-lez v1, :cond_37

    :cond_1c
    :goto_1c
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOff:Z

    .line 276
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_39

    const/high16 v0, 0x40000000    # 2.0f

    const v1, 0x3fb33333    # 1.4f

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->capFrame(FF)V

    .line 278
    :goto_2b
    return-void

    .line 274
    :cond_2c
    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->largeHold:I

    if-lez v1, :cond_14

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->largeHold:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->largeHold:I

    goto :goto_14

    .line 275
    :cond_37
    const/4 v0, 0x0

    goto :goto_1c

    .line 277
    :cond_39
    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModFx;->capFrame(FF)V

    goto :goto_2b
.end method

.method private static chips(Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 23

    .prologue
    .line 619
    if-eqz p0, :cond_15

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_15

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOff:Z

    if-nez v2, :cond_15

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_16

    .line 650
    :cond_15
    return-void

    .line 620
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 621
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 622
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->featured:Lfr/testudo/spacecorsair/business/Element;

    .line 623
    move-object/from16 v0, p0

    if-eq v7, v0, :cond_59

    .line 624
    if-eqz v7, :cond_34

    iget-boolean v2, v7, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_34

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->featuredAt:J

    sub-long v2, v4, v2

    const-wide/16 v8, 0x5dc

    cmp-long v2, v2, v8

    if-lez v2, :cond_102

    :cond_34
    const/4 v2, 0x1

    move v3, v2

    .line 625
    :goto_36
    if-eqz v6, :cond_106

    if-eqz v7, :cond_106

    if-nez v3, :cond_106

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v8, v6, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 626
    invoke-virtual {v2, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    iget-object v7, v7, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, v6, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v7, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    cmpg-float v2, v2, v6

    if-gez v2, :cond_106

    const/4 v2, 0x1

    .line 627
    :goto_53
    if-nez v3, :cond_57

    if-eqz v2, :cond_15

    .line 628
    :cond_57
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModVfx;->featured:Lfr/testudo/spacecorsair/business/Element;

    .line 630
    :cond_59
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->featuredAt:J

    .line 631
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->chipAt:J

    sub-long v2, v4, v2

    const-wide/16 v6, 0x8c

    cmp-long v2, v2, v6

    if-ltz v2, :cond_15

    .line 632
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->chipAt:J

    .line 633
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 634
    const/high16 v3, 0x43960000    # 300.0f

    const/high16 v4, 0x45160000    # 2400.0f

    if-nez v2, :cond_109

    const/high16 v2, 0x44160000    # 600.0f

    :goto_73
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v18

    .line 635
    const-string v2, "fx_armour_chip_01"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_10f

    const/4 v2, 0x1

    move/from16 v16, v2

    .line 636
    :goto_86
    const/16 v19, 0x3

    .line 637
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_8b
    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_15

    .line 638
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-float v3, v2

    .line 639
    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float v4, v18, v2

    .line 640
    if-eqz v16, :cond_128

    .line 641
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x4038000000000000L    # 24.0

    mul-double/2addr v6, v8

    double-to-int v2, v6

    add-int/lit8 v2, v2, 0x1

    .line 642
    const/16 v5, 0xa

    if-ge v2, v5, :cond_114

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fx_armour_chip_0"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_cc
    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v4

    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float v6, v3, v4

    const/high16 v7, 0x44160000    # 600.0f

    const v3, 0x3ccccccd    # 0.025f

    mul-float v8, v18, v3

    const v3, 0x3c83126f    # 0.016f

    mul-float v9, v18, v3

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 648
    :goto_f8
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 637
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto :goto_8b

    .line 624
    :cond_102
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_36

    .line 626
    :cond_106
    const/4 v2, 0x0

    goto/16 :goto_53

    .line 634
    :cond_109
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    goto/16 :goto_73

    .line 635
    :cond_10f
    const/4 v2, 0x0

    move/from16 v16, v2

    goto/16 :goto_86

    .line 642
    :cond_114
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fx_armour_chip_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_cc

    .line 645
    :cond_128
    const-string v2, "fx_spark"

    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v4

    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float v6, v3, v4

    const/high16 v7, 0x43fa0000    # 500.0f

    const v3, 0x3c656042    # 0.014f

    mul-float v8, v18, v3

    const/high16 v9, 0x40800000    # 4.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3ee66666    # 0.45f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 646
    const v2, 0x3cf5c28f    # 0.03f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    goto :goto_f8
.end method

.method static clear()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    move v0, v1

    .line 771
    :goto_4
    const/16 v2, 0x20

    if-ge v0, v2, :cond_f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    aput-boolean v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 772
    :cond_f
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    monitor-enter v1

    :try_start_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_1d

    .line 773
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 774
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 775
    return-void

    .line 772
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

    .line 470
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
    .line 666
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 667
    return-void
.end method

.method static death(Lfr/testudo/spacecorsair/business/Element;FI)V
    .registers 24

    .prologue
    .line 680
    if-eqz p0, :cond_b

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-lez v2, :cond_b

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    if-gtz v2, :cond_c

    .line 748
    :cond_b
    :goto_b
    return-void

    .line 682
    :cond_c
    :try_start_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 683
    move/from16 v0, p1

    invoke-static {v3, v4, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 684
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 685
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_113

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 686
    :goto_30
    const/high16 v2, 0x45160000    # 2400.0f

    move/from16 v0, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v19

    .line 687
    const/4 v2, 0x0

    const/4 v5, 0x3

    move/from16 v0, p2

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 688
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

    .line 689
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    if-eqz v2, :cond_b

    .line 690
    const/4 v2, 0x2

    move/from16 v0, v20

    if-lt v0, v2, :cond_118

    const-string v2, "fx_ring_shock"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_118

    const-string v2, "fx_ring_shock"

    .line 691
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

    .line 692
    if-eqz v18, :cond_11c

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_HIGH:[I

    aget v2, v2, v20

    move/from16 v16, v2

    .line 693
    :goto_ad
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_b0
    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_123

    .line 694
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 695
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

    .line 696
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

    .line 697
    const v2, 0x3d23d70a    # 0.04f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 698
    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 693
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto :goto_b0

    .line 685
    :cond_113
    const/4 v2, 0x0

    move/from16 v18, v2

    goto/16 :goto_30

    .line 690
    :cond_118
    const-string v2, "fx_ring"

    goto/16 :goto_7c

    .line 692
    :cond_11c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->SPARKS_MED:[I

    aget v2, v2, v20

    move/from16 v16, v2

    goto :goto_ad

    .line 703
    :cond_123
    const/4 v2, 0x2

    move/from16 v0, v20

    if-lt v0, v2, :cond_2ab

    const-string v6, "fx_boom_medium_sheet"

    .line 704
    :goto_12a
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_2be

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_2be

    .line 705
    const/4 v2, 0x4

    new-array v2, v2, [F

    fill-array-data v2, :array_3b6

    .line 706
    const/4 v5, 0x4

    new-array v5, v5, [J

    fill-array-data v5, :array_3c2

    .line 707
    const/16 v7, 0x8

    const/16 v8, 0x40

    aget v2, v2, v20

    mul-float v9, v19, v2

    if-eqz v18, :cond_2af

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_14e
    mul-float v11, v9, v2

    if-eqz v18, :cond_2b4

    aget-wide v12, v5, v20

    :goto_154
    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f733333    # 0.95f

    const v16, 0x3f666666    # 0.9f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 708
    const/4 v2, 0x3

    move/from16 v0, v20

    if-ne v0, v2, :cond_17d

    if-eqz v18, :cond_17d

    const v2, 0x3fa66666    # 1.3f

    mul-float v5, v19, v2

    const v6, 0x44548000    # 850.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3f19999a    # 0.6f

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V

    .line 712
    :cond_17d
    :goto_17d
    if-eqz v18, :cond_1bb

    const/4 v2, 0x1

    move/from16 v0, v20

    if-lt v0, v2, :cond_1bb

    const-string v2, "fx_debris_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1bb

    const-string v2, "fx_debris_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1bb

    .line 713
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

    .line 716
    :cond_1bb
    const/4 v2, 0x3

    move/from16 v0, v20

    if-lt v0, v2, :cond_1c7

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop(Lfr/testudo/spacecorsair/business/Element;F)V

    .line 717
    :cond_1c7
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v20

    .line 718
    const/4 v2, 0x0

    cmpg-float v2, v20, v2

    if-lez v2, :cond_b

    .line 719
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    if-nez v2, :cond_1f1

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_1f1

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_2e1

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_2e1

    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v2, v19, v2

    if-lez v2, :cond_2e1

    :cond_1f1
    const/4 v2, 0x1

    move/from16 v17, v2

    .line 721
    :goto_1f4
    if-eqz v17, :cond_2e6

    const-string v2, "fx_ring_blast"

    .line 722
    :goto_1f8
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v5

    if-nez v5, :cond_200

    const-string v2, "fx_shock"

    .line 723
    :cond_200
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

    .line 724
    if-eqz v17, :cond_253

    const-string v2, "fx_ring_streak"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_253

    .line 725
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

    .line 726
    :cond_253
    if-eqz v18, :cond_2ea

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v5, v5, v20

    add-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 727
    :goto_260
    const/4 v5, 0x0

    :goto_261
    if-ge v5, v2, :cond_2ed

    .line 728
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

    .line 729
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

    .line 727
    add-int/lit8 v5, v5, 0x1

    goto :goto_261

    .line 703
    :cond_2ab
    const-string v6, "fx_boom_small_sheet"

    goto/16 :goto_12a

    .line 707
    :cond_2af
    const v2, 0x3f59999a    # 0.85f

    goto/16 :goto_14e

    :cond_2b4
    aget-wide v12, v5, v20

    const-wide/16 v14, 0x3

    mul-long/2addr v12, v14

    const-wide/16 v14, 0x4

    div-long/2addr v12, v14

    goto/16 :goto_154

    .line 709
    :cond_2be
    if-eqz v18, :cond_17d

    .line 710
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

    goto/16 :goto_17d

    .line 745
    :catch_2de
    move-exception v2

    goto/16 :goto_b

    .line 719
    :cond_2e1
    const/4 v2, 0x0

    move/from16 v17, v2

    goto/16 :goto_1f4

    .line 721
    :cond_2e6
    const-string v2, "fx_ring_shock"

    goto/16 :goto_1f8

    .line 726
    :cond_2ea
    const/4 v2, 0x2

    goto/16 :goto_260

    .line 731
    :cond_2ed
    if-eqz v18, :cond_34d

    const/16 v2, 0xe

    :goto_2f1
    int-to-float v2, v2

    mul-float v2, v2, v20

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v18

    .line 732
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_2fb
    move/from16 v0, v16

    move/from16 v1, v18

    if-ge v0, v1, :cond_34f

    .line 733
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 734
    const/high16 v2, 0x43960000    # 300.0f

    const v5, 0x44898000    # 1100.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 735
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

    .line 736
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 732
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_2fb

    .line 731
    :cond_34d
    const/4 v2, 0x6

    goto :goto_2f1

    .line 738
    :cond_34f
    if-eqz v17, :cond_37e

    .line 739
    const-string v2, "fx_boom_hero_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_3a2

    const-string v2, "fx_boom_hero_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_3a2

    .line 740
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

    .line 743
    :cond_37e
    :goto_37e
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 744
    if-eqz v2, :cond_b

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const v3, 0x451c4000    # 2500.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_b

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3eb33333    # 0.35f

    mul-float v3, v3, v20

    add-float/2addr v2, v3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    goto/16 :goto_b

    .line 741
    :cond_3a2
    const v2, 0x400ccccd    # 2.2f

    mul-float v5, v19, v2

    const v6, 0x44a28000    # 1300.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3f0ccccd    # 0.55f

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V
    :try_end_3b5
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_3b5} :catch_2de

    goto :goto_37e

    .line 705
    :array_3b6
    .array-data 4
        0x3f8ccccd    # 1.1f
        0x3fa66666    # 1.3f
        0x3fe66666    # 1.8f
        0x3fd9999a    # 1.7f
    .end array-data

    .line 706
    :array_3c2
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

    .line 357
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModArt;->hold:Z

    .line 358
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    .line 359
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 360
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    .line 361
    if-eqz p0, :cond_10

    .line 362
    :try_start_d
    invoke-static {}, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->resume()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_11

    .line 364
    :cond_10
    :goto_10
    return-void

    .line 362
    :catch_11
    move-exception v0

    goto :goto_10
.end method

.method static fancy(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 9

    .prologue
    const-wide/16 v6, 0x3e8

    const/4 v1, 0x0

    .line 374
    if-nez p0, :cond_6

    .line 387
    :goto_5
    return v1

    .line 375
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

    .line 376
    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 377
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyAt:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v6

    if-lez v0, :cond_2e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyAt:J

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastE:Lfr/testudo/spacecorsair/business/Element;

    .line 378
    :cond_2e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 379
    if-nez v0, :cond_45

    .line 381
    :try_start_38
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyNow(Lfr/testudo/spacecorsair/business/Element;)F
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_52

    move-result v0

    .line 382
    :goto_3c
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 383
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyOf:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    :cond_45
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastE:Lfr/testudo/spacecorsair/business/Element;

    .line 386
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->lastK:F

    .line 387
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_5

    .line 381
    :catch_52
    move-exception v0

    move v0, v1

    goto :goto_3c
.end method

.method static fancyLive(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 2

    .prologue
    .line 287
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOff:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v0

    goto :goto_5
.end method

.method private static fancyNow(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 391
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_49

    move-object v0, p0

    .line 392
    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 393
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v2, :cond_e

    move v0, v1

    .line 404
    :goto_d
    return v0

    .line 394
    :cond_e
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 395
    if-eqz v2, :cond_29

    iget v0, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 396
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

    .line 395
    :cond_29
    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v0

    goto :goto_18

    .line 397
    :cond_30
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eq p0, v0, :cond_38

    move v0, v1

    goto :goto_d

    .line 398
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

    .line 400
    :cond_49
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_51

    move v0, v1

    goto :goto_d

    .line 401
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

    .line 402
    :cond_60
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_66

    move v0, v1

    goto :goto_d

    .line 403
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

    .line 404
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

    .line 413
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOff:Z

    if-eqz v0, :cond_6

    .line 416
    :cond_5
    :goto_5
    return v1

    .line 414
    :cond_6
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v0

    .line 415
    cmpg-float v2, v0, v1

    if-lez v2, :cond_5

    .line 416
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_15

    :goto_13
    move v1, v0

    goto :goto_5

    :cond_15
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    goto :goto_13

    :cond_1e
    move v0, v1

    goto :goto_13
.end method

.method private static fireMark(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 1

    .prologue
    .line 879
    if-eqz p0, :cond_5

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLive;->fired(Lfr/testudo/spacecorsair/business/Element;)V

    .line 880
    :cond_5
    return-void
.end method

.method static frame()V
    .registers 2

    .prologue
    const/16 v1, 0x18

    .line 181
    const/16 v0, 0xa0

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    .line 182
    const/16 v0, 0x30

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    .line 183
    const/16 v0, 0x28

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    .line 184
    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    .line 185
    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    .line 186
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 187
    const/16 v0, 0xe

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    .line 188
    const/16 v0, 0x10

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    .line 190
    :try_start_1d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->watch()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_21

    .line 194
    :goto_20
    return-void

    .line 191
    :catch_21
    move-exception v0

    goto :goto_20
.end method

.method static hitStop()V
    .registers 6

    .prologue
    .line 958
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeAllowed()Z

    move-result v0

    if-nez v0, :cond_7

    .line 964
    :cond_6
    :goto_6
    return-void

    .line 959
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 960
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastStop:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 961
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastStop:J

    .line 962
    const-wide/16 v2, 0x3c

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 963
    const-string v0, "vfx"

    const-string v1, "hitstop"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6
.end method

.method static hitStop(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 4

    .prologue
    .line 948
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 949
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

    .line 955
    :cond_1d
    :goto_1d
    return-void

    .line 950
    :cond_1e
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->hitStop()V

    .line 951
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

    .line 952
    :catch_33
    move-exception v0

    goto :goto_1d
.end method

.method static hullDecals(Lfr/testudo/spacecorsair/business/Element;FFJ)V
    .registers 30

    .prologue
    .line 885
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v19

    .line 886
    if-eqz v19, :cond_12

    const v2, 0x3f19999a    # 0.6f

    cmpl-float v2, p2, v2

    if-gez v2, :cond_12

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_13

    .line 911
    :cond_12
    :goto_12
    return-void

    .line 887
    :cond_13
    sget-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 888
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 890
    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_12a

    const/4 v2, 0x3

    move/from16 v18, v2

    .line 891
    :goto_22
    :try_start_22
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v21

    .line 892
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModShipFx;->burns(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v22

    .line 893
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_2d
    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_13b

    .line 894
    mul-int/lit8 v2, v21, 0x1f

    move/from16 v0, v17

    mul-int/lit16 v3, v0, 0x1eef

    add-int v6, v2, v3

    .line 895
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

    .line 896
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

    .line 897
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v2, v3, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 898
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

    .line 899
    if-eqz v22, :cond_a2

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

    .line 900
    :cond_a2
    const v2, 0x3e99999a    # 0.3f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_124

    const/4 v2, 0x2

    move/from16 v0, v19

    if-ne v0, v2, :cond_124

    .line 901
    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-wide/from16 v0, p3

    long-to-double v6, v0

    const-wide v8, 0x4060400000000000L    # 130.0

    div-double/2addr v6, v8

    move/from16 v0, v17

    int-to-double v8, v0

    add-double/2addr v6, v8

    move/from16 v0, v21

    int-to-double v8, v0

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v3, v4

    add-float v23, v2, v3

    .line 902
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

    mul-float v3, v3, v23

    add-float v15, v2, v3

    const/16 v16, 0x0

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 903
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

    mul-float v11, v5, v23

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_124
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_124} :catch_13f
    .catchall {:try_start_22 .. :try_end_124} :catchall_144

    .line 893
    :cond_124
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_2d

    .line 890
    :cond_12a
    const v2, 0x3ecccccd    # 0.4f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_136

    const/4 v2, 0x2

    move/from16 v18, v2

    goto/16 :goto_22

    :cond_136
    const/4 v2, 0x1

    move/from16 v18, v2

    goto/16 :goto_22

    .line 909
    :cond_13b
    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_12

    .line 906
    :catch_13f
    move-exception v2

    .line 909
    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_12

    :catchall_144
    move-exception v2

    sput-boolean v20, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 910
    throw v2
.end method

.method static impact(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;Lfr/testudo/spacecorsair/business/Element;I)V
    .registers 22

    .prologue
    .line 575
    if-eqz p0, :cond_6

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    if-gtz v2, :cond_7

    .line 610
    :cond_6
    :goto_6
    return-void

    .line 577
    :cond_7
    :try_start_7
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_6

    .line 578
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 579
    const/high16 v2, 0x43480000    # 200.0f

    invoke-static {v3, v4, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 580
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetImpact:I

    .line 581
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

    .line 582
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_5c

    .line 583
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x42c80000    # 100.0f

    const/high16 v8, 0x41c00000    # 24.0f

    const/high16 v9, 0x42700000    # 60.0f

    const v13, 0x3f0ccccd    # 0.55f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto :goto_6

    .line 607
    :catch_5a
    move-exception v2

    goto :goto_6

    .line 586
    :cond_5c
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_be

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 587
    :goto_64
    if-eqz v18, :cond_6b

    move-object/from16 v0, p1

    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->chips(Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 588
    :cond_6b
    if-eqz v18, :cond_c2

    const/4 v2, 0x3

    move/from16 v16, v2

    .line 589
    :goto_70
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_73
    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_c6

    .line 590
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    .line 591
    const/high16 v2, 0x437a0000    # 250.0f

    const v5, 0x44228000    # 650.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 592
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

    .line 593
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 594
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 589
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto :goto_73

    .line 586
    :cond_be
    const/4 v2, 0x0

    move/from16 v18, v2

    goto :goto_64

    .line 588
    :cond_c2
    const/4 v2, 0x2

    move/from16 v16, v2

    goto :goto_70

    .line 596
    :cond_c6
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

    .line 597
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v16

    .line 598
    if-nez v18, :cond_e7

    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-lez v2, :cond_137

    :cond_e7
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move/from16 v0, p2

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "_impact"

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModVfx;->art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 599
    :goto_f7
    if-eqz v2, :cond_143

    .line 600
    const/4 v5, 0x0

    cmpl-float v5, v16, v5

    if-lez v5, :cond_139

    const/high16 v5, 0x43160000    # 150.0f

    const/high16 v6, 0x42b40000    # 90.0f

    mul-float v6, v6, v16

    add-float v9, v5, v6

    .line 601
    :goto_106
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    cmpl-float v7, v16, v7

    if-lez v7, :cond_13c

    const/high16 v7, 0x43960000    # 300.0f

    :goto_10f
    const v8, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v9

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    cmpl-float v13, v16, v13

    if-lez v13, :cond_13f

    const v13, 0x3f666666    # 0.9f

    :goto_121
    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 602
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    double-to-float v2, v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    goto/16 :goto_6

    .line 598
    :cond_137
    const/4 v2, 0x0

    goto :goto_f7

    .line 600
    :cond_139
    const/high16 v9, 0x428c0000    # 70.0f

    goto :goto_106

    .line 601
    :cond_13c
    const/high16 v7, 0x43480000    # 200.0f

    goto :goto_10f

    :cond_13f
    const v13, 0x3f333333    # 0.7f

    goto :goto_121

    .line 603
    :cond_143
    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-lez v2, :cond_6

    .line 604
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

    .line 605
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
    :try_end_178
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_178} :catch_5a

    goto/16 :goto_6
.end method

.method private static indexOf(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 653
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

    .line 654
    :goto_12
    return v0

    .line 653
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 654
    :cond_16
    const/4 v0, -0x1

    goto :goto_12
.end method

.method private static keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 446
    .line 447
    if-eqz p0, :cond_19

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_19

    .line 448
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    .line 449
    if-eqz v1, :cond_34

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v2, :cond_34

    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 455
    :cond_19
    :goto_19
    if-ltz v0, :cond_41

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_41

    .line 456
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v0, v1, v0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 457
    const-string v1, "warden"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/4 v1, 0x5

    if-ne p1, v1, :cond_33

    const-string v0, "warden_arc"

    .line 459
    :cond_33
    :goto_33
    return-object v0

    .line 451
    :cond_34
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v1

    .line 452
    if-eqz v1, :cond_19

    array-length v2, v1

    if-lez v2, :cond_19

    const/4 v0, 0x0

    aget v0, v1, v0

    goto :goto_19

    .line 459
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

.method static largeOk()Z
    .registers 1

    .prologue
    .line 283
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->largeOff:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static later(FFFJ)V
    .registers 10

    .prologue
    .line 751
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    .line 752
    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x20

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dNext:I

    .line 753
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    add-long/2addr v2, p3

    aput-wide v2, v1, v0

    .line 754
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dX:[F

    aput p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dY:[F

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dS:[F

    aput p2, v1, v0

    .line 755
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 756
    return-void
.end method

.method private static load()V
    .registers 4

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x2

    .line 60
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->loaded:Z

    if-eqz v0, :cond_7

    .line 67
    :cond_6
    :goto_6
    return-void

    .line 61
    :cond_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 62
    if-eqz v2, :cond_6

    .line 63
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModVfx;->loaded:Z

    .line 64
    const-string v0, "visualQuality"

    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v0

    .line 65
    if-ltz v0, :cond_19

    if-le v0, v1, :cond_1a

    :cond_19
    move v0, v1

    :cond_1a
    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 66
    const-string v0, "visualAsk"

    invoke-static {v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    goto :goto_6
.end method

.method static loadStep(F)V
    .registers 5

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 257
    const/high16 v0, 0x41f00000    # 30.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_4a

    move v0, v1

    .line 258
    :goto_9
    sget v3, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    if-le v0, v3, :cond_54

    .line 259
    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->okN:I

    .line 260
    sget v3, Lfr/testudo/spacecorsair/mod/ModVfx;->loadN:I

    add-int/lit8 v3, v3, 0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModVfx;->loadN:I

    if-lt v3, v1, :cond_49

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->loadN:I

    const-string v0, "vfx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " fps"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    :cond_49
    :goto_49
    return-void

    .line 257
    :cond_4a
    const/high16 v0, 0x42340000    # 45.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_52

    const/4 v0, 0x1

    goto :goto_9

    :cond_52
    move v0, v2

    goto :goto_9

    .line 261
    :cond_54
    const/high16 v0, 0x42480000    # 50.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_a0

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    if-lez v0, :cond_a0

    .line 262
    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->loadN:I

    .line 263
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->okN:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->okN:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_49

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->okN:I

    const-string v0, "vfx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " fps"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    .line 265
    :cond_a0
    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->loadN:I

    .line 266
    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->okN:I

    goto :goto_49
.end method

.method private static maybePrompt(F)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 291
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 292
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 293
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

    .line 298
    :cond_1a
    :goto_1a
    return-void

    .line 294
    :cond_1b
    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    .line 295
    if-eqz v3, :cond_23

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->MP_PROMPT:Z

    if-eqz v0, :cond_1a

    .line 296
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

    .line 297
    if-nez v3, :cond_5b

    move v0, v1

    :goto_54
    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->prompt(IZ)V

    goto :goto_1a

    .line 296
    :cond_58
    const-string v0, ""

    goto :goto_46

    .line 297
    :cond_5b
    const/4 v0, 0x0

    goto :goto_54
.end method

.method static missile(Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 13

    .prologue
    const/4 v2, 0x1

    .line 808
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShots;->missile(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 827
    :cond_7
    :goto_7
    return-void

    .line 809
    :cond_8
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    if-eqz p0, :cond_7

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->removed:Z

    if-nez v0, :cond_7

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMissile:I

    if-lez v0, :cond_7

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_7

    .line 810
    sget-boolean v11, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 811
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 813
    :try_start_29
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 814
    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_36} :catch_93
    .catchall {:try_start_29 .. :try_end_36} :catchall_98

    move-result v0

    if-nez v0, :cond_3c

    .line 825
    sput-boolean v11, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_7

    .line 815
    :cond_3c
    :try_start_3c
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 816
    mul-float v0, v3, v3

    mul-float v5, v4, v4

    add-float/2addr v0, v5

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 817
    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v5, v0

    if-lez v0, :cond_7a

    const-string v0, "fx_tail_missile_strip"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_7a

    .line 818
    const/high16 v6, 0x43160000    # 150.0f

    .line 819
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

    .line 821
    :cond_7a
    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3e99999a    # 0.3f

    const v7, 0x3ee66666    # 0.45f

    const-string v8, "fx_beam"

    const/high16 v9, 0x44610000    # 900.0f

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lfr/testudo/spacecorsair/mod/ModVfx;->ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;F)V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_8f} :catch_93
    .catchall {:try_start_3c .. :try_end_8f} :catchall_98

    .line 825
    sput-boolean v11, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_7

    .line 822
    :catch_93
    move-exception v0

    .line 825
    sput-boolean v11, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto/16 :goto_7

    :catchall_98
    move-exception v0

    sput-boolean v11, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 826
    throw v0
.end method

.method static name(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 88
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

    .line 463
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 464
    if-nez v1, :cond_b

    .line 466
    :cond_a
    :goto_a
    return v0

    .line 465
    :cond_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v2

    const v3, 0x3f59999a    # 0.85f

    div-float/2addr v2, v3

    add-float/2addr v2, p2

    .line 466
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
    .line 872
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_32

    move-object v0, p0

    .line 873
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

    .line 874
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x4076800000000000L    # 360.0

    mul-double/2addr v0, v2

    double-to-float v0, v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 875
    return-void

    .line 872
    :cond_32
    const-string v0, "fx_ring"

    goto :goto_7
.end method

.method static pressure()I
    .registers 1

    .prologue
    .line 280
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    return v0
.end method

.method private static prompt(IZ)V
    .registers 4

    .prologue
    .line 301
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 302
    if-nez v0, :cond_7

    .line 354
    :goto_6
    return-void

    .line 303
    :cond_7
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    .line 305
    :try_start_a
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModVfx$5;

    invoke-direct {v1, v0, p0, p1}, Lfr/testudo/spacecorsair/mod/ModVfx$5;-><init>(Lfr/testudo/spacecorsair/activity/Main;IZ)V

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/activity/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_12} :catch_13

    goto :goto_6

    .line 351
    :catch_13
    move-exception v0

    .line 352
    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModVfx;->done(Z)V

    goto :goto_6
.end method

.method public static quality()I
    .registers 1

    .prologue
    .line 69
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    return v0
.end method

.method private static ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;F)V
    .registers 21

    .prologue
    .line 833
    const/16 v10, 0xa

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModVfx;->ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;FI)V

    .line 834
    return-void
.end method

.method private static ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;FI)V
    .registers 28

    .prologue
    .line 839
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    monitor-enter v3

    .line 840
    :try_start_3
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 841
    if-nez v2, :cond_1a

    const/16 v2, 0x17

    new-array v2, v2, [F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->trails:Ljava/util/WeakHashMap;

    move-object/from16 v0, p0

    invoke-virtual {v4, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    move-object v15, v2

    .line 842
    monitor-exit v3
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_f8

    .line 843
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_fb

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModLive;->nowMs:J

    .line 844
    :goto_26
    const-wide/32 v4, 0xf4240

    rem-long/2addr v2, v4

    long-to-float v4, v2

    .line 845
    const/4 v2, 0x0

    aget v2, v15, v2

    float-to-int v2, v2

    const/4 v3, 0x1

    aget v3, v15, v3

    float-to-int v3, v3

    .line 846
    if-lez v3, :cond_61

    .line 847
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x3

    aget v5, v15, v5

    mul-int/lit8 v6, v2, 0x2

    add-int/lit8 v6, v6, 0x4

    aget v6, v15, v6

    .line 848
    sub-float v5, p1, v5

    sub-float v6, p2, v6

    .line 849
    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    mul-float v6, p9, p9

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_60

    const/4 v5, 0x2

    aget v5, v15, v5

    cmpg-float v5, v4, v5

    if-ltz v5, :cond_60

    const/4 v5, 0x2

    aget v5, v15, v5

    sub-float v5, v4, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_61

    :cond_60
    const/4 v3, 0x0

    .line 851
    :cond_61
    if-eqz v3, :cond_6e

    const/4 v5, 0x2

    aget v5, v15, v5

    sub-float v5, v4, v5

    const/high16 v6, 0x42340000    # 45.0f

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_90

    .line 852
    :cond_6e
    if-nez v3, :cond_101

    const/4 v2, 0x0

    .line 853
    :goto_71
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x3

    aput p1, v15, v5

    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x4

    aput p2, v15, v5

    .line 854
    const/16 v5, 0xa

    add-int/lit8 v3, v3, 0x1

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 855
    const/4 v5, 0x0

    int-to-float v6, v2

    aput v6, v15, v5

    const/4 v5, 0x1

    int-to-float v6, v3

    aput v6, v15, v5

    const/4 v5, 0x2

    aput v4, v15, v5

    :cond_90
    move v13, v2

    .line 859
    const/4 v2, 0x1

    move/from16 v0, p10

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 860
    const/4 v2, 0x0

    move v14, v2

    move/from16 v4, p2

    move/from16 v3, p1

    :goto_a2
    move/from16 v0, v16

    if-ge v14, v0, :cond_107

    .line 861
    sub-int v2, v13, v14

    add-int/lit8 v2, v2, 0xa

    rem-int/lit8 v2, v2, 0xa

    .line 862
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x3

    aget v5, v15, v5

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x4

    aget v6, v15, v2

    .line 863
    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float v7, v14

    const/4 v8, 0x1

    const/16 v9, 0xa

    move/from16 v0, p10

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    sub-float/2addr v2, v7

    .line 864
    sub-float v7, v5, v3

    sub-float v8, v6, v4

    .line 865
    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    const/high16 v8, 0x40800000    # 4.0f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_f2

    const v7, 0x3eb33333    # 0.35f

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    mul-float v7, v7, p3

    mul-float v8, p7, v2

    mul-float v11, v8, v2

    const/4 v12, 0x1

    move-object/from16 v2, p8

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 860
    :cond_f2
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    move v4, v6

    move v3, v5

    goto :goto_a2

    .line 842
    :catchall_f8
    move-exception v2

    :try_start_f9
    monitor-exit v3
    :try_end_fa
    .catchall {:try_start_f9 .. :try_end_fa} :catchall_f8

    throw v2

    .line 843
    :cond_fb
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    goto/16 :goto_26

    .line 852
    :cond_101
    add-int/lit8 v2, v2, 0x1

    rem-int/lit8 v2, v2, 0xa

    goto/16 :goto_71

    .line 868
    :cond_107
    return-void
.end method

.method static setAsk(Z)V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 80
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 81
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    .line 82
    if-eqz p0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    const/4 v2, 0x1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModVfx;->shown:[Z

    const/4 v4, 0x2

    aput-boolean v5, v3, v4

    aput-boolean v5, v1, v2

    aput-boolean v5, v0, v5

    .line 83
    :cond_16
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 84
    if-eqz v0, :cond_29

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualAsk"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 85
    :cond_29
    return-void
.end method

.method static setQuality(I)V
    .registers 4

    .prologue
    .line 72
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 73
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    .line 74
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 75
    if-eqz v0, :cond_24

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualQuality"

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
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

    .line 77
    return-void
.end method

.method static setTimeFx(Z)V
    .registers 5

    .prologue
    const-wide/16 v2, 0x0

    .line 934
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    .line 935
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    .line 936
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 937
    if-eqz v0, :cond_1a

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "visualTime"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 938
    :cond_1a
    if-nez p0, :cond_20

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 939
    :cond_20
    return-void
.end method

.method static settingsRow(Landroid/app/Activity;)Landroid/view/View;
    .registers 10

    .prologue
    const v8, 0x5c100

    const/4 v0, 0x0

    const/4 v7, -0x1

    .line 93
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->load()V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 98
    const-string v3, "Visual quality (effects)"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 102
    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_d2

    .line 103
    :goto_33
    array-length v4, v3

    if-ge v0, v4, :cond_59

    .line 104
    new-instance v4, Landroid/widget/RadioButton;

    invoke-direct {v4, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 105
    aget v5, v3, v0

    add-int/2addr v5, v8

    invoke-virtual {v4, v5}, Landroid/widget/RadioButton;->setId(I)V

    .line 106
    aget v5, v3, v0

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModVfx;->name(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 107
    invoke-virtual {v4, v7}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 108
    const/4 v5, 0x2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/RadioButton;->setTextSize(IF)V

    .line 109
    invoke-virtual {v2, v4}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 103
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 111
    :cond_59
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    add-int/2addr v0, v8

    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 112
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModVfx$1;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModVfx$1;-><init>()V

    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 118
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 120
    const-string v2, "Offer lower quality when the game runs slowly"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 122
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModVfx;->ask:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 123
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$2;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$2;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 126
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 129
    const-string v2, "Skill cut-in banners"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 130
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 131
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->cutIns()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 132
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$3;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$3;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 135
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 137
    const-string v2, "Hit-stop and slow motion on big hits (single player)"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 138
    invoke-virtual {v0, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 139
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 140
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModVfx$4;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModVfx$4;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 143
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    return-object v1

    .line 102
    :array_d2
    .array-data 4
        0x2
        0x1
        0x0
    .end array-data
.end method

.method static shipTrail(Lfr/testudo/spacecorsair/business/Element;FFFFF)V
    .registers 19

    .prologue
    .line 787
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    .line 788
    if-eqz v2, :cond_15

    if-eqz p0, :cond_15

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-lez v1, :cond_15

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v1, :cond_16

    .line 804
    :cond_15
    :goto_15
    return-void

    .line 789
    :cond_16
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v1, :cond_83

    const/4 v1, 0x1

    move v4, v1

    .line 790
    :goto_1e
    const/4 v1, 0x1

    if-ne v2, v1, :cond_86

    if-nez v4, :cond_86

    const/4 v1, 0x1

    move v5, v1

    .line 791
    :goto_25
    if-nez v4, :cond_2f

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    add-int/lit8 v2, v1, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    if-lez v1, :cond_15

    .line 792
    :cond_2f
    if-eqz v5, :cond_36

    sget v1, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetTrail:I

    const/4 v2, 0x7

    if-lt v1, v2, :cond_15

    .line 793
    :cond_36
    sget-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 794
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 796
    :try_start_3b
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v3, 0x0

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, p1

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v1, v2, v3, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 797
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModVfx;->tv:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    if-eqz v4, :cond_89

    const v1, 0x3e23d70a    # 0.16f

    :goto_56
    mul-float v4, p1, v1

    const v1, 0x3e3851ec    # 0.18f

    const v6, 0x3e99999a    # 0.3f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move/from16 v0, p5

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v6, v7

    add-float v8, v1, v6

    const-string v9, "fx_beam"

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v10, p1, v1

    .line 798
    if-eqz v5, :cond_8d

    const/4 v11, 0x5

    :goto_77
    move-object v1, p0

    move v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    .line 797
    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModVfx;->ribbon(Lfr/testudo/spacecorsair/business/Element;FFFFFFFLjava/lang/String;FI)V
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_80} :catch_90
    .catchall {:try_start_3b .. :try_end_80} :catchall_94

    .line 802
    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_15

    .line 789
    :cond_83
    const/4 v1, 0x0

    move v4, v1

    goto :goto_1e

    .line 790
    :cond_86
    const/4 v1, 0x0

    move v5, v1

    goto :goto_25

    .line 797
    :cond_89
    const v1, 0x3df5c28f    # 0.12f

    goto :goto_56

    .line 798
    :cond_8d
    const/16 v11, 0xa

    goto :goto_77

    .line 799
    :catch_90
    move-exception v1

    .line 802
    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_15

    :catchall_94
    move-exception v1

    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 803
    throw v1
.end method

.method static shot(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;)V
    .registers 3

    .prologue
    .line 475
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-eqz v0, :cond_14

    if-eqz p0, :cond_14

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->removed:Z

    if-nez v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_15

    .line 483
    :cond_14
    :goto_14
    return-void

    .line 476
    :cond_15
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 477
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 479
    :try_start_1a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->shotLayers(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_20

    .line 481
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    goto :goto_14

    :catchall_20
    move-exception v1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->cosmetic:Z

    .line 482
    throw v1
.end method

.method private static shotLayers(Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;)V
    .registers 28

    .prologue
    .line 487
    :try_start_0
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    if-gtz v2, :cond_5

    .line 524
    :cond_4
    :goto_4
    return-void

    .line 488
    :cond_5
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetCheap:I

    .line 489
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v26

    .line 490
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_191

    const/high16 v2, 0x428c0000    # 70.0f

    move/from16 v25, v2

    .line 491
    :goto_24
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

    .line 492
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 493
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_197

    const/4 v2, 0x1

    move/from16 v24, v2

    .line 494
    :goto_50
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v13

    .line 495
    const/4 v2, 0x0

    cmpl-float v2, v26, v2

    if-lez v2, :cond_19c

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2, v13}, Lfr/testudo/spacecorsair/mod/ModVfx;->keyOf(Lfr/testudo/spacecorsair/business/Element;I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v2

    .line 496
    :goto_63
    const-string v2, "reaver"

    move-object/from16 v0, v23

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a1

    const v2, 0x3f19999a    # 0.6f

    move/from16 v22, v2

    .line 497
    :goto_72
    const-string v2, "fx_glow"

    const v5, 0x4019999a    # 2.4f

    mul-float v5, v5, v25

    const v6, 0x4019999a    # 2.4f

    mul-float v6, v6, v25

    const/4 v7, 0x0

    if-eqz v24, :cond_1a7

    const v11, 0x3e99999a    # 0.3f

    :goto_84
    mul-float v11, v11, v22

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 498
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 499
    mul-float v2, v5, v5

    mul-float v7, v6, v6

    add-float/2addr v2, v7

    float-to-double v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    double-to-float v7, v14

    .line 500
    if-eqz v24, :cond_1cb

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v7, v2

    if-lez v2, :cond_1cb

    .line 502
    const v2, 0x40266666    # 2.6f

    mul-float v11, v25, v2

    .line 503
    sget-object v12, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    if-ltz v13, :cond_1ac

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    array-length v2, v2

    if-ge v13, v2, :cond_1ac

    move v2, v13

    :goto_b9
    aget-object v2, v12, v2

    .line 504
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v12

    if-eqz v12, :cond_1b3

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

    .line 511
    :cond_df
    :goto_df
    const/4 v2, 0x0

    cmpg-float v2, v26, v2

    if-lez v2, :cond_4

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    if-lez v2, :cond_4

    .line 512
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetFancy:I

    .line 513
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

    .line 514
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

    .line 515
    const-string v2, "_shot"

    move-object/from16 v0, v23

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->art(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 516
    if-eqz v11, :cond_15d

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

    if-gez v2, :cond_1ef

    const v2, 0x3f4ccccd    # 0.8f

    :goto_154
    mul-float v20, v5, v2

    const/16 v21, 0x1

    move v12, v3

    move v13, v4

    invoke-static/range {v11 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 517
    :cond_15d
    if-eqz v24, :cond_4

    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    if-lez v2, :cond_4

    .line 518
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetRibbon:I

    .line 519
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

    goto/16 :goto_4

    .line 521
    :catch_18e
    move-exception v2

    goto/16 :goto_4

    .line 490
    :cond_191
    const/high16 v2, 0x42200000    # 40.0f

    move/from16 v25, v2

    goto/16 :goto_24

    .line 493
    :cond_197
    const/4 v2, 0x0

    move/from16 v24, v2

    goto/16 :goto_50

    .line 495
    :cond_19c
    const/4 v2, 0x0

    move-object/from16 v23, v2

    goto/16 :goto_63

    .line 496
    :cond_1a1
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v22, v2

    goto/16 :goto_72

    .line 497
    :cond_1a7
    const v11, 0x3e4ccccd    # 0.2f

    goto/16 :goto_84

    .line 503
    :cond_1ac
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->TAIL:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_b9

    .line 505
    :cond_1b3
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

    goto/16 :goto_df

    .line 506
    :cond_1cb
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v7, v2

    if-lez v2, :cond_df

    .line 508
    const v2, 0x3fb33333    # 1.4f

    mul-float v11, v25, v2

    .line 509
    const-string v2, "fx_streak"

    div-float/2addr v5, v7

    mul-float/2addr v5, v11

    sub-float v5, v3, v5

    div-float/2addr v6, v7

    mul-float/2addr v6, v11

    sub-float v6, v4, v6

    const v7, 0x3ee66666    # 0.45f

    mul-float v7, v7, v25

    const v11, 0x3e99999a    # 0.3f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_1ed
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1ed} :catch_18e

    goto/16 :goto_df

    .line 516
    :cond_1ef
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_154
.end method

.method static slowMo(J)V
    .registers 8

    .prologue
    .line 967
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->timeAllowed()Z

    move-result v0

    if-nez v0, :cond_7

    .line 974
    :cond_6
    :goto_6
    return-void

    .line 968
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 969
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->lastSlow:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1770

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 970
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastSlow:J

    .line 971
    sput-wide p0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowLen:J

    .line 972
    add-long/2addr v0, p0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 973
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
    .line 528
    if-eqz p0, :cond_e

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_f

    .line 571
    :cond_e
    :goto_e
    return-void

    .line 530
    :cond_f
    :try_start_f
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_e

    .line 531
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->quality:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3f

    const/4 v2, 0x1

    move/from16 v27, v2

    .line 532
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

    .line 533
    move-object/from16 v0, p0

    move/from16 v1, v28

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 534
    instance-of v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    if-nez v3, :cond_43

    .line 532
    :cond_3a
    :goto_3a
    add-int/lit8 v2, v28, 0x1

    move/from16 v28, v2

    goto :goto_22

    .line 531
    :cond_3f
    const/4 v2, 0x0

    move/from16 v27, v2

    goto :goto_1f

    .line 535
    :cond_43
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-object/from16 v16, v0

    .line 536
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_6f

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    move-object/from16 v0, v16

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShipFx;->shot(Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 537
    :cond_6f
    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->owns(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_94

    .line 538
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

    .line 568
    :catch_91
    move-exception v2

    goto/16 :goto_e

    .line 541
    :cond_94
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancyQ(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v29

    .line 542
    if-nez v27, :cond_a3

    const/4 v2, 0x0

    cmpg-float v2, v29, v2

    if-lez v2, :cond_3a

    .line 543
    :cond_a3
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 544
    const/high16 v2, 0x43480000    # 200.0f

    invoke-static {v3, v4, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 545
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetMuzzle:I

    .line 546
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

    .line 547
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

    .line 548
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->fireMark(Lfr/testudo/spacecorsair/business/Element;)V

    .line 550
    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v2

    .line 551
    const/4 v5, 0x0

    cmpl-float v5, v29, v5

    if-lez v5, :cond_1d0

    const-string v13, "fx_muzzle_heavy"

    .line 552
    :goto_f9
    invoke-static {v13}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_195

    .line 553
    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, v16

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 554
    mul-float v2, v8, v8

    mul-float v5, v9, v9

    add-float/2addr v2, v5

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 555
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_1e3

    div-float v2, v8, v5

    move v7, v2

    :goto_120
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_1e7

    div-float v2, v9, v5

    move v6, v2

    .line 556
    :goto_12a
    const/4 v2, 0x0

    cmpl-float v2, v29, v2

    if-lez v2, :cond_1ec

    const/high16 v2, 0x43160000    # 150.0f

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v29

    add-float v20, v2, v5

    .line 557
    :goto_137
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

    .line 558
    const-string v5, "fx_muzzle_cone"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    .line 559
    if-eqz v30, :cond_1f0

    const v5, 0x3eb33333    # 0.35f

    mul-float v5, v5, v20

    .line 560
    :goto_154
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

    if-lez v5, :cond_1f3

    const/high16 v18, 0x432a0000    # 170.0f

    :goto_16b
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

    .line 561
    if-eqz v30, :cond_1f7

    :goto_191
    const/4 v5, 0x0

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->lastSpin(FF)V

    .line 563
    :cond_195
    const/4 v2, 0x0

    cmpl-float v2, v29, v2

    if-lez v2, :cond_3a

    .line 564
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

    .line 565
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

    .line 551
    :cond_1d0
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    if-ltz v2, :cond_1dd

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    array-length v6, v6

    if-ge v2, v6, :cond_1dd

    :goto_1d9
    aget-object v13, v5, v2

    goto/16 :goto_f9

    :cond_1dd
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModVfx;->MUZZLE:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_1d9

    .line 555
    :cond_1e3
    const/4 v2, 0x0

    move v7, v2

    goto/16 :goto_120

    :cond_1e7
    const/high16 v2, 0x3f800000    # 1.0f

    move v6, v2

    goto/16 :goto_12a

    .line 556
    :cond_1ec
    const/high16 v20, 0x42b40000    # 90.0f

    goto/16 :goto_137

    .line 559
    :cond_1f0
    const/4 v5, 0x0

    goto/16 :goto_154

    .line 560
    :cond_1f3
    const/high16 v18, 0x42f00000    # 120.0f

    goto/16 :goto_16b

    .line 561
    :cond_1f7
    invoke-static {}, Ljava/lang/Math;->random()D
    :try_end_1fa
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_1fa} :catch_91

    move-result-wide v6

    const-wide v8, 0x4076800000000000L    # 360.0

    mul-double/2addr v6, v8

    double-to-float v2, v6

    goto :goto_191
.end method

.method private static testBoom(Z)V
    .registers 11

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 159
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 160
    if-nez v6, :cond_9

    .line 175
    :goto_8
    return-void

    .line 161
    :cond_9
    const/4 v1, 0x0

    .line 162
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v7, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v3

    .line 163
    :goto_13
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_5f

    .line 164
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 165
    if-eqz v0, :cond_5d

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_5d

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v4, :cond_5d

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-eqz v4, :cond_34

    move-object v0, v1

    .line 163
    :cond_30
    :goto_30
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_13

    .line 166
    :cond_34
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    if-eqz v4, :cond_45

    move v4, v5

    .line 167
    :goto_3b
    if-ne p0, v4, :cond_5d

    if-nez v4, :cond_47

    instance-of v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v4, :cond_47

    move-object v0, v1

    goto :goto_30

    :cond_45
    move v4, v3

    .line 166
    goto :goto_3b

    .line 168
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

    .line 170
    :cond_5f
    if-nez v1, :cond_69

    const-string v0, "vfx"

    const-string v1, "boom preview: none"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 171
    :cond_69
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 172
    sget v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModVfx;->budgetDeath:I

    .line 173
    if-nez v0, :cond_ac

    const/high16 v0, 0x43960000    # 300.0f

    :goto_79
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 174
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

    .line 173
    :cond_ac
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v0

    goto :goto_79

    .line 174
    :cond_b1
    const-string v0, "ship"

    goto :goto_91
.end method

.method static tick(J)V
    .registers 18

    .prologue
    .line 760
    const/4 v0, 0x0

    move v14, v0

    :goto_2
    const/16 v0, 0x20

    if-ge v14, v0, :cond_76

    .line 761
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    aget-boolean v0, v0, v14

    if-eqz v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    aget-wide v0, v0, v14

    cmp-long v0, p0, v0

    if-gez v0, :cond_18

    .line 760
    :cond_14
    :goto_14
    add-int/lit8 v0, v14, 0x1

    move v14, v0

    goto :goto_2

    .line 762
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dOn:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v14

    .line 763
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModVfx;->dAt:[J

    aget-wide v0, v0, v14

    sub-long v0, p0, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_14

    .line 764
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

    .line 765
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

    .line 767
    :cond_76
    return-void
.end method

.method private static timeAllowed()Z
    .registers 1

    .prologue
    .line 942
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

    .line 926
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    if-nez v0, :cond_15

    .line 927
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 928
    if-eqz v0, :cond_15

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModVfx;->timeLoaded:Z

    const-string v1, "visualTime"

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    .line 930
    :cond_15
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->timeFx:Z

    return v0
.end method

.method static warp(J)J
    .registers 12

    .prologue
    const v7, 0x3ecccccd    # 0.4f

    const-wide/16 v8, 0x0

    .line 978
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    .line 979
    cmp-long v4, v0, v8

    if-nez v4, :cond_12

    cmp-long v4, v2, v8

    if-nez v4, :cond_12

    .line 996
    :goto_11
    return-wide p0

    .line 981
    :cond_12
    :try_start_12
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 982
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

    .line 992
    :catch_27
    move-exception v0

    .line 993
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 994
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J

    goto :goto_11

    .line 983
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

    .line 984
    :cond_41
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->stopUntil:J

    .line 985
    cmp-long v0, v4, v2

    if-gez v0, :cond_74

    .line 987
    sub-long v0, v2, v4

    long-to-float v0, v0

    const-wide/16 v2, 0x1

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModVfx;->slowLen:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-float v1, v2

    div-float/2addr v0, v1

    .line 988
    cmpl-float v1, v0, v7

    if-lez v1, :cond_6a

    const v0, 0x3eb33333    # 0.35f

    .line 989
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

    .line 988
    :cond_6a
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f266666    # 0.65f

    div-float/2addr v0, v7

    mul-float/2addr v0, v2

    sub-float v0, v1, v0

    goto :goto_5d

    .line 991
    :cond_74
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowUntil:J
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_78} :catch_27

    goto :goto_11
.end method

.method private static watch()V
    .registers 15

    .prologue
    const/high16 v14, 0x41200000    # 10.0f

    const-wide/16 v12, 0x3e8

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-wide/16 v2, 0x0

    .line 197
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 198
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_a7

    move-wide v0, v2

    .line 199
    :goto_13
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    .line 200
    :try_start_15
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v4, v4, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v4, :cond_21

    sget-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    if-eqz v4, :cond_ad

    :cond_21
    move v4, v5

    :goto_22
    invoke-static {v0, v1, v4}, Lfr/testudo/spacecorsair/mod/ModPerf;->frame(JZ)V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_25} :catch_17b

    .line 201
    :goto_25
    sget v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-gez v4, :cond_34

    const-string v4, "corsair_nodialog"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b0

    move v4, v5

    :goto_32
    sput v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    .line 202
    :cond_34
    sget v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-ne v4, v5, :cond_86

    sget-wide v10, Lfr/testudo/spacecorsair/mod/ModVfx;->testAt:J

    sub-long v10, v8, v10

    cmp-long v4, v10, v12

    if-lez v4, :cond_86

    .line 203
    sput-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->testAt:J

    .line 204
    const-string v4, "corsair_vfx_prompt"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v4

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    .line 205
    const-string v4, "corsair_vfx_boom"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 206
    if-eqz v4, :cond_69

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_69

    .line 207
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom:Ljava/lang/String;

    .line 208
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v7, "flagship"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->testBoom(Z)V

    .line 210
    :cond_69
    const-string v4, "corsair_vfx_q"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 211
    if-eqz v4, :cond_86

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModVfx;->testQ:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_86

    .line 212
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModVfx;->testQ:Ljava/lang/String;

    .line 213
    :try_start_7b
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->setQuality(I)V
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_86} :catch_178

    .line 216
    :cond_86
    :goto_86
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v4, v4, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    .line 217
    cmp-long v7, v0, v2

    if-lez v7, :cond_9a

    cmp-long v7, v0, v12

    if-gtz v7, :cond_9a

    if-nez v4, :cond_9a

    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModVfx;->prompting:Z

    if-eqz v7, :cond_b2

    .line 218
    :cond_9a
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 219
    cmp-long v0, v0, v12

    if-gtz v0, :cond_a4

    if-eqz v4, :cond_a6

    :cond_a4
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 238
    :cond_a6
    :goto_a6
    return-void

    .line 198
    :cond_a7
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->lastFrame:J

    sub-long v0, v8, v0

    goto/16 :goto_13

    :cond_ad
    move v4, v6

    .line 200
    goto/16 :goto_22

    :cond_b0
    move v4, v6

    .line 201
    goto :goto_32

    .line 222
    :cond_b2
    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    .line 223
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 224
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    cmp-long v0, v0, v12

    if-ltz v0, :cond_a6

    .line 225
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    long-to-float v1, v8

    div-float v4, v0, v1

    .line 226
    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testMode:I

    if-ne v0, v5, :cond_147

    sget v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testLog:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testLog:I

    rem-int/lit8 v0, v0, 0x5

    if-nez v0, :cond_147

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

    const-string v5, " load "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v5, Lfr/testudo/spacecorsair/mod/ModVfx;->pressure:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " add "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v5, Lfr/testudo/spacecorsair/mod/ModVfx;->lastScreens:F

    mul-float/2addr v5, v14

    .line 227
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v14

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " drops "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v5, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 226
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :cond_147
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->loadStep(F)V

    .line 229
    const/high16 v0, 0x41f00000    # 30.0f

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_154

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    if-eqz v0, :cond_172

    :cond_154
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 231
    :goto_15b
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->winMs:J

    .line 232
    sput v6, Lfr/testudo/spacecorsair/mod/ModVfx;->winN:I

    .line 233
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModVfx;->testForce:Z

    if-eqz v0, :cond_175

    const-wide/16 v0, 0xbb8

    .line 234
    :goto_165
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    cmp-long v0, v6, v0

    if-lez v0, :cond_a6

    .line 235
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    .line 236
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModVfx;->maybePrompt(F)V

    goto/16 :goto_a6

    .line 230
    :cond_172
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModVfx;->slowMs:J

    goto :goto_15b

    .line 233
    :cond_175
    const-wide/16 v0, 0x2710

    goto :goto_165

    .line 213
    :catch_178
    move-exception v4

    goto/16 :goto_86

    .line 200
    :catch_17b
    move-exception v4

    goto/16 :goto_25
.end method
