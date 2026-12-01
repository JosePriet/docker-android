.class public final Lfr/testudo/spacecorsair/mod/ModShots;
.super Ljava/lang/Object;
.source "ModShots.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModShots$Shot;,
        Lfr/testudo/spacecorsair/mod/ModShots$Gun;
    }
.end annotation


# static fields
.field static final ARC:I = 0x8

.field static final ARTY:I = 0x4

.field static final AUTO:I = 0x1

.field static final BIT:I = 0xa

.field static final BLASTER:I = 0x5

.field static final CHARGE_MS:J = 0x17cL

.field static final DISINT:I = 0x7

.field static final EN:I = 0x20

.field static final E_CRACKLE:I = 0x3

.field static final E_CRAWL:I = 0x4

.field static final E_FIRE:I = 0x1

.field static final E_MARK:I = 0x2

.field static final E_SIZZLE:I = 0x0

.field static final E_SPUTTER:I = 0x5

.field static final FLAK:I = 0x2

.field static final GN:I = 0x40

.field static final G_BOLT:I = 0x2

.field static final G_LINE:I = 0x0

.field static final G_SOFT:I = 0x1

.field static final LANCE:I = 0x6

.field static final LASER:I = 0x9

.field static final LINE_FADE:J = 0x96L

.field static final LINGER_L:J = 0x258L

.field static final LINGER_M:J = 0x12cL

.field static final MAX_LIVE:I = 0x258

