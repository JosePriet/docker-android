.class public final Lfr/testudo/spacecorsair/mod/ModDimension;
.super Ljava/lang/Object;
.source "ModDimension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModDimension$St;
    }
.end annotation


# static fields
.field static final B:F = 1.0f

.field static final BROOD_AT:F = 0.5f

.field static final BROOD_REGEN:F = 0.5f

.field static final COMBAT_S:F = 3.5f

.field static final CUT_PCT:F = 0.05f

.field static final CUT_S:F = 1.0f

.field static final DMG:F = 0.3f

.field static final DUR_S:F = 15.0f

.field static final FILL_S:F = 40.0f

.field static final G:F = 0.32f

.field static final HIT_ADD:F = 0.01f

.field static final HIT_GAP_MS:J = 0x64L

.field static final INVERT:Z = true

.field static final R:F = 0.62f

.field static final SHIELD:F = 0.75f

.field static final SPEED:F = 0.35f

.field static final TAKEN:F = 0.35f

.field static final TRAIL_N:I = 0x5

.field static final TRAIL_STEP_MS:J = 0x46L

.field static volatile clock:J

.field static volatile guestAt:J

.field private static guestHitAt:J

.field private static guestHits:I

.field private static guestHitsSent:I

.field private static guestSendAt:J

.field static volatile guestShift:Z

.field private static inHits:I

.field private static final keys:[Lfr/testudo/spacecorsair/business/Element;

.field private static link:J

.field private static logNext:J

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

.field private static reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

.field private static reducedT:Lfr/testudo/spacecorsair/business/Element;

.field private static seenHits:I

.field static final state:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModDimension$St;",
            ">;"
        }
    .end annotation
.end field

.field private static stateSendAt:J

.field private static stateSent:Z

.field private static testForce:Z

.field private static testFull:Z

.field private static testGod:Z

