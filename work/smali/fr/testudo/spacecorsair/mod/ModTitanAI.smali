.class public final Lfr/testudo/spacecorsair/mod/ModTitanAI;
.super Ljava/lang/Object;
.source "ModTitanAI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModTitanAI$T;
    }
.end annotation


# static fields
.field public static final AI2_KITE:Z = false

.field public static final AI2_PREDICT_ARTILLERY:Z = false

.field public static final AI2_RADIO:Z = false

.field public static final AI2_SCREEN:Z = false

.field static final CRUISE:F = 1.1f

.field static final DASH:I = 0xe10

.field static final RAM_GAP:I = 0x4e20

.field static final RAM_SPEED:F = 3.4f

.field static final WINDUP:I = 0x5dc

.field private static final banAt:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static banMs:I

.field private static banText:Ljava/lang/String;

.field private static banUntil:J

.field private static bb:F

.field private static bg:F

.field private static boostWas:Z

.field private static br:F

.field private static final callAt:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static callMs:I

.field private static callText:Ljava/lang/String;

.field private static callUntil:J

.field private static cb:F

.field private static cg:F

.field private static cr:F

.field static noBoostMs:I

.field static noMissileMs:I

.field static radarMs:I

.field private static savedRadar:I

.field private static final st:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;",
            "Lfr/testudo/spacecorsair/mod/ModTitanAI$T;",
            ">;"
        }
    .end annotation
.end field