.field static final NAME:[Ljava/lang/String;

.field static final RAIL:I = 0x0

.field static final SCALE:[F

.field static final SPINES:I = 0x3

.field private static ang:F

.field private static final beamDone:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final beamTmp:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModShots$Shot;",
            ">;"
        }
    .end annotation
.end field

.field private static budgetImpact:I

.field private static budgetLight:I

.field private static budgetMuzzle:I

.field private static budgetTrail:I

.field private static final bx:[F

.field private static final by:[F

.field private static final count:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final dc:[F

.field private static drawnAt:J

.field private static final eAt:[J

.field private static final eB:[F

.field private static final eEvery:[J

.field private static final eG:[F

.field private static final eLife:[J

.field private static final eNext:[J

.field private static eNextSlot:I

.field private static final eOn:[Lfr/testudo/spacecorsair/business/Element;

.field private static final eR:[F

.field private static final eS:[F

.field private static final eT:[I

.field private static final eX:[F

.field private static final eY:[F

.field private static final gA:[F

.field private static final gAt:[J

.field private static final gB:[F

.field private static final gG:[F

.field private static final gLife:[J

.field private static gNext:I

.field private static final gR:[F

.field private static final gT:[I

.field private static final gW:[F

.field private static final gX1:[F

.field private static final gX2:[F

.field private static final gY1:[F

.field private static final gY2:[F

.field private static final guns:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModShots$Gun;",
            ">;"
        }
    .end annotation
.end field

.field private static final kTmp:[F

.field private static final lastHit:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static lastLog:J

.field private static final list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModShots$Shot;",
            ">;"
        }
    .end annotation
.end field

.field private static final live:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/projectiles/Projectile;",
            "Lfr/testudo/spacecorsair/mod/ModShots$Shot;",
            ">;"
        }
    .end annotation
.end field

.field static final seen:[I

.field private static final spare:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModShots$Shot;",
            ">;"
        }
    .end annotation
.end field

.field private static ux:F

.field private static uy:F


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x3

    const/16 v4, 0x40

    const/16 v3, 0x20

    .line 39
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "rail"

    aput-object v2, v0, v1

    const-string v1, "auto"

    aput-object v1, v0, v6

    const-string v1, "flak"

    aput-object v1, v0, v7

    const-string v1, "spines"

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v2, "arty"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "blaster"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "lance"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "disint"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "arc"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "laser"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "bit"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->NAME:[Ljava/lang/String;

    .line 40
    new-array v0, v5, [F

    fill-array-data v0, :array_10c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->SCALE:[F

    .line 53
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    .line 57
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->count:Ljava/util/WeakHashMap;

    .line 60
    const/16 v0, 0xb

    new-array v0, v0, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    .line 155
    new-array v0, v6, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->kTmp:[F

    .line 308
    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    .line 657
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->lastHit:Ljava/util/WeakHashMap;

    .line 667
    new-array v0, v5, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->dc:[F

    .line 677
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    .line 678
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->beamDone:Ljava/util/IdentityHashMap;

    .line 727
    new-array v0, v4, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gT:[I

    .line 728
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX1:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gY1:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    .line 729
    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gR:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gG:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gB:[F

    new-array v0, v4, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gA:[F

    .line 730
    new-array v0, v4, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gAt:[J

    new-array v0, v4, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    .line 744
    new-array v0, v3, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    .line 745
    new-array v0, v3, [Lfr/testudo/spacecorsair/business/Element;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eOn:[Lfr/testudo/spacecorsair/business/Element;

    .line 746
    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eX:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eY:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eS:[F

    .line 747
    new-array v0, v3, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eAt:[J

    new-array v0, v3, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    new-array v0, v3, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eEvery:[J

    new-array v0, v3, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    .line 835
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->guns:Ljava/util/WeakHashMap;

    .line 880
    const/16 v0, 0x18

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetMuzzle:I

    const/16 v0, 0x18

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    const/16 v0, 0x28

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    sput v7, Lfr/testudo/spacecorsair/mod/ModShots;->budgetLight:I

    return-void

    .line 40
    :array_10c
    .array-data 4
        0x3f800000    # 1.0f
        0x3fc00000    # 1.5f
        0x4019999a    # 2.4f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static beams(J)V
    .registers 32

    .prologue
    .line 681
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->beamDone:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->clear()V

    .line 682
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    if-nez v2, :cond_3d

    const/4 v2, 0x1

    move/from16 v22, v2

    .line 683
    :goto_e
    const/4 v2, 0x0

    move/from16 v23, v2

    :goto_11
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move/from16 v0, v23

    if-ge v0, v2, :cond_214

    .line 684
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    move/from16 v0, v23

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 685
    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/4 v4, 0x7

    if-ne v3, v4, :cond_38

    iget-object v3, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v3, :cond_38

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->beamDone:Ljava/util/IdentityHashMap;

    iget-object v4, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v3, v4}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41

    .line 683
    :cond_38
    :goto_38
    add-int/lit8 v2, v23, 0x1

    move/from16 v23, v2

    goto :goto_11

    .line 682
    :cond_3d
    const/4 v2, 0x0

    move/from16 v22, v2

    goto :goto_e

    .line 686
    :cond_41
    iget-object v7, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 687
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->beamDone:Ljava/util/IdentityHashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v7, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    move/from16 v4, v23

    .line 689
    :goto_51
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v4, v3, :cond_7d

    .line 690
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 691
    iget v5, v3, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/4 v6, 0x7

    if-ne v5, v6, :cond_79

    iget-object v5, v3, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-ne v5, v7, :cond_79

    iget-boolean v5, v3, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->hit:Z

    if-nez v5, :cond_79

    iget-object v5, v3, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-boolean v5, v5, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->removed:Z

    if-nez v5, :cond_79

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 689
    :cond_79
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_51

    .line 693
    :cond_7d
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 694
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->lastHit:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v7}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 695
    if-eqz v3, :cond_144

    const-wide/32 v4, 0xffffff

    and-long v4, v4, p0

    const/4 v6, 0x2

    aget v6, v3, v6

    float-to-long v8, v6

    sub-long/2addr v4, v8

    const-wide/32 v8, 0x1000000

    add-long/2addr v4, v8

    const-wide/32 v8, 0x1000000

    rem-long/2addr v4, v8

    const-wide/16 v8, 0x104

    cmp-long v4, v4, v8

    if-gez v4, :cond_144

    const/4 v4, 0x1

    move v6, v4

    .line 696
    :goto_a7
    if-nez v11, :cond_ab

    if-eqz v6, :cond_38

    .line 698
    :cond_ab
    if-lez v11, :cond_148

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    add-int/lit8 v5, v11, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 699
    :goto_b7
    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModShots;->rampOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v27

    .line 700
    if-eqz v4, :cond_be

    move-object v2, v4

    .line 701
    :cond_be
    iget v0, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    move/from16 v28, v0

    if-eqz v22, :cond_14b

    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v24, v5

    .line 702
    :goto_c8
    iget v5, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    iget v8, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    move/from16 v0, v27

    invoke-static {v5, v8, v2, v0}, Lfr/testudo/spacecorsair/mod/ModShots;->disCol(FFFF)[F

    move-result-object v2

    .line 703
    const/4 v5, 0x0

    aget v8, v2, v5

    const/4 v5, 0x1

    aget v9, v2, v5

    const/4 v5, 0x2

    aget v10, v2, v5

    .line 704
    iget-object v2, v7, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, v7, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v12, 0x44bb8000    # 1500.0f

    invoke-static {v2, v5, v12}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 705
    const/4 v2, 0x0

    .line 706
    if-eqz v4, :cond_119

    iget-wide v12, v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    sub-long v12, p0, v12

    const-wide/16 v14, 0x140

    cmp-long v5, v12, v14

    if-gez v5, :cond_119

    .line 707
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    iget v12, v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    iget-object v13, v7, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v13, v13, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v14, v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sx:F

    sub-float/2addr v13, v14

    add-float/2addr v12, v13

    aput v12, v5, v2

    .line 708
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    iget v12, v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    iget-object v7, v7, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sy:F

    sub-float v4, v7, v4

    add-float/2addr v4, v12

    aput v4, v5, v2

    .line 709
    const/4 v2, 0x1

    .line 711
    :cond_119
    add-int/lit8 v5, v11, -0x1

    move v4, v2

    :goto_11c
    if-ltz v5, :cond_157

    const/16 v2, 0xe

    if-ge v4, v2, :cond_157

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    aput v2, v7, v4

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    aput v2, v7, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v5, -0x1

    move v5, v2

    goto :goto_11c

    .line 695
    :cond_144
    const/4 v4, 0x0

    move v6, v4

    goto/16 :goto_a7

    .line 698
    :cond_148
    const/4 v4, 0x0

    goto/16 :goto_b7

    .line 701
    :cond_14b
    const/high16 v5, 0x3f800000    # 1.0f

    const v8, 0x3fcccccd    # 1.6f

    mul-float v8, v8, v27

    add-float/2addr v5, v8

    move/from16 v24, v5

    goto/16 :goto_c8

    .line 712
    :cond_157
    if-eqz v6, :cond_215

    const/16 v2, 0x10

    if-ge v4, v2, :cond_215

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    const/4 v5, 0x0

    aget v5, v3, v5

    aput v5, v2, v4

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    const/4 v5, 0x1

    aget v3, v3, v5

    aput v3, v2, v4

    add-int/lit8 v2, v4, 0x1

    move/from16 v25, v2

    .line 713
    :goto_16f
    const/4 v2, 0x0

    move/from16 v26, v2

    :goto_172
    add-int/lit8 v2, v26, 0x1

    move/from16 v0, v25

    if-ge v2, v0, :cond_1ec

    .line 714
    if-nez v26, :cond_1d5

    const/4 v2, 0x0

    move v3, v2

    :goto_17c
    if-nez v26, :cond_1e1

    const/4 v2, 0x0

    .line 715
    :goto_17f
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    aget v4, v4, v26

    add-float/2addr v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    aget v4, v4, v26

    add-float/2addr v4, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    add-int/lit8 v5, v26, 0x1

    aget v5, v2, v5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    add-int/lit8 v6, v26, 0x1

    aget v6, v2, v6

    .line 716
    if-nez v22, :cond_1a6

    const-string v2, "fx_beam"

    const/high16 v7, 0x41300000    # 11.0f

    mul-float v7, v7, v28

    mul-float v7, v7, v24

    const v11, 0x3ee66666    # 0.45f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 717
    :cond_1a6
    const v2, 0x3f0ccccd    # 0.55f

    const v7, 0x3ecccccd    # 0.4f

    mul-float v7, v7, v27

    add-float/2addr v2, v7

    .line 718
    const-string v11, "fx_beamcore"

    const v7, 0x404ccccd    # 3.2f

    mul-float v7, v7, v28

    mul-float v16, v7, v24

    invoke-static {v8, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    invoke-static {v9, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    invoke-static {v10, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v19

    const v20, 0x3f733333    # 0.95f

    const/16 v21, 0x1

    move v12, v3

    move v13, v4

    move v14, v5

    move v15, v6

    invoke-static/range {v11 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 713
    add-int/lit8 v2, v26, 0x1

    move/from16 v26, v2

    goto :goto_172

    .line 714
    :cond_1d5
    const/high16 v2, -0x3f400000    # -6.0f

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float v2, v2, v28

    move v3, v2

    goto :goto_17c

    :cond_1e1
    const/high16 v2, -0x3f400000    # -6.0f

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float v2, v2, v28

    goto :goto_17f

    .line 720
    :cond_1ec
    if-lez v25, :cond_38

    if-nez v22, :cond_38

    const-string v2, "fx_glow"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    add-int/lit8 v4, v25, -0x1

    aget v3, v3, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    add-int/lit8 v5, v25, -0x1

    aget v4, v4, v5

    const/high16 v5, 0x42080000    # 34.0f

    mul-float v5, v5, v28

    mul-float v5, v5, v24

    const/high16 v6, 0x42080000    # 34.0f

    mul-float v6, v6, v28

    mul-float v6, v6, v24

    const/4 v7, 0x0

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_38

    .line 722
    :cond_214
    return-void

    :cond_215
    move/from16 v25, v4

    goto/16 :goto_16f
.end method

.method private static body(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    .registers 25

    .prologue
    .line 333
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 334
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShots;->dir(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 335
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    .line 336
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    if-nez v2, :cond_92

    const/4 v2, 0x1

    move/from16 v22, v2

    .line 337
    :goto_2a
    if-nez v22, :cond_96

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    if-lez v2, :cond_96

    const/4 v2, 0x1

    move/from16 v21, v2

    .line 338
    :goto_33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move-object/from16 v0, p0

    iget-wide v10, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    sub-long v18, v2, v10

    .line 339
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    packed-switch v2, :pswitch_data_434

    .line 401
    :pswitch_44
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-wide/from16 v0, v18

    long-to-float v6, v0

    const/high16 v10, 0x43fa0000    # 500.0f

    div-float/2addr v6, v10

    sub-float/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 402
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v6, v6, v23

    const/high16 v11, 0x3e800000    # 0.25f

    const v12, 0x3f19999a    # 0.6f

    mul-float/2addr v10, v12

    add-float/2addr v10, v11

    if-nez v22, :cond_430

    const/4 v11, 0x1

    :goto_68
    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    .line 403
    const-string v3, "fx_core"

    const/high16 v2, 0x41300000    # 11.0f

    mul-float v6, v2, v23

    const/high16 v2, 0x41300000    # 11.0f

    mul-float v2, v2, v23

    const/4 v14, 0x0

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-static {v7, v10}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-static {v8, v7}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v10

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-static {v9, v7}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    move v7, v2

    move v8, v14

    move v9, v15

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 407
    :cond_91
    :goto_91
    return-void

    .line 336
    :cond_92
    const/4 v2, 0x0

    move/from16 v22, v2

    goto :goto_2a

    .line 337
    :cond_96
    const/4 v2, 0x0

    move/from16 v21, v2

    goto :goto_33

    .line 341
    :pswitch_9a
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float v6, v6, v23

    const v10, 0x3f733333    # 0.95f

    if-nez v22, :cond_c9

    const/4 v11, 0x1

    :goto_ac
    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    .line 342
    if-nez v22, :cond_91

    const-string v3, "fx_core"

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v6, v2, v23

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v7, v2, v23

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_91

    .line 341
    :cond_c9
    const/4 v11, 0x0

    goto :goto_ac

    .line 345
    :pswitch_cb
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->n:I

    rem-int/lit8 v2, v2, 0x3

    if-nez v2, :cond_f9

    const/4 v2, 0x1

    move v11, v2

    .line 346
    :goto_d5
    if-eqz v11, :cond_fc

    const/16 v2, 0x40

    :goto_d9
    int-to-float v2, v2

    mul-float v3, v2, v23

    .line 347
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    mul-float/2addr v2, v3

    sub-float v2, v4, v2

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    mul-float/2addr v3, v6

    sub-float v3, v5, v3

    if-eqz v11, :cond_ff

    const/high16 v6, 0x40900000    # 4.5f

    :goto_ea
    mul-float v6, v6, v23

    if-eqz v11, :cond_102

    const/high16 v10, 0x3f800000    # 1.0f

    :goto_f0
    if-eqz v11, :cond_106

    if-nez v22, :cond_106

    const/4 v11, 0x1

    :goto_f5
    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    goto :goto_91

    .line 345
    :cond_f9
    const/4 v2, 0x0

    move v11, v2

    goto :goto_d5

    .line 346
    :cond_fc
    const/16 v2, 0x1c

    goto :goto_d9

    .line 347
    :cond_ff
    const/high16 v6, 0x40400000    # 3.0f

    goto :goto_ea

    :cond_102
    const v10, 0x3f19999a    # 0.6f

    goto :goto_f0

    :cond_106
    const/4 v11, 0x0

    goto :goto_f5

    .line 351
    :pswitch_108
    const-string v3, "fx_core"

    const/high16 v2, 0x41500000    # 13.0f

    mul-float v6, v2, v23

    const/high16 v2, 0x41500000    # 13.0f

    mul-float v7, v2, v23

    const/4 v8, 0x0

    const v9, 0x3e23d70a    # 0.16f

    const v10, 0x3e051eb8    # 0.13f

    const v11, 0x3de147ae    # 0.11f

    const v12, 0x3f733333    # 0.95f

    const/4 v13, 0x0

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 352
    const-string v6, "fx_core"

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    add-float v7, v4, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    add-float v8, v5, v2

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v9, v2, v23

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v10, v2, v23

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f266666    # 0.65f

    const v14, 0x3e99999a    # 0.3f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    invoke-static/range {v6 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 353
    if-eqz v21, :cond_91

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->n:I

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_91

    const-wide/16 v2, 0x32

    div-long v2, v18, v2

    const-wide/16 v6, 0x1

    and-long/2addr v2, v6

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-nez v2, :cond_91

    .line 354
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    .line 355
    const-string v3, "fx_smoke"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x43e10000    # 450.0f

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v9, v2, v23

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v10, v2, v23

    const v11, 0x3ee66666    # 0.45f

    const v12, 0x3ed70a3d    # 0.42f

    const v13, 0x3ecccccd    # 0.4f

    const v14, 0x3e8f5c29    # 0.28f

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v3 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_91

    .line 359
    :pswitch_18e
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v3, 0x42080000    # 34.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v2, v4, v2

    sget v3, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v6, 0x42080000    # 34.0f

    mul-float/2addr v3, v6

    mul-float v3, v3, v23

    sub-float v3, v5, v3

    const v6, 0x40266666    # 2.6f

    mul-float v6, v6, v23

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f333333    # 0.7f

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3f666666    # 0.9f

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    goto/16 :goto_91

    .line 362
    :pswitch_1b6
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v2, v4, v2

    sget v3, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v6, 0x41c00000    # 24.0f

    mul-float/2addr v3, v6

    mul-float v3, v3, v23

    sub-float v3, v5, v3

    const/high16 v6, 0x40400000    # 3.0f

    mul-float v6, v6, v23

    const v10, 0x3f733333    # 0.95f

    if-nez v22, :cond_209

    const/4 v11, 0x1

    :goto_1d2
    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    .line 363
    if-eqz v21, :cond_91

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v10

    if-gez v2, :cond_91

    .line 364
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    .line 365
    const-string v10, "fx_glow"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x43be0000    # 380.0f

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v16, v2, v23

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float v17, v2, v23

    const v21, 0x3e6147ae    # 0.22f

    const/16 v22, 0x1

    const/16 v23, 0x0

    move v11, v4

    move v12, v5

    move/from16 v18, v7

    move/from16 v19, v8

    move/from16 v20, v9

    invoke-static/range {v10 .. v23}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_91

    .line 362
    :cond_209
    const/4 v11, 0x0

    goto :goto_1d2

    .line 369
    :pswitch_20b
    const-string v10, "fx_bolt"

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v14, v2, v23

    sget v15, Lfr/testudo/spacecorsair/mod/ModShots;->ang:F

    const v16, 0x3e6147ae    # 0.22f

    const v17, 0x3e6147ae    # 0.22f

    const v18, 0x3e75c28f    # 0.24f

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    move v11, v4

    move v12, v5

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 370
    const-string v10, "fx_core"

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v11, v4, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v12, v5, v2

    const/high16 v2, 0x41700000    # 15.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x41700000    # 15.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v7, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v8, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v9, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x1

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 371
    if-nez v22, :cond_28e

    const-string v10, "fx_glow"

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v11, v4, v2

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    sub-float v12, v5, v2

    const/high16 v2, 0x42080000    # 34.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x42080000    # 34.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const/high16 v19, 0x3f000000    # 0.5f

    const/16 v20, 0x1

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 372
    :cond_28e
    if-eqz v21, :cond_91

    .line 373
    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    .line 374
    const-string v2, "fx_smoke"

    sget v3, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v3, v6

    mul-float v3, v3, v23

    sub-float v3, v4, v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v4, v6

    mul-float v4, v4, v23

    sub-float v4, v5, v4

    const/high16 v5, -0x3e900000    # -15.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    const/high16 v6, -0x3e900000    # -15.0f

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    const v7, 0x44a28000    # 1300.0f

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v8, v8, v23

    const/high16 v9, 0x42380000    # 46.0f

    mul-float v9, v9, v23

    const/high16 v10, 0x3f000000    # 0.5f

    const v11, 0x3ef5c28f    # 0.48f

    const v12, 0x3eeb851f    # 0.46f

    const v13, 0x3ec28f5c    # 0.38f

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_91

    .line 378
    :pswitch_2d7
    const-string v10, "fx_glow"

    const/high16 v2, 0x42100000    # 36.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x42100000    # 36.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const v19, 0x3f59999a    # 0.85f

    const/16 v20, 0x1

    move v11, v4

    move v12, v5

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 379
    const v2, 0x3f4ccccd    # 0.8f

    const v3, 0x3f933333    # 1.15f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    .line 380
    const-string v10, "fx_core"

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, v23

    mul-float v13, v3, v2

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, v23

    mul-float v14, v3, v2

    const/4 v15, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v7, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v8, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v9, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x1

    move v11, v4

    move v12, v5

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 381
    if-nez v22, :cond_91

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v10

    if-gez v2, :cond_91

    .line 382
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v10

    double-to-float v2, v2

    .line 383
    float-to-double v10, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v3, v10

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v3, v6

    mul-float v3, v3, v23

    add-float v12, v4, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    mul-float v2, v2, v23

    add-float v13, v5, v2

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v14, v2, v23

    const v2, 0x3f99999a    # 1.2f

    mul-float v15, v2, v23

    const v19, 0x3f4ccccd    # 0.8f

    const/16 v20, 0x0

    move v10, v4

    move v11, v5

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModShots;->bolt(FFFFFFFFFFZ)V

    goto/16 :goto_91

    .line 388
    :pswitch_375
    const-string v10, "fx_core"

    const/high16 v2, 0x41880000    # 17.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x41880000    # 17.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x1

    move v11, v4

    move v12, v5

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 389
    if-nez v22, :cond_91

    const-string v10, "fx_glow"

    const/high16 v2, 0x42300000    # 44.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x42300000    # 44.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const v19, 0x3f19999a    # 0.6f

    const/16 v20, 0x1

    move v11, v4

    move v12, v5

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_91

    .line 392
    :pswitch_3ae
    const-string v3, "fx_core"

    const/high16 v2, 0x41100000    # 9.0f

    mul-float v6, v2, v23

    const/high16 v2, 0x41100000    # 9.0f

    mul-float v2, v2, v23

    const/4 v14, 0x0

    const v10, 0x3ecccccd    # 0.4f

    invoke-static {v7, v10}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const v7, 0x3ecccccd    # 0.4f

    invoke-static {v8, v7}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v10

    const v7, 0x3ecccccd    # 0.4f

    invoke-static {v9, v7}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v11

    const v12, 0x3f666666    # 0.9f

    const/4 v13, 0x1

    move v7, v2

    move v8, v14

    move v9, v15

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_91

    .line 395
    :pswitch_3da
    if-eqz v22, :cond_40e

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v23

    const v10, 0x3f333333    # 0.7f

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    .line 397
    :goto_3ef
    if-nez v22, :cond_91

    const-string v10, "fx_glow"

    const/high16 v2, 0x42100000    # 36.0f

    mul-float v13, v2, v23

    const/high16 v2, 0x42100000    # 36.0f

    mul-float v14, v2, v23

    const/4 v15, 0x0

    const v19, 0x3f333333    # 0.7f

    const/16 v20, 0x1

    move v11, v4

    move v12, v5

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_91

    .line 396
    :cond_40e
    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v14, v2, v23

    const v2, 0x4019999a    # 2.4f

    mul-float v15, v2, v23

    const v19, 0x3f733333    # 0.95f

    const/16 v20, 0x1

    move v12, v4

    move v13, v5

    move/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-static/range {v10 .. v20}, Lfr/testudo/spacecorsair/mod/ModShots;->bolt(FFFFFFFFFFZ)V

    goto :goto_3ef

    .line 402
    :cond_430
    const/4 v11, 0x0

    goto/16 :goto_68

    .line 339
    nop

    :pswitch_data_434
    .packed-switch 0x0
        :pswitch_9a
        :pswitch_cb
        :pswitch_108
        :pswitch_1b6
        :pswitch_20b
        :pswitch_2d7
        :pswitch_375
        :pswitch_3ae
        :pswitch_3da
        :pswitch_44
        :pswitch_18e
    .end packed-switch
.end method

.method static bolt(FFFFFFFFFFZ)V
    .registers 28

    .prologue
    .line 312
    sub-float v13, p2, p0

    sub-float v14, p3, p1

    .line 313
    mul-float v2, v13, v13

    mul-float v3, v14, v14

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v15, v2

    .line 314
    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float v2, v15, v2

    if-gez v2, :cond_16

    .line 330
    :cond_15
    :goto_15
    return-void

    .line 315
    :cond_16
    const/4 v2, 0x3

    const/16 v3, 0xc

    const/high16 v4, 0x428c0000    # 70.0f

    div-float v4, v15, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 316
    neg-float v2, v14

    div-float v3, v2, v15

    div-float v4, v13, v15

    .line 317
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    const/4 v5, 0x0

    aput p0, v2, v5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    const/4 v5, 0x0

    aput p1, v2, v5

    .line 318
    const/4 v2, 0x1

    :goto_39
    move/from16 v0, v16

    if-ge v2, v0, :cond_62

    .line 319
    int-to-float v5, v2

    move/from16 v0, v16

    int-to-float v6, v0

    div-float/2addr v5, v6

    move/from16 v0, p4

    neg-float v6, v0

    move/from16 v0, p4

    invoke-static {v6, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    .line 320
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    mul-float v8, v13, v5

    add-float v8, v8, p0

    mul-float v9, v3, v6

    add-float/2addr v8, v9

    aput v8, v7, v2

    .line 321
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    mul-float/2addr v5, v14

    add-float v5, v5, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    aput v5, v7, v2

    .line 318
    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    .line 323
    :cond_62
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    aput p2, v2, v16

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    aput p3, v2, v16

    .line 324
    const/4 v2, 0x0

    move v12, v2

    :goto_6c
    move/from16 v0, v16

    if-ge v12, v0, :cond_97

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    aget v2, v2, v12

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    aget v3, v3, v12

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    add-int/lit8 v5, v12, 0x1

    aget v4, v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    add-int/lit8 v6, v12, 0x1

    aget v5, v5, v6

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    add-int/lit8 v2, v12, 0x1

    move v12, v2

    goto :goto_6c

    .line 325
    :cond_97
    if-eqz p10, :cond_15

    const/4 v2, 0x3

    move/from16 v0, v16

    if-le v0, v2, :cond_15

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fdccccccccccccdL    # 0.45

    cmpg-double v2, v2, v4

    if-gez v2, :cond_15

    .line 326
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    add-int/lit8 v4, v16, -0x2

    int-to-double v4, v4

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v5, v2, 0x1

    .line 327
    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3e8f5c29    # 0.28f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float v6, v15, v2

    float-to-double v2, v14

    float-to-double v8, v13

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    add-float v7, v2, v3

    .line 328
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    aget v2, v2, v5

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    aget v3, v3, v5

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->bx:[F

    aget v4, v4, v5

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v6

    add-float/2addr v4, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModShots;->by:[F

    aget v5, v8, v5

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const v6, 0x3f19999a    # 0.6f

    mul-float v6, v6, p5

    const v7, 0x3f333333    # 0.7f

    mul-float v10, p9, v7

    const/4 v11, 0x0

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-static/range {v2 .. v11}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    goto/16 :goto_15
.end method

.method static bullet(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 232
    if-nez p0, :cond_4

    .line 248
    :cond_3
    :goto_3
    return-object v1

    .line 233
    :cond_4
    :try_start_4
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->removed:Z

    if-eqz v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    :goto_12
    move-object v1, v0

    goto :goto_3

    :cond_14
    move-object v0, v1

    goto :goto_12

    .line 234
    :cond_16
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 235
    if-nez v0, :cond_2d

    .line 236
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShots;->catOf(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)I

    move-result v0

    .line 237
    if-ltz v0, :cond_3

    .line 238
    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->track(Lfr/testudo/spacecorsair/business/projectiles/Projectile;IZ)Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    move-result-object v0

    .line 239
    if-eqz v0, :cond_3

    .line 241
    :cond_2d
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    .line 242
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    .line 243
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v2

    if-eqz v2, :cond_42

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    goto :goto_3

    .line 244
    :cond_42
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v2

    if-nez v2, :cond_51

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    goto :goto_3

    .line 245
    :cond_51
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->body(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V

    .line 246
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModFx;->EMPTY:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_56} :catch_57

    goto :goto_3

    .line 247
    :catch_57
    move-exception v0

    goto :goto_3
.end method

.method static catOf(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)I
    .registers 7

    .prologue
    const/4 v1, 0x3

    const/16 v4, 0x9

    const/4 v2, 0x1

    const/4 v3, -0x1

    const/4 v0, 0x2

    .line 107
    if-nez p0, :cond_a

    move v0, v3

    .line 130
    :cond_9
    :goto_9
    return v0

    .line 108
    :cond_a
    instance-of v5, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyLaser;

    if-eqz v5, :cond_10

    move v0, v4

    goto :goto_9

    .line 109
    :cond_10
    instance-of v5, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    if-nez v5, :cond_16

    move v0, v3

    goto :goto_9

    .line 110
    :cond_16
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLance;->isLance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1e

    move v0, v3

    goto :goto_9

    .line 111
    :cond_1e
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->isBit(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    const/16 v0, 0xa

    goto :goto_9

    .line 112
    :cond_27
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v3

    .line 113
    if-gez v3, :cond_2f

    move v0, v4

    goto :goto_9

    .line 114
    :cond_2f
    iget-object v5, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShots;->factionOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    .line 115
    packed-switch v3, :pswitch_data_68

    move v0, v4

    .line 130
    goto :goto_9

    .line 116
    :pswitch_3a
    const/4 v0, 0x0

    goto :goto_9

    .line 117
    :pswitch_3c
    const/4 v0, 0x4

    goto :goto_9

    .line 118
    :pswitch_3e
    const/4 v0, 0x7

    goto :goto_9

    .line 119
    :pswitch_40
    const/16 v0, 0x8

    goto :goto_9

    .line 121
    :pswitch_43
    if-eq v5, v2, :cond_9

    .line 122
    if-ne v5, v0, :cond_49

    move v0, v1

    goto :goto_9

    .line 123
    :cond_49
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShots;->playerReskin(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v3

    .line 124
    if-eqz v3, :cond_9

    if-ne v3, v0, :cond_55

    move v0, v1

    goto :goto_9

    :cond_55
    move v0, v2

    goto :goto_9

    .line 127
    :pswitch_57
    const/4 v0, 0x5

    if-ne v5, v0, :cond_5c

    const/4 v0, 0x6

    goto :goto_9

    .line 128
    :cond_5c
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->playerReskin(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-ne v0, v2, :cond_66

    const/4 v0, 0x6

    goto :goto_9

    :cond_66
    const/4 v0, 0x5

    goto :goto_9

    .line 115
    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_43
        :pswitch_3c
        :pswitch_57
        :pswitch_3e
        :pswitch_40
    .end packed-switch
.end method

.method private static charges(J)V
    .registers 24

    .prologue
    .line 858
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_8

    .line 877
    :cond_7
    return-void

    .line 859
    :cond_8
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->guns:Ljava/util/WeakHashMap;

    invoke-virtual {v2}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_12
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 860
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 861
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lfr/testudo/spacecorsair/business/Element;

    .line 862
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;

    .line 863
    if-eqz v13, :cond_12

    iget-boolean v2, v13, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_12

    iget-wide v2, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_12

    iget-wide v2, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->last:J

    sub-long v2, p0, v2

    iget-wide v4, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x1f4

    add-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-gtz v2, :cond_12

    .line 864
    iget-wide v2, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->last:J

    iget-wide v4, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    add-long/2addr v2, v4

    sub-long v2, v2, p0

    .line 865
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_12

    const-wide/16 v4, 0x17c

    cmp-long v4, v2, v4

    if-gez v4, :cond_12

    .line 866
    iget-object v4, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v6, 0x44160000    # 600.0f

    invoke-static {v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 867
    const/high16 v4, 0x3f800000    # 1.0f

    long-to-float v2, v2

    const/high16 v3, 0x43be0000    # 380.0f

    div-float/2addr v2, v3

    sub-float v17, v4, v2

    iget v0, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->s:F

    move/from16 v18, v0

    const/high16 v2, 0x3f000000    # 0.5f

    iget v3, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->k:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v19

    .line 868
    iget v2, v13, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v20

    .line 869
    const/4 v2, 0x0

    move v15, v2

    :goto_8a
    iget v2, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    if-ge v15, v2, :cond_12

    .line 870
    iget-object v2, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->lx:[F

    mul-int/lit8 v3, v15, 0x2

    aget v2, v2, v3

    iget-object v3, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->lx:[F

    mul-int/lit8 v4, v15, 0x2

    add-int/lit8 v4, v4, 0x1

    aget v4, v3, v4

    .line 871
    iget-object v3, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    float-to-double v6, v2

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    float-to-double v8, v4

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    sub-double/2addr v6, v8

    double-to-float v5, v6

    add-float/2addr v3, v5

    .line 872
    iget-object v5, v13, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    float-to-double v6, v2

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    float-to-double v8, v4

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    double-to-float v2, v6

    add-float v4, v5, v2

    .line 873
    const-string v2, "fx_glow"

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v6, 0x428c0000    # 70.0f

    mul-float v6, v6, v17

    add-float/2addr v5, v6

    mul-float v5, v5, v18

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x428c0000    # 70.0f

    mul-float v7, v7, v17

    add-float/2addr v6, v7

    mul-float v6, v6, v18

    const/4 v7, 0x0

    iget v8, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->r:F

    iget v9, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->g:F

    iget v10, v14, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->b:F

    const/high16 v11, 0x3e800000    # 0.25f

    const v12, 0x3f0ccccd    # 0.55f

    mul-float v12, v12, v17

    add-float/2addr v11, v12

    mul-float v11, v11, v19

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 874
    const-string v2, "fx_core"

    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, v17

    mul-float v5, v5, v18

    const/high16 v6, 0x41200000    # 10.0f

    mul-float v6, v6, v17

    mul-float v6, v6, v18

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    mul-float v11, v17, v19

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 869
    add-int/lit8 v2, v15, 0x1

    move v15, v2

    goto :goto_8a
.end method

.method private static chips(FFIFFFF)V
    .registers 25

    .prologue
    .line 516
    move/from16 v0, p4

    float-to-double v2, v0

    move/from16 v0, p3

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v0, v2

    move/from16 v17, v0

    .line 517
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_10
    move/from16 v0, v16

    move/from16 v1, p2

    if-ge v0, v1, :cond_65

    .line 518
    move/from16 v0, p5

    neg-float v2, v0

    move/from16 v0, p5

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    add-float v3, v17, v2

    const/high16 v2, 0x43160000    # 150.0f

    const/high16 v4, 0x44020000    # 520.0f

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    .line 519
    const-string v2, "fx_core"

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

    const/high16 v3, 0x44160000    # 600.0f

    const/high16 v4, 0x447a0000    # 1000.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    const v10, 0x3ed70a3d    # 0.42f

    const v11, 0x3ee147ae    # 0.44f

    const v12, 0x3ef5c28f    # 0.48f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    move/from16 v3, p0

    move/from16 v4, p1

    move/from16 v8, p6

    move/from16 v9, p6

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 520
    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 517
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_10

    .line 522
    :cond_65
    return-void
.end method

.method static clear()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    .line 1017
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->clear()V

    .line 1018
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    move v1, v0

    .line 1019
    :goto_e
    const/16 v2, 0x40

    if-ge v1, v2, :cond_19

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    aput-wide v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 1020
    :cond_19
    :goto_19
    const/16 v1, 0x20

    if-ge v0, v1, :cond_29

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    aput-wide v4, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eOn:[Lfr/testudo/spacecorsair/business/Element;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 1021
    :cond_29
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->guns:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 1022
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->lastHit:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 1023
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->beamTmp:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1024
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->beamDone:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 1025
    return-void
.end method

.method private static col(F)F
    .registers 3

    .prologue
    const v0, 0x3d4ccccd    # 0.05f

    .line 194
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

.method private static dir(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 5

    .prologue
    .line 291
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 292
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 293
    const v3, 0x38d1b717    # 1.0E-4f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_36

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    .line 295
    :goto_21
    sget v0, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    float-to-double v0, v0

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float/2addr v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->ang:F

    .line 296
    return-void

    .line 294
    :cond_36
    div-float/2addr v0, v2

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    div-float v0, v1, v2

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    goto :goto_21
.end method

.method static disCol(FFFF)[F
    .registers 7

    .prologue
    .line 671
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->dc:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f400000    # 0.75f

    sub-float/2addr v2, p0

    mul-float/2addr v2, p3

    add-float/2addr v2, p0

    aput v2, v0, v1

    .line 672
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->dc:[F

    const/4 v1, 0x1

    const v2, 0x3e99999a    # 0.3f

    sub-float/2addr v2, p1

    mul-float/2addr v2, p3

    add-float/2addr v2, p1

    aput v2, v0, v1

    .line 673
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->dc:[F

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    aput v2, v0, v1

    .line 674
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->dc:[F

    return-object v0
.end method

.method static draw(J)V
    .registers 16

    .prologue
    .line 904
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 906
    const/16 v0, 0x18

    :try_start_6
    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetMuzzle:I

    .line 907
    const/16 v0, 0x18

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    .line 908
    const/16 v0, 0x28

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    .line 909
    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetLight:I

    .line 910
    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModShots;->prune(J)V

    .line 911
    sput-wide v12, Lfr/testudo/spacecorsair/mod/ModShots;->drawnAt:J

    .line 912
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 935
    :cond_1e
    :goto_1e
    return-void

    .line 913
    :cond_1f
    const/4 v0, 0x0

    move v11, v0

    :goto_21
    const/16 v0, 0x40

    if-ge v11, v0, :cond_fb

    .line 914
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    aget-wide v0, v0, v11

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_33

    .line 913
    :cond_2f
    :goto_2f
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_21

    .line 915
    :cond_33
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gAt:[J

    aget-wide v0, v0, v11

    sub-long v0, v12, v0

    .line 916
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    aget-wide v2, v2, v11

    cmp-long v2, v0, v2

    if-ltz v2, :cond_4a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v11

    goto :goto_2f

    .line 932
    :catch_48
    move-exception v0

    goto :goto_1e

    .line 917
    :cond_4a
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->gA:[F

    aget v2, v2, v11

    const/high16 v3, 0x3f800000    # 1.0f

    long-to-float v0, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    aget-wide v4, v1, v11

    long-to-float v1, v4

    div-float/2addr v0, v1

    sub-float v0, v3, v0

    mul-float v9, v2, v0

    .line 918
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    aget v0, v0, v11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    aget v1, v1, v11

    const/high16 v2, 0x44fa0000    # 2000.0f

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 919
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gT:[I

    aget v0, v0, v11

    const/4 v1, 0x1

    if-ne v0, v1, :cond_99

    const-string v0, "fx_beam"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gX1:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->gY1:[F

    aget v2, v2, v11

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    aget v3, v3, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    aget v4, v4, v11

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    aget v5, v5, v11

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->gR:[F

    aget v6, v6, v11

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->gG:[F

    aget v7, v7, v11

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModShots;->gB:[F

    aget v8, v8, v11

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_2f

    .line 920
    :cond_99
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gT:[I

    aget v0, v0, v11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_cd

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX1:[F

    aget v0, v0, v11

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gY1:[F

    aget v1, v1, v11

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    aget v2, v2, v11

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    aget v3, v3, v11

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    aget v4, v4, v11

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    aget v5, v5, v11

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->gR:[F

    aget v6, v6, v11

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->gG:[F

    aget v7, v7, v11

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModShots;->gB:[F

    aget v8, v8, v11

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModShots;->bolt(FFFFFFFFFFZ)V

    goto/16 :goto_2f

    .line 921
    :cond_cd
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX1:[F

    aget v1, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gY1:[F

    aget v2, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    aget v3, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    aget v4, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    aget v5, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gR:[F

    aget v6, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gG:[F

    aget v7, v0, v11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->gB:[F

    aget v8, v0, v11

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v0

    if-eqz v0, :cond_f9

    const/4 v10, 0x1

    :goto_f4
    invoke-static/range {v1 .. v10}, Lfr/testudo/spacecorsair/mod/ModShots;->line(FFFFFFFFFZ)V

    goto/16 :goto_2f

    :cond_f9
    const/4 v10, 0x0

    goto :goto_f4

    .line 923
    :cond_fb
    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModShots;->beams(J)V

    .line 924
    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModShots;->runEmitters(J)V

    .line 925
    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModShots;->charges(J)V

    .line 926
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModShots;->lastLog:J

    sub-long v0, v12, v0

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-lez v0, :cond_1e

    .line 927
    sput-wide v12, Lfr/testudo/spacecorsair/mod/ModShots;->lastLog:J

    .line 928
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "live="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 929
    const/4 v0, 0x0

    :goto_122
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    array-length v2, v2

    if-ge v0, v2, :cond_14b

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    aget v2, v2, v0

    if-lez v2, :cond_148

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->NAME:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    aget v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_148
    add-int/lit8 v0, v0, 0x1

    goto :goto_122

    .line 930
    :cond_14b
    const-string v0, "shots"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_154
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_154} :catch_48

    goto/16 :goto_1e
.end method

.method static emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V
    .registers 16

    .prologue
    .line 752
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v0

    if-nez v0, :cond_7

    .line 765
    :goto_6
    return-void

    .line 753
    :cond_7
    sget v0, Lfr/testudo/spacecorsair/mod/ModShots;->eNextSlot:I

    .line 754
    sget v1, Lfr/testudo/spacecorsair/mod/ModShots;->eNextSlot:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x20

    sput v1, Lfr/testudo/spacecorsair/mod/ModShots;->eNextSlot:I

    .line 755
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    aput p0, v1, v0

    .line 756
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eOn:[Lfr/testudo/spacecorsair/business/Element;

    aput-object p1, v1, v0

    .line 757
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eX:[F

    if-eqz p1, :cond_22

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr p2, v2

    :cond_22
    aput p2, v1, v0

    .line 758
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eY:[F

    if-eqz p1, :cond_2d

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr p3, v2

    :cond_2d
    aput p3, v1, v0

    .line 759
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aput p8, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aput p9, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aput p10, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eS:[F

    aput p11, v1, v0

    .line 760
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 761
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eAt:[J

    aput-wide v2, v1, v0

    .line 762
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    aput-wide p4, v1, v0

    .line 763
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eEvery:[J

    aput-wide p6, v1, v0

    .line 764
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    aput-wide v2, v1, v0

    goto :goto_6
.end method

.method private static endLine(Lfr/testudo/spacecorsair/mod/ModShots$Shot;FF)V
    .registers 31

    .prologue
    .line 640
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    if-nez v2, :cond_e4

    .line 641
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v5, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float v7, v5, v6

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    const v11, 0x3f733333    # 0.95f

    const-wide/16 v12, 0x96

    const/4 v14, 0x0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-static/range {v2 .. v14}, Lfr/testudo/spacecorsair/mod/ModShots;->ghost(IFFFFFFFFFJLjava/lang/Object;)V

    .line 642
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v3, 0x1

    if-lt v2, v3, :cond_12f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_12f

    .line 643
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_e0

    const-wide/16 v12, 0x258

    .line 644
    :goto_47
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float v7, v5, v6

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    const v11, 0x3eb33333    # 0.35f

    const/4 v14, 0x0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-static/range {v2 .. v14}, Lfr/testudo/spacecorsair/mod/ModShots;->ghost(IFFFFFFFFFJLjava/lang/Object;)V

    .line 645
    const/4 v2, 0x0

    :goto_70
    const/4 v3, 0x5

    if-ge v2, v3, :cond_12f

    .line 646
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v3, v4

    .line 647
    const-string v14, "fx_glow"

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    sub-float v5, p1, v5

    mul-float/2addr v5, v3

    add-float v15, v4, v5

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    sub-float v5, p2, v5

    mul-float/2addr v3, v5

    add-float v16, v4, v3

    const/high16 v3, -0x3e100000    # -30.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v17

    const/high16 v3, -0x3e100000    # -30.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v18

    long-to-float v3, v12

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3fa66666    # 1.3f

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    mul-float v19, v3, v4

    const/high16 v3, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float v20, v3, v4

    const/high16 v3, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float v21, v3, v4

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move/from16 v22, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    move/from16 v24, v0

    const v25, 0x3ecccccd    # 0.4f

    const/16 v26, 0x1

    const/16 v27, 0x0

    invoke-static/range {v14 .. v27}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 645
    add-int/lit8 v2, v2, 0x1

    goto :goto_70

    .line 643
    :cond_e0
    const-wide/16 v12, 0x12c

    goto/16 :goto_47

    .line 650
    :cond_e4
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/16 v3, 0x9

    if-ne v2, v3, :cond_12f

    .line 651
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object/from16 v0, p0

    iget-wide v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    sub-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x43fa0000    # 500.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 652
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float/2addr v7, v6

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    const/high16 v6, 0x3e800000    # 0.25f

    const v11, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v11

    add-float v11, v6, v5

    const-wide/16 v12, 0x96

    const/4 v14, 0x0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-static/range {v2 .. v14}, Lfr/testudo/spacecorsair/mod/ModShots;->ghost(IFFFFFFFFFJLjava/lang/Object;)V

    .line 654
    :cond_12f
    return-void
.end method

.method static factionOf(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 141
    if-eqz p0, :cond_8

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_9

    .line 151
    :cond_8
    :goto_8
    return v0

    .line 143
    :cond_9
    :try_start_9
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v2

    .line 144
    if-eqz v2, :cond_25

    iget-object v3, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v3, :cond_25

    .line 145
    :goto_13
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v3, v3

    if-ge v1, v3, :cond_8

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v3, v3, v1

    iget-object v4, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-ne v3, v4, :cond_22

    move v0, v1

    goto :goto_8

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 148
    :cond_25
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModEnemyGuns;->shooter(Lfr/testudo/spacecorsair/business/Element;)[I

    move-result-object v1

    .line 149
    if-eqz v1, :cond_8

    array-length v2, v1

    if-lez v2, :cond_8

    const/4 v2, 0x0

    aget v0, v1, v2
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_31} :catch_32

    goto :goto_8

    .line 150
    :catch_32
    move-exception v1

    goto :goto_8
.end method

.method static flakBurst(FFFFI)V
    .registers 24

    .prologue
    .line 987
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    if-eqz v2, :cond_18

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v2

    if-nez v2, :cond_18

    const/high16 v2, 0x43480000    # 200.0f

    move/from16 v0, p0

    move/from16 v1, p1

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v2

    if-nez v2, :cond_19

    .line 997
    :cond_18
    :goto_18
    return-void

    .line 988
    :cond_19
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->SCALE:[F

    const/4 v3, 0x0

    const/4 v4, 0x2

    move/from16 v0, p4

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v18, v2, v3

    .line 989
    mul-float v2, p2, p2

    mul-float v3, p3, p3

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v3, v2

    .line 990
    const v2, 0x38d1b717    # 1.0E-4f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_af

    div-float v2, p2, v3

    move/from16 v17, v2

    :goto_3f
    const v2, 0x38d1b717    # 1.0E-4f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_b3

    div-float v2, p3, v3

    move/from16 v16, v2

    .line 991
    :goto_4a
    const-string v2, "fx_core"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v3, 0x42380000    # 46.0f

    mul-float v8, v3, v18

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float v9, v3, v18

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p0

    move/from16 v4, p1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 992
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43200000    # 160.0f

    const/high16 v3, 0x42480000    # 50.0f

    mul-float v8, v3, v18

    const/high16 v3, 0x42b40000    # 90.0f

    mul-float v9, v3, v18

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3e800000    # 0.25f

    const v13, 0x3f19999a    # 0.6f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p0

    move/from16 v4, p1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 993
    const/4 v4, 0x7

    const v7, 0x3ee66666    # 0.45f

    const/high16 v8, 0x44160000    # 600.0f

    const v9, 0x44898000    # 1100.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v10, v2, v18

    const/high16 v11, 0x43820000    # 260.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f400000    # 0.75f

    const v14, 0x3ee66666    # 0.45f

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v5, v17

    move/from16 v6, v16

    invoke-static/range {v2 .. v14}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_aa} :catch_ac

    goto/16 :goto_18

    .line 994
    :catch_ac
    move-exception v2

    goto/16 :goto_18

    .line 990
    :cond_af
    const/4 v2, 0x0

    move/from16 v17, v2

    goto :goto_3f

    :cond_b3
    const/high16 v2, -0x40800000    # -1.0f

    move/from16 v16, v2

    goto :goto_4a
.end method

.method private static flash(FFFFFF)V
    .registers 20

    .prologue
    .line 499
    const-string v0, "fx_core"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x42b40000    # 90.0f

    const v1, 0x3ecccccd    # 0.4f

    mul-float v7, p2, v1

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    const/4 v13, 0x1

    move v1, p0

    move v2, p1

    move/from16 v6, p2

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 500
    const-string v0, "fx_glow"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43160000    # 150.0f

    const v1, 0x3fcccccd    # 1.6f

    mul-float v6, p2, v1

    const v1, 0x40266666    # 2.6f

    mul-float v7, p2, v1

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    const/4 v13, 0x1

    move v1, p0

    move v2, p1

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 501
    return-void
.end method

.method static ghost(IFFFFFFFFFJLjava/lang/Object;)V
    .registers 17

    .prologue
    .line 734
    sget v0, Lfr/testudo/spacecorsair/mod/ModShots;->gNext:I

    .line 735
    sget v1, Lfr/testudo/spacecorsair/mod/ModShots;->gNext:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x40

    sput v1, Lfr/testudo/spacecorsair/mod/ModShots;->gNext:I

    .line 736
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gT:[I

    aput p0, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gX1:[F

    aput p1, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gY1:[F

    aput p2, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gX2:[F

    aput p3, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gY2:[F

    aput p4, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gW:[F

    aput p5, v1, v0

    .line 737
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gR:[F

    aput p6, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gG:[F

    aput p7, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gB:[F

    aput p8, v1, v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gA:[F

    aput p9, v1, v0

    .line 738
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gAt:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 739
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->gLife:[J

    aput-wide p10, v1, v0

    .line 740
    return-void
.end method

.method private static gun(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    .registers 15

    .prologue
    .line 838
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 839
    if-nez v1, :cond_5

    .line 855
    :cond_4
    :goto_4
    return-void

    .line 840
    :cond_5
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->guns:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;

    .line 841
    if-nez v0, :cond_19

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModShots$Gun;-><init>()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->guns:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 842
    :cond_19
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->last:J

    sub-long v4, v2, v4

    .line 843
    const-wide/16 v2, 0xfa

    cmp-long v2, v4, v2

    if-lez v2, :cond_36

    const-wide/16 v2, 0x1770

    cmp-long v2, v4, v2

    if-gez v2, :cond_36

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-nez v2, :cond_ad

    move-wide v2, v4

    :goto_34
    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    .line 844
    :cond_36
    const-wide/16 v2, 0x78

    cmp-long v2, v4, v2

    if-lez v2, :cond_3f

    const/4 v2, 0x0

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    .line 845
    :cond_3f
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->last:J

    .line 846
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->cat:I

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->k:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->s:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->r:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->g:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->b:F

    .line 847
    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    const/4 v3, 0x4

    if-ge v2, v3, :cond_4

    .line 849
    iget v2, v1, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    neg-double v2, v2

    .line 850
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    iget-object v5, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v1, v5, v1

    .line 851
    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->lx:[F

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    mul-int/lit8 v6, v6, 0x2

    float-to-double v8, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    float-to-double v10, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    sub-double/2addr v8, v10

    double-to-float v7, v8

    aput v7, v5, v6

    .line 852
    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->lx:[F

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    float-to-double v8, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    float-to-double v10, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v2, v10

    add-double/2addr v2, v8

    double-to-float v1, v2

    aput v1, v5, v6

    .line 853
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->mounts:I

    goto/16 :goto_4

    .line 843
    :cond_ad
    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->gap:J

    const-wide/16 v6, 0x2

    mul-long/2addr v2, v6

    add-long/2addr v2, v4

    const-wide/16 v6, 0x3

    div-long/2addr v2, v6

    goto/16 :goto_34
.end method

.method private static hit(Lfr/testudo/spacecorsair/mod/ModShots$Shot;Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 29

    .prologue
    .line 525
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModShots;->dir(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 526
    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move/from16 v22, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    move/from16 v24, v0

    .line 527
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v5, 0x1

    if-lt v4, v5, :cond_d2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_d2

    const/4 v4, 0x1

    move/from16 v20, v4

    .line 528
    :goto_30
    if-eqz v20, :cond_d7

    const v4, 0x3fb33333    # 1.4f

    move/from16 v18, v4

    .line 529
    :goto_37
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_dd

    const/4 v4, 0x1

    move/from16 v19, v4

    .line 530
    :goto_41
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    packed-switch v4, :pswitch_data_7d6

    .line 631
    :pswitch_48
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42a00000    # 80.0f

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v11, v5, v21

    const v5, 0x3ecccccd    # 0.4f

    move/from16 v0, v22

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v12

    const v5, 0x3ecccccd    # 0.4f

    move/from16 v0, v23

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v13

    const v5, 0x3ecccccd    # 0.4f

    move/from16 v0, v24

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const v15, 0x3f666666    # 0.9f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 632
    const/4 v6, 0x3

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const v9, 0x3f99999a    # 1.2f

    const/high16 v10, 0x43480000    # 200.0f

    const/high16 v11, 0x43fa0000    # 500.0f

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v12, v4, v21

    const/high16 v13, 0x43340000    # 180.0f

    const v4, 0x3ecccccd    # 0.4f

    move/from16 v0, v22

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const v4, 0x3ecccccd    # 0.4f

    move/from16 v0, v23

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const v4, 0x3ecccccd    # 0.4f

    move/from16 v0, v24

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    .line 633
    const/4 v4, 0x2

    const-wide/16 v8, 0x2bc

    const-wide/16 v10, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f19999a    # 0.6f

    const v14, 0x3e8f5c29    # 0.28f

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v15, v5, v21

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    .line 636
    :cond_d1
    :goto_d1
    return-void

    .line 527
    :cond_d2
    const/4 v4, 0x0

    move/from16 v20, v4

    goto/16 :goto_30

    .line 528
    :cond_d7
    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v18, v4

    goto/16 :goto_37

    .line 529
    :cond_dd
    const/4 v4, 0x0

    move/from16 v19, v4

    goto/16 :goto_41

    .line 532
    :pswitch_e2
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42dc0000    # 110.0f

    const/high16 v5, 0x42100000    # 36.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v11, v5, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 533
    const-string v4, "fx_glow"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43480000    # 200.0f

    const/high16 v5, 0x42480000    # 50.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v21

    mul-float v11, v5, v18

    const v15, 0x3f19999a    # 0.6f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 534
    if-eqz v20, :cond_1f3

    const/16 v6, 0xa

    :goto_12d
    sget v7, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    sget v8, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x43fa0000    # 500.0f

    const/high16 v11, 0x44960000    # 1200.0f

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v12, v4, v21

    const/high16 v13, 0x438c0000    # 280.0f

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v22

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v23

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v24

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    .line 535
    if-eqz v20, :cond_1f6

    const/4 v6, 0x4

    :goto_163
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v10, v4, v21

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModShots;->chips(FFIFFFF)V

    .line 536
    if-eqz v19, :cond_d1

    if-eqz p1, :cond_d1

    .line 537
    const/16 v5, 0x3c

    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v4

    const/4 v6, 0x2

    if-lt v4, v6, :cond_1f9

    const/16 v4, 0xa0

    :goto_185
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    .line 538
    sget v5, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    mul-float/2addr v5, v4

    add-float v5, v5, p2

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    mul-float/2addr v4, v6

    add-float v6, p3, v4

    .line 539
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42c80000    # 100.0f

    const/high16 v10, 0x41f00000    # 30.0f

    mul-float v10, v10, v21

    const/high16 v11, 0x41200000    # 10.0f

    mul-float v11, v11, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f666666    # 0.9f

    const/high16 v16, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    move/from16 v17, v0

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->max(FF)F

    move-result v16

    mul-float v15, v15, v16

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 540
    const/4 v7, 0x6

    sget v8, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const v10, 0x3eb33333    # 0.35f

    const/high16 v11, 0x442f0000    # 700.0f

    const v12, 0x44bb8000    # 1500.0f

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v13, v4, v21

    const/high16 v14, 0x43960000    # 300.0f

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v22

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v23

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v4, 0x3f19999a    # 0.6f

    move/from16 v0, v24

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    invoke-static/range {v5 .. v17}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    goto/16 :goto_d1

    .line 534
    :cond_1f3
    const/4 v6, 0x6

    goto/16 :goto_12d

    .line 535
    :cond_1f6
    const/4 v6, 0x2

    goto/16 :goto_163

    .line 537
    :cond_1f9
    const/16 v4, 0x46

    goto :goto_185

    .line 545
    :pswitch_1fc
    const/4 v6, 0x3

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const v9, 0x3f99999a    # 1.2f

    const/high16 v10, 0x43480000    # 200.0f

    const/high16 v11, 0x43fa0000    # 500.0f

    const v4, 0x4019999a    # 2.4f

    mul-float v12, v4, v21

    const/high16 v13, 0x43340000    # 180.0f

    const/high16 v4, 0x3f000000    # 0.5f

    move/from16 v0, v22

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const/high16 v4, 0x3f000000    # 0.5f

    move/from16 v0, v23

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v15

    const/high16 v4, 0x3f000000    # 0.5f

    move/from16 v0, v24

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    .line 546
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    cmpg-double v4, v4, v6

    if-gez v4, :cond_24f

    const/4 v6, 0x1

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const v9, 0x3f99999a    # 1.2f

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v10, v4, v21

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModShots;->chips(FFIFFFF)V

    .line 547
    :cond_24f
    if-eqz v20, :cond_d1

    const-string v4, "fx_glow"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42f00000    # 120.0f

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v11, v5, v21

    const/high16 v15, 0x3f000000    # 0.5f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_d1

    .line 551
    :pswitch_274
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/16 v5, 0xa

    if-ne v4, v5, :cond_2c5

    const/4 v6, 0x2

    :goto_27d
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x43480000    # 200.0f

    const/high16 v11, 0x43e10000    # 450.0f

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v12, v4, v21

    const/high16 v13, 0x43200000    # 160.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f400000    # 0.75f

    const v16, 0x3ee66666    # 0.45f

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    .line 552
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x428c0000    # 70.0f

    const/high16 v5, 0x41600000    # 14.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v11, v5, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f4ccccd    # 0.8f

    const v14, 0x3f0ccccd    # 0.55f

    const v15, 0x3f4ccccd    # 0.8f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_d1

    .line 551
    :cond_2c5
    const/4 v6, 0x4

    goto :goto_27d

    .line 555
    :pswitch_2c7
    const/4 v4, 0x0

    move/from16 v19, v4

    :goto_2ca
    const/4 v4, 0x5

    move/from16 v0, v19

    if-ge v0, v4, :cond_32e

    .line 556
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v4, v4

    float-to-double v4, v4

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v6, v6

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, -0x4059999a    # -1.3f

    const v6, 0x3fa66666    # 1.3f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    add-float/2addr v5, v4

    const/high16 v4, 0x42a00000    # 80.0f

    const/high16 v6, 0x43820000    # 260.0f

    invoke-static {v4, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    .line 557
    const-string v4, "fx_core"

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v7, v6

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float v8, v5, v6

    const/high16 v5, 0x43960000    # 300.0f

    const/high16 v6, 0x43fa0000    # 500.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v11, v5, v21

    const v15, 0x3f666666    # 0.9f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 558
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 555
    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v4

    goto :goto_2ca

    .line 560
    :cond_32e
    const-string v4, "fx_glow"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x435c0000    # 220.0f

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x42480000    # 50.0f

    mul-float v5, v5, v21

    mul-float v11, v5, v18

    const v15, 0x3f19999a    # 0.6f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 561
    const/4 v4, 0x0

    const-wide/16 v8, 0x7d0

    const-wide/16 v10, 0x6e

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    move/from16 v15, v21

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    goto/16 :goto_d1

    .line 564
    :pswitch_36a
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x430c0000    # 140.0f

    const/high16 v5, 0x42700000    # 60.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v11, v5, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f70a3d7    # 0.94f

    const v14, 0x3f51eb85    # 0.82f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 565
    const-string v4, "fx_glow"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43aa0000    # 340.0f

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x432a0000    # 170.0f

    mul-float v5, v5, v21

    mul-float v11, v5, v18

    const v15, 0x3f4ccccd    # 0.8f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 566
    const-string v4, "fx_ring"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43be0000    # 380.0f

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x43820000    # 260.0f

    mul-float v5, v5, v21

    mul-float v11, v5, v18

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f400000    # 0.75f

    const v14, 0x3ef0a3d7    # 0.47f

    const/high16 v15, 0x3f400000    # 0.75f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 567
    const/4 v6, 0x6

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const v9, 0x3fcccccd    # 1.6f

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v10, v4, v21

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModShots;->chips(FFIFFFF)V

    .line 568
    const/4 v6, 0x7

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v4

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v4

    const v9, 0x3fcccccd    # 1.6f

    const/high16 v10, 0x43960000    # 300.0f

    const/high16 v11, 0x44610000    # 900.0f

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v12, v4, v21

    const/high16 v13, 0x43be0000    # 380.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f400000    # 0.75f

    const v16, 0x3edc28f6    # 0.43f

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v4 .. v16}, Lfr/testudo/spacecorsair/mod/ModShots;->sparks(FFIFFFFFFFFFF)V

    .line 569
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_413
    const/4 v4, 0x3

    move/from16 v0, v18

    if-ge v0, v4, :cond_456

    .line 570
    const-string v4, "fx_smoke"

    const/high16 v5, -0x3d900000    # -60.0f

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    const/high16 v5, -0x3d900000    # -60.0f

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v8

    const/high16 v9, 0x44af0000    # 1400.0f

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x42dc0000    # 110.0f

    mul-float v11, v5, v21

    const v12, 0x3edc28f6    # 0.43f

    const v13, 0x3ed1eb85    # 0.41f

    const v14, 0x3ec28f5c    # 0.38f

    const v15, 0x3ee66666    # 0.45f

    const/16 v16, 0x0

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 571
    const v4, 0x3f333333    # 0.7f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 569
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_413

    .line 573
    :cond_456
    if-eqz v19, :cond_d1

    .line 574
    const/4 v4, 0x1

    const-wide/16 v8, 0x3e8

    const-wide/16 v10, 0x3c

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    move/from16 v15, v21

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    .line 575
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 576
    if-eqz v4, :cond_d1

    iget-object v5, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v5, v5, p2

    float-to-double v6, v5

    iget-object v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v4, v4, p3

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v6

    const v7, 0x3f99999a    # 1.2f

    mul-float/2addr v6, v7

    float-to-double v6, v6

    cmpg-double v4, v4, v6

    if-gez v4, :cond_d1

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v4, v5

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    goto/16 :goto_d1

    .line 581
    :pswitch_4a6
    const-string v4, "fx_glow"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43960000    # 300.0f

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x428c0000    # 70.0f

    mul-float v5, v5, v21

    mul-float v11, v5, v18

    const v15, 0x3f333333    # 0.7f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 582
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_4cd
    const/4 v4, 0x4

    move/from16 v0, v18

    if-ge v0, v4, :cond_540

    .line 583
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v4, v4

    float-to-double v4, v4

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v6, v6

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, -0x40666666    # -1.2f

    const v6, 0x3f99999a    # 1.2f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    add-float/2addr v5, v4

    const/high16 v4, 0x42f00000    # 120.0f

    const/high16 v6, 0x43960000    # 300.0f

    invoke-static {v4, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    .line 584
    const-string v4, "fx_core"

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v7, v6

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float v8, v5, v6

    const/high16 v9, 0x43820000    # 260.0f

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v11, v5, v21

    const v5, 0x3e99999a    # 0.3f

    move/from16 v0, v22

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v12

    const v5, 0x3e99999a    # 0.3f

    move/from16 v0, v23

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v13

    const v5, 0x3e99999a    # 0.3f

    move/from16 v0, v24

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const v15, 0x3f666666    # 0.9f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 585
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 582
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_4cd

    .line 587
    :cond_540
    const/4 v4, 0x2

    const-wide/16 v8, 0x4b0

    const-wide/16 v10, 0x0

    const v12, 0x3f4ccccd    # 0.8f

    const/high16 v13, 0x3f800000    # 1.0f

    const v14, 0x3f19999a    # 0.6f

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float v15, v5, v21

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    goto/16 :goto_d1

    .line 590
    :pswitch_55c
    const/4 v4, 0x2

    const-wide/16 v8, 0x3e8

    const-wide/16 v10, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f19999a    # 0.6f

    const v14, 0x3e4ccccd    # 0.2f

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float v15, v5, v21

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    .line 591
    const/4 v4, 0x0

    move/from16 v19, v4

    :goto_579
    const/4 v4, 0x4

    move/from16 v0, v19

    if-ge v0, v4, :cond_5d6

    .line 592
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v4, v4

    float-to-double v4, v4

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v6, v6

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    add-float/2addr v5, v4

    const/high16 v4, 0x42f00000    # 120.0f

    const/high16 v6, 0x438c0000    # 280.0f

    invoke-static {v4, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    .line 593
    const-string v4, "fx_core"

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v7, v6

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float v8, v5, v6

    const/high16 v9, 0x43d20000    # 420.0f

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float v10, v5, v21

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v11, v5, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f400000    # 0.75f

    const v14, 0x3eb33333    # 0.35f

    const v15, 0x3f666666    # 0.9f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 594
    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 591
    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v4

    goto :goto_579

    .line 596
    :cond_5d6
    const-string v4, "fx_ring"

    sget v5, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v5, v6

    mul-float v5, v5, v21

    sub-float v5, p2, v5

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v6, v7

    mul-float v6, v6, v21

    sub-float v6, p3, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43a50000    # 330.0f

    const/high16 v10, 0x41f00000    # 30.0f

    mul-float v10, v10, v21

    const/high16 v11, 0x43160000    # 150.0f

    mul-float v11, v11, v21

    mul-float v11, v11, v18

    const v12, 0x3f2147ae    # 0.63f

    const v13, 0x3f51eb85    # 0.82f

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f0ccccd    # 0.55f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 597
    const-string v4, "fx_spark"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x432a0000    # 170.0f

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x43020000    # 130.0f

    mul-float v11, v5, v21

    const/high16 v5, 0x3f000000    # 0.5f

    move/from16 v0, v22

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v12

    const/high16 v5, 0x3f000000    # 0.5f

    move/from16 v0, v23

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v13

    const/high16 v5, 0x3f000000    # 0.5f

    move/from16 v0, v24

    invoke-static {v0, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v14

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_d1

    .line 600
    :pswitch_641
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModShots;->rampOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v19

    .line 601
    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v4, v4, v19

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/lit8 v20, v4, 0x2

    .line 602
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_656
    move/from16 v0, v18

    move/from16 v1, v20

    if-ge v0, v1, :cond_6d2

    .line 603
    const-string v4, "fx_core"

    const/high16 v5, -0x3ee00000    # -10.0f

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    mul-float v5, v5, v21

    add-float v5, v5, p2

    const/high16 v6, -0x3ea00000    # -14.0f

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    mul-float v6, v6, v21

    add-float v6, v6, p3

    sget v7, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    neg-float v7, v7

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x42a00000    # 80.0f

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v8

    mul-float/2addr v7, v8

    const/high16 v8, -0x3e100000    # -30.0f

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v8

    add-float/2addr v7, v8

    sget v8, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v8, v8

    const/high16 v9, 0x41200000    # 10.0f

    const/high16 v10, 0x42a00000    # 80.0f

    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    mul-float/2addr v8, v9

    const/high16 v9, -0x3e100000    # -30.0f

    const/high16 v10, 0x41f00000    # 30.0f

    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    add-float/2addr v8, v9

    const/high16 v9, 0x44160000    # 600.0f

    const/high16 v10, 0x447a0000    # 1000.0f

    .line 604
    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v10, 0x40a00000    # 5.0f

    mul-float v10, v10, v21

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v11, v11, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3eb33333    # 0.35f

    const v14, 0x3f19999a    # 0.6f

    invoke-static {v13, v14}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v13

    const/high16 v14, 0x3e800000    # 0.25f

    const v15, 0x3f59999a    # 0.85f

    const/16 v16, 0x1

    const/16 v17, 0x1

    .line 603
    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 605
    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 602
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_656

    .line 607
    :cond_6d2
    move/from16 v0, v22

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v19

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModShots;->disCol(FFFF)[F

    move-result-object v20

    .line 608
    const/4 v4, 0x2

    const-wide/16 v8, 0x104

    const-wide/16 v10, 0x0

    const/4 v5, 0x0

    aget v12, v20, v5

    const/4 v5, 0x1

    aget v13, v20, v5

    const/4 v5, 0x2

    aget v14, v20, v5

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42700000    # 60.0f

    mul-float v6, v6, v19

    add-float/2addr v5, v6

    mul-float v15, v5, v21

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    .line 609
    const v4, 0x3e4ccccd    # 0.2f

    cmpl-float v4, v19, v4

    if-lez v4, :cond_76e

    .line 610
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, v19

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v19

    .line 611
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 612
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_714
    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_76e

    .line 613
    move-wide/from16 v0, v22

    long-to-double v4, v0

    const-wide v6, 0x4061800000000000L    # 140.0

    div-double/2addr v4, v6

    move/from16 v0, v18

    int-to-double v6, v0

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    add-double/2addr v6, v4

    .line 614
    const-string v4, "fx_spark"

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    const/high16 v8, 0x41d00000    # 26.0f

    mul-float/2addr v5, v8

    mul-float v5, v5, v21

    add-float v5, v5, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x41d00000    # 26.0f

    mul-float/2addr v6, v7

    mul-float v6, v6, v21

    add-float v6, v6, p3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42f00000    # 120.0f

    const/high16 v10, 0x41200000    # 10.0f

    mul-float v10, v10, v21

    const/high16 v11, 0x40c00000    # 6.0f

    mul-float v11, v11, v21

    const/4 v12, 0x0

    aget v12, v20, v12

    const/4 v13, 0x1

    aget v13, v20, v13

    const/4 v14, 0x2

    aget v14, v20, v14

    const v15, 0x3f666666    # 0.9f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 612
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_714

    .line 617
    :cond_76e
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 618
    if-eqz v5, :cond_d1

    .line 619
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->lastHit:Ljava/util/WeakHashMap;

    invoke-virtual {v4, v5}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 620
    if-nez v4, :cond_786

    const/4 v4, 0x3

    new-array v4, v4, [F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->lastHit:Ljava/util/WeakHashMap;

    invoke-virtual {v6, v5, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    :cond_786
    const/4 v5, 0x0

    aput p2, v4, v5

    const/4 v5, 0x1

    aput p3, v4, v5

    const/4 v5, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/32 v8, 0xffffff

    and-long/2addr v6, v8

    long-to-float v6, v6

    aput v6, v4, v5

    goto/16 :goto_d1

    .line 626
    :pswitch_79a
    const-string v4, "fx_core"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42c80000    # 100.0f

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float v5, v5, v21

    mul-float v10, v5, v18

    const/high16 v5, 0x41200000    # 10.0f

    mul-float v11, v5, v21

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x1

    const/16 v17, 0x1

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 627
    const/4 v4, 0x4

    const-wide/16 v8, 0x1f4

    const-wide/16 v10, 0x2d

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v14, v24

    move/from16 v15, v21

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    goto/16 :goto_d1

    .line 530
    nop

    :pswitch_data_7d6
    .packed-switch 0x0
        :pswitch_e2
        :pswitch_1fc
        :pswitch_274
        :pswitch_2c7
        :pswitch_36a
        :pswitch_4a6
        :pswitch_55c
        :pswitch_641
        :pswitch_79a
        :pswitch_48
        :pswitch_274
    .end packed-switch
.end method

.method static hot(FF)F
    .registers 3

    .prologue
    .line 299
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    mul-float/2addr v0, p1

    add-float/2addr v0, p0

    return v0
.end method

.method static impact(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 9

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 266
    if-nez p0, :cond_f

    const/4 v0, 0x0

    .line 267
    :goto_5
    if-nez v0, :cond_21

    .line 268
    :try_start_7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShots;->catOf(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)I

    move-result v0

    .line 269
    if-gez v0, :cond_18

    move v0, v1

    .line 284
    :goto_e
    return v0

    .line 266
    :cond_f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    goto :goto_5

    .line 270
    :cond_18
    const/4 v3, 0x0

    invoke-static {p0, v0, v3}, Lfr/testudo/spacecorsair/mod/ModShots;->track(Lfr/testudo/spacecorsair/business/projectiles/Projectile;IZ)Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    move-result-object v0

    .line 271
    if-nez v0, :cond_21

    move v0, v1

    goto :goto_e

    .line 273
    :cond_21
    const/4 v3, 0x1

    iput-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->hit:Z

    .line 274
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 275
    iput v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    .line 276
    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    .line 277
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v5

    if-eqz v5, :cond_44

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v5

    if-nez v5, :cond_44

    const/high16 v5, 0x43480000    # 200.0f

    invoke-static {v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v5

    if-nez v5, :cond_49

    :cond_44
    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->endLine(Lfr/testudo/spacecorsair/mod/ModShots$Shot;FF)V

    move v0, v2

    goto :goto_e

    .line 278
    :cond_49
    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->endLine(Lfr/testudo/spacecorsair/mod/ModShots$Shot;FF)V

    .line 279
    sget v5, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    add-int/lit8 v6, v5, -0x1

    sput v6, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    if-gtz v5, :cond_56

    move v0, v2

    goto :goto_e

    .line 280
    :cond_56
    invoke-static {v0, p1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hit(Lfr/testudo/spacecorsair/mod/ModShots$Shot;Lfr/testudo/spacecorsair/business/Element;FF)V
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_59} :catch_5b

    move v0, v2

    .line 284
    goto :goto_e

    .line 281
    :catch_5b
    move-exception v0

    move v0, v1

    .line 282
    goto :goto_e
.end method

.method static ionSputter(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 15

    .prologue
    .line 769
    if-nez p0, :cond_3

    .line 777
    :goto_2
    return-void

    .line 770
    :cond_3
    const/high16 v3, 0x42f00000    # 120.0f

    .line 772
    :try_start_5
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_38

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v2, v0

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v2, :cond_38

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v2, v0

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    iget v2, v2, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;->drawableSize:I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_19} :catch_35

    int-to-float v2, v2

    :goto_1a
    move v13, v2

    .line 776
    :goto_1b
    const/4 v2, 0x5

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const-wide/16 v6, 0x1a4

    const-wide/16 v8, 0x46

    const v10, 0x3f19999a    # 0.6f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f800000    # 1.0f

    move-object v3, p0

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    goto :goto_2

    .line 773
    :catch_35
    move-exception v2

    move v13, v3

    goto :goto_1b

    :cond_38
    move v2, v3

    goto :goto_1a
.end method

.method private static kick(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    .registers 6

    .prologue
    .line 422
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 423
    if-eqz v1, :cond_12

    iget-object v0, v1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v0, :cond_12

    instance-of v0, v1, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-nez v0, :cond_12

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 428
    :cond_12
    :goto_12
    return-void

    .line 424
    :cond_13
    instance-of v0, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne v1, v0, :cond_12

    .line 425
    :cond_1d
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3b

    const v0, 0x3eb33333    # 0.35f

    .line 426
    :goto_25
    iget-object v2, v1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    iput v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 427
    iget-object v1, v1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    iput v0, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_12

    .line 425
    :cond_3b
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_43

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_25

    :cond_43
    const v0, 0x3f333333    # 0.7f

    goto :goto_25
.end method

.method static lanceFlames(FFFFF)V
    .registers 26

    .prologue
    .line 1002
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v2

    if-eqz v2, :cond_a

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    if-gtz v2, :cond_b

    .line 1014
    :cond_a
    :goto_a
    return-void

    .line 1003
    :cond_b
    sub-float v17, p2, p0

    sub-float v18, p3, p1

    mul-float v2, v17, v17

    mul-float v3, v18, v18

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 1004
    const/high16 v3, 0x41a00000    # 20.0f

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_a

    .line 1005
    div-float v19, v17, v2

    div-float v20, v18, v2

    .line 1006
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_27
    const/4 v2, 0x2

    move/from16 v0, v16

    if-ge v0, v2, :cond_a

    sget v2, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    add-int/lit8 v3, v2, -0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    if-lez v2, :cond_a

    .line 1007
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    double-to-float v4, v2

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v6

    if-gez v2, :cond_b2

    const/high16 v2, 0x3f800000    # 1.0f

    move v6, v2

    :goto_46
    const/high16 v2, 0x42700000    # 60.0f

    const/high16 v3, 0x43340000    # 180.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 1008
    mul-float v2, v17, v4

    add-float v2, v2, p0

    mul-float v3, v20, v6

    mul-float v3, v3, p4

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v5

    sub-float v3, v2, v3

    mul-float v2, v18, v4

    add-float v2, v2, p1

    mul-float v4, v19, v6

    mul-float v4, v4, p4

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v5

    add-float/2addr v4, v2

    .line 1009
    const-string v2, "fx_fire"

    move/from16 v0, v20

    neg-float v5, v0

    mul-float/2addr v5, v6

    mul-float/2addr v5, v7

    const/high16 v8, 0x43480000    # 200.0f

    mul-float v8, v8, v19

    add-float/2addr v5, v8

    mul-float v6, v6, v19

    mul-float/2addr v6, v7

    const/high16 v7, 0x43480000    # 200.0f

    mul-float v7, v7, v20

    add-float/2addr v6, v7

    const/high16 v7, 0x437a0000    # 250.0f

    const/high16 v8, 0x43d20000    # 420.0f

    invoke-static {v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v8, v8, p4

    const v9, 0x3fb33333    # 1.4f

    const v10, 0x4019999a    # 2.4f

    invoke-static {v9, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    mul-float v9, v9, p4

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3edc28f6    # 0.43f

    const v12, 0x3f2b851f    # 0.67f

    invoke-static {v11, v12}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v11

    const v12, 0x3df5c28f    # 0.12f

    const v13, 0x3f19999a    # 0.6f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_ac
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_ac} :catch_b6

    .line 1006
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto/16 :goto_27

    .line 1007
    :cond_b2
    const/high16 v2, -0x40800000    # -1.0f

    move v6, v2

    goto :goto_46

    .line 1011
    :catch_b6
    move-exception v2

    goto/16 :goto_a
.end method

.method private static lancePath(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    .registers 14

    .prologue
    .line 412
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 413
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->dir(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 414
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 415
    const/high16 v2, 0x457a0000    # 4000.0f

    iget-wide v4, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    long-to-float v0, v4

    mul-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 416
    const/high16 v0, 0x41a00000    # 20.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_56

    const/4 v0, 0x0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    sget v5, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    sget v6, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    mul-float/2addr v4, v6

    add-float/2addr v4, v5

    const/high16 v5, 0x40400000    # 3.0f

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    mul-float/2addr v5, v6

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    iget v7, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    iget v8, p0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    const v9, 0x3f0ccccd    # 0.55f

    const-wide/16 v10, 0xaa

    const/4 v12, 0x0

    invoke-static/range {v0 .. v12}, Lfr/testudo/spacecorsair/mod/ModShots;->ghost(IFFFFFFFFFJLjava/lang/Object;)V

    .line 417
    :cond_56
    return-void
.end method

.method public static laser(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 2

    .prologue
    .line 254
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModShots;->bullet(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public static laserHit(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 260
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModShots;->impact(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static line(FFFFFFFFFZ)V
    .registers 22

    .prologue
    .line 304
    if-eqz p9, :cond_1c

    const-string v1, "fx_beam"

    const v2, 0x404ccccd    # 3.2f

    mul-float v6, p4, v2

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v10, v2, p8

    const/4 v11, 0x1

    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 305
    :cond_1c
    const-string v1, "fx_beamcore"

    const v2, 0x3f19999a    # 0.6f

    move/from16 v0, p5

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v7

    const v2, 0x3f19999a    # 0.6f

    move/from16 v0, p6

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v8

    const v2, 0x3f19999a    # 0.6f

    move/from16 v0, p7

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v9

    const/4 v11, 0x1

    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v10, p8

    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 306
    return-void
.end method

.method private static mapMode()Z
    .registers 1

    .prologue
    .line 68
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6} :catch_7

    .line 70
    :goto_6
    return v0

    .line 69
    :catch_7
    move-exception v0

    .line 70
    const/4 v0, 0x1

    goto :goto_6
.end method

.method static missile(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z
    .registers 15

    .prologue
    .line 941
    if-eqz p0, :cond_c

    :try_start_2
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->removed:Z

    if-nez v0, :cond_c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    .line 957
    :goto_d
    return v0

    .line 942
    :cond_e
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 943
    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, 0x1

    goto :goto_d

    .line 944
    :cond_20
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 945
    mul-float v1, v0, v0

    mul-float v5, v4, v4

    add-float/2addr v1, v5

    float-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 946
    const v1, 0x38d1b717    # 1.0E-4f

    cmpl-float v1, v5, v1

    if-lez v1, :cond_ca

    div-float/2addr v0, v5

    move v1, v0

    :goto_3c
    const v0, 0x38d1b717    # 1.0E-4f

    cmpl-float v0, v5, v0

    if-lez v0, :cond_ce

    div-float v0, v4, v5

    .line 947
    :goto_45
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->SCALE:[F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->kTmp:[F

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModShots;->tierOf(Lfr/testudo/spacecorsair/business/Element;[F)I

    move-result v5

    aget v4, v4, v5

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v11, v4, v5

    .line 948
    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v1, v4

    mul-float/2addr v1, v11

    sub-float v1, v2, v1

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v0, v2

    mul-float/2addr v0, v11

    sub-float v2, v3, v0

    .line 949
    const v0, 0x3f59999a    # 0.85f

    const v3, 0x3f933333    # 1.15f

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v12

    .line 950
    const-string v0, "fx_glow"

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v3, v11

    mul-float/2addr v3, v12

    const/high16 v4, 0x41e00000    # 28.0f

    mul-float/2addr v4, v11

    mul-float/2addr v4, v12

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f266666    # 0.65f

    const v8, 0x3eb33333    # 0.35f

    const v9, 0x3f59999a    # 0.85f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 951
    const-string v0, "fx_core"

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v11

    mul-float/2addr v3, v12

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v11

    mul-float/2addr v4, v12

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 952
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v0

    if-eqz v0, :cond_c7

    sget v0, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    add-int/lit8 v3, v0, -0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModShots;->budgetTrail:I

    if-lez v0, :cond_c7

    .line 953
    const-string v0, "fx_glow"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x43d20000    # 420.0f

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v11

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v11

    const v8, 0x3f19999a    # 0.6f

    const v9, 0x3f51eb85    # 0.82f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3ee66666    # 0.45f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_c7
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_c7} :catch_d2

    .line 957
    :cond_c7
    :goto_c7
    const/4 v0, 0x1

    goto/16 :goto_d

    .line 946
    :cond_ca
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_3c

    :cond_ce
    const/high16 v0, -0x40800000    # -1.0f

    goto/16 :goto_45

    .line 954
    :catch_d2
    move-exception v0

    goto :goto_c7
.end method

.method static missileBoom(Lfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 19

    .prologue
    .line 963
    if-eqz p0, :cond_e

    :try_start_2
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 982
    :cond_e
    :goto_e
    return-void

    .line 964
    :cond_f
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 965
    const/high16 v1, 0x43480000    # 200.0f

    invoke-static {v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v1

    if-eqz v1, :cond_e

    sget v1, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    add-int/lit8 v4, v1, -0x1

    sput v4, Lfr/testudo/spacecorsair/mod/ModShots;->budgetImpact:I

    if-lez v1, :cond_e

    .line 966
    move-object/from16 v0, p0

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->kTmp:[F

    invoke-static {v1, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->tierOf(Lfr/testudo/spacecorsair/business/Element;[F)I

    move-result v16

    .line 967
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->SCALE:[F

    aget v1, v1, v16

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v17, v1, v4

    const/4 v1, 0x1

    move/from16 v0, v16

    if-lt v0, v1, :cond_c6

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_c6

    const v1, 0x3fa66666    # 1.3f

    move v15, v1

    .line 968
    :goto_4e
    const-string v1, "fx_core"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x43020000    # 130.0f

    const/high16 v7, 0x42200000    # 40.0f

    mul-float v7, v7, v17

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float v8, v8, v17

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f666666    # 0.9f

    const/high16 v11, 0x3f400000    # 0.75f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 969
    const-string v1, "fx_glow"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x43a50000    # 330.0f

    const/high16 v7, 0x42700000    # 60.0f

    mul-float v7, v7, v17

    const/high16 v8, 0x42dc0000    # 110.0f

    mul-float v8, v8, v17

    mul-float/2addr v8, v15

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f0ccccd    # 0.55f

    const v11, 0x3e4ccccd    # 0.2f

    const v12, 0x3f4ccccd    # 0.8f

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 970
    const/4 v1, 0x0

    move v15, v1

    :goto_8b
    const/4 v1, 0x3

    if-ge v15, v1, :cond_ca

    .line 971
    const-string v1, "fx_smoke"

    const/high16 v4, -0x3db80000    # -50.0f

    const/high16 v5, 0x42480000    # 50.0f

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    const/high16 v5, -0x3db80000    # -50.0f

    const/high16 v6, 0x42480000    # 50.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    const v6, 0x44a28000    # 1300.0f

    const/high16 v7, 0x41c00000    # 24.0f

    mul-float v7, v7, v17

    const/high16 v8, 0x42a00000    # 80.0f

    mul-float v8, v8, v17

    const v9, 0x3ecccccd    # 0.4f

    const v10, 0x3ec28f5c    # 0.38f

    const v11, 0x3eb851ec    # 0.36f

    const v12, 0x3ecccccd    # 0.4f

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 972
    const v1, 0x3f333333    # 0.7f

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 970
    add-int/lit8 v1, v15, 0x1

    move v15, v1

    goto :goto_8b

    .line 967
    :cond_c6
    const/high16 v1, 0x3f800000    # 1.0f

    move v15, v1

    goto :goto_4e

    .line 974
    :cond_ca
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x40490fdb    # (float)Math.PI

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v8, v1, v17

    invoke-static/range {v2 .. v8}, Lfr/testudo/spacecorsair/mod/ModShots;->chips(FFIFFFF)V

    .line 975
    const/4 v1, 0x2

    move/from16 v0, v16

    if-ne v0, v1, :cond_e

    .line 976
    const-string v1, "fx_core"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x42c80000    # 100.0f

    const/high16 v7, 0x42080000    # 34.0f

    mul-float v7, v7, v17

    const/high16 v8, 0x41600000    # 14.0f

    mul-float v8, v8, v17

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 977
    const-string v1, "fx_ring"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x43a00000    # 320.0f

    const/high16 v7, 0x41a00000    # 20.0f

    mul-float v7, v7, v17

    const/high16 v8, 0x43340000    # 180.0f

    mul-float v8, v8, v17

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f5c28f6    # 0.86f

    const v11, 0x3f333333    # 0.7f

    const v12, 0x3f333333    # 0.7f

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_116
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_116} :catch_118

    goto/16 :goto_e

    .line 979
    :catch_118
    move-exception v1

    goto/16 :goto_e
.end method

.method private static muzzle(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    .registers 25

    .prologue
    .line 431
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 432
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShots;->dir(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 433
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    .line 434
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    const/4 v8, 0x2

    if-ne v4, v8, :cond_b4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    move/from16 v22, v4

    .line 435
    :goto_2e
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    packed-switch v4, :pswitch_data_370

    .line 485
    const-string v8, "fx_glow"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x42dc0000    # 110.0f

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x42600000    # 56.0f

    mul-float v15, v4, v23

    const v19, 0x3f59999a    # 0.85f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 488
    :cond_55
    :goto_55
    const/4 v4, 0x0

    cmpl-float v4, v22, v4

    if-lez v4, :cond_b3

    .line 490
    const-string v8, "fx_glow"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x43820000    # 260.0f

    const/high16 v4, 0x42700000    # 60.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x43020000    # 130.0f

    mul-float v15, v4, v23

    const v4, 0x3ee66666    # 0.45f

    mul-float v19, v4, v22

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 491
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_b3

    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->budgetLight:I

    add-int/lit8 v8, v4, -0x1

    sput v8, Lfr/testudo/spacecorsair/mod/ModShots;->budgetLight:I

    if-lez v4, :cond_b3

    .line 492
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v4

    const v8, 0x40266666    # 2.6f

    mul-float v14, v4, v8

    .line 493
    const-string v8, "fx_glow"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x43340000    # 180.0f

    const v4, 0x3f8ccccd    # 1.1f

    mul-float v15, v14, v4

    const v4, 0x3dcccccd    # 0.1f

    mul-float v19, v4, v22

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 496
    :cond_b3
    return-void

    .line 434
    :cond_b4
    const/4 v4, 0x0

    move/from16 v22, v4

    goto/16 :goto_2e

    .line 437
    :pswitch_b9
    const/high16 v4, 0x41f00000    # 30.0f

    mul-float v4, v4, v23

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModShots;->flash(FFFFFF)V

    .line 438
    const-string v8, "fx_ring"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x43700000    # 240.0f

    const/high16 v4, 0x41200000    # 10.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x42b40000    # 90.0f

    mul-float v15, v4, v23

    const v19, 0x3f333333    # 0.7f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_55

    .line 441
    :pswitch_e2
    const-string v8, "fx_core"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x42700000    # 60.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-static {v4, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    mul-float v14, v4, v23

    const/high16 v4, 0x41200000    # 10.0f

    mul-float v15, v4, v23

    const v4, 0x3ecccccd    # 0.4f

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v4, 0x3ecccccd    # 0.4f

    invoke-static {v6, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const v4, 0x3ecccccd    # 0.4f

    invoke-static {v7, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const v19, 0x3f733333    # 0.95f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 442
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->n:I

    rem-int/lit8 v4, v4, 0x3

    if-nez v4, :cond_55

    .line 443
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->n:I

    and-int/lit8 v4, v4, 0x4

    if-nez v4, :cond_175

    const/high16 v4, 0x3f800000    # 1.0f

    .line 444
    :goto_129
    const-string v8, "fx_spark"

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v10, 0x41400000    # 12.0f

    mul-float/2addr v9, v10

    sub-float v9, v2, v9

    sget v10, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v11, 0x41400000    # 12.0f

    mul-float/2addr v10, v11

    sub-float v10, v3, v10

    sget v11, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v11, v11

    mul-float/2addr v11, v4

    const/high16 v12, 0x42f00000    # 120.0f

    const/high16 v13, 0x435c0000    # 220.0f

    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v12

    mul-float/2addr v11, v12

    sget v12, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    mul-float/2addr v4, v12

    const/high16 v12, 0x42f00000    # 120.0f

    const/high16 v13, 0x435c0000    # 220.0f

    invoke-static {v12, v13}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v12

    mul-float/2addr v12, v4

    const/high16 v13, 0x43be0000    # 380.0f

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v15, v4, v23

    const/high16 v16, 0x3f800000    # 1.0f

    const v17, 0x3f666666    # 0.9f

    const v18, 0x3f266666    # 0.65f

    const v19, 0x3f333333    # 0.7f

    const/16 v20, 0x1

    const/16 v21, 0x1

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 445
    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    goto/16 :goto_55

    .line 443
    :cond_175
    const/high16 v4, -0x40800000    # -1.0f

    goto :goto_129

    .line 449
    :pswitch_178
    const-string v8, "fx_core"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x428c0000    # 70.0f

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x41400000    # 12.0f

    mul-float v15, v4, v23

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v6, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v7, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const v19, 0x3f666666    # 0.9f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_55

    .line 452
    :pswitch_1a9
    const/4 v4, 0x0

    :goto_1aa
    const/4 v8, 0x2

    if-ge v4, v8, :cond_55

    .line 453
    const-string v8, "fx_glow"

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    const/high16 v10, 0x42700000    # 60.0f

    const/high16 v11, 0x43200000    # 160.0f

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    mul-float/2addr v9, v10

    const/high16 v10, -0x3db80000    # -50.0f

    const/high16 v11, 0x42480000    # 50.0f

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    add-float v11, v9, v10

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    const/high16 v10, 0x42700000    # 60.0f

    const/high16 v12, 0x43200000    # 160.0f

    invoke-static {v10, v12}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    mul-float/2addr v9, v10

    const/high16 v10, -0x3db80000    # -50.0f

    const/high16 v12, 0x42480000    # 50.0f

    invoke-static {v10, v12}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    add-float v12, v9, v10

    const/high16 v13, 0x43e10000    # 450.0f

    const/high16 v9, 0x41800000    # 16.0f

    mul-float v14, v9, v23

    const/high16 v9, 0x42700000    # 60.0f

    mul-float v15, v9, v23

    const v19, 0x3e99999a    # 0.3f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 452
    add-int/lit8 v4, v4, 0x1

    goto :goto_1aa

    .line 456
    :pswitch_1f8
    const/high16 v4, 0x42700000    # 60.0f

    mul-float v10, v4, v23

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f47ae14    # 0.78f

    const v13, 0x3f0ccccd    # 0.55f

    move v8, v2

    move v9, v3

    invoke-static/range {v8 .. v13}, Lfr/testudo/spacecorsair/mod/ModShots;->flash(FFFFFF)V

    .line 457
    const/4 v4, 0x0

    :goto_20a
    const/16 v8, 0x8

    if-ge v4, v8, :cond_25a

    .line 458
    int-to-double v8, v4

    const-wide/high16 v10, 0x4020000000000000L    # 8.0

    div-double/2addr v8, v10

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v12, v8, v10

    .line 459
    const/high16 v8, 0x42b40000    # 90.0f

    const/high16 v9, 0x430c0000    # 140.0f

    invoke-static {v8, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    .line 460
    const-string v8, "fx_smoke"

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float v11, v10, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v10, v12

    mul-float v12, v10, v9

    const/high16 v13, 0x44610000    # 900.0f

    const/high16 v9, 0x41600000    # 14.0f

    mul-float v14, v9, v23

    const/high16 v9, 0x42700000    # 60.0f

    mul-float v15, v9, v23

    const v16, 0x3f0ccccd    # 0.55f

    const v17, 0x3f07ae14    # 0.53f

    const/high16 v18, 0x3f000000    # 0.5f

    const/high16 v19, 0x3f000000    # 0.5f

    const/16 v20, 0x0

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 461
    const v8, 0x3f333333    # 0.7f

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 457
    add-int/lit8 v4, v4, 0x1

    goto :goto_20a

    .line 463
    :cond_25a
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModShots;->kick(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V

    .line 464
    const/4 v4, 0x0

    cmpl-float v4, v22, v4

    if-lez v4, :cond_55

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    sget-object v8, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v8, v8, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne v4, v8, :cond_55

    const v4, 0x3df5c28f    # 0.12f

    mul-float v4, v4, v23

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    goto/16 :goto_55

    .line 467
    :pswitch_276
    const/4 v4, -0x1

    :goto_277
    const/4 v8, 0x1

    if-gt v4, v8, :cond_55

    .line 468
    const-string v8, "fx_glow"

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->uy:F

    neg-float v9, v9

    int-to-float v10, v4

    mul-float/2addr v9, v10

    const/high16 v10, 0x42b40000    # 90.0f

    const/high16 v11, 0x43200000    # 160.0f

    invoke-static {v10, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    mul-float v11, v9, v10

    sget v9, Lfr/testudo/spacecorsair/mod/ModShots;->ux:F

    int-to-float v10, v4

    mul-float/2addr v9, v10

    const/high16 v10, 0x42b40000    # 90.0f

    const/high16 v12, 0x43200000    # 160.0f

    invoke-static {v10, v12}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    mul-float v12, v9, v10

    const/high16 v13, 0x43b40000    # 360.0f

    const/high16 v9, 0x41400000    # 12.0f

    mul-float v14, v9, v23

    const/high16 v9, 0x42300000    # 44.0f

    mul-float v15, v9, v23

    const v19, 0x3ecccccd    # 0.4f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 467
    add-int/lit8 v4, v4, 0x2

    goto :goto_277

    .line 471
    :pswitch_2b8
    const-string v8, "fx_spark"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x432a0000    # 170.0f

    const/high16 v4, 0x428c0000    # 70.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x42f00000    # 120.0f

    mul-float v15, v4, v23

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v6, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v7, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 472
    const-string v8, "fx_core"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x42f00000    # 120.0f

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x41200000    # 10.0f

    mul-float v15, v4, v23

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    const v19, 0x3f666666    # 0.9f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 473
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModShots;->lancePath(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V

    goto/16 :goto_55

    .line 477
    :pswitch_30b
    const-string v8, "fx_glow"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x42c80000    # 100.0f

    const/high16 v4, 0x41a00000    # 20.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float v15, v4, v23

    const/high16 v19, 0x3f000000    # 0.5f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_55

    .line 480
    :pswitch_32c
    const/4 v8, 0x3

    const/4 v9, 0x0

    const-wide/16 v12, 0xa0

    const-wide/16 v14, 0x28

    move v10, v2

    move v11, v3

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v7

    move/from16 v19, v23

    invoke-static/range {v8 .. v19}, Lfr/testudo/spacecorsair/mod/ModShots;->emit(ILfr/testudo/spacecorsair/business/Element;FFJJFFFF)V

    .line 481
    const-string v8, "fx_core"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x42b40000    # 90.0f

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float v14, v4, v23

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v15, v4, v23

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v16

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v6, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v17

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v7, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->hot(FF)F

    move-result v18

    const v19, 0x3f666666    # 0.9f

    const/16 v20, 0x1

    const/16 v21, 0x1

    move v9, v2

    move v10, v3

    invoke-static/range {v8 .. v21}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_55

    .line 435
    :pswitch_data_370
    .packed-switch 0x0
        :pswitch_b9
        :pswitch_e2
        :pswitch_178
        :pswitch_1a9
        :pswitch_1f8
        :pswitch_276
        :pswitch_2b8
        :pswitch_30b
        :pswitch_32c
    .end packed-switch
.end method

.method static near(FFF)Z
    .registers 9

    .prologue
    const/4 v0, 0x1

    const v5, 0x3fe66666    # 1.8f

    .line 75
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 76
    if-nez v1, :cond_b

    .line 78
    :cond_a
    :goto_a
    return v0

    .line 77
    :cond_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v2

    const v3, 0x3f59999a    # 0.85f

    div-float/2addr v2, v3

    add-float/2addr v2, p2

    .line 78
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

.method static owns(Ljava/lang/Object;)Z
    .registers 2

    .prologue
    .line 226
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static playerReskin(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 2

    .prologue
    .line 135
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    .line 136
    :goto_5
    return v0

    :cond_6
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->reskinOf(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v0

    goto :goto_5
.end method

.method private static prune(J)V
    .registers 12

    .prologue
    const/4 v8, 0x0

    .line 888
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_a
    if-ltz v2, :cond_99

    .line 889
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 890
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v1, :cond_36

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->removed:Z

    if-nez v1, :cond_36

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    sub-long v4, p0, v4

    const-wide/16 v6, 0x2710

    cmp-long v1, v4, v6

    if-gez v1, :cond_36

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    invoke-virtual {v1, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_36

    .line 888
    :cond_32
    :goto_32
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_a

    .line 891
    :cond_36
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->hit:Z

    if-nez v1, :cond_56

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v1

    if-eqz v1, :cond_56

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    if-eqz v1, :cond_4f

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/16 v3, 0x9

    if-eq v1, v3, :cond_4f

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    const/4 v3, 0x6

    if-ne v1, v3, :cond_56

    :cond_4f
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    invoke-static {v0, v1, v3}, Lfr/testudo/spacecorsair/mod/ModShots;->endLine(Lfr/testudo/spacecorsair/mod/ModShots$Shot;FF)V

    .line 892
    :cond_56
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v1, :cond_6b

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    invoke-virtual {v1, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_6b

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    invoke-virtual {v1, v3}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 893
    :cond_6b
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v3, v1, -0x1

    .line 894
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    invoke-virtual {v4, v2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 895
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 896
    iput-object v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 897
    iput-object v8, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 898
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v3, 0xc8

    if-ge v1, v3, :cond_32

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_32

    .line 900
    :cond_99
    return-void
.end method

.method static quality()I
    .registers 1

    .prologue
    .line 63
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    return v0
.end method

.method static rampOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 2

    .prologue
    .line 661
    if-eqz p0, :cond_d

    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWeapons;->playerRamp()F

    move-result v0

    .line 663
    :goto_c
    return v0

    .line 661
    :cond_d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModWeapons;->enemyRamp()F
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_12

    move-result v0

    goto :goto_c

    .line 662
    :catch_12
    move-exception v0

    .line 663
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static runEmitters(J)V
    .registers 24

    .prologue
    .line 780
    const/4 v2, 0x0

    move/from16 v20, v2

    :goto_3
    const/16 v2, 0x20

    move/from16 v0, v20

    if-ge v0, v2, :cond_2da

    .line 781
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    aget-wide v2, v2, v20

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_18

    .line 780
    :cond_13
    :goto_13
    add-int/lit8 v2, v20, 0x1

    move/from16 v20, v2

    goto :goto_3

    .line 782
    :cond_18
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eAt:[J

    aget-wide v2, v2, v20

    sub-long v6, p0, v2

    .line 783
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eOn:[Lfr/testudo/spacecorsair/business/Element;

    aget-object v2, v2, v20

    .line 784
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    aget-wide v4, v3, v20

    cmp-long v3, v6, v4

    if-gtz v3, :cond_30

    if-eqz v2, :cond_3c

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v3, :cond_3c

    :cond_30
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v20

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eOn:[Lfr/testudo/spacecorsair/business/Element;

    const/4 v3, 0x0

    aput-object v3, v2, v20

    goto :goto_13

    .line 785
    :cond_3c
    if-eqz v2, :cond_f6

    iget-object v3, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->eX:[F

    aget v4, v4, v20

    add-float/2addr v3, v4

    :goto_47
    if-eqz v2, :cond_fc

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModShots;->eY:[F

    aget v4, v4, v20

    add-float/2addr v4, v2

    .line 786
    :goto_52
    const/high16 v2, 0x43960000    # 300.0f

    invoke-static {v3, v4, v2}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 787
    long-to-float v2, v6

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eLife:[J

    aget-wide v6, v5, v20

    long-to-float v5, v6

    div-float/2addr v2, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eS:[F

    aget v5, v5, v20

    .line 788
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    aget v6, v6, v20

    packed-switch v6, :pswitch_data_2dc

    .line 810
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    aget-wide v6, v2, v20

    cmp-long v2, p0, v6

    if-ltz v2, :cond_13

    .line 811
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eEvery:[J

    aget-wide v6, v6, v20

    add-long v6, v6, p0

    aput-wide v6, v2, v20

    .line 812
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    aget v2, v2, v20

    if-nez v2, :cond_210

    .line 813
    const-string v6, "fx_smoke"

    const/high16 v2, -0x3f000000    # -8.0f

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v2, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    add-float v7, v3, v2

    const/high16 v2, -0x3f000000    # -8.0f

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v2, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    add-float v8, v4, v2

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v2, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v2, -0x3d900000    # -60.0f

    const/high16 v10, -0x3e600000    # -20.0f

    invoke-static {v2, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    const/high16 v11, 0x442f0000    # 700.0f

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v12, v2, v5

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float v13, v2, v5

    const v14, 0x3ef0a3d7    # 0.47f

    const v15, 0x3f47ae14    # 0.78f

    const v16, 0x3eb33333    # 0.35f

    const v17, 0x3eb33333    # 0.35f

    const/16 v18, 0x0

    const/16 v19, 0x1

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 814
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x3fd999999999999aL    # 0.4

    cmpg-double v2, v6, v8

    if-gez v2, :cond_13

    const-string v2, "fx_glow"

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v13, v6, v5

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v8, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v9, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v10, v5, v20

    const v11, 0x3eb33333    # 0.35f

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_13

    .line 785
    :cond_f6
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModShots;->eX:[F

    aget v3, v3, v20

    goto/16 :goto_47

    :cond_fc
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eY:[F

    aget v4, v2, v20

    goto/16 :goto_52

    .line 790
    :pswitch_102
    const v6, 0x3dcccccd    # 0.1f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_155

    const v6, 0x3dcccccd    # 0.1f

    div-float/2addr v2, v6

    :goto_10d
    const v6, 0x3f333333    # 0.7f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    mul-float v13, v2, v6

    .line 791
    const-string v2, "fx_glow"

    const/4 v7, 0x0

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v8, v6, v20

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v9, v6, v20

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v10, v6, v20

    const v6, 0x3f19999a    # 0.6f

    mul-float v11, v6, v13

    const/4 v12, 0x1

    move v6, v5

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 792
    const-string v2, "fx_core"

    const v6, 0x3eb33333    # 0.35f

    mul-float v14, v5, v6

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v8, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v9, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v10, v5, v20

    const v5, 0x3f333333    # 0.7f

    mul-float v11, v5, v13

    const/4 v12, 0x1

    move v5, v14

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_13

    .line 790
    :cond_155
    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3dcccccd    # 0.1f

    sub-float/2addr v2, v7

    const v7, 0x3f666666    # 0.9f

    div-float/2addr v2, v7

    sub-float v2, v6, v2

    goto :goto_10d

    .line 796
    :pswitch_162
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    aget-wide v6, v2, v20

    cmp-long v2, p0, v6

    if-ltz v2, :cond_13

    .line 797
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eNext:[J

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModShots;->eEvery:[J

    aget-wide v6, v6, v20

    add-long v6, v6, p0

    aput-wide v6, v2, v20

    .line 798
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    .line 799
    const/high16 v2, 0x41f00000    # 30.0f

    const/high16 v8, 0x428c0000    # 70.0f

    invoke-static {v2, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float v8, v2, v5

    const/high16 v2, -0x3e100000    # -30.0f

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v2, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v3

    const/high16 v3, -0x3de00000    # -40.0f

    const/high16 v9, 0x42200000    # 40.0f

    invoke-static {v3, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v4

    .line 800
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v4, v10

    mul-float/2addr v4, v8

    add-float/2addr v4, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v8

    add-float v13, v3, v6

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v5

    const v7, 0x3fcccccd    # 1.6f

    mul-float/2addr v7, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v8, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v9, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v10, v5, v20

    const v11, 0x3f666666    # 0.9f

    const/4 v12, 0x0

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModShots;->bolt(FFFFFFFFFFZ)V

    goto/16 :goto_13

    .line 804
    :pswitch_1cb
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    .line 805
    const/high16 v2, 0x41c80000    # 25.0f

    const/high16 v8, 0x425c0000    # 55.0f

    invoke-static {v2, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    .line 806
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v2

    add-float v14, v3, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v2, v6

    add-float v6, v4, v2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v7, v2, v5

    const v2, 0x3fb33333    # 1.4f

    mul-float v8, v2, v5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v9, v2, v20

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v10, v2, v20

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v11, v2, v20

    const v12, 0x3f666666    # 0.9f

    const/4 v13, 0x0

    move v5, v14

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModShots;->bolt(FFFFFFFFFFZ)V

    goto/16 :goto_13

    .line 815
    :cond_210
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    aget v2, v2, v20

    const/4 v6, 0x1

    if-ne v2, v6, :cond_29d

    .line 816
    const-string v6, "fx_glow"

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v2, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    add-float v7, v3, v2

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v2, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    mul-float/2addr v2, v5

    add-float v8, v4, v2

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v2, v9}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v9

    const/high16 v2, -0x3de00000    # -40.0f

    const/4 v10, 0x0

    invoke-static {v2, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v10

    const/high16 v11, 0x43be0000    # 380.0f

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v12, v2, v5

    const/high16 v2, 0x42200000    # 40.0f

    mul-float v13, v2, v5

    const/high16 v14, 0x3f800000    # 1.0f

    const v2, 0x3edc28f6    # 0.43f

    const v15, 0x3f2b851f    # 0.67f

    invoke-static {v2, v15}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v15

    const v16, 0x3e23d70a    # 0.16f

    const v17, 0x3f266666    # 0.65f

    const/16 v18, 0x1

    const/16 v19, 0x1

    invoke-static/range {v6 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 817
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x3fd3333333333333L    # 0.3

    cmpg-double v2, v6, v8

    if-gez v2, :cond_13

    const-string v2, "fx_smoke"

    const/high16 v6, -0x3ee00000    # -10.0f

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v16

    const/high16 v6, -0x3de00000    # -40.0f

    const/high16 v7, -0x3ee00000    # -10.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    const/high16 v7, 0x44610000    # 900.0f

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v8, v5

    const/high16 v9, 0x42480000    # 50.0f

    mul-float/2addr v9, v5

    const v10, 0x3e8a3d71    # 0.27f

    const v11, 0x3e851eb8    # 0.26f

    const v12, 0x3e75c28f    # 0.24f

    const v13, 0x3e99999a    # 0.3f

    const/4 v14, 0x0

    const/4 v15, 0x1

    move/from16 v5, v16

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    goto/16 :goto_13

    .line 818
    :cond_29d
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->eT:[I

    aget v2, v2, v20

    const/4 v6, 0x5

    if-ne v2, v6, :cond_13

    .line 819
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x3fe3333333333333L    # 0.6

    cmpg-double v2, v6, v8

    if-gez v2, :cond_13

    const-string v2, "fx_ring"

    const v6, 0x3fa66666    # 1.3f

    mul-float v13, v5, v6

    const v6, 0x3fa66666    # 1.3f

    mul-float/2addr v6, v5

    const/4 v7, 0x0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eR:[F

    aget v8, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eG:[F

    aget v9, v5, v20

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModShots;->eB:[F

    aget v10, v5, v20

    const v5, 0x3e19999a    # 0.15f

    const v11, 0x3ecccccd    # 0.4f

    invoke-static {v5, v11}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v11

    const/4 v12, 0x1

    move v5, v13

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_13

    .line 825
    :cond_2da
    return-void

    .line 788
    nop

    :pswitch_data_2dc
    .packed-switch 0x2
        :pswitch_102
        :pswitch_1cb
        :pswitch_162
    .end packed-switch
.end method

.method private static sparks(FFIFFFFFFFFFF)V
    .registers 31

    .prologue
    .line 506
    move/from16 v0, p4

    float-to-double v2, v0

    move/from16 v0, p3

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v0, v2

    move/from16 v17, v0

    .line 507
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_10
    move/from16 v0, v16

    move/from16 v1, p2

    if-ge v0, v1, :cond_6b

    .line 508
    move/from16 v0, p5

    neg-float v2, v0

    move/from16 v0, p5

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    add-float v3, v17, v2

    invoke-static/range {p6 .. p7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    .line 509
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

    const v3, 0x3f333333    # 0.7f

    const v4, 0x3f99999a    # 1.2f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    mul-float v7, p9, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float v9, p8, v3

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    move/from16 v3, p0

    move/from16 v4, p1

    move/from16 v8, p8

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 510
    const v2, 0x3d0f5c29    # 0.035f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 511
    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 507
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_10

    .line 513
    :cond_6b
    return-void
.end method

.method static spawned(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    const/4 v8, 0x6

    const/4 v7, 0x2

    .line 200
    if-eqz p0, :cond_a

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 222
    :cond_a
    :goto_a
    return-void

    .line 202
    :cond_b
    :try_start_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 203
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModShots;->drawnAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-lez v2, :cond_28

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x64

    if-le v2, v3, :cond_28

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModShots;->prune(J)V

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModShots;->drawnAt:J

    .line 204
    :cond_28
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->mapMode()Z

    move-result v2

    .line 205
    const/4 v0, 0x0

    move v1, v0

    :goto_2e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_a

    .line 206
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 207
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v3, :cond_40

    .line 205
    :cond_3c
    :goto_3c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2e

    .line 208
    :cond_40
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 209
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->catOf(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)I

    move-result v3

    .line 210
    if-ltz v3, :cond_3c

    .line 211
    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModShots;->track(Lfr/testudo/spacecorsair/business/projectiles/Projectile;IZ)Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    move-result-object v0

    .line 212
    if-eqz v0, :cond_68

    if-nez v2, :cond_68

    if-ne v3, v8, :cond_68

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v4

    if-nez v4, :cond_68

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x43480000    # 200.0f

    invoke-static {v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->lancePath(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V

    .line 213
    :cond_68
    if-eqz v0, :cond_3c

    if-nez v2, :cond_3c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v4

    if-eqz v4, :cond_3c

    const/16 v4, 0xa

    if-eq v3, v4, :cond_3c

    .line 214
    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    const/high16 v6, 0x43480000    # 200.0f

    invoke-static {v4, v5, v6}, Lfr/testudo/spacecorsair/mod/ModShots;->near(FFF)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 215
    sget v4, Lfr/testudo/spacecorsair/mod/ModShots;->budgetMuzzle:I

    add-int/lit8 v5, v4, -0x1

    sput v5, Lfr/testudo/spacecorsair/mod/ModShots;->budgetMuzzle:I

    if-lez v4, :cond_3c

    .line 216
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->muzzle(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V

    .line 217
    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    if-ne v4, v7, :cond_3c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModShots;->quality()I

    move-result v4

    if-ne v4, v7, :cond_3c

    if-eqz v3, :cond_a2

    const/4 v4, 0x4

    if-eq v3, v4, :cond_a2

    if-eq v3, v8, :cond_a2

    const/16 v4, 0x8

    if-ne v3, v4, :cond_3c

    :cond_a2
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->gun(Lfr/testudo/spacecorsair/mod/ModShots$Shot;)V
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_a5} :catch_a6

    goto :goto_3c

    .line 219
    :catch_a6
    move-exception v0

    goto/16 :goto_a
.end method

.method static tierOf(Lfr/testudo/spacecorsair/business/Element;[F)I
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 83
    aput v4, p1, v0

    .line 84
    if-nez p0, :cond_9

    .line 100
    :cond_8
    :goto_8
    return v0

    .line 85
    :cond_9
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModVfx;->fancy(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    .line 86
    cmpl-float v4, v3, v4

    if-lez v4, :cond_15

    aput v3, p1, v0

    move v0, v2

    goto :goto_8

    .line 88
    :cond_15
    :try_start_15
    instance-of v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v3, :cond_40

    .line 89
    check-cast p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 90
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v3, :cond_8

    .line 91
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v3

    .line 92
    if-eqz v3, :cond_39

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 94
    :goto_29
    if-eq v3, v2, :cond_37

    const/4 v2, 0x3

    if-eq v3, v2, :cond_37

    const/4 v2, 0x4

    if-eq v3, v2, :cond_37

    const/4 v2, 0x5

    if-eq v3, v2, :cond_37

    const/4 v2, 0x6

    if-ne v3, v2, :cond_8

    :cond_37
    move v0, v1

    goto :goto_8

    .line 92
    :cond_39
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v3

    goto :goto_29

    .line 96
    :cond_40
    instance-of v3, p0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v3, :cond_46

    move v0, v1

    goto :goto_8

    .line 97
    :cond_46
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 98
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_4f} :catch_56

    move-result v3

    if-lt v3, v2, :cond_54

    :goto_52
    move v0, v1

    goto :goto_8

    :cond_54
    move v1, v0

    goto :goto_52

    .line 99
    :catch_56
    move-exception v1

    goto :goto_8
.end method

.method private static track(Lfr/testudo/spacecorsair/business/projectiles/Projectile;IZ)Lfr/testudo/spacecorsair/mod/ModShots$Shot;
    .registers 13

    .prologue
    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v6, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 158
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    .line 159
    if-eqz v0, :cond_16

    move v5, v6

    .line 160
    :goto_11
    if-eqz v0, :cond_18

    .line 161
    if-nez p2, :cond_24

    .line 190
    :goto_15
    return-object v0

    :cond_16
    move v5, v4

    .line 159
    goto :goto_11

    .line 162
    :cond_18
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->size()I

    move-result v1

    const/16 v7, 0x258

    if-lt v1, v7, :cond_24

    move-object v0, v3

    .line 163
    goto :goto_15

    .line 165
    :cond_24
    if-nez v0, :cond_12c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ee

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModShots$Shot;-><init>()V

    :goto_33
    move-object v1, v0

    .line 166
    :goto_34
    iput-object p0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->p:Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 167
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iput-object v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 168
    iput p1, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->cat:I

    .line 169
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModShots;->kTmp:[F

    invoke-static {v0, v7}, Lfr/testudo/spacecorsair/mod/ModShots;->tierOf(Lfr/testudo/spacecorsair/business/Element;[F)I

    move-result v0

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    .line 170
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    if-ne v0, v8, :cond_100

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->kTmp:[F

    aget v0, v0, v4

    :goto_4e
    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    .line 171
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->SCALE:[F

    iget v7, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    aget v7, v0, v7

    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->tier:I

    if-ne v0, v8, :cond_103

    const v0, 0x3f4ccccd    # 0.8f

    const v8, 0x3e4ccccd    # 0.2f

    iget v9, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->k:F

    mul-float/2addr v8, v9

    add-float/2addr v0, v8

    :goto_64
    mul-float/2addr v0, v7

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->s:F

    .line 172
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->lx:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    .line 173
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ly:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    .line 174
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_106

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    :goto_81
    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sx:F

    .line 175
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_10a

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    :goto_8d
    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->sy:F

    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->t0:J

    .line 177
    iput-boolean v4, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->hit:Z

    .line 178
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    if-eqz v0, :cond_10d

    move-object v0, p0

    .line 179
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    .line 180
    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->r:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShots;->col(F)F

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    iget v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->g:F

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModShots;->col(F)F

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    iget v0, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->b:F

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShots;->col(F)F

    move-result v0

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    .line 184
    :goto_b6
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-nez v0, :cond_11a

    move-object v0, v3

    .line 185
    :goto_bb
    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_ca

    if-nez v0, :cond_ca

    new-array v0, v6, [I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModShots;->count:Ljava/util/WeakHashMap;

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v2, v3, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ca
    move-object v2, v0

    .line 186
    if-nez v2, :cond_125

    move v0, v4

    :goto_ce
    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->n:I

    .line 187
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->live:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p0, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    if-nez v5, :cond_dc

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_dc
    if-ltz p1, :cond_eb

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    array-length v0, v0

    if-ge p1, v0, :cond_eb

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->seen:[I

    aget v2, v0, p1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, p1

    :cond_eb
    move-object v0, v1

    .line 190
    goto/16 :goto_15

    .line 165
    :cond_ee
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModShots;->spare:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModShots$Shot;

    goto/16 :goto_33

    .line 170
    :cond_100
    const/4 v0, 0x0

    goto/16 :goto_4e

    :cond_103
    move v0, v2

    .line 171
    goto/16 :goto_64

    .line 174
    :cond_106
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->ox:F

    goto/16 :goto_81

    .line 175
    :cond_10a
    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->oy:F

    goto :goto_8d

    .line 182
    :cond_10d
    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->r:F

    const v0, 0x3eb33333    # 0.35f

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->g:F

    const v0, 0x3e99999a    # 0.3f

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModShots$Shot;->b:F

    goto :goto_b6

    .line 184
    :cond_11a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModShots;->count:Ljava/util/WeakHashMap;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v0, v2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    goto :goto_bb

    .line 186
    :cond_125
    aget v0, v2, v4

    add-int/lit8 v3, v0, 0x1

    aput v3, v2, v4

    goto :goto_ce

    :cond_12c
    move-object v1, v0

    goto/16 :goto_34
.end method
