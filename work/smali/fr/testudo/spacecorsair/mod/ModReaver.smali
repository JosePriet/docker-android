.class public final Lfr/testudo/spacecorsair/mod/ModReaver;
.super Ljava/lang/Object;
.source "ModReaver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModReaver$St;,
        Lfr/testudo/spacecorsair/mod/ModReaver$Strip;
    }
.end annotation


# static fields
.field private static final AURA:[Ljava/lang/String;

.field static final BONUS_HI:F = 0.25f

.field static final BONUS_LO:F = 0.05f

.field static final COMBAT_MS:J = 0xdacL

.field static final DRAIN_HI:F = 0.04f

.field static final DRAIN_LO:F = 0.02f

.field static final ENEMY:F = 0.33f

.field static final FLOOR:F = 0.35f

.field static final HEAL_CAP:F = 0.05f

.field static final PIECES:[I

.field static final RAMP_MS:J = 0x2710L

.field static final SETTLE_MS:J = 0xdacL

.field static final STEAL:[F

.field static final STRIP_MS:J = 0x5dcL

.field static clock:J

.field static volatile guestAt:J

.field private static guestDealt:F

.field static volatile guestMult:F

.field static volatile guestReaver:Z

.field private static guestSendAt:J

.field private static guestSent:F

.field static volatile inDealt:F

.field private static final keys:[Lfr/testudo/spacecorsair/business/Element;

.field private static logNext:J

.field private static multSendAt:J

.field private static multSent:F

.field private static final npcCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[J>;"
        }
    .end annotation
.end field

.field private static platesShed:I

.field private static seenDealt:F

.field static final state:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModReaver$St;",
            ">;"
        }
    .end annotation
.end field

.field private static final strips:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModReaver$Strip;",
            ">;"
        }
    .end annotation
.end field

.field private static testGod:Z

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tmp2:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    const/high16 v1, -0x40800000    # -1.0f

    .line 39
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_64

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->STEAL:[F

    .line 93
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_72

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->PIECES:[I

    .line 116
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    .line 117
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    .line 118
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->npcCache:Ljava/util/Map;

    .line 123
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestMult:F

    .line 127
    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->inDealt:F

    .line 128
    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    .line 130
    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->multSent:F

    .line 340
    new-array v0, v2, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->keys:[Lfr/testudo/spacecorsair/business/Element;

    .line 463
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 571
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "fx_reaver_aura_calm"

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "fx_reaver_aura_build"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "fx_reaver_aura_violent"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->AURA:[Ljava/lang/String;

    return-void

    .line 39
    :array_64
    .array-data 4
        0x3e19999a    # 0.15f
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
        0x3e99999a    # 0.3f
        0x3eb33333    # 0.35f
    .end array-data

    .line 93
    :array_72
    .array-data 4
        0x2
        0x3
        0x4
        0x6
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aura(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;F)V
    .registers 27

    .prologue
    .line 574
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-lez v2, :cond_10

    const/4 v2, 0x0

    cmpg-float v2, p2, v2

    if-gtz v2, :cond_11

    .line 597
    :cond_10
    :goto_10
    return-void

    .line 575
    :cond_11
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v2

    .line 576
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v3

    if-nez v3, :cond_1a1

    const/4 v2, 0x0

    move/from16 v22, v2

    .line 577
    :goto_1e
    invoke-static/range {v22 .. v22}, Lfr/testudo/spacecorsair/mod/ModReaver;->weights(F)[F

    move-result-object v14

    .line 578
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    move/from16 v0, v22

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->beat(JF)F

    move-result v3

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    move-object/from16 v0, p1

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    move/from16 v0, v22

    invoke-static {v4, v5, v6, v7, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->violence(JJF)F

    move-result v4

    .line 579
    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-lez v2, :cond_da

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v6, v8

    double-to-float v2, v6

    const v5, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, v5

    mul-float/2addr v2, v4

    .line 580
    :goto_48
    const v5, 0x3fb9999a    # 1.45f

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    add-float/2addr v2, v5

    mul-float v5, p2, v2

    .line 581
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    const v6, 0x3eb33333    # 0.35f

    const v7, 0x3eb33333    # 0.35f

    mul-float v7, v7, v22

    add-float/2addr v6, v7

    mul-float/2addr v2, v6

    const/high16 v6, 0x3f400000    # 0.75f

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v3, v7

    add-float/2addr v3, v6

    mul-float/2addr v3, v2

    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-lez v2, :cond_dd

    const v2, 0x3f59999a    # 0.85f

    const v6, 0x3e99999a    # 0.3f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    mul-float/2addr v4, v6

    add-float/2addr v2, v4

    :goto_7b
    mul-float v23, v3, v2

    .line 582
    const v2, 0x3f666666    # 0.9f

    const/high16 v3, 0x3f400000    # 0.75f

    move/from16 v0, v22

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->lerp(FFF)F

    move-result v8

    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3ca3d70a    # 0.02f

    move/from16 v0, v22

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->lerp(FFF)F

    move-result v9

    const v2, 0x3dcccccd    # 0.1f

    const v3, 0x3cf5c28f    # 0.03f

    move/from16 v0, v22

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->lerp(FFF)F

    move-result v10

    .line 583
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->AURA:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_e0

    const/4 v2, 0x1

    .line 584
    :goto_ac
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 585
    if-eqz v2, :cond_e2

    .line 586
    const/4 v2, 0x0

    move v13, v2

    :goto_bc
    const/4 v2, 0x3

    if-ge v13, v2, :cond_122

    aget v2, v14, v13

    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_d6

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->AURA:[Ljava/lang/String;

    aget-object v2, v2, v13

    const/4 v7, 0x0

    aget v6, v14, v13

    mul-float v11, v23, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    :cond_d6
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_bc

    .line 579
    :cond_da
    const/4 v2, 0x0

    goto/16 :goto_48

    .line 581
    :cond_dd
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_7b

    .line 583
    :cond_e0
    const/4 v2, 0x0

    goto :goto_ac

    .line 588
    :cond_e2
    const-string v11, "fx_glow"

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v14, v5, v2

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v15, v5, v2

    const/16 v16, 0x0

    const v2, 0x3f19999a    # 0.6f

    mul-float v20, v23, v2

    const/16 v21, 0x1

    move v12, v3

    move v13, v4

    move/from16 v17, v8

    move/from16 v18, v9

    move/from16 v19, v10

    invoke-static/range {v11 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 589
    const-string v2, "fx_shock"

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    long-to-float v6, v6

    const/high16 v7, 0x42200000    # 40.0f

    const/high16 v11, 0x41c80000    # 25.0f

    mul-float v11, v11, v22

    sub-float/2addr v7, v11

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float v7, v6, v7

    const v6, 0x3e99999a    # 0.3f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v11, v11, v22

    add-float/2addr v6, v11

    mul-float v11, v23, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 591
    :cond_122
    const v2, 0x3ecccccd    # 0.4f

    cmpl-float v2, v22, v2

    if-lez v2, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_10

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_19d

    const v2, 0x3eb33333    # 0.35f

    :goto_13c
    mul-float v2, v2, v22

    float-to-double v8, v2

    cmpg-double v2, v6, v8

    if-gez v2, :cond_10

    .line 592
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    .line 593
    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v5

    .line 594
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v2

    add-float/2addr v3, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 595
    const-string v2, "fx_glow"

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    const/high16 v8, 0x42700000    # 60.0f

    mul-float/2addr v5, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v6, v7

    const/high16 v7, 0x43fa0000    # 500.0f

    const/high16 v8, 0x43c80000    # 400.0f

    mul-float v8, v8, v22

    add-float/2addr v7, v8

    const v8, 0x3cf5c28f    # 0.03f

    mul-float v8, v8, p2

    const v9, 0x3c23d70a    # 0.01f

    mul-float v9, v9, p2

    const v10, 0x3f4ccccd    # 0.8f

    const v11, 0x3d23d70a    # 0.04f

    const v12, 0x3cf5c28f    # 0.03f

    const v13, 0x3f4ccccd    # 0.8f

    move-object/from16 v0, p1

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    mul-float/2addr v13, v14

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_10

    .line 591
    :cond_19d
    const v2, 0x3e19999a    # 0.15f

    goto :goto_13c

    :cond_1a1
    move/from16 v22, v2

    goto/16 :goto_1e
.end method

.method static band(F)I
    .registers 2

    .prologue
    .line 89
    const/high16 v0, 0x3e800000    # 0.25f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_8

    const/4 v0, 0x3

    :goto_7
    return v0

    :cond_8
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_10

    const/4 v0, 0x2

    goto :goto_7

    :cond_10
    const/high16 v0, 0x3f400000    # 0.75f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_7

    :cond_18
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private static bar(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 286
    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v1, v1, v0

    if-lez v1, :cond_f

    const/high16 v0, 0x42c80000    # 100.0f

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    mul-float/2addr v0, v1

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v0, v1

    :cond_f
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->lifeInPourc:F

    .line 287
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->lifeInPourc:F

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->setValue(F)V

    .line 288
    :cond_1c
    return-void
.end method

.method static beat(JF)F
    .registers 9

    .prologue
    const v4, 0x3df5c28f    # 0.12f

    .line 558
    const v0, 0x44898000    # 1100.0f

    const v1, 0x44098000    # 550.0f

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    float-to-long v0, v0

    .line 559
    rem-long v2, p0, v0

    long-to-float v2, v2

    long-to-float v0, v0

    div-float v0, v2, v0

    .line 560
    cmpg-float v1, v0, v4

    if-gez v1, :cond_18

    div-float/2addr v0, v4

    :goto_17
    return v0

    :cond_18
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v4

    const v3, 0x3f0ccccd    # 0.55f

    div-float/2addr v0, v3

    sub-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_17
.end method

.method static big(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 184
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_22

    .line 185
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v2

    .line 186
    if-eqz v2, :cond_20

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_1f

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    const/4 v4, 0x6

    if-eq v3, v4, :cond_1f

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_20

    .line 188
    :cond_1f
    :goto_1f
    return v0

    :cond_20
    move v0, v1

    .line 186
    goto :goto_1f

    .line 188
    :cond_22
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_1f

    move v0, v1

    goto :goto_1f
.end method

.method static bonus(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F
    .registers 7

    .prologue
    .line 219
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 221
    :cond_7
    :goto_7
    return v0

    .line 220
    :cond_8
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonusLo()F

    move-result v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonusHi()F

    move-result v1

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampMs()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModReaver;->ramp(JJ)F

    move-result v2

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->lerp(FFF)F

    move-result v0

    .line 221
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-eqz v1, :cond_7

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->enemyMult()F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_7
.end method

.method static bonusHi()F
    .registers 4

    .prologue
    .line 46
    const-string v0, "reaver.bonus_hi"

    const/high16 v1, 0x3e800000    # 0.25f

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static bonusLo()F
    .registers 4

    .prologue
    .line 45
    const-string v0, "reaver.bonus_lo"

    const v1, 0x3d4ccccd    # 0.05f

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static combatMs()J
    .registers 5

    .prologue
    .line 41
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "reaver.combat_s"

    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static dealt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 10

    .prologue
    const/4 v5, 0x1

    .line 256
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_d

    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    add-float/2addr v0, p2

    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    .line 263
    :goto_c
    return-void

    .line 257
    :cond_d
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_3a

    move v0, v5

    .line 258
    :goto_12
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->touch(Lfr/testudo/spacecorsair/business/Element;Z)V

    .line 259
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 260
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    .line 261
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    add-float/2addr v0, p2

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    .line 262
    if-nez p3, :cond_3c

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    :goto_2e
    if-nez p3, :cond_3f

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    :goto_34
    move-object v0, p0

    move v2, p2

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModReaver;->steal(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;FFFZ)V

    goto :goto_c

    .line 257
    :cond_3a
    const/4 v0, 0x0

    goto :goto_12

    .line 262
    :cond_3c
    iget v3, p3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto :goto_2e

    :cond_3f
    iget v4, p3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_34
.end method

.method static died(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 308
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 309
    if-nez v0, :cond_b

    .line 317
    :goto_a
    return-void

    .line 310
    :cond_b
    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->last:J

    .line 311
    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    .line 312
    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    .line 313
    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1a} :catch_1b

    goto :goto_a

    .line 314
    :catch_1b
    move-exception v0

    goto :goto_a
.end method

.method static drainHi()F
    .registers 4

    .prologue
    .line 44
    const-string v0, "reaver.drain_hi"

    const v1, 0x3d23d70a    # 0.04f

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static drainLo()F
    .registers 4

    .prologue
    .line 43
    const-string v0, "reaver.drain_lo"

    const v1, 0x3ca3d70a    # 0.02f

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static drainStep(FFFFJ)F
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 70
    mul-float v1, p3, p1

    sub-float v1, p0, v1

    .line 71
    cmpg-float v2, v1, v0

    if-lez v2, :cond_f

    const-wide/16 v2, 0x0

    cmp-long v2, p4, v2

    if-gtz v2, :cond_10

    .line 72
    :cond_f
    :goto_f
    return v0

    :cond_10
    mul-float v0, p1, p2

    long-to-float v2, p4

    mul-float/2addr v0, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_f
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 4

    .prologue
    .line 636
    if-nez p1, :cond_3

    .line 643
    :cond_2
    :goto_2
    return-void

    .line 637
    :cond_3
    :try_start_3
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModReaver;->strip(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 638
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 639
    if-eqz v0, :cond_2

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    invoke-static {p0, v0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->veins(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;Lfr/testudo/spacecorsair/display/Drawable;F)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_1d} :catch_1e

    goto :goto_2

    .line 640
    :catch_1e
    move-exception v0

    goto :goto_2
.end method

.method static drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 3

    .prologue
    .line 624
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 625
    if-eqz v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 631
    :cond_10
    :goto_10
    return-void

    .line 626
    :cond_11
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 627
    if-eqz v1, :cond_10

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->aura(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;F)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e} :catch_1f

    goto :goto_10

    .line 628
    :catch_1f
    move-exception v0

    goto :goto_10
.end method

.method static enemyMult()F
    .registers 4

    .prologue
    .line 49
    const-string v0, "reaver.enemy_mult"

    const v1, 0x3ea8f5c3    # 0.33f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static fired(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 293
    if-nez p0, :cond_4

    .line 303
    :cond_3
    :goto_3
    return-void

    :cond_4
    move v2, v1

    .line 294
    :goto_5
    :try_start_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 295
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 296
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v3, :cond_17

    .line 294
    :cond_13
    :goto_13
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_5

    .line 297
    :cond_17
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 298
    if-eqz v3, :cond_13

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_13

    instance-of v0, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_34

    const/4 v0, 0x1

    :goto_2e
    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->touch(Lfr/testudo/spacecorsair/business/Element;Z)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_31} :catch_32

    goto :goto_13

    .line 300
    :catch_32
    move-exception v0

    goto :goto_3

    :cond_34
    move v0, v1

    .line 298
    goto :goto_2e
.end method

.method static floor()F
    .registers 4

    .prologue
    .line 47
    const-string v0, "reaver.floor"

    const v1, 0x3eb33333    # 0.35f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static heal(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 4

    .prologue
    .line 280
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_a

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-virtual {p0, p1}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->addLife(F)V

    .line 283
    :goto_9
    return-void

    .line 281
    :cond_a
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 282
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->bar(Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_9
.end method

.method static healCap()F
    .registers 4

    .prologue
    .line 48
    const-string v0, "reaver.heal_cap"

    const v1, 0x3d4ccccd    # 0.05f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static healFor(FFFFF)F
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 77
    cmpg-float v1, p0, v0

    if-lez v1, :cond_9

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_a

    .line 78
    :cond_9
    :goto_9
    return v0

    :cond_a
    mul-float v1, p0, p1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v2, p4, p3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_9
.end method

.method static inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z
    .registers 5

    .prologue
    .line 139
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->last:J

    sub-long/2addr v0, v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->combatMs()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method static isReaver(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 149
    if-eqz p0, :cond_8

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v2, :cond_a

    :cond_8
    move v0, v1

    .line 152
    :cond_9
    :goto_9
    return v0

    .line 150
    :cond_a
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_24

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v2, :cond_22

    const-string v2, "reaver"

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    :cond_22
    move v0, v1

    goto :goto_9

    .line 151
    :cond_24
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_3d

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModReaver;->guestReaver:Z

    if-eqz v2, :cond_3b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModReaver;->guestAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-ltz v2, :cond_9

    :cond_3b
    move v0, v1

    goto :goto_9

    .line 152
    :cond_3d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->npcReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    goto :goto_9
.end method

.method private static lan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 12

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    .line 389
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_19

    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    cmpl-float v0, v0, v10

    if-gez v0, :cond_15

    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    cmpl-float v0, v0, v10

    if-lez v0, :cond_18

    :cond_15
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->lanReset()V

    .line 418
    :cond_18
    :goto_18
    return-void

    .line 390
    :cond_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 391
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_b2

    .line 392
    if-nez p0, :cond_a2

    const/4 v0, 0x0

    .line 393
    :goto_25
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    .line 394
    if-eqz v4, :cond_ac

    if-eqz v0, :cond_ac

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonus(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v0

    add-float/2addr v0, v1

    .line 395
    :goto_32
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModReaver;->multSendAt:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0x7d0

    cmp-long v1, v6, v8

    if-gez v1, :cond_55

    sget v1, Lfr/testudo/spacecorsair/mod/ModReaver;->multSent:F

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v6, 0x3ba3d70a    # 0.005f

    cmpl-float v1, v1, v6

    if-lez v1, :cond_5c

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModReaver;->multSendAt:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0xfa

    cmp-long v1, v6, v8

    if-ltz v1, :cond_5c

    .line 396
    :cond_55
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->multSendAt:J

    .line 397
    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->multSent:F

    .line 398
    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModLan;->sendReaver(ZF)V

    .line 400
    :cond_5c
    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->inDealt:F

    .line 401
    cmpl-float v1, v0, v10

    if-ltz v1, :cond_18

    .line 402
    sget v1, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    cmpg-float v1, v1, v10

    if-ltz v1, :cond_6e

    sget v1, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    cmpg-float v1, v0, v1

    if-gez v1, :cond_70

    :cond_6e
    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    .line 403
    :cond_70
    sget v1, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    sub-float v2, v0, v1

    .line 404
    cmpl-float v1, v2, v10

    if-lez v1, :cond_ae

    if-eqz p0, :cond_ae

    if-eqz v4, :cond_ae

    .line 405
    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    .line 406
    invoke-static {p0, v5}, Lfr/testudo/spacecorsair/mod/ModReaver;->touch(Lfr/testudo/spacecorsair/business/Element;Z)V

    .line 407
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 408
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    .line 409
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    add-float/2addr v0, v2

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    .line 410
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModReaver;->steal(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;FFFZ)V

    goto/16 :goto_18

    .line 392
    :cond_a2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    goto/16 :goto_25

    :cond_ac
    move v0, v1

    .line 394
    goto :goto_32

    .line 411
    :cond_ae
    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    goto/16 :goto_18

    .line 413
    :cond_b2
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-ne v0, v6, :cond_18

    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModReaver;->guestSent:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_18

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestSendAt:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0xc8

    cmp-long v0, v0, v4

    if-ltz v0, :cond_18

    .line 414
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->guestSendAt:J

    .line 415
    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestSent:F

    .line 416
    sget v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    invoke-static {v6, v0}, Lfr/testudo/spacecorsair/mod/ModLan;->sendReaver(ZF)V

    goto/16 :goto_18
.end method

.method static lanIn(ZZF)V
    .registers 5

    .prologue
    .line 330
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 333
    :cond_c
    :goto_c
    return-void

    .line 331
    :cond_d
    if-eqz p0, :cond_1a

    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModReaver;->guestReaver:Z

    sput p2, Lfr/testudo/spacecorsair/mod/ModReaver;->guestMult:F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestAt:J

    goto :goto_c

    .line 332
    :cond_1a
    sput p2, Lfr/testudo/spacecorsair/mod/ModReaver;->inDealt:F

    goto :goto_c
.end method

.method static lanReset()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    const/high16 v1, -0x40800000    # -1.0f

    .line 337
    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestDealt:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestSent:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->inDealt:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->seenDealt:F

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestReaver:Z

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModReaver;->guestMult:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModReaver;->multSent:F

    .line 338
    return-void
.end method

.method static lerp(FFF)F
    .registers 4

    .prologue
    .line 66
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method

.method private static log(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 13

    .prologue
    const/high16 v11, 0x42c80000    # 100.0f

    const/4 v3, 0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    .line 421
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 422
    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModReaver;->logNext:J

    cmp-long v2, v0, v8

    if-gez v2, :cond_10

    .line 460
    :cond_f
    :goto_f
    return-void

    .line 423
    :cond_10
    const-string v2, "corsair_reaver"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 424
    const-wide/16 v8, 0x3e8

    add-long/2addr v0, v8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModReaver;->logNext:J

    .line 425
    if-eqz v5, :cond_10f

    const-string v0, "god"

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10f

    move v0, v3

    :goto_26
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModReaver;->testGod:Z

    .line 426
    if-eqz v5, :cond_f

    if-eqz p0, :cond_f

    .line 429
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->caps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_36
    :goto_36
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_137

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 430
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    .line 431
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v2, :cond_36

    if-eqz v1, :cond_36

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v2, :cond_36

    const-string v2, "reaver"

    iget-object v8, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v8, v8, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 432
    const-string v2, "near"

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_79

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v8, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    const v8, 0x44898000    # 1100.0f

    invoke-virtual {v2, v7, v8}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 433
    :cond_79
    const-string v1, "aggro"

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_84

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->attackPlayerIfItNotTheCaseAlready()V

    .line 434
    :cond_84
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 435
    const-string v8, "CorsairMod"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "reaver flagship life="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v9, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "/"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v9, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " combat="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v1, :cond_112

    .line 436
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v2

    if-eqz v2, :cond_112

    move v2, v3

    :goto_c2
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " ramp="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-nez v1, :cond_114

    move v2, v4

    :goto_cf
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "% drained="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 437
    if-nez v1, :cond_11e

    move v2, v4

    :goto_dc
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " healed="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-nez v1, :cond_125

    move v2, v4

    :goto_e9
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " plates="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 438
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_12c

    move v0, v4

    :goto_fc
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 435
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    if-eqz v1, :cond_36

    iput v7, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    iput v7, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    goto/16 :goto_36

    :cond_10f
    move v0, v4

    .line 425
    goto/16 :goto_26

    :cond_112
    move v2, v4

    .line 436
    goto :goto_c2

    :cond_114
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v2

    mul-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_cf

    .line 437
    :cond_11e
    iget v2, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_dc

    :cond_125
    iget v2, v1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_e9

    .line 438
    :cond_12c
    sget-object v9, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->shed:I

    goto :goto_fc

    .line 441
    :cond_137
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 444
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    monitor-enter v2

    :try_start_142
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModReaver;->keys:[Lfr/testudo/spacecorsair/business/Element;

    invoke-interface {v1, v5}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lfr/testudo/spacecorsair/business/Element;

    monitor-exit v2
    :try_end_151
    .catchall {:try_start_142 .. :try_end_151} :catchall_167

    .line 445
    array-length v9, v1

    move v8, v4

    move v5, v4

    move v6, v4

    :goto_155
    if-ge v8, v9, :cond_17e

    aget-object v2, v1, v8

    .line 446
    if-nez v2, :cond_16a

    const/4 v2, 0x0

    .line 447
    :goto_15c
    if-eqz v2, :cond_29c

    iget-boolean v10, v2, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-nez v10, :cond_173

    move v2, v5

    .line 445
    :goto_163
    add-int/lit8 v8, v8, 0x1

    move v5, v2

    goto :goto_155

    .line 444
    :catchall_167
    move-exception v0

    :try_start_168
    monitor-exit v2
    :try_end_169
    .catchall {:try_start_168 .. :try_end_169} :catchall_167

    throw v0

    .line 446
    :cond_16a
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    goto :goto_15c

    .line 448
    :cond_173
    add-int/lit8 v6, v6, 0x1

    .line 449
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v2

    if-eqz v2, :cond_29c

    add-int/lit8 v2, v5, 0x1

    goto :goto_163

    .line 451
    :cond_17e
    const-string v2, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "reaver me="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " stage="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->stageOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " big="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " combat="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_264

    .line 452
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v8

    if-eqz v8, :cond_264

    :goto_1bd
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ramp="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_267

    move v1, v4

    :goto_1ca
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "% bonus="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 453
    if-nez v0, :cond_272

    move v1, v7

    :goto_1d7
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "% life="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 454
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " drained="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 455
    if-nez v0, :cond_283

    move v1, v4

    :goto_204
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " dealt="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_28b

    move v1, v4

    :goto_211
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " healed="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 456
    if-nez v0, :cond_292

    move v1, v4

    :goto_21e
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " hits="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_299

    move v1, v4

    :goto_22b
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " npcReavers="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " npcInCombat="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " plates="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lfr/testudo/spacecorsair/mod/ModReaver;->platesShed:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 451
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    if-eqz v0, :cond_260

    iput v7, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    iput v7, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    iput v7, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    .line 459
    :cond_260
    sput v4, Lfr/testudo/spacecorsair/mod/ModReaver;->platesShed:I

    goto/16 :goto_f

    :cond_264
    move v3, v4

    .line 452
    goto/16 :goto_1bd

    :cond_267
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v1

    mul-float/2addr v1, v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto/16 :goto_1ca

    .line 453
    :cond_272
    const/high16 v1, 0x447a0000    # 1000.0f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonus(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v8

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v8, 0x41200000    # 10.0f

    div-float/2addr v1, v8

    goto/16 :goto_1d7

    .line 455
    :cond_283
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto/16 :goto_204

    :cond_28b
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->dealtAcc:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_211

    .line 456
    :cond_292
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_21e

    :cond_299
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->hits:I

    goto :goto_22b

    :cond_29c
    move v2, v5

    goto/16 :goto_163
.end method

.method private static mist(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;FF)V
    .registers 28

    .prologue
    .line 526
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    move-object/from16 v0, p1

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->nextMist:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_11

    .line 547
    :cond_10
    :goto_10
    return-void

    .line 527
    :cond_11
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    const-wide/16 v4, 0x8c

    add-long/2addr v2, v4

    move-object/from16 v0, p1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->nextMist:J

    .line 528
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v20, v2, p2

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v21, v2, p3

    .line 529
    mul-float v2, v20, v20

    mul-float v3, v21, v21

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v3, v2

    .line 530
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v3, v2

    if-ltz v2, :cond_10

    .line 531
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 532
    if-nez v2, :cond_cc

    const/high16 v2, 0x43960000    # 300.0f

    move/from16 v16, v2

    .line 533
    :goto_45
    const v2, 0x3eb33333    # 0.35f

    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x45160000    # 2400.0f

    div-float/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v22

    .line 534
    const-string v2, "fx_reaver_mist_puff"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_da

    const/4 v2, 0x1

    move/from16 v17, v2

    :goto_61
    const-string v2, "fx_armour_chip_01"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_de

    const/4 v2, 0x1

    move/from16 v18, v2

    .line 535
    :goto_6c
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v23, v2, 0x2

    .line 536
    const/4 v2, 0x0

    move/from16 v19, v2

    :goto_79
    move/from16 v0, v19

    move/from16 v1, v23

    if-ge v0, v1, :cond_108

    .line 537
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v2, v4

    double-to-float v2, v2

    mul-float v2, v2, v16

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-float v3, v4

    mul-float v3, v3, v16

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v3, v4

    .line 538
    add-float v2, v2, v20

    div-float v5, v2, v22

    add-float v2, v21, v3

    div-float v6, v2, v22

    .line 539
    if-eqz v17, :cond_e2

    const-string v2, "fx_reaver_mist_puff"

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float v7, v22, v3

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v8, v16, v3

    const v3, 0x3de147ae    # 0.11f

    mul-float v9, v16, v3

    const v10, 0x3f59999a    # 0.85f

    const v11, 0x3d4ccccd    # 0.05f

    const v12, 0x3d23d70a    # 0.04f

    const/high16 v13, 0x3f400000    # 0.75f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 536
    :goto_c7
    add-int/lit8 v2, v19, 0x1

    move/from16 v19, v2

    goto :goto_79

    .line 532
    :cond_cc
    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_45

    .line 534
    :cond_da
    const/4 v2, 0x0

    move/from16 v17, v2

    goto :goto_61

    :cond_de
    const/4 v2, 0x0

    move/from16 v18, v2

    goto :goto_6c

    .line 540
    :cond_e2
    const-string v2, "fx_glow"

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float v7, v22, v3

    const v3, 0x3d23d70a    # 0.04f

    mul-float v8, v16, v3

    const v3, 0x3da3d70a    # 0.08f

    mul-float v9, v16, v3

    const v10, 0x3f666666    # 0.9f

    const v11, 0x3da3d70a    # 0.08f

    const v12, 0x3d4ccccd    # 0.05f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto :goto_c7

    .line 542
    :cond_108
    if-eqz v18, :cond_10

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fe999999999999aL    # 0.8

    cmpg-double v2, v2, v4

    if-gez v2, :cond_10

    .line 543
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4038000000000000L    # 24.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x1

    .line 544
    div-float v3, v20, v22

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-float v4, v4

    const/high16 v5, 0x43480000    # 200.0f

    mul-float/2addr v4, v5

    add-float v5, v3, v4

    div-float v3, v21, v22

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v6, v8

    double-to-float v4, v6

    const/high16 v6, 0x43480000    # 200.0f

    mul-float/2addr v4, v6

    add-float v6, v3, v4

    .line 545
    const/16 v3, 0xa

    if-ge v2, v3, :cond_177

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fx_armour_chip_0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_156
    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float v7, v22, v3

    const v3, 0x3d0f5c29    # 0.035f

    mul-float v8, v16, v3

    const v3, 0x3ca3d70a    # 0.02f

    mul-float v9, v16, v3

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_10

    :cond_177
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fx_armour_chip_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_156
.end method

.method static npcReaver(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 13

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 156
    if-eqz p0, :cond_1e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_1e

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isParticule:Z

    if-nez v0, :cond_1e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_20

    :cond_1e
    move v0, v2

    .line 169
    :goto_1f
    return v0

    .line 157
    :cond_20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 158
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->npcCache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 159
    if-eqz v0, :cond_42

    aget-wide v8, v0, v1

    sub-long v8, v6, v8

    const-wide/16 v10, 0xbb8

    cmp-long v3, v8, v10

    if-gez v3, :cond_42

    aget-wide v6, v0, v2

    cmp-long v0, v6, v4

    if-eqz v0, :cond_40

    move v0, v1

    goto :goto_1f

    :cond_40
    move v0, v2

    goto :goto_1f

    .line 162
    :cond_42
    :try_start_42
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    .line 163
    if-eqz v0, :cond_70

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v3, :cond_6e

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v3, :cond_6e

    const-string v3, "reaver"

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_59} :catch_8b

    move-result v0

    if-eqz v0, :cond_6e

    move v0, v1

    .line 168
    :goto_5d
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->npcCache:Ljava/util/Map;

    const/4 v8, 0x2

    new-array v8, v8, [J

    if-eqz v0, :cond_66

    const-wide/16 v4, 0x1

    :cond_66
    aput-wide v4, v8, v2

    aput-wide v6, v8, v1

    invoke-interface {v3, p0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    :cond_6e
    move v0, v2

    .line 163
    goto :goto_5d

    .line 164
    :cond_70
    :try_start_70
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_8e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_8e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8e

    const-string v0, "reaver"

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_70 .. :try_end_89} :catch_8b

    move-result v0

    goto :goto_5d

    .line 165
    :catch_8b
    move-exception v0

    move v0, v2

    .line 166
    goto :goto_5d

    :cond_8e
    move v0, v2

    goto :goto_5d
.end method

.method static onHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;FF)V
    .registers 10

    .prologue
    const/4 v2, 0x0

    .line 230
    if-eqz p1, :cond_9

    if-eqz p0, :cond_9

    cmpg-float v1, p2, v2

    if-gtz v1, :cond_a

    .line 244
    :cond_9
    :goto_9
    return-void

    .line 231
    :cond_a
    :try_start_a
    iget-object v3, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 232
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    .line 233
    if-eqz v1, :cond_4b

    if-eq v3, p0, :cond_4b

    .line 235
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_64

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v1, v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-eqz v1, :cond_64

    const/4 v2, 0x0

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v1, v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 236
    :goto_2d
    const/4 v2, 0x0

    sub-float v4, p2, p3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 v4, 0x0

    iget v5, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v1, v4

    invoke-static {p3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float/2addr v1, v2

    .line 237
    iget-object v2, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, p0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->dealt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/engine/Vector2;)V

    .line 238
    iget-object v1, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->stripHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 240
    :cond_4b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_9

    instance-of v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v1, :cond_62

    const/4 v1, 0x1

    :goto_5c
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->touch(Lfr/testudo/spacecorsair/business/Element;Z)V
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_5f} :catch_60

    goto :goto_9

    .line 241
    :catch_60
    move-exception v1

    goto :goto_9

    .line 240
    :cond_62
    const/4 v1, 0x0

    goto :goto_5c

    :cond_64
    move v1, v2

    goto :goto_2d
.end method

.method static outgoing(Lfr/testudo/spacecorsair/business/projectiles/Projectile;F)F
    .registers 5

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 201
    if-eqz p0, :cond_9

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_a

    .line 213
    :cond_9
    :goto_9
    return p1

    .line 202
    :cond_a
    :try_start_a
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 203
    if-eqz v0, :cond_9

    .line 204
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 205
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 206
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonusHi()F

    move-result v1

    add-float/2addr v1, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModReaver;->guestMult:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr p1, v0

    goto :goto_9

    .line 208
    :cond_2d
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 209
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 210
    if-eqz v0, :cond_9

    .line 211
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->bonus(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_40} :catch_44

    move-result v0

    add-float/2addr v0, v2

    mul-float/2addr p1, v0

    goto :goto_9

    .line 212
    :catch_44
    move-exception v0

    goto :goto_9
.end method

.method static over(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 4

    .prologue
    .line 660
    :try_start_0
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 661
    if-nez v1, :cond_7

    .line 668
    :cond_6
    :goto_6
    return-void

    .line 662
    :cond_7
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->strip(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 663
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 664
    if-eqz v0, :cond_6

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-eqz v2, :cond_6

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    invoke-static {p0, v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->veins(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;Lfr/testudo/spacecorsair/display/Drawable;F)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_6

    .line 665
    :catch_20
    move-exception v0

    goto :goto_6
.end method

.method static ramp(JJ)F
    .registers 8

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 63
    const-wide/16 v2, 0x0

    cmp-long v1, p2, v2

    if-gtz v1, :cond_9

    :goto_8
    return v0

    :cond_9
    const/4 v1, 0x0

    long-to-float v2, p0

    long-to-float v3, p2

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_8
.end method

.method static rampMs()J
    .registers 5

    .prologue
    .line 42
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "reaver.ramp_s"

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F
    .registers 5

    .prologue
    .line 143
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampMs()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModReaver;->ramp(JJ)F

    move-result v0

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static refill(FFFJ)F
    .registers 8

    .prologue
    .line 83
    mul-float v0, p1, p2

    .line 84
    long-to-float v1, p3

    mul-float/2addr v1, v0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    add-float/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private static shed(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModReaver$Strip;)V
    .registers 31

    .prologue
    .line 497
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v4

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 498
    const/4 v6, 0x0

    const/4 v7, 0x3

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->cls(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v18

    .line 499
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p2

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->u:F

    mul-float/2addr v4, v8

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v8

    move-object/from16 v0, p2

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->v:F

    mul-float/2addr v5, v8

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v7, v4, v5, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 500
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v19, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v20, v0

    .line 501
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v6, v19, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v5, v20, v4

    .line 502
    mul-float v4, v6, v6

    mul-float v7, v5, v5

    add-float/2addr v4, v7

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v4, v8

    .line 503
    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v7, v4, v7

    if-gez v7, :cond_6b

    const/4 v6, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    .line 504
    :cond_6b
    div-float v21, v6, v4

    div-float v22, v5, v4

    .line 505
    const-string v4, "fx_hull_plate_1"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    if-eqz v4, :cond_130

    const/4 v4, 0x1

    .line 506
    :goto_78
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModReaver;->PIECES:[I

    aget v23, v5, v18

    .line 507
    if-nez v18, :cond_133

    const v5, 0x3e6147ae    # 0.22f

    :goto_81
    mul-float v24, v17, v5

    .line 508
    const/4 v5, 0x0

    move/from16 v16, v5

    :goto_86
    move/from16 v0, v16

    move/from16 v1, v23

    if-ge v0, v1, :cond_15f

    .line 509
    move/from16 v0, v22

    float-to-double v6, v0

    move/from16 v0, v21

    float-to-double v8, v0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v8, v10

    const-wide v10, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    .line 510
    const/high16 v5, 0x3e800000    # 0.25f

    const v8, 0x3eb33333    # 0.35f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    mul-float v5, v5, v17

    .line 511
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v8, v10

    double-to-float v8, v8

    mul-float v8, v8, v24

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v9

    add-float v9, v19, v8

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v10, v12

    double-to-float v8, v10

    mul-float v8, v8, v24

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v10

    add-float v10, v20, v8

    .line 512
    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v11, 0x42c80000    # 100.0f

    mul-float/2addr v8, v11

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v11, v12

    mul-float/2addr v11, v5

    add-float v14, v8, v11

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v11, 0x42c80000    # 100.0f

    mul-float/2addr v8, v11

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float v15, v8, v5

    .line 513
    const v5, 0x3f333333    # 0.7f

    const v6, 0x3f19999a    # 0.6f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    double-to-float v7, v12

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float v11, v24, v5

    .line 514
    if-eqz v4, :cond_14c

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fx_hull_plate_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v12, 0x4010000000000000L    # 4.0

    mul-double/2addr v6, v12

    double-to-int v6, v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-wide/16 v12, 0xa28

    invoke-static/range {v5 .. v15}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    .line 508
    :goto_12a
    add-int/lit8 v5, v16, 0x1

    move/from16 v16, v5

    goto/16 :goto_86

    .line 505
    :cond_130
    const/4 v4, 0x0

    goto/16 :goto_78

    .line 507
    :cond_133
    const/4 v5, 0x1

    move/from16 v0, v18

    if-ne v0, v5, :cond_13d

    const v5, 0x3e23d70a    # 0.16f

    goto/16 :goto_81

    :cond_13d
    const/4 v5, 0x2

    move/from16 v0, v18

    if-ne v0, v5, :cond_147

    const v5, 0x3df5c28f    # 0.12f

    goto/16 :goto_81

    :cond_147
    const v5, 0x3da3d70a    # 0.08f

    goto/16 :goto_81

    .line 515
    :cond_14c
    const-string v5, "debris_sheet"

    const/4 v6, 0x4

    const/4 v7, 0x4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    const-wide/high16 v26, 0x4030000000000000L    # 16.0

    mul-double v12, v12, v26

    double-to-int v8, v12

    const-wide/16 v12, 0xa28

    invoke-static/range {v5 .. v15}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    goto :goto_12a

    .line 517
    :cond_15f
    const-string v4, "fx_sparks_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v7, 0x3f99999a    # 1.2f

    mul-float v9, v24, v7

    const-wide/16 v10, 0x1a4

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f333333    # 0.7f

    const v14, 0x3ecccccd    # 0.4f

    const/4 v15, 0x1

    move/from16 v7, v19

    move/from16 v8, v20

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 518
    const/4 v4, 0x1

    move/from16 v0, v18

    if-lt v0, v4, :cond_189

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModScars;->plateMark(Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 519
    :cond_189
    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->shed:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p2

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->shed:I

    .line 520
    sget v4, Lfr/testudo/spacecorsair/mod/ModReaver;->platesShed:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Lfr/testudo/spacecorsair/mod/ModReaver;->platesShed:I

    .line 521
    return-void
.end method

.method static skillText()Ljava/lang/String;
    .registers 1

    .prologue
    .line 57
    const-string v0, "<b>Blood drain</b> (Reaver passive): in combat the hull bleeds 2% a second, rising to 4% over 10 s (never below 35%), and damage rises from +5% to +25% with it. Lifesteal heals 15 / 20 / 25 / 30 / 35% of the damage you deal (by refit stage), at most 5% of the hull a second. 3.5 s out of combat resets it."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static slice(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 4

    .prologue
    .line 249
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_12

    :try_start_5
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_12

    if-eq p0, p1, :cond_12

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, p1, p2, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->dealt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/engine/Vector2;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_12} :catch_13

    .line 253
    :cond_12
    :goto_12
    return-void

    .line 250
    :catch_13
    move-exception v0

    goto :goto_12
.end method

.method private static st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModReaver$St;
    .registers 4

    .prologue
    .line 133
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 134
    if-nez v0, :cond_16

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModReaver$St;-><init>()V

    iput-boolean p1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    :cond_16
    return-object v0
.end method

.method private static stageOf(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 174
    :try_start_1
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 178
    :goto_16
    return v0

    .line 175
    :cond_17
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x5

    goto :goto_16

    .line 176
    :cond_1f
    const/4 v1, 0x1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_27} :catch_29

    move-result v0

    goto :goto_16

    .line 177
    :catch_29
    move-exception v1

    goto :goto_16
.end method

.method static steal(I)F
    .registers 5

    .prologue
    .line 51
    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reaver.steal_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->STEAL:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static steal(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;FFFZ)V
    .registers 11

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 266
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v4

    if-lez v0, :cond_f

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_10

    .line 277
    :cond_f
    :goto_f
    return-void

    .line 267
    :cond_10
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->healCap()F

    move-result v2

    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-eqz v0, :cond_67

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->enemyMult()F

    move-result v0

    :goto_1c
    mul-float/2addr v0, v2

    .line 268
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_28

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v0, v2

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    .line 269
    :cond_28
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->stageOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->steal(I)F

    move-result v0

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-eqz v2, :cond_38

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->enemyMult()F

    move-result v1

    :cond_38
    mul-float/2addr v0, v1

    .line 270
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {p2, v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModReaver;->healFor(FFFFF)F

    move-result v1

    .line 271
    cmpl-float v2, v1, v4

    if-lez v2, :cond_54

    .line 272
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    sub-float/2addr v2, v1

    iput v2, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    .line 273
    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->heal(Lfr/testudo/spacecorsair/business/Element;F)V

    .line 274
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    add-float/2addr v1, v2

    iput v1, p1, Lfr/testudo/spacecorsair/mod/ModReaver$St;->healAcc:F

    .line 276
    :cond_54
    if-eqz p5, :cond_f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0, p1, p3, p4}, Lfr/testudo/spacecorsair/mod/ModReaver;->mist(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;FF)V

    invoke-static {p0, p3, p4}, Lfr/testudo/spacecorsair/mod/ModFactionFx;->drain(Lfr/testudo/spacecorsair/business/Element;FF)V

    goto :goto_f

    :cond_67
    move v0, v1

    .line 267
    goto :goto_1c
.end method

.method static strip(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 483
    :try_start_1
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;

    .line 484
    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpg-float v1, v1, v2

    if-lez v1, :cond_19

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1a

    .line 494
    :cond_19
    :goto_19
    return-void

    .line 485
    :cond_1a
    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v1, v2

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->band(F)I

    move-result v1

    .line 486
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->done:I

    if-ge v1, v2, :cond_2c

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->done:I

    goto :goto_19

    .line 491
    :catch_2a
    move-exception v0

    goto :goto_19

    .line 487
    :cond_2c
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->done:I

    if-eq v1, v2, :cond_19

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->at:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-gtz v2, :cond_19

    .line 488
    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->done:I

    .line 489
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v1

    if-eqz v1, :cond_19

    .line 490
    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->shed(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Lfr/testudo/spacecorsair/mod/ModReaver$Strip;)V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_46} :catch_2a

    goto :goto_19
.end method

.method private static stripHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 11

    .prologue
    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v7, -0x41000000    # -0.5f

    .line 467
    if-eqz p1, :cond_19

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_13

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v0, :cond_13

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_19

    :cond_13
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 478
    :cond_19
    :goto_19
    return-void

    .line 468
    :cond_1a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 469
    if-eqz v0, :cond_19

    .line 470
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    .line 471
    cmpg-float v0, v1, v3

    if-lez v0, :cond_19

    cmpg-float v0, v2, v3

    if-lez v0, :cond_19

    .line 472
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;

    .line 473
    if-nez v0, :cond_44

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;-><init>()V

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->strips:Ljava/util/Map;

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    :cond_44
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    iget v5, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 475
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float v1, v3, v1

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->u:F

    .line 476
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float/2addr v1, v2

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->v:F

    .line 477
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->at:J

    goto :goto_19
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 24

    .prologue
    .line 346
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-gtz v2, :cond_7

    .line 385
    :goto_6
    return-void

    .line 347
    :cond_7
    const-wide/16 v2, 0xfa

    cmp-long v2, p1, v2

    if-lez v2, :cond_181

    const-wide/16 v6, 0xfa

    .line 348
    :goto_f
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    add-long/2addr v2, v6

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    .line 350
    :try_start_14
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModReaver;->testGod:Z

    if-eqz v2, :cond_3f

    if-eqz p0, :cond_3f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const v3, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_3f

    const v2, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 351
    :cond_3f
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->lan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 353
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    monitor-enter v3
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_45} :catch_7c

    :try_start_45
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModReaver;->keys:[Lfr/testudo/spacecorsair/business/Element;

    invoke-interface {v2, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, [Lfr/testudo/spacecorsair/business/Element;

    move-object v8, v0

    monitor-exit v3
    :try_end_56
    .catchall {:try_start_45 .. :try_end_56} :catchall_79

    .line 354
    :try_start_56
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->combatMs()J

    move-result-wide v12

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampMs()J

    move-result-wide v14

    .line 355
    array-length v11, v8

    const/4 v2, 0x0

    move v10, v2

    :goto_61
    if-ge v10, v11, :cond_17c

    aget-object v16, v8, v10

    .line 356
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    move-object/from16 v0, v16

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    move-object v9, v0
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_56 .. :try_end_71} :catch_7c

    .line 357
    if-eqz v16, :cond_75

    if-nez v9, :cond_7e

    .line 355
    :cond_75
    :goto_75
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_61

    .line 353
    :catchall_79
    move-exception v2

    :try_start_7a
    monitor-exit v3
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_79

    :try_start_7b
    throw v2

    .line 382
    :catch_7c
    move-exception v2

    goto :goto_6

    .line 358
    :cond_7e
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iget-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->last:J

    sub-long/2addr v2, v4

    cmp-long v2, v2, v12

    if-gtz v2, :cond_b0

    const/4 v2, 0x1

    move v3, v2

    .line 359
    :goto_89
    move-object/from16 v0, v16

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_a4

    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-lez v2, :cond_a4

    move-object/from16 v0, v16

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_b3

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    if-eq v0, v1, :cond_b3

    :cond_a4
    const-wide/16 v2, 0x0

    iput-wide v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    const-wide/16 v2, -0x1

    iput-wide v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    const/4 v2, 0x0

    iput v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    goto :goto_75

    .line 358
    :cond_b0
    const/4 v2, 0x0

    move v3, v2

    goto :goto_89

    .line 360
    :cond_b3
    if-eqz v3, :cond_167

    .line 361
    iget-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    add-long/2addr v4, v6

    iput-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    .line 362
    iget-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    const-wide/16 v18, 0x0

    cmp-long v2, v4, v18

    if-gez v2, :cond_d2

    iget-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    invoke-static {v4, v5, v14, v15}, Lfr/testudo/spacecorsair/mod/ModReaver;->ramp(JJ)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_d2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iput-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    .line 367
    :cond_d2
    :goto_d2
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    iget v0, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    move/from16 v17, v0

    if-eqz v3, :cond_171

    const v2, 0x3fcccccd    # 1.6f

    :goto_de
    long-to-float v0, v6

    move/from16 v18, v0

    mul-float v2, v2, v18

    const/high16 v18, 0x447a0000    # 1000.0f

    div-float v2, v2, v18

    add-float v2, v2, v17

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    .line 368
    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-lez v2, :cond_11f

    .line 369
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->healCap()F

    move-result v4

    iget-boolean v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-eqz v2, :cond_176

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->enemyMult()F

    move-result v2

    :goto_108
    mul-float/2addr v4, v2

    .line 370
    iget v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    const/4 v5, 0x0

    cmpg-float v2, v2, v5

    if-gez v2, :cond_179

    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v2, v4

    :goto_115
    move-object/from16 v0, v16

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v2, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModReaver;->refill(FFFJ)F

    move-result v2

    iput v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    .line 372
    :cond_11f
    if-eqz v3, :cond_75

    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_75

    .line 373
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->drainLo()F

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->drainHi()F

    move-result v3

    iget-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    invoke-static {v4, v5, v14, v15}, Lfr/testudo/spacecorsair/mod/ModReaver;->ramp(JJ)F

    move-result v4

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModReaver;->lerp(FFF)F

    move-result v4

    .line 374
    move-object/from16 v0, v16

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    move-object/from16 v0, v16

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModReaver;->floor()F

    move-result v5

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModReaver;->drainStep(FFFFJ)F

    move-result v2

    .line 375
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_75

    .line 376
    move-object/from16 v0, v16

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sub-float/2addr v3, v2

    move-object/from16 v0, v16

    iput v3, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 377
    move-object/from16 v0, v16

    instance-of v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v3, :cond_160

    invoke-static/range {v16 .. v16}, Lfr/testudo/spacecorsair/mod/ModReaver;->bar(Lfr/testudo/spacecorsair/business/Element;)V

    .line 378
    :cond_160
    iget v3, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    add-float/2addr v2, v3

    iput v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->drainAcc:F

    goto/16 :goto_75

    .line 364
    :cond_167
    const-wide/16 v4, 0x0

    iput-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    .line 365
    const-wide/16 v4, -0x1

    iput-wide v4, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    goto/16 :goto_d2

    .line 367
    :cond_171
    const v2, -0x404ccccd    # -1.4f

    goto/16 :goto_de

    .line 369
    :cond_176
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_108

    .line 370
    :cond_179
    iget v2, v9, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    goto :goto_115

    .line 381
    :cond_17c
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->log(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_17f
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_17f} :catch_7c

    goto/16 :goto_6

    :cond_181
    move-wide/from16 v6, p1

    goto/16 :goto_f
.end method

.method private static touch(Lfr/testudo/spacecorsair/business/Element;Z)V
    .registers 6

    .prologue
    .line 192
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModReaver;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModReaver$St;

    move-result-object v0

    .line 193
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->inCombat(Lfr/testudo/spacecorsair/mod/ModReaver$St;)Z

    move-result v1

    if-nez v1, :cond_12

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->combat:J

    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    .line 194
    :cond_12
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->last:J

    .line 195
    return-void
.end method

.method static under(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    .line 648
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModReaver;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;

    .line 649
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->npc:Z

    if-nez v1, :cond_f

    .line 655
    :cond_e
    :goto_e
    return-void

    .line 650
    :cond_f
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 651
    if-eqz v1, :cond_e

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModReaver;->aura(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;F)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1c} :catch_1d

    goto :goto_e

    .line 652
    :catch_1d
    move-exception v0

    goto :goto_e
.end method

.method private static veins(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModReaver$St;Lfr/testudo/spacecorsair/display/Drawable;F)V
    .registers 23

    .prologue
    .line 601
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-lez v2, :cond_13

    if-eqz p2, :cond_13

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 619
    :cond_13
    :goto_13
    return-void

    .line 602
    :cond_14
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModReaver;->rampOf(Lfr/testudo/spacecorsair/mod/ModReaver$St;)F

    move-result v2

    .line 603
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModReaver;->clock:J

    invoke-static {v4, v5, v2}, Lfr/testudo/spacecorsair/mod/ModReaver;->beat(JF)F

    move-result v14

    .line 604
    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->vis:F

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    mul-float/2addr v2, v3

    const v3, 0x3f0ccccd    # 0.55f

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v14

    add-float/2addr v3, v4

    mul-float v11, v2, v3

    .line 605
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v2

    .line 606
    if-eqz v2, :cond_8c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_glow_l"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    if-eqz v3, :cond_8c

    .line 607
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_glow_l"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3dcccccd    # 0.1f

    const v10, 0x3d8f5c29    # 0.07f

    const/4 v12, 0x1

    move/from16 v5, p3

    move/from16 v6, p3

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_13

    .line 610
    :cond_8c
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModScars;->anchors(Lfr/testudo/spacecorsair/display/Texture;)[F

    move-result-object v15

    .line 611
    if-eqz v15, :cond_13

    .line 612
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v16

    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v17

    .line 613
    array-length v2, v15

    div-int/lit8 v2, v2, 0x2

    const/4 v3, 0x7

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v18

    .line 614
    const/4 v2, 0x0

    move v13, v2

    :goto_a8
    move/from16 v0, v18

    if-ge v13, v0, :cond_13

    .line 615
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-int/lit8 v4, v13, 0x2

    aget v4, v15, v4

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    mul-float v4, v4, v16

    mul-int/lit8 v5, v13, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v5, v15, v5

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v5, v6

    mul-float v5, v5, v17

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 616
    const v2, 0x3db851ec    # 0.09f

    mul-float v2, v2, p3

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v14

    add-float/2addr v3, v4

    mul-float v5, v2, v3

    .line 617
    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModReaver;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3da3d70a    # 0.08f

    const v10, 0x3d75c28f    # 0.06f

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 614
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_a8
.end method

.method static violence(JJF)F
    .registers 13

    .prologue
    const-wide/16 v6, 0xdac

    const/high16 v1, 0x3f800000    # 1.0f

    const v4, 0x3f28f5c3    # 0.66f

    const/4 v0, 0x0

    .line 565
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-gez v2, :cond_1d

    cmpl-float v1, p4, v4

    if-lez v1, :cond_1c

    sub-float v0, p4, v4

    const v1, 0x3eae147b    # 0.34f

    div-float/2addr v0, v1

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    .line 568
    :cond_1c
    :goto_1c
    return v0

    .line 566
    :cond_1d
    sub-long v2, p0, p2

    .line 567
    cmp-long v4, v2, v6

    if-gtz v4, :cond_25

    move v0, v1

    goto :goto_1c

    .line 568
    :cond_25
    sub-long/2addr v2, v6

    long-to-float v2, v2

    const/high16 v3, 0x44480000    # 800.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_1c
.end method

.method static wasHit(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 2

    .prologue
    .line 322
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->isReaver(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModReaver;->touch(Lfr/testudo/spacecorsair/business/Element;Z)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_a} :catch_b

    .line 326
    :cond_a
    :goto_a
    return-void

    .line 323
    :catch_b
    move-exception v0

    goto :goto_a
.end method

.method static weights(F)[F
    .registers 6

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    .line 551
    div-float v0, p0, v2

    sub-float v0, v4, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 552
    sub-float v1, p0, v2

    div-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 553
    const/4 v2, 0x3

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v3, 0x1

    sub-float v0, v4, v0

    sub-float/2addr v0, v1

    aput v0, v2, v3

    const/4 v0, 0x2

    aput v1, v2, v0

    return-object v2
.end method