.field private static tv:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 122
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    .line 123
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->npcCache:Ljava/util/Map;

    .line 133
    const-wide/high16 v0, -0x2000000000000000L    # -2.6815615859885194E154

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitAt:J

    .line 136
    const-wide/16 v0, -0x1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J

    .line 381
    const/4 v0, 0x0

    new-array v0, v0, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->keys:[Lfr/testudo/spacecorsair/business/Element;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static broodAt()F
    .registers 4

    .prologue
    .line 52
    const-string v0, "dimension.brood_at"

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static broodEnrage(FFF)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 87
    cmpl-float v0, p1, v1

    if-lez v0, :cond_11

    cmpl-float v0, p0, v1

    if-lez v0, :cond_11

    mul-float v0, p2, p1

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static broodRegen()F
    .registers 4

    .prologue
    .line 53
    const-string v0, "dimension.brood_regen"

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static combatMs()J
    .registers 5

    .prologue
    .line 47
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "dimension.combat_s"

    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static declared-synchronized creditHits(Lfr/testudo/spacecorsair/mod/ModDimension$St;)V
    .registers 5

    .prologue
    .line 375
    const-class v1, Lfr/testudo/spacecorsair/mod/ModDimension;

    monitor-enter v1

    :try_start_3
    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->inHits:I

    sget v2, Lfr/testudo/spacecorsair/mod/ModDimension;->seenHits:I

    sub-int/2addr v0, v2

    .line 376
    sget v2, Lfr/testudo/spacecorsair/mod/ModDimension;->inHits:I

    sput v2, Lfr/testudo/spacecorsair/mod/ModDimension;->seenHits:I

    .line 377
    if-lez v0, :cond_1e

    if-eqz p0, :cond_1e

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    add-int/2addr v2, v0

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hitsLog:I

    add-int/2addr v0, v2

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hitsLog:I

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_20

    .line 378
    :cond_1e
    monitor-exit v1

    return-void

    .line 375
    :catchall_20
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static cut(JFFFFJ)[J
    .registers 16

    .prologue
    const-wide/16 v4, 0x0

    const/4 v7, 0x0

    .line 73
    invoke-static {v7, p3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-float/2addr v0, p2

    .line 74
    mul-float v1, p5, p4

    .line 75
    cmpl-float v2, v1, v7

    if-lez v2, :cond_3b

    div-float v2, v0, v1

    const v3, 0x38d1b717    # 1.0E-4f

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-long v2, v2

    .line 76
    :goto_1a
    cmp-long v6, v2, v4

    if-lez v6, :cond_25

    long-to-float v6, v2

    mul-float/2addr v1, v6

    sub-float/2addr v0, v1

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 77
    :cond_25
    const/4 v1, 0x2

    new-array v1, v1, [J

    const/4 v6, 0x0

    mul-long/2addr v2, p6

    sub-long v2, p0, v2

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    aput-wide v2, v1, v6

    const/4 v2, 0x1

    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    int-to-long v4, v0

    aput-wide v4, v1, v2

    return-object v1

    :cond_3b
    move-wide v2, v4

    .line 75
    goto :goto_1a
.end method

.method static cutMs()J
    .registers 5

    .prologue
    .line 46
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "dimension.cut_s"

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static cutPct()F
    .registers 4

    .prologue
    .line 45
    const-string v0, "dimension.cut_pct"

    const v1, 0x3d4ccccd    # 0.05f

    const v2, 0x3ba3d70a    # 0.005f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static dh(Lfr/testudo/spacecorsair/display/Drawable;)F
    .registers 2

    .prologue
    .line 597
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    :goto_8
    return v0

    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_8

    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_8
.end method

.method static died(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 330
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 331
    if-nez v0, :cond_b

    .line 340
    :goto_a
    return-void

    .line 332
    :cond_b
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->end(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V

    .line 333
    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    .line 334
    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 335
    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    .line 336
    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1c} :catch_1d

    goto :goto_a

    .line 337
    :catch_1d
    move-exception v0

    goto :goto_a
.end method

.method static dmg()F
    .registers 4

    .prologue
    .line 50
    const-string v0, "dimension.dmg"

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static drawBelow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 25

    .prologue
    .line 601
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_3b

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    if-nez v2, :cond_3b

    .line 602
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v2, :cond_3a

    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-nez v2, :cond_28

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    const v3, 0x3f19999a    # 0.6f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_3a

    :cond_28
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v0, p1

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->mask(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v0, p1

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->shiftArt(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    .line 626
    :cond_3a
    :goto_3a
    return-void

    .line 605
    :cond_3b
    move-object/from16 v0, p2

    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v19, v0

    .line 606
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModDimension;->dw(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModDimension;->dh(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v21

    .line 607
    if-eqz v19, :cond_3a

    const/4 v2, 0x0

    cmpg-float v2, v21, v2

    if-lez v2, :cond_3a

    .line 608
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    .line 609
    move-object/from16 v0, p2

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v2, :cond_74

    check-cast p2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p2

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    move-object/from16 v0, p2

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    move-object/from16 v0, p2

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    move-object/from16 v0, p2

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    move/from16 v16, v0

    .line 610
    :cond_74
    move-object/from16 v0, p1

    move-object/from16 v1, v19

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->mask(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v18

    .line 611
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_eb

    const/4 v2, 0x3

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    move/from16 v17, v2

    .line 612
    :goto_8d
    const/4 v2, 0x1

    move/from16 v20, v2

    :goto_90
    move/from16 v0, v20

    move/from16 v1, v17

    if-gt v0, v1, :cond_f5

    .line 613
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    sub-int v2, v2, v20

    rem-int/lit8 v2, v2, 0x5

    add-int/lit8 v2, v2, 0x5

    rem-int/lit8 v7, v2, 0x5

    .line 614
    const v2, 0x3ed70a3d    # 0.42f

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, v20

    int-to-float v4, v0

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v4, v8

    const/high16 v8, 0x40a00000    # 5.0f

    div-float/2addr v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    const v3, 0x3e99999a    # 0.3f

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float v11, v2, v3

    .line 615
    if-nez v18, :cond_c4

    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 616
    :cond_c4
    if-eqz v18, :cond_f2

    move-object/from16 v2, v18

    :goto_c8
    move-object/from16 v0, p1

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tx:[F

    aget v3, v3, v7

    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ty:[F

    aget v4, v4, v7

    move-object/from16 v0, p1

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tr:[F

    aget v7, v8, v7

    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 612
    add-int/lit8 v2, v20, 0x1

    move/from16 v20, v2

    goto :goto_90

    .line 611
    :cond_eb
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    move/from16 v17, v2

    goto :goto_8d

    :cond_f2
    move-object/from16 v2, v19

    .line 616
    goto :goto_c8

    .line 618
    :cond_f5
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-lez v2, :cond_3a

    .line 619
    const v2, 0x3fb9999a    # 1.45f

    mul-float v5, v21, v2

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    long-to-float v2, v2

    const/high16 v3, 0x42700000    # 60.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float v7, v2, v3

    .line 620
    const-string v2, "fx_kretari_rift_ring"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_13c

    .line 621
    const-string v2, "fx_kretari_rift_ring"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const v6, 0x3f0ccccd    # 0.55f

    move-object/from16 v0, p1

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    mul-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_3a

    .line 623
    :cond_13c
    const-string v2, "fx_shock"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const v6, 0x3eb33333    # 0.35f

    move-object/from16 v0, p1

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    mul-float/2addr v11, v6

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 624
    const-string v2, "fx_glow"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v6, 0x3f8ccccd    # 1.1f

    mul-float v13, v5, v6

    const v6, 0x3f8ccccd    # 1.1f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const v5, 0x3e3851ec    # 0.18f

    move-object/from16 v0, p1

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    mul-float/2addr v11, v5

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_3a
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 6

    .prologue
    .line 701
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 702
    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 713
    :cond_12
    :goto_12
    return-void

    .line 703
    :cond_13
    sget-object v1, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_15} :catch_25

    .line 705
    const/4 v2, 0x1

    :try_start_16
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 706
    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    invoke-static {v0, p1, v2, v1, v3}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawShifted(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;FFF)V
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_27

    .line 708
    const/4 v0, 0x0

    :try_start_22
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto :goto_12

    .line 710
    :catch_25
    move-exception v0

    goto :goto_12

    .line 708
    :catchall_27
    move-exception v0

    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 709
    throw v0
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_2c} :catch_25
.end method

.method private static drawShifted(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;FFF)V
    .registers 39

    .prologue
    .line 658
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_c

    .line 684
    :cond_b
    :goto_b
    return-void

    .line 659
    :cond_c
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 660
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->dw(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v5

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->dh(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v6

    .line 661
    if-eqz v2, :cond_b

    const/4 v3, 0x0

    cmpg-float v3, v5, v3

    if-lez v3, :cond_b

    const/4 v3, 0x0

    cmpg-float v3, v6, v3

    if-lez v3, :cond_b

    .line 662
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    .line 663
    move-object/from16 v0, p1

    instance-of v3, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v3, :cond_44

    check-cast p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p1

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    move-object/from16 v0, p1

    iget v14, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    move-object/from16 v0, p1

    iget v15, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    move-object/from16 v0, p1

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    move/from16 v16, v0

    .line 664
    :cond_44
    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    move/from16 v32, v0

    .line 665
    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    long-to-double v8, v8

    const-wide v10, 0x4070400000000000L    # 260.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v4, v7

    add-float v33, v3, v4

    .line 666
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->mask(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v17

    .line 667
    if-nez v17, :cond_bb

    .line 668
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const v3, 0x3ee66666    # 0.45f

    mul-float v11, v3, v32

    const/4 v12, 0x0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p4

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 669
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 670
    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    const v4, 0x3dcccccd    # 0.1f

    mul-float v4, v4, v33

    add-float/2addr v3, v4

    mul-float v11, v3, v32

    const/4 v12, 0x1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p4

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 671
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->shiftArt(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    .line 672
    if-eqz v2, :cond_b

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p4

    move/from16 v11, v32

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto/16 :goto_b

    .line 676
    :cond_bb
    const/4 v3, 0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModFx;->blendNext:I

    .line 677
    const v3, 0x3f666666    # 0.9f

    mul-float v23, v3, v32

    const v3, 0x3f666666    # 0.9f

    mul-float v24, v3, v32

    const v3, 0x3f666666    # 0.9f

    mul-float v25, v3, v32

    const/high16 v26, 0x3f800000    # 1.0f

    const/16 v27, 0x0

    move/from16 v18, p2

    move/from16 v19, p3

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v22, p4

    move/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    move/from16 v31, v16

    invoke-static/range {v17 .. v31}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 679
    const/4 v3, 0x2

    sput v3, Lfr/testudo/spacecorsair/mod/ModFx;->blendNext:I

    .line 680
    const v3, 0x3ec28f5c    # 0.38f

    mul-float v23, v3, v32

    const v3, 0x3f2e147b    # 0.68f

    mul-float v24, v3, v32

    const/4 v3, 0x0

    mul-float v25, v3, v32

    const/high16 v26, 0x3f800000    # 1.0f

    const/16 v27, 0x0

    move/from16 v18, p2

    move/from16 v19, p3

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v22, p4

    move/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    move/from16 v31, v16

    invoke-static/range {v17 .. v31}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 681
    const v23, 0x3f1eb852    # 0.62f

    const v24, 0x3ea3d70a    # 0.32f

    const/high16 v25, 0x3f800000    # 1.0f

    const v3, 0x3df5c28f    # 0.12f

    const v4, 0x3dcccccd    # 0.1f

    mul-float v4, v4, v33

    add-float/2addr v3, v4

    mul-float v26, v3, v32

    const/16 v27, 0x1

    move/from16 v18, p2

    move/from16 v19, p3

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v22, p4

    move/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    move/from16 v31, v16

    invoke-static/range {v17 .. v31}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 682
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->shiftArt(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    .line 683
    if-eqz v2, :cond_b

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p4

    move/from16 v11, v32

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto/16 :goto_b
.end method

.method static drawUnder(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 3

    .prologue
    .line 689
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 690
    if-eqz v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 696
    :cond_10
    :goto_10
    return-void

    .line 691
    :cond_11
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 692
    if-eqz v1, :cond_10

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawBelow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1a} :catch_1b

    goto :goto_10

    .line 693
    :catch_1b
    move-exception v0

    goto :goto_10
.end method

.method static durMs()J
    .registers 5

    .prologue
    .line 44
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "dimension.dur_s"

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static dw(Lfr/testudo/spacecorsair/display/Drawable;)F
    .registers 2

    .prologue
    .line 596
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v0, :cond_9

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    :goto_8
    return v0

    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_8

    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto :goto_8
.end method

.method private static end(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V
    .registers 17

    .prologue
    .line 451
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-nez v0, :cond_8

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->speedBoost(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;)V

    .line 468
    :cond_7
    :goto_7
    return-void

    .line 452
    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    .line 453
    const/4 v0, 0x0

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->perm:Z

    .line 454
    const-wide/16 v0, 0x0

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    .line 455
    if-eqz p2, :cond_1a

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->drops:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->drops:I

    .line 456
    :cond_1a
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->speedBoost(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;)V

    .line 458
    if-eqz p2, :cond_7

    :try_start_1f
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_7

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7

    .line 459
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 460
    if-nez v0, :cond_74

    const/high16 v0, 0x43480000    # 200.0f

    move v7, v0

    .line 461
    :goto_33
    const-string v0, "fx_kretari_rift_ring"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_80

    const-string v0, "fx_kretari_rift_ring"

    .line 462
    :goto_3d
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43e10000    # 450.0f

    const v6, 0x3fe66666    # 1.8f

    mul-float/2addr v6, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    const v8, 0x3f1eb852    # 0.62f

    const v9, 0x3ea3d70a    # 0.32f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 463
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_7

    const-string v0, "warp_in"

    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3faccccd    # 1.35f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto :goto_7

    .line 465
    :catch_72
    move-exception v0

    goto :goto_7

    .line 460
    :cond_74
    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    move v7, v0

    goto :goto_33

    .line 461
    :cond_80
    const-string v0, "fx_shock"
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_82} :catch_72

    goto :goto_3d
.end method

.method static fill(FJFIF)F
    .registers 11

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 67
    cmpg-float v0, p3, v3

    if-gtz v0, :cond_15

    move v0, v1

    :goto_8
    add-float/2addr v0, p0

    int-to-float v2, p4

    mul-float/2addr v2, p5

    add-float/2addr v0, v2

    .line 68
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 67
    :cond_15
    long-to-float v0, p1

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float/2addr v2, p3

    div-float/2addr v0, v2

    goto :goto_8
.end method

.method static fillS()F
    .registers 4

    .prologue
    .line 42
    const-string v0, "dimension.fill_s"

    const/high16 v1, 0x42200000    # 40.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x44160000    # 600.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static fired(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 317
    if-nez p0, :cond_3

    .line 325
    :cond_2
    :goto_2
    return-void

    .line 318
    :cond_3
    const/4 v0, 0x0

    move v1, v0

    :goto_5
    :try_start_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 319
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 320
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v2, :cond_1a

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->touch(Lfr/testudo/spacecorsair/business/Element;)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_1a} :catch_1e

    .line 318
    :cond_1a
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 322
    :catch_1e
    move-exception v0

    goto :goto_2
.end method

.method private static declared-synchronized guestHit()V
    .registers 6

    .prologue
    .line 352
    const-class v1, Lfr/testudo/spacecorsair/mod/ModDimension;

    monitor-enter v1

    :try_start_3
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_20

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x64

    cmp-long v0, v2, v4

    if-ltz v0, :cond_20

    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitAt:J
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_22

    .line 353
    :cond_20
    monitor-exit v1

    return-void

    .line 352
    :catchall_22
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static hitAdd()F
    .registers 4

    .prologue
    .line 43
    const-string v0, "dimension.hit_add"

    const v1, 0x3c23d70a    # 0.01f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static hitIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v0, 0x1

    .line 207
    if-eqz p2, :cond_d

    if-eqz p0, :cond_d

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_e

    .line 237
    :cond_d
    :goto_d
    return p1

    .line 208
    :cond_e
    const/4 v2, 0x0

    :try_start_f
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 209
    const/4 v2, 0x0

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedT:Lfr/testudo/spacecorsair/business/Element;

    .line 210
    iget-object v3, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 212
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v2, :cond_28

    instance-of v2, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-nez v2, :cond_28

    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v2, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_72

    :cond_28
    move v2, v0

    .line 213
    :goto_29
    if-eqz v3, :cond_af

    if-eq v3, p0, :cond_af

    if-eqz v2, :cond_af

    .line 214
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_74

    .line 215
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDimension;->shifted(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->dmg()F

    move-result v0

    add-float/2addr v0, v6

    mul-float/2addr v0, p1

    .line 216
    :goto_41
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHit()V

    .line 224
    :goto_44
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_70

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_70

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 225
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v1

    .line 226
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 227
    iget-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v2, :cond_70

    .line 228
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->taken()F

    move-result v2

    mul-float/2addr v2, v0

    .line 229
    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    add-float/2addr v3, v2

    iput v3, v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    .line 230
    sub-float/2addr v0, v2

    .line 231
    sput-object p2, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 232
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedT:Lfr/testudo/spacecorsair/business/Element;

    :cond_70
    move p1, v0

    .line 235
    goto :goto_d

    :cond_72
    move v2, v1

    .line 212
    goto :goto_29

    .line 217
    :cond_74
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_af

    .line 218
    instance-of v2, v3, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v2, :cond_aa

    :goto_7e
    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    .line 219
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 220
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lastHit:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x64

    cmp-long v1, v2, v4

    if-ltz v1, :cond_9b

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lastHit:J

    .line 221
    :cond_9b
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_af

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-nez v0, :cond_af

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->dmg()F
    :try_end_a6
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_a6} :catch_ac

    move-result v0

    add-float/2addr v0, v6

    mul-float/2addr v0, p1

    goto :goto_44

    :cond_aa
    move v0, v1

    .line 218
    goto :goto_7e

    .line 236
    :catch_ac
    move-exception v0

    goto/16 :goto_d

    :cond_af
    move v0, p1

    goto :goto_44

    :cond_b1
    move v0, p1

    goto :goto_41
.end method

.method static hull(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 9

    .prologue
    const v5, 0x3dcccccd    # 0.1f

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 262
    :try_start_5
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedT:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, p0, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    move-object v1, v0

    .line 263
    :goto_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedT:Lfr/testudo/spacecorsair/business/Element;

    if-ne v0, p0, :cond_16

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedP:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->reducedT:Lfr/testudo/spacecorsair/business/Element;

    .line 264
    :cond_16
    if-eqz p0, :cond_22

    cmpg-float v0, p1, v2

    if-lez v0, :cond_22

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 281
    :cond_22
    :goto_22
    return p1

    :cond_23
    move-object v1, v0

    .line 262
    goto :goto_c

    .line 265
    :cond_25
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 266
    if-eqz v0, :cond_22

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 267
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 268
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModDimension;->testGod:Z

    if-eqz v2, :cond_56

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_56

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sub-float/2addr v2, p1

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v3, v5

    cmpg-float v2, v2, v3

    if-gez v2, :cond_56

    const/4 v2, 0x0

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 269
    :cond_56
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v2, :cond_22

    .line 271
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_84

    .line 272
    if-eqz p2, :cond_62

    if-eq p2, v1, :cond_84

    .line 273
    :cond_62
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->taken()F

    move-result v1

    mul-float/2addr v1, p1

    .line 274
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    add-float/2addr v2, v1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    .line 275
    sub-float v1, p1, v1

    .line 278
    :goto_6e
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->perm:Z

    if-nez v2, :cond_80

    const/4 v2, 0x0

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->lose(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;F)V
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_80} :catch_82

    :cond_80
    move p1, v1

    .line 279
    goto :goto_22

    .line 280
    :catch_82
    move-exception v0

    goto :goto_22

    :cond_84
    move v1, p1

    goto :goto_6e
.end method

.method static inCombat(Lfr/testudo/spacecorsair/mod/ModDimension$St;)Z
    .registers 5

    .prologue
    .line 155
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    sub-long/2addr v0, v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->combatMs()J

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

.method static isKre(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 182
    if-eqz p0, :cond_6

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v0, :cond_8

    :cond_6
    const/4 v0, 0x0

    .line 184
    :goto_7
    return v0

    .line 183
    :cond_8
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_11

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    goto :goto_7

    .line 184
    :cond_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->npcKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    goto :goto_7
.end method

.method private static declared-synchronized lan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 13

    .prologue
    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 492
    const-class v4, Lfr/testudo/spacecorsair/mod/ModDimension;

    monitor-enter v4

    :try_start_6
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_12

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_48

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-gez v0, :cond_14

    .line 513
    :cond_12
    :goto_12
    monitor-exit v4

    return-void

    .line 493
    :cond_14
    :try_start_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 494
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-ne v0, v3, :cond_57

    .line 495
    if-nez p0, :cond_4b

    const/4 v0, 0x0

    move-object v3, v0

    .line 496
    :goto_20
    if-eqz v3, :cond_55

    iget-boolean v0, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v0, :cond_55

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_55

    move v0, v1

    .line 497
    :goto_2d
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSent:Z

    if-ne v0, v1, :cond_3b

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSendAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x7d0

    cmp-long v1, v8, v10

    if-ltz v1, :cond_44

    .line 498
    :cond_3b
    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSendAt:J

    .line 499
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSent:Z

    .line 500
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModLan;->sendDim(IZI)V

    .line 502
    :cond_44
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDimension;->creditHits(Lfr/testudo/spacecorsair/mod/ModDimension$St;)V
    :try_end_47
    .catchall {:try_start_14 .. :try_end_47} :catchall_48

    goto :goto_12

    .line 492
    :catchall_48
    move-exception v0

    monitor-exit v4

    throw v0

    .line 495
    :cond_4b
    :try_start_4b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-object v3, v0

    goto :goto_20

    :cond_55
    move v0, v2

    .line 496
    goto :goto_2d

    .line 503
    :cond_57
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-ne v0, v1, :cond_12

    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    sget v1, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitsSent:I

    if-eq v0, v1, :cond_12

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestSendAt:J

    sub-long v0, v6, v0

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_12

    .line 504
    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitsSent:I

    if-gez v0, :cond_7c

    .line 505
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLan;->sendDim(IZI)V

    .line 506
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitsSent:I

    .line 507
    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    if-eqz v0, :cond_12

    .line 509
    :cond_7c
    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModDimension;->guestSendAt:J

    .line 510
    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitsSent:I

    .line 511
    const/4 v0, 0x2

    const/4 v1, 0x0

    sget v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLan;->sendDim(IZI)V
    :try_end_89
    .catchall {:try_start_4b .. :try_end_89} :catchall_48

    goto :goto_12
.end method

.method static declared-synchronized lanIn(JZZI)V
    .registers 11

    .prologue
    .line 357
    const-class v1, Lfr/testudo/spacecorsair/mod/ModDimension;

    monitor-enter v1

    :try_start_3
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J

    cmp-long v0, p0, v2

    if-nez v0, :cond_11

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_1e

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_13

    .line 363
    :cond_11
    :goto_11
    monitor-exit v1

    return-void

    .line 358
    :cond_13
    if-eqz p2, :cond_21

    :try_start_15
    sput-boolean p3, Lfr/testudo/spacecorsair/mod/ModDimension;->guestShift:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestAt:J
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_1e

    goto :goto_11

    .line 357
    :catchall_1e
    move-exception v0

    monitor-exit v1

    throw v0

    .line 359
    :cond_21
    if-ltz p4, :cond_11

    .line 360
    :try_start_23
    sget v0, Lfr/testudo/spacecorsair/mod/ModDimension;->inHits:I

    if-ge p4, v0, :cond_2a

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->seenHits:I

    .line 361
    :cond_2a
    sput p4, Lfr/testudo/spacecorsair/mod/ModDimension;->inHits:I
    :try_end_2c
    .catchall {:try_start_23 .. :try_end_2c} :catchall_1e

    goto :goto_11
.end method

.method static declared-synchronized lanReset(J)V
    .registers 6

    .prologue
    .line 366
    const-class v1, Lfr/testudo/spacecorsair/mod/ModDimension;

    monitor-enter v1

    :try_start_3
    sput-wide p0, Lfr/testudo/spacecorsair/mod/ModDimension;->link:J

    .line 367
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSent:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestShift:Z

    .line 368
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->stateSendAt:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestSendAt:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestAt:J

    .line 369
    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitAt:J

    .line 370
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->seenHits:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->inHits:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHits:I

    .line 371
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestHitsSent:I
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_22

    .line 372
    monitor-exit v1

    return-void

    .line 366
    :catchall_22
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static log(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 15

    .prologue
    const/high16 v13, 0x42c80000    # 100.0f

    const v5, 0x3e4ccccd    # 0.2f

    const/4 v3, 0x1

    const/4 v12, 0x0

    const/4 v4, 0x0

    .line 519
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 520
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModDimension;->logNext:J

    cmp-long v2, v0, v6

    if-gez v2, :cond_13

    .line 579
    :cond_12
    :goto_12
    return-void

    .line 521
    :cond_13
    const-wide/16 v6, 0x3e8

    add-long/2addr v0, v6

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->logNext:J

    .line 522
    const-string v0, "corsair_dimension"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    .line 526
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    if-eqz v0, :cond_c3

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v1, "force"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c3

    move v0, v3

    :goto_2f
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->testForce:Z

    .line 527
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    if-eqz v0, :cond_c6

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v1, "full"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c6

    move v0, v3

    :goto_40
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->testFull:Z

    .line 528
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    if-eqz v0, :cond_c9

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v1, "god"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v3

    :goto_51
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->testGod:Z

    .line 529
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    if-eqz v0, :cond_12

    if-eqz p0, :cond_12

    .line 530
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v1, "god"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_77

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v0, v0, v12

    if-lez v0, :cond_77

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v5

    cmpg-float v0, v0, v1

    if-gez v0, :cond_77

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v0, v5

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 531
    :cond_77
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v1, "mark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e6

    .line 532
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v5, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v4

    .line 533
    :goto_8a
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_e6

    .line 534
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 535
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_bf

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_bf

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_bf

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_bf

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bf

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    const v6, 0x453b8000    # 3000.0f

    cmpl-float v1, v1, v6

    if-lez v1, :cond_cb

    .line 533
    :cond_bf
    :goto_bf
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_8a

    :cond_c3
    move v0, v4

    .line 526
    goto/16 :goto_2f

    :cond_c6
    move v0, v4

    .line 527
    goto/16 :goto_40

    :cond_c9
    move v0, v4

    .line 528
    goto :goto_51

    :cond_cb
    move-object v1, v0

    .line 536
    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 537
    iget-object v6, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificName:Ljava/lang/String;

    if-eqz v6, :cond_dc

    iget-object v6, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificName:Ljava/lang/String;

    const-string v7, "Kre\'tari"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_bf

    .line 538
    :cond_dc
    const-string v6, "Kre\'tari Frigate"

    iput-object v6, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificName:Ljava/lang/String;

    .line 539
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->npcCache:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bf

    .line 544
    :cond_e6
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    monitor-enter v1

    :try_start_e9
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDimension;->keys:[Lfr/testudo/spacecorsair/business/Element;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfr/testudo/spacecorsair/business/Element;

    monitor-exit v1
    :try_end_f8
    .catchall {:try_start_e9 .. :try_end_f8} :catchall_114

    .line 545
    array-length v9, v0

    move v8, v4

    move v5, v4

    move v6, v4

    :goto_fc
    if-ge v8, v9, :cond_20d

    aget-object v2, v0, v8

    .line 546
    if-nez v2, :cond_117

    const/4 v1, 0x0

    move-object v7, v1

    .line 547
    :goto_104
    if-eqz v7, :cond_20a

    iget-boolean v1, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->npc:Z

    if-eqz v1, :cond_20a

    iget-boolean v1, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_121

    move v1, v6

    .line 545
    :goto_10f
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    move v6, v1

    goto :goto_fc

    .line 544
    :catchall_114
    move-exception v0

    :try_start_115
    monitor-exit v1
    :try_end_116
    .catchall {:try_start_115 .. :try_end_116} :catchall_114

    throw v0

    .line 546
    :cond_117
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-object v7, v1

    goto :goto_104

    .line 548
    :cond_121
    iget-boolean v1, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-eqz v1, :cond_1c9

    .line 549
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    .line 550
    sget-object v10, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v11, "brood"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_154

    if-eqz v1, :cond_154

    instance-of v10, v2, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v10, :cond_154

    .line 551
    iget-object v10, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v11, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v10, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v10

    const v11, 0x44898000    # 1100.0f

    invoke-virtual {v10, v12, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 552
    iget-object v10, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v10, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-object v1, v2

    .line 553
    check-cast v1, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->attackPlayerIfItNotTheCaseAlready()V

    .line 555
    :cond_154
    const-string v1, "CorsairMod"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "dimension brood life="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v2, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " on="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-boolean v11, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " perm="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-boolean v11, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->perm:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " regenMult="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 556
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->regenMult(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " snare="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, " cut="

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v10, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    .line 557
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    iput v12, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    move v1, v6

    .line 559
    goto/16 :goto_10f

    .line 561
    :cond_1c9
    add-int/lit8 v6, v6, 0x1

    .line 562
    iget-boolean v1, v7, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_1d2

    add-int/lit8 v1, v5, 0x1

    move v5, v1

    .line 563
    :cond_1d2
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->tv:Ljava/lang/String;

    const-string v7, "near"

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20a

    instance-of v1, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_20a

    const/4 v1, 0x3

    if-gt v6, v1, :cond_20a

    move-object v1, v2

    .line 564
    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 565
    iget-object v7, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v10, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v7, v10}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v7

    const/high16 v10, 0x44af0000    # 1400.0f

    cmpl-float v7, v7, v10

    if-lez v7, :cond_208

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    add-int/lit8 v7, v6, -0x1

    mul-int/lit16 v7, v7, 0x258

    add-int/lit16 v7, v7, -0x258

    int-to-float v7, v7

    const/high16 v10, 0x44610000    # 900.0f

    invoke-virtual {v2, v7, v10}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 566
    :cond_208
    iput-object p0, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    :cond_20a
    move v1, v6

    goto/16 :goto_10f

    .line 569
    :cond_20d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 570
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v7

    add-float/2addr v1, v2

    float-to-double v8, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v2, v8

    .line 571
    const-string v7, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dimension me="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " energy="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-nez v0, :cond_330

    move v1, v4

    :goto_24c
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "% on="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v0, :cond_339

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_339

    move v1, v3

    :goto_25d
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " left="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 572
    if-eqz v0, :cond_26d

    iget-boolean v8, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-nez v8, :cond_33c

    :cond_26d
    const-wide/16 v8, 0x0

    :goto_26f
    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " combat="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_340

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->inCombat(Lfr/testudo/spacecorsair/mod/ModDimension$St;)Z

    move-result v8

    if-eqz v8, :cond_340

    :goto_281
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " snare="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationSnareValue:F

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " speed="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-float/2addr v2, v13

    .line 573
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shieldMult="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->shieldMult(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " life="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 574
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cut="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 575
    if-nez v0, :cond_343

    move v1, v4

    :goto_2d7
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lost="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v0, :cond_34a

    move v1, v4

    :goto_2e4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shifts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 576
    if-nez v0, :cond_351

    move v1, v4

    :goto_2f1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " drops="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_354

    :goto_2fd
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " npcKre="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " npcShifted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " guestShift="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModDimension;->guestShift:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 571
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    if-eqz v0, :cond_12

    iput v12, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    iput v12, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostLog:F

    goto/16 :goto_12

    .line 571
    :cond_330
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    mul-float/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto/16 :goto_24c

    :cond_339
    move v1, v4

    goto/16 :goto_25d

    .line 572
    :cond_33c
    iget-wide v8, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    goto/16 :goto_26f

    :cond_340
    move v3, v4

    goto/16 :goto_281

    .line 575
    :cond_343
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_2d7

    :cond_34a
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostLog:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_2e4

    .line 576
    :cond_351
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shifts:I

    goto :goto_2f1

    :cond_354
    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->drops:I

    goto :goto_2fd
.end method

.method private static lose(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;F)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 286
    cmpg-float v0, p2, v1

    if-lez v0, :cond_b

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_c

    .line 291
    :cond_b
    :goto_b
    return-void

    .line 287
    :cond_c
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostLog:F

    add-float/2addr v0, p2

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostLog:F

    .line 288
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostAcc:F

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->cutPct()F

    move-result v5

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->cutMs()J

    move-result-wide v6

    move v3, p2

    invoke-static/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModDimension;->cut(JFFFFJ)[J

    move-result-object v0

    .line 289
    const/4 v1, 0x0

    aget-wide v2, v0, v1

    iput-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    .line 290
    const/4 v1, 0x1

    aget-wide v0, v0, v1

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostAcc:F

    goto :goto_b
.end method

.method private static mask(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;
    .registers 3

    .prologue
    .line 630
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->maskSrc:Lfr/testudo/spacecorsair/display/Texture;

    if-eq v0, p1, :cond_c

    .line 631
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->maskSrc:Lfr/testudo/spacecorsair/display/Texture;

    .line 632
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModArt;->maskName(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->maskName:Ljava/lang/String;

    .line 634
    :cond_c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->maskName:Ljava/lang/String;

    if-nez v0, :cond_12

    const/4 v0, 0x0

    :goto_11
    return-object v0

    :cond_12
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->maskName:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    goto :goto_11
.end method

.method static npcKre(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 13

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 165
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

    .line 178
    :goto_1f
    return v0

    .line 166
    :cond_20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 167
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->npcCache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 168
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

    .line 171
    :cond_42
    :try_start_42
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    .line 172
    if-eqz v0, :cond_70

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v3, :cond_6e

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v3, :cond_6e

    const-string v3, "kretari"

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_59} :catch_8b

    move-result v0

    if-eqz v0, :cond_6e

    move v0, v1

    .line 177
    :goto_5d
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDimension;->npcCache:Ljava/util/Map;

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

    .line 172
    goto :goto_5d

    .line 173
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

    const-string v0, "kretari"

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_70 .. :try_end_89} :catch_8b

    move-result v0

    goto :goto_5d

    .line 174
    :catch_8b
    move-exception v0

    move v0, v2

    .line 175
    goto :goto_5d

    :cond_8e
    move v0, v2

    goto :goto_5d
.end method

.method static over(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 6

    .prologue
    .line 730
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 731
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->npc:Z

    if-nez v1, :cond_f

    .line 737
    :cond_e
    :goto_e
    return-void

    .line 732
    :cond_f
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 733
    if-eqz v1, :cond_e

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawShifted(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;FFF)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_22} :catch_23

    goto :goto_e

    .line 734
    :catch_23
    move-exception v0

    goto :goto_e
.end method

.method static playerKre(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 160
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_1a

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_1a

    const-string v0, "kretari"

    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static playerTaken(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F
    .registers 6

    .prologue
    .line 244
    if-eqz p0, :cond_d

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_d

    :try_start_7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 252
    :cond_d
    :goto_d
    return p1

    .line 245
    :cond_e
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    .line 246
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 247
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_d

    .line 248
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->taken()F

    move-result v1

    mul-float/2addr v1, p1

    .line 249
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F

    add-float/2addr v2, v1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->takenCut:F
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_25} :catch_27

    .line 250
    sub-float/2addr p1, v1

    goto :goto_d

    .line 251
    :catch_27
    move-exception v0

    goto :goto_d
.end method

.method static ready(FZZ)Z
    .registers 4

    .prologue
    .line 82
    if-nez p2, :cond_c

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_c

    if-eqz p1, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static regenMult(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 3

    .prologue
    .line 309
    if-nez p0, :cond_12

    const/4 v0, 0x0

    .line 310
    :goto_3
    if-eqz v0, :cond_1b

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_1b

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-eqz v0, :cond_1b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->broodRegen()F

    move-result v0

    :goto_11
    return v0

    .line 309
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    goto :goto_3

    .line 310
    :cond_1b
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_11
.end method

.method static shield()F
    .registers 4

    .prologue
    .line 49
    const-string v0, "dimension.shield_regen"

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static shieldMult(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 296
    if-nez p0, :cond_6

    move v0, v1

    .line 304
    :goto_5
    return v0

    .line 297
    :cond_6
    :try_start_6
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eq p0, v0, :cond_10

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_2f

    .line 298
    :cond_10
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 299
    if-eqz v0, :cond_2f

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v2, :cond_2f

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-nez v0, :cond_2f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->shield()F
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_2b} :catch_2e

    move-result v0

    add-float/2addr v0, v1

    goto :goto_5

    .line 301
    :catch_2e
    move-exception v0

    :cond_2f
    move v0, v1

    .line 304
    goto :goto_5
.end method

.method private static shiftArt(Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Texture;)Lfr/testudo/spacecorsair/display/Texture;
    .registers 6

    .prologue
    .line 643
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftSrc:Lfr/testudo/spacecorsair/display/Texture;

    if-eq v0, p1, :cond_2a

    .line 644
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftSrc:Lfr/testudo/spacecorsair/display/Texture;

    .line 645
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v0

    .line 646
    if-nez v0, :cond_10

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModArt;->nameOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v0

    .line 647
    :cond_10
    if-nez v0, :cond_34

    const-string v0, ""

    :goto_14
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    .line 648
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, ""

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    .line 650
    :cond_2a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_50

    const/4 v0, 0x0

    :goto_33
    return-object v0

    .line 647
    :cond_34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_anim_\\d+$"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_shifted"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    .line 650
    :cond_50
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shiftName:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    goto :goto_33
.end method

.method static shifted(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 189
    if-nez p0, :cond_5

    .line 192
    :goto_4
    return v2

    .line 190
    :cond_5
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModDimension;->guestShift:Z

    if-eqz v0, :cond_1f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModDimension;->guestAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v0, v4, v6

    if-gez v0, :cond_1f

    move v0, v1

    :goto_1d
    move v2, v0

    goto :goto_4

    :cond_1f
    move v0, v2

    goto :goto_1d

    .line 191
    :cond_21
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 192
    if-eqz v0, :cond_37

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v0, :cond_37

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_37

    :goto_35
    move v2, v1

    goto :goto_4

    :cond_37
    move v1, v2

    goto :goto_35
.end method

.method static skillText()Ljava/lang/String;
    .registers 1

    .prologue
    .line 61
    const-string v0, "<b>Dimension shift</b> (Kre\'tari): energy fills in 40 s, and each hit you land adds 1%. When it is full in combat you slip into another dimension for 15 s: +35% speed, +75% shield regeneration, +30% damage, 35% less damage taken. Every 5% of your hull lost takes 1 s off."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static speed()F
    .registers 4

    .prologue
    .line 48
    const-string v0, "dimension.speed"

    const v1, 0x3eb33333    # 0.35f

    const/4 v2, 0x0

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static speedBoost(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 475
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_1b

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1b

    move v0, v1

    .line 476
    :goto_14
    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareDuree:I

    if-lez v3, :cond_1d

    iput-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snare:Z

    .line 488
    :cond_1a
    :goto_1a
    return-void

    :cond_1b
    move v0, v2

    .line 475
    goto :goto_14

    .line 477
    :cond_1d
    if-eqz v0, :cond_37

    .line 478
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->speed()F

    move-result v0

    add-float/2addr v0, v4

    .line 479
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snare:Z

    if-eqz v2, :cond_30

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snareSet:F

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_1a

    .line 480
    :cond_30
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    .line 481
    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snareSet:F

    .line 482
    iput-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snare:Z

    goto :goto_1a

    .line 484
    :cond_37
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snare:Z

    if-eqz v0, :cond_1a

    .line 485
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snareSet:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_45

    iput v4, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    .line 486
    :cond_45
    iput-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->snare:Z

    goto :goto_1a
.end method

.method private static st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;
    .registers 4

    .prologue
    .line 140
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    monitor-enter v1

    :try_start_3
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->st0(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :catchall_9
    move-exception v0

    monitor-exit v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v0
.end method

.method private static st0(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;
    .registers 4

    .prologue
    .line 144
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 145
    if-nez v0, :cond_1c

    .line 146
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDimension$St;-><init>()V

    .line 147
    iput-boolean p1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->npc:Z

    .line 148
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModKretari;->isBroodMother(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    .line 149
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    :cond_1c
    return-object v0
.end method

.method private static start(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V
    .registers 19

    .prologue
    .line 430
    const/4 v2, 0x1

    move-object/from16 v0, p1

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    .line 431
    move/from16 v0, p2

    move-object/from16 v1, p1

    iput-boolean v0, v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->perm:Z

    .line 432
    const/4 v2, 0x0

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    .line 433
    if-eqz p2, :cond_90

    const-wide v2, 0x1fffffffffffffffL

    :goto_17
    move-object/from16 v0, p1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    .line 434
    const/4 v2, 0x0

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lostAcc:F

    .line 435
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shifts:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->shifts:I

    .line 437
    :try_start_2a
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 438
    if-nez v2, :cond_95

    const/high16 v2, 0x43480000    # 200.0f

    move v9, v2

    .line 439
    :goto_33
    const-string v2, "fx_kretari_rift_ring"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_a1

    const-string v2, "fx_kretari_rift_ring"

    .line 440
    :goto_3d
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x44160000    # 600.0f

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v9

    const v10, 0x400ccccd    # 2.2f

    mul-float/2addr v9, v10

    const v10, 0x3f1eb852    # 0.62f

    const v11, 0x3ea3d70a    # 0.32f

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 441
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v2, :cond_71

    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-eqz v2, :cond_8f

    .line 442
    :cond_71
    const-string v2, "DIMENSION SHIFT"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3f1eb852    # 0.62f

    const v4, 0x3ea3d70a    # 0.32f

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 443
    const-string v2, "warp_in"

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f400000    # 0.75f

    const-wide/16 v6, 0x190

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_8f} :catch_a4

    .line 448
    :cond_8f
    :goto_8f
    return-void

    .line 433
    :cond_90
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->durMs()J

    move-result-wide v2

    goto :goto_17

    .line 438
    :cond_95
    const/high16 v3, 0x42a00000    # 80.0f

    :try_start_97
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move v9, v2

    goto :goto_33

    .line 439
    :cond_a1
    const-string v2, "fx_shock"
    :try_end_a3
    .catch Ljava/lang/Throwable; {:try_start_97 .. :try_end_a3} :catch_a4

    goto :goto_3d

    .line 445
    :catch_a4
    move-exception v2

    goto :goto_8f
.end method

.method private static step(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;J)V
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v7, 0x0

    .line 415
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->brood:Z

    if-eqz v1, :cond_21

    .line 416
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-nez v1, :cond_1b

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->broodAt()F

    move-result v3

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModDimension;->broodEnrage(FFF)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->start(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V

    .line 425
    :cond_1b
    :goto_1b
    iput v7, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    .line 426
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->speedBoost(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;)V

    .line 427
    return-void

    .line 417
    :cond_21
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_36

    .line 418
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    sub-long/2addr v2, p2

    iput-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    .line 419
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->left:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_1b

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->end(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V

    goto :goto_1b

    .line 421
    :cond_36
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->fillS()F

    move-result v4

    iget v5, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->hits:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDimension;->hitAdd()F

    move-result v6

    move-wide v2, p2

    invoke-static/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModDimension;->fill(FJFIF)F

    move-result v1

    iput v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    .line 422
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModDimension;->testFull:Z

    if-eqz v1, :cond_51

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    .line 423
    :cond_51
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->energy:F

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDimension;->inCombat(Lfr/testudo/spacecorsair/mod/ModDimension$St;)Z

    move-result v2

    if-nez v2, :cond_61

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModDimension;->testForce:Z

    if-eqz v2, :cond_6d

    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_6d

    :cond_61
    :goto_61
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModDimension;->ready(FZZ)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {p0, p1, v7}, Lfr/testudo/spacecorsair/mod/ModDimension;->start(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V

    goto :goto_1b

    :cond_6d
    move v0, v7

    goto :goto_61
.end method

.method static taken()F
    .registers 4

    .prologue
    .line 51
    const-string v0, "dimension.taken"

    const v1, 0x3eb33333    # 0.35f

    const/4 v2, 0x0

    const v3, 0x3f733333    # 0.95f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    const-wide/16 v0, 0xfa

    const/4 v11, 0x0

    const/4 v2, 0x0

    .line 387
    const-wide/16 v4, 0x0

    cmp-long v3, p1, v4

    if-gtz v3, :cond_b

    .line 412
    :goto_a
    return-void

    .line 388
    :cond_b
    cmp-long v3, p1, v0

    if-lez v3, :cond_10

    move-wide p1, v0

    .line 389
    :cond_10
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    .line 391
    if-eqz p0, :cond_25

    :try_start_17
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_25

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    .line 392
    :cond_25
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->lan(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 394
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    monitor-enter v1
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_2b} :catch_4d

    :try_start_2b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDimension;->keys:[Lfr/testudo/spacecorsair/business/Element;

    invoke-interface {v0, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfr/testudo/spacecorsair/business/Element;

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_4a

    .line 395
    :try_start_3a
    array-length v5, v0

    move v4, v2

    :goto_3c
    if-ge v4, v5, :cond_a7

    aget-object v6, v0, v4
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_40} :catch_4d

    .line 396
    if-nez v6, :cond_4f

    const/4 v1, 0x0

    move-object v3, v1

    .line 397
    :goto_44
    if-nez v3, :cond_59

    .line 395
    :cond_46
    :goto_46
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_3c

    .line 394
    :catchall_4a
    move-exception v0

    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    :try_start_4c
    throw v0

    .line 409
    :catch_4d
    move-exception v0

    goto :goto_a

    .line 396
    :cond_4f
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDimension;->state:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-object v3, v1

    goto :goto_44

    .line 398
    :cond_59
    iget-boolean v1, v6, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_69

    iget v1, v6, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v1, v1, v11

    if-lez v1, :cond_69

    instance-of v1, v6, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_7f

    if-eq v6, p0, :cond_7f

    :cond_69
    const/4 v1, 0x1

    .line 399
    :goto_6a
    if-nez v1, :cond_72

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v7

    if-nez v7, :cond_81

    .line 400
    :cond_72
    const/4 v7, 0x0

    invoke-static {v6, v3, v7}, Lfr/testudo/spacecorsair/mod/ModDimension;->end(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Z)V

    .line 401
    if-eqz v1, :cond_46

    const/4 v1, 0x0

    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    const/4 v1, 0x0

    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    goto :goto_46

    :cond_7f
    move v1, v2

    .line 398
    goto :goto_6a

    .line 404
    :cond_81
    invoke-static {v6, v3, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDimension;->step(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;J)V

    .line 405
    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    iget v9, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    iget-boolean v1, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_a4

    const v1, 0x40533333    # 3.3f

    :goto_90
    long-to-float v10, p1

    mul-float/2addr v1, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v1, v10

    add-float/2addr v1, v9

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModDimension$St;->vis:F

    .line 406
    invoke-static {v6, v3, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDimension;->trailSample(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;J)V

    goto :goto_46

    .line 405
    :cond_a4
    const/high16 v1, -0x3fe00000    # -2.5f

    goto :goto_90

    .line 408
    :cond_a7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->log(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_aa} :catch_4d

    goto/16 :goto_a
.end method

.method private static touch(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    .line 196
    if-eqz p0, :cond_e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->isKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 198
    :cond_e
    :goto_e
    return-void

    .line 197
    :cond_f
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    :goto_14
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    goto :goto_e

    :cond_1d
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static trailSample(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;J)V
    .registers 10

    .prologue
    .line 583
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 584
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->on:Z

    if-eqz v1, :cond_33

    const v1, 0x3f19999a    # 0.6f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_33

    const/4 v0, 0x1

    .line 585
    :goto_25
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->trailAcc:J

    add-long/2addr v2, p2

    iput-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->trailAcc:J

    .line 586
    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->trailAcc:J

    const-wide/16 v4, 0x46

    cmp-long v1, v2, v4

    if-gez v1, :cond_35

    .line 594
    :cond_32
    :goto_32
    return-void

    .line 584
    :cond_33
    const/4 v0, 0x0

    goto :goto_25

    .line 587
    :cond_35
    const-wide/16 v2, 0x0

    iput-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->trailAcc:J

    .line 588
    if-nez v0, :cond_46

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    if-lez v0, :cond_32

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    goto :goto_32

    .line 589
    :cond_46
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tx:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v2, v0, v1

    .line 590
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ty:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v2, v0, v1

    .line 591
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tr:[F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    aput v2, v0, v1

    .line 592
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x5

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ti:I

    .line 593
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_32

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tn:I

    goto :goto_32
.end method

.method static under(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    .line 718
    :try_start_0
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->npcKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 725
    :cond_a
    :goto_a
    return-void

    .line 719
    :cond_b
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    .line 720
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 721
    if-eqz v1, :cond_a

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDimension;->drawBelow(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModDimension$St;Lfr/testudo/spacecorsair/display/Drawable;)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_a

    .line 722
    :catch_1a
    move-exception v0

    goto :goto_a
.end method

.method static wasHit(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    .line 345
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->playerKre(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDimension;->st(Lfr/testudo/spacecorsair/business/Element;Z)Lfr/testudo/spacecorsair/mod/ModDimension$St;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDimension;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 349
    :cond_f
    :goto_f
    return-void

    .line 346
    :catch_10
    move-exception v0

    goto :goto_f
.end method