.field private static final v:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final w:Lfr/testudo/spacecorsair/engine/Vector2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 99
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    .line 100
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 103
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    .line 190
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callAt:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 224
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banAt:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static approach(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;J)V
    .registers 14

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 295
    iget v0, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v0, :cond_25

    .line 296
    iget v0, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    const/16 v2, 0xe10

    if-le v0, v2, :cond_21

    move v0, v1

    .line 297
    :goto_e
    iget-object v2, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v2, v0

    iget-object v3, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v0, v3

    invoke-virtual {p2, v2, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 298
    iget-object v0, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 307
    :goto_20
    return-void

    .line 296
    :cond_21
    const v0, 0x4059999a    # 3.4f

    goto :goto_e

    .line 301
    :cond_25
    iget v0, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 302
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 303
    const v3, -0x40d9999a    # -0.65f

    const v4, 0x3f8ccccd    # 1.1f

    const v5, 0x44dac000    # 1750.0f

    sub-float v5, v2, v5

    const/high16 v6, 0x43c80000    # 400.0f

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float v2, v3, v2

    .line 304
    long-to-float v3, p4

    const/high16 v4, 0x44610000    # 900.0f

    div-float/2addr v3, v4

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 305
    iget-object v4, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    mul-float/2addr v0, v2

    iget-object v5, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v5

    mul-float/2addr v0, v3

    mul-float/2addr v1, v2

    iget-object v2, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v3

    invoke-virtual {v4, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 306
    iget-object v0, p3, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {p2, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_20
.end method

.method static artilleryPoint(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Z)V
    .registers 8

    .prologue
    .line 73
    invoke-virtual {p0, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 74
    if-nez p3, :cond_6

    .line 78
    :goto_5
    return-void

    .line 75
    :cond_6
    iget v0, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 76
    const/high16 v1, 0x42c80000    # 100.0f

    const/high16 v2, 0x443e0000    # 760.0f

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 77
    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v0

    iget v2, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_5
.end method

.method static banner(Ljava/lang/String;FFFI)V
    .registers 9

    .prologue
    .line 214
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banText:Ljava/lang/String;

    .line 215
    sput p4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banMs:I

    .line 216
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, p4

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banUntil:J

    .line 217
    sput p1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->br:F

    sput p2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->bg:F

    sput p3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->bb:F

    .line 218
    return-void
.end method

.method static callout(Ljava/lang/String;Ljava/lang/String;FFFI)V
    .registers 10

    .prologue
    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callText:Ljava/lang/String;

    .line 194
    sput p5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callMs:I

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, p5

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callUntil:J

    .line 196
    sput p2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cr:F

    sput p3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cg:F

    sput p4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cb:F

    .line 197
    return-void
.end method

.method private static calm(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 122
    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 123
    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    .line 124
    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    .line 125
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->undome(Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V

    .line 126
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->startAll(Ljava/util/List;)V

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 127
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 128
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->a:F

    .line 129
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_28

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    iput v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->pouseeForce:F

    .line 130
    :cond_28
    return-void
.end method

.method static damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 19

    .prologue
    .line 521
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v2, :cond_8

    if-nez p2, :cond_9

    .line 553
    :cond_8
    :goto_8
    return p1

    .line 522
    :cond_9
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v14

    .line 523
    if-eqz v14, :cond_8

    .line 524
    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 525
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->t(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    move-result-object v15

    .line 526
    iget-object v2, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 527
    const-string v3, "spartan"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_aa

    .line 529
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->getAngularWithInRad(Lfr/testudo/spacecorsair/engine/Vector2;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float/2addr v2, v3

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v2, v3

    invoke-static {v2}, Lfr/testudo/spacecorsair/business/Element;->normalizeSpin(F)F

    move-result v2

    .line 530
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42480000    # 50.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_8

    .line 531
    const-string v2, "shield_ripple"

    const/4 v3, 0x1

    const/4 v4, 0x1

    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p2

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x43820000    # 260.0f

    const-wide/16 v8, 0x17c

    iget-object v10, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v10, v10, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    iget-object v11, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v11, v11, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    iget-object v12, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v12, v12, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 533
    iget-wide v4, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->wallSaid:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f40

    cmp-long v4, v4, v6

    if-lez v4, :cond_a3

    iput-wide v2, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->wallSaid:J

    invoke-static {v14}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->fi(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I

    move-result v3

    invoke-static {v14}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->fi(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I

    move-result v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->data(I)[Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    aget-object v4, v2, v4

    iget-object v2, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v5, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    iget-object v2, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v6, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    iget-object v2, v14, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v7, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    move-object/from16 v2, p0

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 534
    :cond_a3
    const v2, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v2

    goto/16 :goto_8

    .line 536
    :cond_aa
    const-string v3, "ironclad"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_137

    iget-object v3, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    if-eqz v3, :cond_137

    .line 538
    const/4 v2, 0x0

    :goto_b7
    iget-object v3, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    array-length v3, v3

    if-ge v2, v3, :cond_8

    .line 539
    iget-object v3, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    aget v3, v3, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_c8

    .line 538
    add-int/lit8 v2, v2, 0x1

    goto :goto_b7

    .line 540
    :cond_c8
    const v3, 0x3f333333    # 0.7f

    mul-float v14, p1, v3

    .line 541
    iget-object v3, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    aget v4, v3, v2

    sub-float/2addr v4, v14

    aput v4, v3, v2

    .line 542
    iget-object v3, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    aget v3, v3, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_130

    .line 543
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->plateX(I)F

    move-result v5

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->plateY(I)F

    move-result v2

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v2, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 544
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x5

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModWreck;->debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V

    .line 545
    const-string v2, "fx_sparks_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x43960000    # 300.0f

    const-wide/16 v8, 0x1f4

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ecccccd    # 0.4f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 546
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v2

    if-eqz v2, :cond_134

    const-string v2, "PLACA DESTRUIDA"

    :goto_123
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3e99999a    # 0.3f

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 548
    :cond_130
    sub-float p1, p1, v14

    goto/16 :goto_8

    .line 546
    :cond_134
    const-string v2, "ARMOUR PLATE DOWN"

    goto :goto_123

    .line 550
    :cond_137
    const-string v3, "varn"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget v2, v15, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_8

    .line 551
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float p1, p1, v2

    goto/16 :goto_8
.end method

.method static data(I)[Ljava/lang/String;
    .registers 2

    .prologue
    .line 154
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV30Data;->TITAN_ES:[[Ljava/lang/String;

    aget-object v0, v0, p0

    :goto_a
    return-object v0

    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV30Data;->TITAN_EN:[[Ljava/lang/String;

    aget-object v0, v0, p0

    goto :goto_a
.end method

.method private static dir(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 9

    .prologue
    .line 650
    iget v0, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 651
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v0, v0

    mul-float v4, v1, v1

    add-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 652
    div-float/2addr v0, v2

    div-float/2addr v1, v2

    invoke-virtual {p2, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 653
    return-void
.end method

.method static domed(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 140
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    .line 141
    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 142
    if-ltz v3, :cond_b

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domedWas:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2f

    const/4 v0, 0x1

    .line 144
    :goto_2e
    return v0

    :cond_2f
    move v0, v1

    .line 142
    goto :goto_2e

    :cond_31
    move v0, v1

    .line 144
    goto :goto_2e
.end method

.method static draw(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)V
    .registers 22

    .prologue
    .line 565
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_9

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->draw(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)V

    .line 566
    :cond_9
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    .line 567
    if-nez v13, :cond_17

    .line 634
    :cond_16
    :goto_16
    return-void

    .line 568
    :cond_17
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v14, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 569
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 570
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v15, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 571
    const v18, 0x44bb8000    # 1500.0f

    .line 572
    const-string v2, "spartan"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c0

    .line 573
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_7d

    .line 574
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    const/4 v4, 0x0

    move/from16 v0, v18

    neg-float v5, v0

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 575
    const-string v2, "shield_segment"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    add-float/2addr v4, v5

    const v5, 0x3f666666    # 0.9f

    mul-float v5, v5, v18

    const v6, 0x3f666666    # 0.9f

    mul-float v6, v6, v18

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    move-object/from16 v0, p1

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v8, v8, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    move-object/from16 v0, p1

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v9, v9, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    move-object/from16 v0, p1

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v10, v10, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    const v11, 0x3f0ccccd    # 0.55f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 577
    :cond_7d
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_16

    const-string v2, "shield_shell"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x45af0000    # 5600.0f

    const/high16 v6, 0x45af0000    # 5600.0f

    const/4 v7, 0x0

    move-object/from16 v0, p1

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v8, v8, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    move-object/from16 v0, p1

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v9, v9, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    move-object/from16 v0, p1

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v10, v10, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    const v11, 0x3eb33333    # 0.35f

    const v12, 0x3dcccccd    # 0.1f

    move-wide/from16 v0, v16

    long-to-double v14, v0

    const-wide/high16 v16, 0x4069000000000000L    # 200.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v13, v14

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16

    .line 578
    :cond_c0
    const-string v2, "reaver"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c9

    if-eqz v14, :cond_1c9

    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-gtz v2, :cond_d2

    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_1c9

    .line 579
    :cond_d2
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_11f

    .line 580
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3ecccccd    # 0.4f

    const v8, 0x3e19999a    # 0.15f

    const v9, 0x3f666666    # 0.9f

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    .line 581
    const-string v2, "fx_beam"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3ee66666    # 0.45f

    const v10, 0x3e4ccccd    # 0.2f

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 583
    :cond_11f
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_16

    .line 584
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    const/4 v4, 0x0

    move/from16 v0, v18

    neg-float v5, v0

    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v6

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 585
    const-string v2, "fx_fire"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v5, v5, v18

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v6, v6, v18

    move-wide/from16 v0, v16

    long-to-float v7, v0

    const/high16 v8, 0x40800000    # 4.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f000000    # 0.5f

    const v10, 0x3e19999a    # 0.15f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 586
    const v2, 0x4428c000    # 675.0f

    const v3, 0x4059999a    # 3.4f

    const/16 v4, 0xe10

    iget v5, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    add-float v6, v2, v3

    .line 587
    const-string v2, "fx_beam"

    invoke-static {v15, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->tele(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 588
    move-object/from16 v0, p1

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v5, :cond_1bf

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v7, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    .line 589
    :goto_19a
    move-object/from16 v0, p1

    iget-boolean v7, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v7, :cond_1c4

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v8, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v6, v8

    add-float/2addr v6, v7

    :goto_1ac
    const/high16 v7, 0x43340000    # 180.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e99999a    # 0.3f

    const v10, 0x3dcccccd    # 0.1f

    const v11, 0x3eb33333    # 0.35f

    const/4 v12, 0x1

    .line 587
    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16

    .line 588
    :cond_1bf
    iget-object v5, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto :goto_19a

    .line 589
    :cond_1c4
    iget-object v6, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_1ac

    .line 591
    :cond_1c9
    const-string v2, "ironclad"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32c

    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    if-eqz v2, :cond_32c

    .line 592
    const/4 v2, 0x0

    move v14, v2

    :goto_1d7
    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    array-length v2, v2

    if-ge v14, v2, :cond_21f

    .line 593
    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    aget v2, v2, v14

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1e9

    .line 592
    :goto_1e5
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_1d7

    .line 594
    :cond_1e9
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    invoke-static {v14}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->plateX(I)F

    move-result v4

    invoke-static {v14}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->plateY(I)F

    move-result v5

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 595
    const-string v2, "fx_hex"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x43960000    # 300.0f

    const/high16 v6, 0x43960000    # 300.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f4ccccd    # 0.8f

    const v10, 0x3eb33333    # 0.35f

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_1e5

    .line 597
    :cond_21f
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_16

    .line 598
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-float v2, v2

    const/high16 v3, 0x44fa0000    # 2000.0f

    div-float v14, v2, v3

    .line 599
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v16

    long-to-double v4, v0

    const-wide v6, 0x4051800000000000L    # 70.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v18, v2, v3

    .line 600
    const-string v2, "fx_glow"

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x44610000    # 900.0f

    const/high16 v6, 0x44610000    # 900.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e4ccccd    # 0.2f

    const v10, 0x3dcccccd    # 0.1f

    const v11, 0x3eb33333    # 0.35f

    const v12, 0x3e99999a    # 0.3f

    mul-float v12, v12, v18

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 601
    const-string v2, "marker_hostile"

    invoke-static {v15, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->tele(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x443e0000    # 760.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const v7, 0x3f99999a    # 1.2f

    mul-float/2addr v7, v14

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    const/high16 v6, 0x443e0000    # 760.0f

    const/high16 v7, 0x3f000000    # 0.5f

    const v8, 0x3f99999a    # 1.2f

    mul-float/2addr v8, v14

    add-float/2addr v7, v8

    mul-float/2addr v6, v7

    move-wide/from16 v0, v16

    long-to-float v7, v0

    const/high16 v8, 0x40a00000    # 5.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3e99999a    # 0.3f

    const v10, 0x3e19999a    # 0.15f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 602
    const-string v2, "fx_shock"

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x44430000    # 780.0f

    const/high16 v6, 0x44430000    # 780.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3e19999a    # 0.15f

    const/high16 v11, 0x3f000000    # 0.5f

    const v12, 0x3ecccccd    # 0.4f

    mul-float v12, v12, v18

    add-float/2addr v11, v12

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 603
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    const/16 v3, 0x1f4

    if-ge v2, v3, :cond_16

    .line 604
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-float v3, v3

    const/high16 v4, 0x43fa0000    # 500.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 605
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v5, v6

    mul-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 606
    const-string v2, "fx_core"

    const/high16 v5, 0x43200000    # 160.0f

    const/high16 v6, 0x43200000    # 160.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3eb33333    # 0.35f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 607
    const-string v5, "fx_beam"

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f0ccccd    # 0.55f

    const v13, 0x3e4ccccd    # 0.2f

    const/high16 v14, 0x3f000000    # 0.5f

    const/4 v15, 0x1

    move v8, v3

    move v9, v4

    invoke-static/range {v5 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16

    .line 610
    :cond_32c
    const-string v2, "helion"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e8

    .line 611
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_3ad

    .line 612
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-float v3, v3

    const v4, 0x453b8000    # 3000.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 613
    iget v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang0:F

    iget v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang1:F

    iget v5, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang0:F

    sub-float/2addr v4, v5

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 614
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x45480000    # 3200.0f

    mul-float/2addr v5, v6

    add-float/2addr v5, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x45480000    # 3200.0f

    mul-float/2addr v2, v3

    add-float v6, v4, v2

    .line 615
    const-string v2, "vfx_lance_core"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const v10, 0x3ee66666    # 0.45f

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 616
    const-string v2, "fx_glow"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x43820000    # 260.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3e99999a    # 0.3f

    const v11, 0x3ee66666    # 0.45f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 618
    :cond_3ad
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_16

    .line 619
    const v2, 0x453b8000    # 3000.0f

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    int-to-float v4, v4

    const v5, 0x451c4000    # 2500.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float v6, v2, v3

    .line 620
    const-string v2, "vfx_nova_ring"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x40066666    # 2.1f

    mul-float/2addr v5, v6

    const v7, 0x40066666    # 2.1f

    mul-float/2addr v6, v7

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const v10, 0x3e4ccccd    # 0.2f

    const v11, 0x3f59999a    # 0.85f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16

    .line 622
    :cond_3e8
    const-string v2, "warden"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4ae

    .line 623
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_41d

    if-eqz v14, :cond_41d

    const-string v2, "fx_beam"

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x42700000    # 60.0f

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f333333    # 0.7f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 624
    :cond_41d
    iget v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_16

    .line 625
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    int-to-float v3, v3

    const/high16 v4, 0x44960000    # 1200.0f

    div-float/2addr v3, v4

    sub-float v10, v2, v3

    .line 626
    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, v4

    add-float v4, v2, v3

    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v3, v5

    add-float v5, v2, v3

    .line 627
    iget-object v2, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3e4ccccd    # 0.2f

    const v8, 0x3e4ccccd    # 0.2f

    const v9, 0x3ecccccd    # 0.4f

    const v11, 0x3f19999a    # 0.6f

    mul-float/2addr v11, v10

    add-float/2addr v9, v11

    invoke-static/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->line(FFFFFFFF)V

    .line 628
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    move-wide/from16 v0, v16

    long-to-double v6, v0

    const-wide v8, 0x4056800000000000L    # 90.0

    const-wide/high16 v16, 0x404e000000000000L    # 60.0

    float-to-double v0, v10

    move-wide/from16 v18, v0

    mul-double v16, v16, v18

    sub-double v8, v8, v16

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v3, v6

    add-float/2addr v2, v3

    .line 629
    const-string v3, "fx_beam"

    invoke-static {v15, v3}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->tele(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, v13, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v9, 0x435c0000    # 220.0f

    mul-float/2addr v9, v10

    add-float v11, v3, v9

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3e800000    # 0.25f

    const v14, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3e800000    # 0.25f

    const v9, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v9

    add-float v15, v3, v2

    const/16 v16, 0x1

    move v9, v4

    move v10, v5

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16

    .line 631
    :cond_4ae
    const-string v2, "kretari"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    sget v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    if-lez v2, :cond_16

    if-eqz v14, :cond_16

    .line 632
    const-string v2, "fx_shock"

    iget-object v3, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v14, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x44610000    # 900.0f

    const/high16 v6, 0x44610000    # 900.0f

    move-wide/from16 v0, v16

    long-to-float v7, v0

    const/high16 v8, 0x40400000    # 3.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x43b40000    # 360.0f

    rem-float/2addr v7, v8

    const v8, 0x3f4ccccd    # 0.8f

    const v9, 0x3ecccccd    # 0.4f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3eb33333    # 0.35f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_16
.end method

.method private static drawBanner(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 11

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 228
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banText:Ljava/lang/String;

    .line 229
    if-nez v3, :cond_7

    .line 236
    :goto_6
    return-void

    .line 230
    :cond_7
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 231
    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_18

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banText:Ljava/lang/String;

    goto :goto_6

    .line 232
    :cond_18
    long-to-float v2, v0

    const/high16 v4, 0x43fa0000    # 500.0f

    div-float/2addr v2, v4

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sget v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banMs:I

    int-to-long v4, v4

    sub-long v0, v4, v0

    long-to-float v0, v0

    const/high16 v1, 0x42f00000    # 120.0f

    div-float/2addr v0, v1

    const v1, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v1

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v7, v2, v0

    .line 233
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/textengine/GLText;->getLength(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 234
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banAt:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    neg-float v0, v0

    neg-float v2, p1

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v4

    const/high16 v4, 0x428c0000    # 70.0f

    sub-float/2addr v2, v4

    invoke-virtual {v1, v0, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 235
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->banAt:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    sget v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->br:F

    sget v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->bg:F

    sget v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->bb:F

    sget-object v8, Lfr/testudo/spacecorsair/textengine/TextSize;->LARGE:Lfr/testudo/spacecorsair/textengine/TextSize;

    invoke-virtual/range {v0 .. v8}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addTextToTextWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLjava/lang/String;FFFFLfr/testudo/spacecorsair/textengine/TextSize;)V

    goto :goto_6
.end method

.method static drawCallout(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 11

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 240
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->drawBanner(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V

    .line 241
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callText:Ljava/lang/String;

    .line 242
    if-nez v3, :cond_a

    .line 250
    :goto_9
    return-void

    .line 243
    :cond_a
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 244
    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_1b

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callText:Ljava/lang/String;

    goto :goto_9

    .line 245
    :cond_1b
    long-to-float v2, v0

    const/high16 v4, 0x43fa0000    # 500.0f

    div-float/2addr v2, v4

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sget v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callMs:I

    int-to-long v4, v4

    sub-long v0, v4, v0

    long-to-float v0, v0

    const/high16 v1, 0x42f00000    # 120.0f

    div-float/2addr v0, v1

    const v1, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v1

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v7, v2, v0

    .line 246
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/textengine/GLText;->getLength(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 248
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callAt:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    neg-float v0, v0

    neg-float v2, p1

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v4

    invoke-virtual {v1, v0, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 249
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callAt:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    sget v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cr:F

    sget v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cg:F

    sget v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->cb:F

    sget-object v8, Lfr/testudo/spacecorsair/textengine/TextSize;->LARGE:Lfr/testudo/spacecorsair/textengine/TextSize;

    invoke-virtual/range {v0 .. v8}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addTextToTextWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLjava/lang/String;FFFFLfr/testudo/spacecorsair/textengine/TextSize;)V

    goto :goto_9
.end method

.method private static enrageCallout(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;I)V
    .registers 11

    .prologue
    const v8, 0x3ecccccd    # 0.4f

    const v3, 0x3eb33333    # 0.35f

    const/high16 v4, 0x3e800000    # 0.25f

    const/4 v7, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 176
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->data(I)[Ljava/lang/String;

    move-result-object v6

    .line 177
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 178
    aget-object v1, v6, v7

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 179
    if-eqz v0, :cond_30

    const/4 v1, 0x2

    aget-object v1, v6, v1

    const v5, 0x3f19999a    # 0.6f

    invoke-static {v0, v1, v2, v5, v8}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    const/4 v1, 0x3

    aget-object v1, v6, v1

    const v5, 0x3f19999a    # 0.6f

    invoke-static {v0, v1, v2, v5, v8}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 180
    :cond_30
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/SoundManager;->playDanger()V

    .line 181
    const/4 v0, 0x0

    aget-object v0, v6, v0

    aget-object v1, v6, v7

    const/16 v5, 0xbb8

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callout(Ljava/lang/String;Ljava/lang/String;FFFI)V

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enrage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v1, v6, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->log(ILjava/lang/String;)V

    .line 183
    return-void
.end method

.method static factionIndex(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I
    .registers 2

    .prologue
    .line 158
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->fi(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I

    move-result v0

    return v0
.end method

.method private static fi(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I
    .registers 2

    .prologue
    .line 162
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->indexOf(Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;)I

    move-result v0

    return v0
.end method

.method static forget(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)V
    .registers 2

    .prologue
    .line 149
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    .line 150
    if-eqz v0, :cond_d

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->calm(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V

    .line 151
    :cond_d
    return-void
.end method

.method private static full(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)[F
    .registers 5

    .prologue
    const v3, 0x3cf5c28f    # 0.03f

    .line 557
    const/4 v0, 0x4

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    mul-float/2addr v2, v3

    aput v2, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    mul-float/2addr v2, v3

    aput v2, v0, v1

    const/4 v1, 0x2

    iget v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    mul-float/2addr v2, v3

    aput v2, v0, v1

    const/4 v1, 0x3

    iget v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    mul-float/2addr v2, v3

    aput v2, v0, v1

    return-object v0
.end method

.method private static kit(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;Lfr/testudo/spacecorsair/business/player/PlayerShip;JFILjava/lang/String;[Ljava/lang/String;IIZ)V
    .registers 27

    .prologue
    .line 346
    const-string v2, "spartan"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    .line 348
    if-eqz p12, :cond_12

    const/16 v2, 0x2ee0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    .line 349
    :cond_12
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_6c

    .line 350
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v2, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 351
    const/4 v2, 0x0

    move v3, v2

    :goto_22
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_79

    .line 352
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 353
    instance-of v5, v2, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v5, :cond_68

    if-eq v2, p0, :cond_68

    iget-boolean v5, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v5, :cond_68

    iget-object v5, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v5

    const v6, 0x45228000    # 2600.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_68

    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_68

    .line 354
    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 355
    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domedWas:Ljava/util/ArrayList;

    iget-boolean v6, v2, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    const/4 v5, 0x1

    iput-boolean v5, v2, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    .line 351
    :cond_68
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_22

    .line 359
    :cond_6c
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_79

    .line 360
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->undome(Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V

    .line 517
    :cond_79
    :goto_79
    return-void

    .line 362
    :cond_7a
    const-string v2, "reaver"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_292

    .line 363
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_cd

    const v2, 0x450fc000    # 2300.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_cd

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_a3

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-gtz v2, :cond_cd

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    const/16 v3, 0x7d0

    if-le v2, v3, :cond_cd

    :cond_a3
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_cd

    .line 364
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_24b

    const/16 v2, 0x36b0

    :goto_af
    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    .line 365
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_257

    const/16 v2, 0x28a

    :goto_b9
    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 366
    const/4 v2, 0x4

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const v7, 0x3e4ccccd    # 0.2f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 368
    :cond_cd
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_25b

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_25b

    move-object v3, p0

    move-object v4, p1

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move/from16 v8, p6

    invoke-static/range {v3 .. v8}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->policePull(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;JF)V

    .line 370
    :cond_e2
    :goto_e2
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-nez v2, :cond_e8

    if-nez p12, :cond_fb

    :cond_e8
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    if-gtz v2, :cond_136

    const v2, 0x45228000    # 2600.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_136

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_136

    .line 371
    :cond_fb
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_286

    const/16 v2, 0x4e20

    :goto_101
    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    .line 372
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_28a

    const/16 v2, 0x13ec

    :goto_10b
    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    .line 373
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_120

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->dir(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 374
    :cond_120
    const/4 v2, 0x0

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 375
    const/4 v2, 0x6

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3ee66666    # 0.45f

    const v7, 0x3e19999a    # 0.15f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 377
    :cond_136
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_149

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v5, p2

    move-wide/from16 v6, p4

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->approach(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;J)V

    .line 378
    :cond_149
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_1a4

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_15b

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    const/16 v3, 0xe10

    if-gt v2, v3, :cond_1a4

    .line 379
    :cond_15b
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-nez v2, :cond_17d

    .line 380
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->dir(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 381
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x41100000    # 9.0f

    mul-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 383
    :cond_17d
    move-object/from16 v0, p2

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    if-nez v2, :cond_1a4

    const v2, 0x4428c000    # 675.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_1a4

    .line 384
    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 385
    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    .line 386
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/engine/SoundManager;->playShockWave()V

    .line 389
    :cond_1a4
    move-object/from16 v0, p2

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enraged:Z

    if-eqz v2, :cond_79

    .line 390
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 391
    move-object/from16 v0, p2

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trailAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xdc

    cmp-long v4, v4, v6

    if-lez v4, :cond_210

    .line 392
    move-object/from16 v0, p2

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trailAt:J

    .line 393
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    const/4 v4, 0x0

    const v5, 0x441d8000    # 630.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 394
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    new-instance v3, Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 395
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x12

    if-le v2, v3, :cond_1f3

    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 396
    :cond_1f3
    const-string v2, "fx_fire_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x43d20000    # 420.0f

    const-wide/16 v8, 0x708

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f0ccccd    # 0.55f

    const v12, 0x3e4ccccd    # 0.2f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 398
    :cond_210
    const/4 v2, 0x0

    move v3, v2

    :goto_212
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v3, v2, :cond_79

    .line 399
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->trail:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const/high16 v4, 0x43660000    # 230.0f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_28e

    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, v3

    move-wide/from16 v0, p4

    long-to-float v3, v0

    mul-float/2addr v2, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const/4 v3, 0x1

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    goto/16 :goto_79

    .line 364
    :cond_24b
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_253

    const/16 v2, 0x3a98

    goto/16 :goto_af

    :cond_253
    const/16 v2, 0x2710

    goto/16 :goto_af

    .line 365
    :cond_257
    const/16 v2, 0x7d0

    goto/16 :goto_b9

    .line 369
    :cond_25b
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_e2

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_27e

    const v2, 0x3a51b717    # 8.0E-4f

    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-long v4, v4

    move-wide/from16 v0, p4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-float v4, v4

    mul-float/2addr v2, v4

    :goto_277
    move-object/from16 v0, p3

    invoke-static {v0, v3, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->pull(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;F)V

    goto/16 :goto_e2

    :cond_27e
    const v2, 0x3bc49ba6    # 0.006f

    move-wide/from16 v0, p4

    long-to-float v4, v0

    mul-float/2addr v2, v4

    goto :goto_277

    .line 371
    :cond_286
    const/16 v2, 0x3e80

    goto/16 :goto_101

    .line 372
    :cond_28a
    const/16 v2, 0xa28

    goto/16 :goto_10b

    .line 398
    :cond_28e
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_212

    .line 402
    :cond_292
    const-string v2, "kretari"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_372

    .line 403
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_2e6

    const v2, 0x453b8000    # 3000.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_2e6

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_2e6

    .line 404
    const/16 v2, 0x32c8

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    .line 405
    const/16 v2, 0xfa0

    sput v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    .line 406
    const/4 v2, 0x4

    aget-object v4, p9, v2

    const v5, 0x3f4ccccd    # 0.8f

    const v6, 0x3ecccccd    # 0.4f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 407
    const-string v2, "fx_spore_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x45480000    # 3200.0f

    const-wide/16 v8, 0x384

    const/high16 v10, 0x3f400000    # 0.75f

    const v11, 0x3ecccccd    # 0.4f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 409
    :cond_2e6
    if-eqz p12, :cond_334

    .line 410
    const/16 v2, 0x1f40

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    .line 411
    const/4 v2, 0x0

    :goto_2ef
    const/4 v3, 0x4

    if-ge v2, v3, :cond_334

    .line 412
    iget v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->level:I

    invoke-static {v3}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newAlienRat(I)Lfr/testudo/spacecorsair/business/ennemis/AlienRat;

    move-result-object v3

    .line 413
    int-to-double v4, v2

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 414
    iget-object v6, v3, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    const/high16 v8, 0x43d20000    # 420.0f

    mul-float/2addr v7, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x43d20000    # 420.0f

    mul-float/2addr v4, v5

    invoke-virtual {v6, v7, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 415
    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->updateSapCoords()V

    .line 416
    move-object/from16 v0, p3

    invoke-virtual {v3, v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    .line 417
    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->addToCurrentLevel()V

    .line 418
    move-object/from16 v0, p2

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 411
    add-int/lit8 v2, v2, 0x1

    goto :goto_2ef

    .line 421
    :cond_334
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_362

    .line 422
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_342
    :goto_342
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-boolean v4, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v4, :cond_342

    iget-object v4, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    iput v4, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->spin:F

    goto :goto_342

    .line 423
    :cond_362
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWarpOut;->startAll(Ljava/util/List;)V

    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->mirror:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto/16 :goto_79

    .line 424
    :cond_372
    const-string v2, "varn"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_453

    .line 425
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_3c2

    const v2, 0x45228000    # 2600.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_3c2

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_3c2

    .line 426
    const/16 v2, 0x2328

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    .line 427
    const/4 v2, 0x0

    :goto_396
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3b2

    .line 428
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->spin:F

    add-int/lit8 v5, v2, -0x1

    mul-int/lit16 v5, v5, 0x12c

    int-to-float v5, v5

    const v6, 0x443b8000    # 750.0f

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 429
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->mine(Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 427
    add-int/lit8 v2, v2, 0x1

    goto :goto_396

    .line 431
    :cond_3b2
    const/4 v2, 0x4

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3eb33333    # 0.35f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 433
    :cond_3c2
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    if-gtz v2, :cond_3f1

    const v2, 0x453b8000    # 3000.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_3f1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_3f1

    .line 434
    const/16 v2, 0x3a98

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    const/16 v2, 0xfa0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 435
    const/4 v2, 0x6

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3eb33333    # 0.35f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 437
    :cond_3f1
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_434

    const v2, 0x3e0f5c29    # 0.14f

    :goto_3fa
    iput v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->a:F

    .line 438
    if-eqz p12, :cond_43d

    .line 439
    const/4 v2, 0x0

    :goto_3ff
    const/16 v3, 0x8

    if-ge v2, v3, :cond_437

    .line 440
    int-to-double v4, v2

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4010000000000000L    # 4.0

    div-double/2addr v4, v6

    .line 441
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x44228000    # 650.0f

    mul-float/2addr v6, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x44228000    # 650.0f

    mul-float/2addr v4, v5

    invoke-virtual {v3, v6, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 442
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->w:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->mine(Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 439
    add-int/lit8 v2, v2, 0x1

    goto :goto_3ff

    .line 437
    :cond_434
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_3fa

    .line 444
    :cond_437
    const/16 v2, 0x1388

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    .line 446
    :cond_43d
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_44e

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v2, v3

    :goto_44a
    iput v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->pouseeForce:F

    goto/16 :goto_79

    :cond_44e
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    goto :goto_44a

    .line 447
    :cond_453
    const-string v2, "ironclad"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_523

    .line 448
    if-eqz p12, :cond_47a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->full(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)[F

    move-result-object v2

    move-object/from16 v0, p2

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v2

    if-eqz v2, :cond_51f

    const-string v2, "BLINDAJE RESTAURADO"

    :goto_46f
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3e99999a    # 0.3f

    invoke-static {p0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 449
    :cond_47a
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_4c2

    const v2, 0x456d8000    # 3800.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_4c2

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_4c2

    .line 450
    const/16 v2, 0x1770

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    const/16 v2, 0x7d0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    const/4 v2, 0x0

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 451
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->artilleryPoint(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Z)V

    .line 452
    const/4 v2, 0x6

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f4ccccd    # 0.8f

    const v7, 0x3e99999a    # 0.3f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 454
    :cond_4c2
    if-lez p10, :cond_79

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-gtz v2, :cond_79

    move-object/from16 v0, p2

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    if-nez v2, :cond_79

    .line 455
    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 456
    const-string v2, "fx_explosion_big_sheet"

    const/16 v3, 0x8

    const/16 v4, 0x40

    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p2

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x44610000    # 900.0f

    const-wide/16 v8, 0x384

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3ecccccd    # 0.4f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 457
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/engine/SoundManager;->playRandomExplode()V

    .line 458
    move-object/from16 v0, p3

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const/high16 v3, 0x43be0000    # 380.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_79

    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    goto/16 :goto_79

    .line 448
    :cond_51f
    const-string v2, "ARMOUR RESTORED"

    goto/16 :goto_46f

    .line 460
    :cond_523
    const-string v2, "helion"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b1

    .line 461
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_58c

    const v2, 0x453b8000    # 3000.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_58c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_58c

    .line 462
    const/16 v2, 0x2ee0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    const/16 v2, 0xbb8

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 463
    move-object/from16 v0, p3

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    move-object/from16 v0, p3

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 464
    const/high16 v3, 0x420c0000    # 35.0f

    sub-float v3, v2, v3

    move-object/from16 v0, p2

    iput v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang0:F

    const/high16 v3, 0x420c0000    # 35.0f

    add-float/2addr v2, v3

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang1:F

    .line 465
    const/4 v2, 0x4

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f666666    # 0.9f

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 467
    :cond_58c
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_5fe

    .line 468
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p2

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-float v3, v3

    const v4, 0x453b8000    # 3000.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 469
    move-object/from16 v0, p2

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang0:F

    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang1:F

    move-object/from16 v0, p2

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->ang0:F

    sub-float/2addr v4, v5

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    .line 470
    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v3, v4

    float-to-double v4, v3

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, v6

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v3, v4

    .line 471
    sub-float v2, v3, v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_5fe

    const/high16 v2, 0x45480000    # 3200.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_5fe

    .line 472
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModResolute;->lanceHit:Z

    .line 473
    :try_start_5e7
    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    move-wide/from16 v0, p4

    long-to-float v3, v0

    mul-float/2addr v2, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const/4 v3, 0x1

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V
    :try_end_5fb
    .catchall {:try_start_5e7 .. :try_end_5fb} :catchall_6ac

    const/4 v2, 0x0

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModResolute;->lanceHit:Z

    .line 476
    :cond_5fe
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    if-gtz v2, :cond_62d

    const v2, 0x455ac000    # 3500.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_62d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_62d

    .line 477
    const/16 v2, 0x1f40

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    const/16 v2, 0x384

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    .line 478
    const/4 v2, 0x6

    aget-object v4, p9, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f666666    # 0.9f

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 480
    :cond_62d
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_662

    .line 481
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->dir(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 482
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    neg-float v3, v3

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 484
    :cond_662
    if-eqz p12, :cond_66f

    const/16 v2, 0x9c4

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    const/4 v2, 0x0

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 485
    :cond_66f
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_79

    .line 486
    const v2, 0x453b8000    # 3000.0f

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p2

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    int-to-float v4, v4

    const v5, 0x451c4000    # 2500.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    .line 487
    move-object/from16 v0, p2

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    if-nez v3, :cond_79

    sub-float v2, p6, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x43340000    # 180.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_79

    .line 488
    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 489
    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    goto/16 :goto_79

    .line 473
    :catchall_6ac
    move-exception v2

    const/4 v3, 0x0

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModResolute;->lanceHit:Z

    throw v2

    .line 492
    :cond_6b1
    const-string v2, "warden"

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_79

    .line 493
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    if-gtz v2, :cond_6ee

    const v2, 0x45228000    # 2600.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_6ee

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_6ee

    .line 494
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_7cf

    const/16 v2, 0x3a98

    :goto_6d4
    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    const/16 v2, 0xbb8

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 495
    const/4 v2, 0x4

    aget-object v4, p9, v2

    const/high16 v5, 0x3f000000    # 0.5f

    const v6, 0x3f333333    # 0.7f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 497
    :cond_6ee
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_7d3

    iget-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_7d3

    move-object v3, p0

    move-object v4, p1

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move/from16 v8, p6

    invoke-static/range {v3 .. v8}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->policePull(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;JF)V

    .line 499
    :cond_703
    :goto_703
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    if-gtz v2, :cond_733

    const v2, 0x453b8000    # 3000.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_733

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_733

    .line 500
    const/16 v2, 0x2ee0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    .line 501
    const/16 v2, 0xfa0

    move-object/from16 v0, p3

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->lockBoost(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V

    .line 502
    const/4 v2, 0x6

    aget-object v4, p9, v2

    const/high16 v5, 0x3f000000    # 0.5f

    const v6, 0x3f333333    # 0.7f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 504
    :cond_733
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->c:I

    if-gtz v2, :cond_77c

    const v2, 0x45834000    # 4200.0f

    cmpg-float v2, p6, v2

    if-gez v2, :cond_77c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_77c

    .line 505
    const/16 v2, 0x2328

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->c:I

    const/16 v2, 0x4b0

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    const/4 v2, 0x0

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 506
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 507
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 508
    const/16 v2, 0x8

    aget-object v4, p9, v2

    const/high16 v5, 0x3f000000    # 0.5f

    const v6, 0x3f333333    # 0.7f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, p0

    move/from16 v3, p7

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 510
    :cond_77c
    if-lez p11, :cond_7ba

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-gtz v2, :cond_7ba

    move-object/from16 v0, p2

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    if-nez v2, :cond_7ba

    .line 511
    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->hitDone:Z

    .line 512
    move-object/from16 v0, p3

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p1:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p2

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->p2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->segDist(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const/high16 v3, 0x430c0000    # 140.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_7b3

    move-object/from16 v0, p3

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    move-object/from16 v0, p3

    invoke-static {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModV34;->skillHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;FZ)V

    .line 513
    :cond_7b3
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/engine/SoundManager;->playElectricSpark()V

    .line 515
    :cond_7ba
    if-eqz p12, :cond_79

    const/16 v2, 0x1770

    move-object/from16 v0, p3

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->lockBoost(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V

    sget v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    const/16 v3, 0x1770

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    goto/16 :goto_79

    .line 494
    :cond_7cf
    const/16 v2, 0x2710

    goto/16 :goto_6d4

    .line 498
    :cond_7d3
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_703

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    const v3, 0x3ba3d70a    # 0.005f

    move-wide/from16 v0, p4

    long-to-float v4, v0

    mul-float/2addr v3, v4

    move-object/from16 v0, p3

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->pull(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;F)V

    goto/16 :goto_703
.end method

.method private static lockBoost(Lfr/testudo/spacecorsair/business/player/PlayerShip;I)V
    .registers 3

    .prologue
    .line 107
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    if-gtz v0, :cond_8

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->boostWas:Z

    .line 108
    :cond_8
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    .line 109
    return-void
.end method

.method private static log(ILjava/lang/String;)V
    .registers 5

    .prologue
    .line 209
    const-string v0, "corsair_nodialog"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "ModTitanAI"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v2, v2, p0

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :cond_2a
    return-void
.end method

.method private static mine(Lfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 5

    .prologue
    .line 667
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newMine()Lfr/testudo/spacecorsair/business/world/Mine;

    move-result-object v0

    new-instance v1, Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    const v2, 0x3d4ccccd    # 0.05f

    sget-object v3, Lfr/testudo/spacecorsair/business/ennemis/MineSpec;->MINESPEC_2:Lfr/testudo/spacecorsair/business/ennemis/MineSpec;

    invoke-virtual {v0, p0, v1, v2, v3}, Lfr/testudo/spacecorsair/business/world/Mine;->init(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FLfr/testudo/spacecorsair/business/ennemis/MineSpec;)Lfr/testudo/spacecorsair/business/world/Mine;

    move-result-object v0

    .line 668
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1f} :catch_20

    .line 672
    :goto_1f
    return-void

    .line 669
    :catch_20
    move-exception v0

    goto :goto_1f
.end method

.method private static plateX(I)F
    .registers 3

    .prologue
    .line 560
    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_d

    const/4 v0, -0x1

    :goto_5
    mul-int/lit16 v0, v0, 0x5dc

    int-to-float v0, v0

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v1

    return v0

    :cond_d
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private static plateY(I)F
    .registers 3

    .prologue
    .line 561
    const/4 v0, 0x2

    if-ge p0, v0, :cond_c

    const/4 v0, -0x1

    :goto_4
    mul-int/lit16 v0, v0, 0x5dc

    int-to-float v0, v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v1

    return v0

    :cond_c
    const/4 v0, 0x1

    goto :goto_4
.end method

.method private static policePull(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;JF)V
    .registers 9

    .prologue
    .line 639
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModBal;->policeNear(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)F

    move-result v0

    cmpg-float v0, p5, v0

    if-gtz v0, :cond_9

    .line 641
    :goto_8
    return-void

    .line 640
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    const v1, 0x3b449ba6    # 0.003f

    long-to-float v2, p3

    mul-float/2addr v1, v2

    invoke-static {p2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->pull(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;F)V

    goto :goto_8
.end method

.method private static pull(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/engine/Vector2;F)V
    .registers 6

    .prologue
    .line 644
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->dir(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 645
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, p2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->v:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 646
    return-void
.end method

.method static rangePoint(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FF)V
    .registers 10

    .prologue
    .line 55
    iget v0, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 56
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 57
    const v3, 0x3a83126f    # 0.001f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_25

    iget v0, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v0, p3

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 60
    :goto_24
    return-void

    .line 58
    :cond_25
    invoke-static {p4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {p3, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 59
    iget v4, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v3

    div-float/2addr v0, v2

    add-float/2addr v0, v4

    iget v4, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v3

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    invoke-virtual {p0, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_24
.end method

.method static resetPlayer(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 113
    if-eqz p0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    if-ltz v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->radarPortee:I

    .line 114
    :cond_b
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    .line 115
    sput v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    .line 116
    sput v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    .line 117
    sput v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    .line 118
    return-void
.end method

.method private static run(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 22

    .prologue
    .line 310
    invoke-static/range {p0 .. p1}, Lfr/testudo/spacecorsair/mod/ModLive;->titanHostile(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)Z

    move-result v11

    .line 311
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v8

    .line 312
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->fi(Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)I

    move-result v9

    .line 313
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v10, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 314
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2b

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->pouseeForce:F

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->baseForce:F

    .line 315
    :cond_2b
    const-string v2, "ironclad"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    if-nez v2, :cond_41

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->full(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)[F

    move-result-object v2

    move-object/from16 v0, p2

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->plates:[F

    .line 316
    :cond_41
    if-eqz v11, :cond_4a

    const v2, 0x45bb8000    # 6000.0f

    cmpl-float v2, v8, v2

    if-lez v2, :cond_98

    .line 317
    :cond_4a
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-gtz v2, :cond_70

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-gtz v2, :cond_70

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-gtz v2, :cond_70

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->a:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_70

    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_77

    :cond_70
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->calm(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V

    .line 318
    :cond_77
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    if-eqz v2, :cond_90

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p3

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v5, p2

    move-wide/from16 v6, p4

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->approach(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;J)V

    .line 319
    :cond_90
    if-nez v11, :cond_97

    const/4 v2, 0x0

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->engaged:Z

    .line 340
    :cond_97
    :goto_97
    return-void

    .line 322
    :cond_98
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_a9

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    invoke-static/range {v3 .. v8}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->skills(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;JF)V

    .line 323
    :cond_a9
    move-object/from16 v0, p2

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->engaged:Z

    if-nez v2, :cond_ea

    const v2, 0x458ca000    # 4500.0f

    cmpg-float v2, v8, v2

    if-gez v2, :cond_ea

    .line 324
    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->engaged:Z

    .line 325
    invoke-static {v9}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->data(I)[Ljava/lang/String;

    move-result-object v2

    .line 326
    const-string v3, "spartan"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_cf

    const-string v3, "ironclad"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_191

    :cond_cf
    const/4 v3, 0x4

    aget-object v4, v2, v3

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v5, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->r:F

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v6, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->g:F

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget v7, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->b:F

    move-object/from16 v2, p0

    move v3, v9

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V

    .line 329
    :cond_ea
    :goto_ea
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->a:I

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->b:I

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->c:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->c:I

    .line 330
    move-object/from16 v0, p2

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    move-object/from16 v0, p2

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    .line 331
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    if-lez v2, :cond_128

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act:I

    .line 332
    :cond_128
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    if-lez v2, :cond_13a

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->act2:I

    .line 333
    :cond_13a
    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    if-lez v2, :cond_14c

    move-object/from16 v0, p2

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    int-to-long v2, v2

    sub-long v2, v2, p4

    long-to-int v2, v2

    move-object/from16 v0, p2

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enrageMs:I

    .line 334
    :cond_14c
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_198

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    div-float/2addr v2, v3

    .line 337
    :goto_15e
    move-object/from16 v0, p2

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enraged:Z

    if-nez v3, :cond_19b

    const v3, 0x3e99999a    # 0.3f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_19b

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->take(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Z

    move-result v2

    if-eqz v2, :cond_19b

    const/4 v14, 0x1

    .line 338
    :goto_172
    if-eqz v14, :cond_17e

    const/4 v2, 0x1

    move-object/from16 v0, p2

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->enraged:Z

    move-object/from16 v0, p0

    invoke-static {v0, v9}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->enrageCallout(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;I)V

    .line 339
    :cond_17e
    invoke-static {v9}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->data(I)[Ljava/lang/String;

    move-result-object v11

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    invoke-static/range {v2 .. v14}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->kit(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;Lfr/testudo/spacecorsair/business/player/PlayerShip;JFILjava/lang/String;[Ljava/lang/String;IIZ)V

    goto/16 :goto_97

    .line 327
    :cond_191
    const-string v2, "engaged"

    invoke-static {v9, v2}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->log(ILjava/lang/String;)V

    goto/16 :goto_ea

    .line 334
    :cond_198
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_15e

    .line 337
    :cond_19b
    const/4 v14, 0x0

    goto :goto_172
.end method

.method static say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V
    .registers 5

    .prologue
    .line 172
    invoke-static {p0, p1, p2, p3, p4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 173
    return-void
.end method

.method static screenPoint(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;II)Z
    .registers 13

    .prologue
    const/high16 v5, 0x3f000000    # 0.5f

    .line 44
    iget v0, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 45
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 46
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-lez v3, :cond_23

    const/high16 v3, 0x45480000    # 3200.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_25

    :cond_23
    const/4 v0, 0x0

    .line 51
    :goto_24
    return v0

    .line 47
    :cond_25
    int-to-float v3, p3

    add-int/lit8 v4, p4, -0x1

    int-to-float v4, v4

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    const/high16 v4, 0x432a0000    # 170.0f

    mul-float/2addr v3, v4

    .line 48
    const/high16 v4, 0x442a0000    # 680.0f

    mul-float/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 49
    iget v5, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float v6, v0, v4

    mul-float v7, v1, v3

    sub-float/2addr v6, v7

    div-float/2addr v6, v2

    add-float/2addr v5, v6

    iget v6, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v4

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    div-float/2addr v0, v2

    add-float/2addr v0, v6

    invoke-virtual {p0, v5, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 51
    const/4 v0, 0x1

    goto :goto_24
.end method

.method private static segDist(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;)F
    .registers 11

    .prologue
    .line 656
    iget v0, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 657
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    .line 658
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1a

    invoke-virtual {p0, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    .line 662
    :goto_19
    return v0

    .line 660
    :cond_1a
    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v6, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    iget v6, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v7, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    div-float v2, v5, v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 661
    iget v3, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v3

    iget v3, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v3

    iget v3, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v3

    iget v2, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 662
    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    goto :goto_19
.end method

.method static steer(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;J)V
    .registers 12

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 64
    iget v0, p2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 65
    const v2, 0x3c23d70a    # 0.01f

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v4, v0, v0

    mul-float v5, v1, v1

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 66
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v3, v4

    const/high16 v4, 0x43960000    # 300.0f

    div-float/2addr v3, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 67
    mul-float/2addr v0, v2

    iget v4, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v4

    mul-float/2addr v0, v3

    mul-float/2addr v1, v2

    iget v2, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 68
    return-void
.end method

.method private static t(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Lfr/testudo/spacecorsair/mod/ModTitanAI$T;
    .registers 3

    .prologue
    .line 166
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    .line 167
    if-nez v0, :cond_14

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;-><init>()V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTitanAI;->st:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    :cond_14
    return-object v0
.end method

.method private static tele(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tele_cap_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_2c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tele_cap_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2c
    return-object p1
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    .line 259
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 261
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    if-lez v0, :cond_1c

    .line 262
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    .line 263
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    .line 264
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noBoostMs:I

    if-gtz v0, :cond_1c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->boostWas:Z

    if-eqz v0, :cond_1c

    iput-boolean v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isBoosterEnabled:Z

    .line 266
    :cond_1c
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    if-lez v0, :cond_35

    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    iget-wide v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->nextShootMissileAlowed:J

    sget v2, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_35

    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->noMissileMs:I

    int-to-long v0, v0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->nextShootMissileAlowed:J

    .line 267
    :cond_35
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    if-lez v0, :cond_55

    .line 268
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    .line 269
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    if-gez v0, :cond_48

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->radarPortee:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    .line 270
    :cond_48
    iput v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->radarPortee:I

    .line 271
    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->radarMs:I

    if-gtz v0, :cond_55

    sget v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->radarPortee:I

    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTitanAI;->savedRadar:I

    .line 273
    :cond_55
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->caps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 286
    :cond_5d
    return-void

    .line 274
    :cond_5e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->caps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_68
    :goto_68
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Map$Entry;

    .line 275
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 276
    if-eqz v0, :cond_68

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v2, :cond_68

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_68

    .line 278
    :try_start_85
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    invoke-static {v0, v2, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModCapitals;->guns(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 279
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    invoke-static {v0, v2, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModBal;->holdRange(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 280
    invoke-static {v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModKretari;->tick(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;J)V

    .line 281
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->t(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)Lfr/testudo/spacecorsair/mod/ModTitanAI$T;

    move-result-object v2

    move-object v3, p0

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->run(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;Lfr/testudo/spacecorsair/mod/ModTitanAI$T;Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_a9} :catch_aa

    goto :goto_68

    .line 282
    :catch_aa
    move-exception v0

    goto :goto_68
.end method

.method private static undome(Lfr/testudo/spacecorsair/mod/ModTitanAI$T;)V
    .registers 4

    .prologue
    .line 133
    const/4 v0, 0x0

    move v2, v0

    :goto_2
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_24

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domedWas:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 134
    :cond_24
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domed:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 135
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModTitanAI$T;->domedWas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 136
    return-void
.end method

.method private static use(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;ILjava/lang/String;FFF)V
    .registers 12

    .prologue
    .line 201
    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p3, p4, p5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->say(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 202
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->data(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/16 v5, 0x898

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callout(Ljava/lang/String;Ljava/lang/String;FFFI)V

    .line 203
    const-string v0, "doom_charge"

    const/high16 v1, 0x3f400000    # 0.75f

    const v2, 0x3f99999a    # 1.2f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "skill "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->log(ILjava/lang/String;)V

    .line 205
    return-void
.end method
