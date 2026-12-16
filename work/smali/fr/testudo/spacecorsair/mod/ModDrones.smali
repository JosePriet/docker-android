.class public final Lfr/testudo/spacecorsair/mod/ModDrones;
.super Ljava/lang/Object;
.source "ModDrones.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModDrones$Drone;,
        Lfr/testudo/spacecorsair/mod/ModDrones$Slot;,
        Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;
    }
.end annotation


# static fields
.field static final ARTS:[Ljava/lang/String;

.field static final CENTRE:[[[[F

.field static final DIVE_MAX_MS:J = 0xfa0L

.field static final DOCK:I = 0x0

.field static final EDGE_PAD:F = 200.0f

.field private static final ENEMY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;",
            ">;"
        }
    .end annotation
.end field

.field static final ENGAGED_MS:J = 0x7d0L

.field static final FIX:I = 0x3

.field static final G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

.field static final GROW:I = 0x4

.field static final HOME:I = 0x2

.field static final LAUNCH_GAP_MS:J = 0x1c2L

.field static final MANTIS:I = 0x0

.field static final MEMORY_MS:J = 0x1388L

.field private static final MID:[F

.field static final M_HULL:F = 0.09f

.field static final M_REPAIR_MS:J = 0x1770L

.field static final M_SHARE_S3:F = 0.4f

.field static final M_SHARE_S4:F = 0.55f

.field static final M_SHARE_S5:F = 0.45f

.field static final NONE:I = -0x1

.field static final ORBIT:F = 0.62f

.field static final ORBIT_S:F = 9.0f

.field static final OUT:I = 0x1

.field static final P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

.field static final RECALL_MS:J = 0xbb8L

.field static final REFIT_HULL:F = 0.5f

.field static final REFIT_TIME:F = 0.15f

.field private static final SEEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final SUB_HIT:F = 0.34f

.field static final VERDANT:I = 0x1

.field static final V_BIG_PCT:F = 0.015f

.field static final V_DOWN_MS:J = 0x1b58L

.field static final V_HULL:F = 0.15f

.field static final V_PUSH:F = 700.0f

.field static final V_RADIUS:F = 500.0f

.field static final V_RANGE:F = 2500.0f

.field static final V_REGROW_MS:J = 0x2af8L

.field static final V_SECONDS:F = 4.0f

.field static final V_STAGE:[F

.field private static errLogs:I

.field static volatile guestInfo:[B

.field static volatile guestInfoAt:J

.field private static final hostiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static logNext:J

.field private static logs:I

.field static volatile remote:[B

.field static volatile remoteAt:J

.field private static sendAt:J

.field private static sentSig:Ljava/lang/String;

.field private static shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

.field private static stand:Lfr/testudo/spacecorsair/display/Drawable;

.field private static final testList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static testSeen:Ljava/lang/String;

.field private static final tmp:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static tvAt:J

.field private static tvCache:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/4 v9, 0x3

    const/4 v8, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x2

    .line 57
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "mantis"

    aput-object v1, v0, v7

    const-string v1, "verdant"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    .line 65
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_10e

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->V_STAGE:[F

    .line 200
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 201
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 202
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    .line 203
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->SEEN:Ljava/util/Map;

    .line 204
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput-boolean v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    .line 633
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    .line 722
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 989
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->sentSig:Ljava/lang/String;

    .line 1153
    new-array v0, v5, [[[[F

    const/4 v1, 0x6

    new-array v1, v1, [[[F

    aput-object v8, v1, v7

    aput-object v8, v1, v6

    aput-object v8, v1, v5

    new-array v2, v5, [[F

    new-array v3, v5, [F

    fill-array-data v3, :array_11c

    aput-object v3, v2, v7

    new-array v3, v5, [F

    fill-array-data v3, :array_124

    aput-object v3, v2, v6

    aput-object v2, v1, v9

    const/4 v2, 0x4

    new-array v3, v5, [[F

    new-array v4, v5, [F

    fill-array-data v4, :array_12c

    aput-object v4, v3, v7

    new-array v4, v5, [F

    fill-array-data v4, :array_134

    aput-object v4, v3, v6

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const/4 v3, 0x4

    new-array v3, v3, [[F

    new-array v4, v5, [F

    fill-array-data v4, :array_13c

    aput-object v4, v3, v7

    new-array v4, v5, [F

    fill-array-data v4, :array_144

    aput-object v4, v3, v6

    new-array v4, v5, [F

    fill-array-data v4, :array_14c

    aput-object v4, v3, v5

    new-array v4, v5, [F

    fill-array-data v4, :array_154

    aput-object v4, v3, v9

    aput-object v3, v1, v2

    aput-object v1, v0, v7

    const/4 v1, 0x6

    new-array v1, v1, [[[F

    aput-object v8, v1, v7

    new-array v2, v6, [[F

    new-array v3, v5, [F

    fill-array-data v3, :array_15c

    aput-object v3, v2, v7

    aput-object v2, v1, v6

    new-array v2, v6, [[F

    new-array v3, v5, [F

    fill-array-data v3, :array_164

    aput-object v3, v2, v7

    aput-object v2, v1, v5

    new-array v2, v6, [[F

    new-array v3, v5, [F

    fill-array-data v3, :array_16c

    aput-object v3, v2, v7

    aput-object v2, v1, v9

    const/4 v2, 0x4

    new-array v3, v5, [[F

    new-array v4, v5, [F

    fill-array-data v4, :array_174

    aput-object v4, v3, v7

    new-array v4, v5, [F

    fill-array-data v4, :array_17c

    aput-object v4, v3, v6

    aput-object v3, v1, v2

    const/4 v2, 0x5

    new-array v3, v5, [[F

    new-array v4, v5, [F

    fill-array-data v4, :array_184

    aput-object v4, v3, v7

    new-array v4, v5, [F

    fill-array-data v4, :array_18c

    aput-object v4, v3, v6

    aput-object v3, v1, v2

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->CENTRE:[[[[F

    .line 1169
    new-array v0, v5, [F

    fill-array-data v0, :array_194

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->MID:[F

    .line 1458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    return-void

    .line 65
    nop

    :array_10e
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3f0ccccd    # 0.55f
        0x3f333333    # 0.7f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    .line 1153
    :array_11c
    .array-data 4
        0x43a50000    # 330.0f
        0x44310000    # 708.0f
    .end array-data

    :array_124
    .array-data 4
        0x442d8000    # 694.0f
        0x4430c000    # 707.0f
    .end array-data

    :array_12c
    .array-data 4
        0x43998000    # 307.0f
        0x442a4000    # 681.0f
    .end array-data

    :array_134
    .array-data 4
        0x44338000    # 718.0f
        0x442a4000    # 681.0f
    .end array-data

    :array_13c
    .array-data 4
        0x43980000    # 304.0f
        0x4421c000    # 647.0f
    .end array-data

    :array_144
    .array-data 4
        0x4433c000    # 719.0f
        0x4421c000    # 647.0f
    .end array-data

    :array_14c
    .array-data 4
        0x43a88000    # 337.0f
        0x43f00000    # 480.0f
    .end array-data

    :array_154
    .array-data 4
        0x442b4000    # 685.0f
        0x43ef8000    # 479.0f
    .end array-data

    :array_15c
    .array-data 4
        0x43360000    # 182.0f
        0x440f8000    # 574.0f
    .end array-data

    :array_164
    .array-data 4
        0x43300000    # 176.0f
        0x440f4000    # 573.0f
    .end array-data

    :array_16c
    .array-data 4
        0x43310000    # 177.0f
        0x44108000    # 578.0f
    .end array-data

    :array_174
    .array-data 4
        0x43990000    # 306.0f
        0x443a4000    # 745.0f
    .end array-data

    :array_17c
    .array-data 4
        0x44334000    # 717.0f
        0x443a8000    # 746.0f
    .end array-data

    :array_184
    .array-data 4
        0x438e8000    # 285.0f
        0x441a8000    # 618.0f
    .end array-data

    :array_18c
    .array-data 4
        0x44388000    # 738.0f
        0x441a8000    # 618.0f
    .end array-data

    .line 1169
    :array_194
    .array-data 4
        0x44000000    # 512.0f
        0x44000000    # 512.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alive(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 403
    if-eqz p0, :cond_f

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_f

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private static anyTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;
    .registers 4

    .prologue
    .line 422
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v0, :cond_9

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->hostileTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 424
    :goto_8
    return-object v0

    .line 423
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->valid(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_8

    .line 424
    :cond_26
    const/4 v0, 0x0

    goto :goto_8
.end method

.method static attach(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 8

    .prologue
    .line 726
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->centre(III)[F

    move-result-object v0

    .line 727
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v3, 0x0

    aget v3, v0, v3

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v3

    const/4 v4, 0x1

    aget v0, v0, v4

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v0

    invoke-static {v1, v2, v3, v0, p2}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 728
    return-object p2
.end method

.method private static away(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;I)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 1229
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_10

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    const/4 v2, 0x5

    if-lt v1, v2, :cond_10

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v1, v1

    if-lt p1, v1, :cond_11

    .line 1231
    :cond_10
    :goto_10
    return v0

    .line 1230
    :cond_11
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v1, v1, p1

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 1231
    if-eqz v1, :cond_10

    const/4 v2, 0x3

    if-eq v1, v2, :cond_10

    const/4 v0, 0x1

    goto :goto_10
.end method

.method static blast(FFF)F
    .registers 5

    .prologue
    .line 138
    const/4 v0, 0x0

    mul-float v1, p0, p1

    mul-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static blastOn(FZFF)F
    .registers 5

    .prologue
    .line 143
    if-eqz p1, :cond_8

    mul-float v0, p2, p3

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    :cond_8
    return p0
.end method

.method private static blow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 22

    .prologue
    .line 638
    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantRadius()F

    move-result v18

    .line 639
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->gunDps:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantSeconds()F

    move-result v5

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantStage(I)F

    move-result v6

    invoke-static {v2, v5, v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->blast(FFF)F

    move-result v8

    .line 640
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->blasts:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->blasts:I

    .line 641
    const/4 v5, 0x0

    .line 643
    :try_start_2b
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 644
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v7, v2, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 645
    const/4 v2, 0x0

    move v6, v2

    :goto_3a
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    if-ge v6, v2, :cond_60

    .line 646
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 647
    if-eqz v2, :cond_5c

    iget-boolean v9, v2, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v9, :cond_5c

    instance-of v9, v2, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v9, :cond_5c

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_5c

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 645
    :cond_5c
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_3a

    .line 649
    :cond_60
    const/4 v2, 0x0

    move v7, v2

    :goto_62
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v7, v2, :cond_ea

    .line 650
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 651
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-eqz v6, :cond_2f2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-eqz v6, :cond_84

    move v2, v5

    .line 649
    :goto_7f
    add-int/lit8 v6, v7, 0x1

    move v7, v6

    move v5, v2

    goto :goto_62

    .line 652
    :cond_84
    iget-object v6, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v3, v4}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v9

    .line 653
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v6

    add-float v6, v6, v18

    cmpl-float v6, v9, v6

    if-lez v6, :cond_96

    move v2, v5

    goto :goto_7f

    .line 654
    :cond_96
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSkill;->big(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v10

    .line 655
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget v11, v2, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantBigPct()F

    move-result v12

    invoke-static {v8, v10, v11, v12}, Lfr/testudo/spacecorsair/mod/ModDrones;->blastOn(FZFF)F

    move-result v11

    invoke-static {v6, v2, v11}, Lfr/testudo/spacecorsair/mod/ModDrones;->hitWith(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;F)V
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_ab} :catch_215
    .catchall {:try_start_2b .. :try_end_ab} :catchall_23c

    .line 656
    add-int/lit8 v6, v5, 0x1

    .line 657
    :try_start_ad
    instance-of v5, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v5, :cond_e8

    if-nez v10, :cond_e8

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v5

    const/4 v10, 0x1

    if-gt v5, v10, :cond_e8

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v9, v5

    if-lez v5, :cond_e8

    .line 658
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v5, v0

    .line 659
    iget-object v10, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v12, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v12, v3

    div-float/2addr v12, v9

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantPush()F

    move-result v13

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    iput v11, v10, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 660
    iget-object v5, v5, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v4

    div-float/2addr v2, v9

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantPush()F

    move-result v9

    mul-float/2addr v2, v9

    add-float/2addr v2, v10

    iput v2, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F
    :try_end_e8
    .catch Ljava/lang/Throwable; {:try_start_ad .. :try_end_e8} :catch_2ee
    .catchall {:try_start_ad .. :try_end_e8} :catchall_23c

    :cond_e8
    move v2, v6

    goto :goto_7f

    .line 666
    :cond_ea
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 668
    :goto_ef
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    if-eqz v2, :cond_243

    const-string v2, "guest"

    :goto_fc
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " wing "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " blast dmg="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " hits="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    .line 670
    const v2, 0x3f8ccccd    # 1.1f

    mul-float v19, v18, v2

    .line 671
    const-string v2, "fx_glow"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x435c0000    # 220.0f

    const v8, 0x3e99999a    # 0.3f

    mul-float v8, v8, v19

    const v9, 0x3fa66666    # 1.3f

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f266666    # 0.65f

    const v12, 0x3e99999a    # 0.3f

    const/high16 v13, 0x3f400000    # 0.75f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 672
    const-string v2, "fx_boom_medium_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_247

    const-string v6, "fx_boom_medium_sheet"

    const/16 v7, 0x8

    const/16 v8, 0x40

    const v2, 0x3f99999a    # 1.2f

    mul-float v11, v19, v2

    const-wide/16 v12, 0x352

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f666666    # 0.9f

    const v16, 0x3f4ccccd    # 0.8f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 674
    :goto_175
    const-string v2, "fx_ring_shock"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_258

    const-string v2, "fx_ring_shock"

    .line 675
    :goto_17f
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x44020000    # 520.0f

    const v8, 0x3e4ccccd    # 0.2f

    mul-float v8, v8, v19

    const v9, 0x400ccccd    # 2.2f

    mul-float v9, v9, v18

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3ee66666    # 0.45f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 676
    const-string v2, "fx_debris_sheet"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_1c0

    const-string v6, "fx_debris_sheet"

    const/16 v7, 0x8

    const/16 v8, 0x40

    const v2, 0x3f8ccccd    # 1.1f

    mul-float v11, v19, v2

    const-wide/16 v12, 0x320

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f1eb852    # 0.62f

    const v16, 0x3e99999a    # 0.3f

    const/16 v17, 0x1

    move v9, v3

    move v10, v4

    invoke-static/range {v6 .. v17}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 677
    :cond_1c0
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_1c3
    const/16 v2, 0xe

    move/from16 v0, v16

    if-ge v0, v2, :cond_25c

    .line 678
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    const/high16 v2, 0x442f0000    # 700.0f

    const v5, 0x45098000    # 2200.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 679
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

    const/high16 v7, 0x43d20000    # 420.0f

    const/high16 v8, 0x41d00000    # 26.0f

    const/high16 v9, 0x41000000    # 8.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3ecccccd    # 0.4f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 680
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 681
    const v2, 0x400ccccd    # 2.2f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 677
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_1c3

    .line 663
    :catch_215
    move-exception v2

    .line 664
    :goto_216
    :try_start_216
    sget v6, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    add-int/lit8 v7, v6, 0x1

    sput v7, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    const/4 v7, 0x5

    if-ge v6, v7, :cond_235

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "blast error "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V
    :try_end_235
    .catchall {:try_start_216 .. :try_end_235} :catchall_23c

    .line 666
    :cond_235
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto/16 :goto_ef

    :catchall_23c
    move-exception v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->hostiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 667
    throw v2

    .line 668
    :cond_243
    const-string v2, "player"

    goto/16 :goto_fc

    .line 673
    :cond_247
    const/high16 v6, 0x442f0000    # 700.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f333333    # 0.7f

    const v9, 0x3ecccccd    # 0.4f

    move/from16 v5, v19

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V

    goto/16 :goto_175

    .line 674
    :cond_258
    const-string v2, "fx_shock"

    goto/16 :goto_17f

    .line 683
    :cond_25c
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_25f
    const/4 v2, 0x6

    move/from16 v0, v16

    if-ge v0, v2, :cond_2af

    .line 684
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    double-to-float v6, v6

    const/high16 v2, 0x437a0000    # 250.0f

    const/high16 v5, 0x44480000    # 800.0f

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 685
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

    const/high16 v7, 0x44480000    # 800.0f

    const v8, 0x3df5c28f    # 0.12f

    mul-float v8, v8, v19

    const v9, 0x3cf5c28f    # 0.03f

    mul-float v9, v9, v19

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f19999a    # 0.6f

    const/high16 v12, 0x3e800000    # 0.25f

    const v13, 0x3f666666    # 0.9f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 686
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 683
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_25f

    .line 688
    :cond_2af
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 689
    if-nez v2, :cond_2e7

    const v2, 0x4e6e6b28    # 1.0E9f

    .line 690
    :goto_2b8
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x457a0000    # 4000.0f

    div-float v5, v2, v5

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 691
    const v4, 0x3d4ccccd    # 0.05f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_2d9

    const-string v4, "titan_blast"

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v5

    const v5, 0x3fcccccd    # 1.6f

    const-wide/16 v6, 0xc8

    invoke-static {v4, v3, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 692
    :cond_2d9
    const v3, 0x44bb8000    # 1500.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2e6

    const v2, 0x3e3851ec    # 0.18f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModQol;->addShake(F)V

    .line 693
    :cond_2e6
    return-void

    .line 689
    :cond_2e7
    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v2

    goto :goto_2b8

    .line 663
    :catch_2ee
    move-exception v2

    move v5, v6

    goto/16 :goto_216

    :cond_2f2
    move v2, v5

    goto/16 :goto_7f
.end method

.method static centre(III)[F
    .registers 5

    .prologue
    .line 1173
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->CENTRE:[[[[F

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    .line 1174
    if-eqz v0, :cond_e

    array-length v1, v0

    if-ge p2, v1, :cond_e

    aget-object v0, v0, p2

    .line 1176
    :goto_d
    return-object v0

    .line 1174
    :cond_e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->MID:[F
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_d

    .line 1175
    :catch_11
    move-exception v0

    .line 1176
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->MID:[F

    goto :goto_d
.end method

.method static checkInfo([BIIIFF)[F
    .registers 25

    .prologue
    .line 1041
    :try_start_0
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1042
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v2

    if-eqz v2, :cond_14

    const/4 v1, 0x0

    .line 1065
    :cond_13
    :goto_13
    return-object v1

    .line 1043
    :cond_14
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    .line 1044
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v8

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v3

    .line 1045
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    .line 1046
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v10

    .line 1047
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    .line 1048
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v12

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v13

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v14

    .line 1049
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v15

    .line 1050
    const/16 v1, 0xd

    new-array v1, v1, [F

    const/4 v4, 0x0

    int-to-float v0, v5

    move/from16 v16, v0

    aput v16, v1, v4

    const/4 v4, 0x1

    int-to-float v0, v6

    move/from16 v16, v0

    aput v16, v1, v4

    const/4 v4, 0x2

    int-to-float v0, v7

    move/from16 v16, v0

    aput v16, v1, v4

    const/4 v4, 0x3

    aput v8, v1, v4

    const/4 v4, 0x4

    aput v3, v1, v4

    const/4 v4, 0x5

    int-to-float v0, v9

    move/from16 v16, v0

    aput v16, v1, v4

    const/4 v4, 0x6

    aput v10, v1, v4

    const/4 v4, 0x7

    int-to-float v0, v11

    move/from16 v16, v0

    aput v16, v1, v4

    const/16 v4, 0x8

    aput v2, v1, v4

    const/16 v4, 0x9

    aput v12, v1, v4

    const/16 v4, 0xa

    aput v13, v1, v4

    const/16 v4, 0xb

    aput v14, v1, v4

    const/16 v4, 0xc

    int-to-float v0, v15

    move/from16 v16, v0

    aput v16, v1, v4

    .line 1051
    array-length v0, v1

    move/from16 v16, v0

    const/4 v4, 0x0

    :goto_8e
    move/from16 v0, v16

    if-ge v4, v0, :cond_a6

    aget v17, v1, v4

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isNaN(F)Z

    move-result v18

    if-nez v18, :cond_a0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v17

    if-eqz v17, :cond_a3

    :cond_a0
    const/4 v1, 0x0

    goto/16 :goto_13

    :cond_a3
    add-int/lit8 v4, v4, 0x1

    goto :goto_8e

    .line 1052
    :cond_a6
    const/4 v4, -0x1

    if-ne v5, v4, :cond_ac

    const/4 v1, 0x0

    goto/16 :goto_13

    .line 1053
    :cond_ac
    if-ltz p1, :cond_bd

    move/from16 v0, p1

    if-ne v5, v0, :cond_ba

    move/from16 v0, p2

    if-ne v6, v0, :cond_ba

    move/from16 v0, p3

    if-eq v7, v0, :cond_bd

    :cond_ba
    const/4 v1, 0x0

    goto/16 :goto_13

    .line 1054
    :cond_bd
    const/4 v4, 0x3

    const/high16 v7, 0x42480000    # 50.0f

    const v16, 0x453b8000    # 3000.0f

    move/from16 v0, v16

    invoke-static {v0, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    aput v7, v1, v4

    .line 1055
    const/4 v4, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    cmpl-float v8, p4, v8

    if-lez v8, :cond_dc

    move/from16 v0, p4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    :cond_dc
    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v1, v4

    .line 1056
    const/4 v3, 0x5

    const/16 v4, 0x3c

    const/16 v7, 0x2710

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    aput v4, v1, v3

    .line 1057
    const/4 v3, 0x6

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v7, 0x42c80000    # 100.0f

    invoke-static {v7, v10}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v1, v3

    .line 1058
    const/4 v3, 0x7

    const/4 v4, 0x1

    const/16 v7, 0xa

    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    aput v4, v1, v3

    .line 1059
    const/16 v3, 0x8

    const/4 v4, 0x0

    const/4 v7, 0x0

    cmpl-float v7, p5, v7

    if-lez v7, :cond_11e

    move/from16 v0, p5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :cond_11e
    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v3

    .line 1060
    const/16 v2, 0x9

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v12}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v1, v2

    const/16 v2, 0xa

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v13}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v1, v2

    const/16 v2, 0xb

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v14}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v1, v2

    .line 1061
    const/16 v3, 0xc

    if-ltz v15, :cond_166

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    array-length v2, v2

    if-ge v15, v2, :cond_166

    int-to-float v2, v15

    :goto_15b
    aput v2, v1, v3

    .line 1062
    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I
    :try_end_160
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_160} :catch_169

    move-result v2

    if-nez v2, :cond_13

    const/4 v1, 0x0

    goto/16 :goto_13

    .line 1061
    :cond_166
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_15b

    .line 1064
    :catch_169
    move-exception v1

    .line 1065
    const/4 v1, 0x0

    goto/16 :goto_13
.end method

.method static configure(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;IIIFI)V
    .registers 15

    .prologue
    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 264
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, p1, :cond_2f

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 265
    :cond_2f
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    .line 266
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->refit:I

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    .line 267
    invoke-static {p2, p3}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v1

    .line 268
    new-array v0, v1, [Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    move v0, v6

    .line 269
    :goto_45
    if-ge v0, v1, :cond_53

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    invoke-direct {v3, v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;-><init>(I)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 270
    :cond_53
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hull:F

    .line 271
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 272
    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engaged:Lfr/testudo/spacecorsair/business/Element;

    .line 273
    iput p6, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->level:I

    .line 275
    :cond_61
    iput p6, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->level:I

    .line 276
    cmpl-float v0, p5, v7

    if-lez v0, :cond_ab

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hull:F

    cmpl-float v0, p5, v0

    if-eqz v0, :cond_ab

    .line 277
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->mantisHull()F

    move-result v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantHull()F

    move-result v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->refitHull()F

    move-result v5

    move v0, p2

    move v1, p5

    move v2, p4

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModDrones;->droneHull(IFIFFF)F

    move-result v2

    .line 278
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v4, v3

    move v1, v6

    :goto_84
    if-ge v1, v4, :cond_a9

    aget-object v5, v3, v1

    .line 279
    iget v0, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    cmpl-float v0, v0, v7

    if-lez v0, :cond_a6

    iget v0, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v6, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    div-float/2addr v0, v6

    .line 280
    :goto_93
    iput v2, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    .line 281
    iget v6, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    mul-float/2addr v0, v6

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 282
    iget-object v0, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_a2

    iget-object v0, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->maxLife:F

    .line 278
    :cond_a2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_84

    .line 279
    :cond_a6
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_93

    .line 284
    :cond_a9
    iput p5, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hull:F

    .line 286
    :cond_ab
    return-void
.end method

.method static count(II)I
    .registers 6

    .prologue
    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 116
    if-nez p0, :cond_11

    const/4 v3, 0x5

    if-lt p1, v3, :cond_a

    .line 118
    :goto_9
    return v0

    .line 116
    :cond_a
    const/4 v0, 0x3

    if-lt p1, v0, :cond_f

    move v0, v1

    goto :goto_9

    :cond_f
    move v0, v2

    goto :goto_9

    .line 117
    :cond_11
    if-ne p0, v3, :cond_1d

    if-lt p1, v0, :cond_17

    :goto_15
    move v0, v1

    goto :goto_9

    :cond_17
    if-lt p1, v3, :cond_1b

    move v1, v3

    goto :goto_15

    :cond_1b
    move v1, v2

    goto :goto_15

    :cond_1d
    move v0, v2

    .line 118
    goto :goto_9
.end method

.method static damage(Lfr/testudo/spacecorsair/mod/ModDrones$Drone;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 18

    .prologue
    .line 898
    :try_start_0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->s:Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    .line 899
    if-eqz v0, :cond_9

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_b

    :cond_9
    const/4 v0, 0x0

    .line 907
    :goto_a
    return v0

    .line 900
    :cond_b
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_12

    const/4 v0, 0x0

    goto :goto_a

    .line 901
    :cond_12
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    sub-float/2addr v1, p1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 902
    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_21

    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 903
    :cond_21
    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->life:F

    .line 904
    const/high16 v1, 0x42c80000    # 100.0f

    const/4 v2, 0x0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v1, v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->lifeInPourc:F

    .line 905
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3fd6666666666666L    # 0.35

    cmpg-double v0, v0, v2

    if-gez v0, :cond_7c

    const-string v0, "fx_spark"

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, -0x3c380000    # -400.0f

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    const/high16 v4, -0x3c380000    # -400.0f

    const/high16 v5, 0x43c80000    # 400.0f

    invoke-static {v4, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v4

    const/high16 v5, 0x43480000    # 200.0f

    const/high16 v6, 0x41600000    # 14.0f

    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7c} :catch_7e

    .line 907
    :cond_7c
    :goto_7c
    const/4 v0, 0x0

    goto :goto_a

    .line 906
    :catch_7e
    move-exception v0

    goto :goto_7c
.end method

.method private static disable(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 19

    .prologue
    .line 532
    const/4 v2, 0x1

    move-object/from16 v0, p1

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    .line 533
    const/4 v2, 0x0

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 534
    const/4 v2, 0x2

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 535
    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    move-object/from16 v0, p1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    .line 536
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    .line 537
    const-string v2, "fx_glow"

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43820000    # 260.0f

    const/high16 v8, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    const v10, 0x3eb33333    # 0.35f

    mul-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f333333    # 0.7f

    const v12, 0x3eb33333    # 0.35f

    const v13, 0x3f4ccccd    # 0.8f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 538
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_4c
    const/16 v2, 0x8

    move/from16 v0, v16

    if-ge v0, v2, :cond_a6

    .line 539
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    double-to-float v6, v2

    const/high16 v2, 0x43fa0000    # 500.0f

    const v3, 0x44a28000    # 1300.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v7

    .line 540
    const-string v2, "fx_spark"

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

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

    const/high16 v7, 0x43be0000    # 380.0f

    const/high16 v8, 0x41a00000    # 20.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ee66666    # 0.45f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 541
    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastStretch(F)V

    .line 542
    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModFx;->lastDrag(F)V

    .line 538
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_4c

    .line 544
    :cond_a6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v2, :cond_d3

    const-string v2, "enemy"

    :goto_b3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " feather "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " disabled"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    .line 545
    return-void

    .line 544
    :cond_d3
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    if-eqz v2, :cond_dc

    const-string v2, "guest"

    goto :goto_b3

    :cond_dc
    const-string v2, "player"

    goto :goto_b3
.end method

.method static dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F
    .registers 5

    .prologue
    .line 398
    iget v0, p0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, p1

    iget v1, p0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, p2

    .line 399
    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private static dock(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 556
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 557
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-nez v0, :cond_10

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2a

    .line 558
    :cond_10
    const/4 v0, 0x0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp0:F

    .line 559
    const/4 v0, 0x3

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 560
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->repairMs()J

    move-result-wide v0

    long-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-long v0, v0

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    .line 564
    :goto_27
    iput-boolean v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    .line 565
    return-void

    .line 562
    :cond_2a
    iput v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    goto :goto_27
.end method

.method private static docked(IIIIFFFFFJ)V
    .registers 30

    .prologue
    .line 1302
    const/4 v2, 0x1

    move/from16 v0, p3

    if-eq v0, v2, :cond_a

    const/4 v2, 0x2

    move/from16 v0, p3

    if-ne v0, v2, :cond_b

    .line 1340
    :cond_a
    :goto_a
    return-void

    .line 1303
    :cond_b
    const/4 v2, 0x5

    move/from16 v0, p1

    if-lt v0, v2, :cond_10d

    const/4 v2, 0x2

    move/from16 v0, p2

    if-ge v0, v2, :cond_10d

    const/4 v2, 0x1

    move v3, v2

    .line 1304
    :goto_17
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->part(III)Ljava/lang/String;

    move-result-object v2

    .line 1305
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v4

    .line 1306
    invoke-static/range {p0 .. p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->centre(III)[F

    move-result-object v5

    .line 1307
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, p5

    move/from16 v1, p6

    invoke-virtual {v6, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1308
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v7, 0x0

    aget v7, v5, v7

    move/from16 v0, p8

    invoke-static {v7, v0}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v7

    const/4 v8, 0x1

    aget v5, v5, v8

    move/from16 v0, p8

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v5

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, p7

    invoke-static {v6, v0, v7, v5, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1309
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v17, v0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v18, v0

    .line 1310
    const/4 v5, 0x4

    move/from16 v0, p3

    if-ne v0, v5, :cond_111

    .line 1311
    mul-float v11, p4, p4

    .line 1312
    if-eqz v4, :cond_a2

    .line 1313
    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p8

    move/from16 v6, p8

    move/from16 v7, p7

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1314
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    .line 1315
    if-eqz v2, :cond_a2

    .line 1316
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 1317
    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f0ccccd    # 0.55f

    const v10, 0x3e4ccccd    # 0.2f

    const v3, 0x3f0ccccd    # 0.55f

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v4, v4, p4

    mul-float/2addr v3, v4

    const v4, 0x3dcccccd    # 0.1f

    add-float v11, v3, v4

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p8

    move/from16 v6, p8

    move/from16 v7, p7

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 1320
    :cond_a2
    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x3e800000    # 0.25f

    move-wide/from16 v0, p9

    long-to-double v4, v0

    const-wide/high16 v6, 0x405e000000000000L    # 120.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v3, v2

    .line 1321
    const-string v2, "fx_glow"

    const v4, 0x3df5c28f    # 0.12f

    const v5, 0x3e23d70a    # 0.16f

    mul-float v5, v5, p4

    add-float/2addr v4, v5

    mul-float v5, p8, v4

    const v4, 0x3df5c28f    # 0.12f

    const v6, 0x3e23d70a    # 0.16f

    mul-float v6, v6, p4

    add-float/2addr v4, v6

    mul-float v6, p8, v4

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x3e800000    # 0.25f

    const/high16 v4, 0x3f400000    # 0.75f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v11, v11, p4

    sub-float/2addr v4, v11

    mul-float v11, v4, v3

    const/4 v12, 0x1

    move/from16 v3, v17

    move/from16 v4, v18

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1322
    const-string v2, "fx_core"

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v5, p8, v3

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v6, p8, v3

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const v10, 0x3f0ccccd    # 0.55f

    const v3, 0x3f666666    # 0.9f

    const v4, 0x3f19999a    # 0.6f

    mul-float v4, v4, p4

    sub-float v11, v3, v4

    const/4 v12, 0x1

    move/from16 v3, v17

    move/from16 v4, v18

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_a

    .line 1303
    :cond_10d
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_17

    .line 1325
    :cond_111
    if-eqz v4, :cond_181

    if-nez v3, :cond_181

    .line 1326
    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p8

    move/from16 v6, p8

    move/from16 v7, p7

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1327
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_glow_l"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_181

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_glow_l"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v3, 0x3f0ccccd    # 0.55f

    const/high16 v4, 0x3e800000    # 0.25f

    move-wide/from16 v0, p9

    long-to-double v6, v0

    const-wide v12, 0x4085e00000000000L    # 700.0

    div-double/2addr v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v4, v5

    add-float v11, v3, v4

    const/4 v12, 0x1

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p8

    move/from16 v6, p8

    move/from16 v7, p7

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1329
    :cond_181
    const/4 v2, 0x3

    move/from16 v0, p3

    if-ne v0, v2, :cond_a

    .line 1330
    const v2, 0x3db851ec    # 0.09f

    mul-float v2, v2, p8

    const/high16 v3, 0x41b00000    # 22.0f

    add-float v14, v2, v3

    .line 1331
    const/16 v15, 0x14

    int-to-float v2, v15

    mul-float v2, v2, p4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v16

    .line 1332
    const/4 v2, 0x0

    move v13, v2

    :goto_19a
    if-ge v13, v15, :cond_1f1

    .line 1333
    const-wide v2, -0x3fa9800000000000L    # -90.0

    int-to-double v4, v13

    const-wide v6, 0x4076800000000000L    # 360.0

    mul-double/2addr v4, v6

    int-to-double v6, v15

    div-double/2addr v4, v6

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 1334
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v14

    add-float v3, v17, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float/2addr v2, v14

    add-float v4, v18, v2

    .line 1335
    move/from16 v0, v16

    if-ge v13, v0, :cond_1e5

    const/4 v2, 0x1

    move v11, v2

    .line 1336
    :goto_1c5
    const-string v2, "fx_core"

    if-eqz v11, :cond_1e8

    const/high16 v5, 0x41600000    # 14.0f

    :goto_1cb
    if-eqz v11, :cond_1eb

    const/high16 v6, 0x41600000    # 14.0f

    :goto_1cf
    const/4 v7, 0x0

    const v8, 0x3eb33333    # 0.35f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ee66666    # 0.45f

    if-eqz v11, :cond_1ee

    const v11, 0x3f733333    # 0.95f

    :goto_1dd
    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1332
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_19a

    .line 1335
    :cond_1e5
    const/4 v2, 0x0

    move v11, v2

    goto :goto_1c5

    .line 1336
    :cond_1e8
    const/high16 v5, 0x41100000    # 9.0f

    goto :goto_1cb

    :cond_1eb
    const/high16 v6, 0x41100000    # 9.0f

    goto :goto_1cf

    :cond_1ee
    const/high16 v11, 0x3e800000    # 0.25f

    goto :goto_1dd

    .line 1338
    :cond_1f1
    const-string v2, "fx_glow"

    const v3, 0x400ccccd    # 2.2f

    mul-float v5, v14, v3

    const v3, 0x400ccccd    # 2.2f

    mul-float v6, v14, v3

    const/4 v7, 0x0

    const v8, 0x3e99999a    # 0.3f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ecccccd    # 0.4f

    const v3, 0x3df5c28f    # 0.12f

    const v4, 0x3da3d70a    # 0.08f

    move-wide/from16 v0, p9

    long-to-double v12, v0

    const-wide v14, 0x4062c00000000000L    # 150.0

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v11, v12

    mul-float/2addr v4, v11

    add-float v11, v3, v4

    const/4 v12, 0x1

    move/from16 v3, v17

    move/from16 v4, v18

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_a
.end method

.method static downMs()J
    .registers 5

    .prologue
    .line 91
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "drones.verdant_down_s"

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static draw(Lfr/testudo/spacecorsair/mod/ModDrones$Drone;)V
    .registers 26

    .prologue
    .line 1345
    :try_start_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->c:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    move-object/from16 v18, v0

    .line 1346
    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->s:Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    move-object/from16 v19, v0

    .line 1347
    if-eqz v18, :cond_1f

    if-eqz v19, :cond_1f

    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1f

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v2, :cond_20

    .line 1397
    :cond_1f
    :goto_1f
    return-void

    .line 1348
    :cond_20
    move-object/from16 v0, v18

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v22, v0

    move-object/from16 v0, p0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->spin:F

    move/from16 v23, v0

    .line 1349
    move-object/from16 v0, v18

    iget-wide v14, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    .line 1350
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    aget-object v2, v2, v3

    move-object/from16 v0, v18

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModV35;->form(Ljava/lang/String;I)I

    move-result v16

    .line 1351
    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    move-object/from16 v0, v19

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    move/from16 v0, v16

    invoke-static {v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->part(III)Ljava/lang/String;

    move-result-object v24

    .line 1352
    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_cc

    move-object/from16 v0, v19

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_cc

    const/4 v2, 0x1

    move/from16 v17, v2

    .line 1353
    :goto_6f
    if-eqz v17, :cond_fe

    .line 1354
    const-string v2, "fx_verdant_ion_trail_strip"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_d0

    const-string v2, "fx_verdant_ion_trail_strip"

    .line 1355
    :goto_7b
    const/4 v3, 0x0

    move v13, v3

    :goto_7d
    add-int/lit8 v3, v13, 0x1

    move-object/from16 v0, v19

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    if-ge v3, v4, :cond_d3

    .line 1356
    const v3, 0x3f266666    # 0.65f

    const/high16 v4, 0x3f800000    # 1.0f

    int-to-float v5, v13

    const/high16 v6, 0x41000000    # 8.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    mul-float v11, v3, v4

    .line 1357
    move-object/from16 v0, v19

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v4, v13, 0x2

    aget v3, v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v5, v13, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v4, v4, v5

    move-object/from16 v0, v19

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v6, v13, 0x2

    add-int/lit8 v6, v6, 0x2

    aget v5, v5, v6

    move-object/from16 v0, v19

    iget-object v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v7, v13, 0x2

    add-int/lit8 v7, v7, 0x3

    aget v6, v6, v7

    const v7, 0x3df5c28f    # 0.12f

    mul-float v7, v7, v20

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1355
    add-int/lit8 v3, v13, 0x1

    move v13, v3

    goto :goto_7d

    .line 1352
    :cond_cc
    const/4 v2, 0x0

    move/from16 v17, v2

    goto :goto_6f

    .line 1354
    :cond_d0
    const-string v2, "fx_beam"

    goto :goto_7b

    .line 1359
    :cond_d3
    move-object/from16 v0, v19

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    if-lez v3, :cond_fe

    move-object/from16 v0, v19

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    const/4 v4, 0x0

    aget v5, v3, v4

    move-object/from16 v0, v19

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    const/4 v4, 0x1

    aget v6, v3, v4

    const v3, 0x3e051eb8    # 0.13f

    mul-float v7, v20, v3

    const/high16 v8, 0x3f000000    # 0.5f

    const v9, 0x3f666666    # 0.9f

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f333333    # 0.7f

    const/4 v12, 0x1

    move/from16 v3, v21

    move/from16 v4, v22

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1361
    :cond_fe
    invoke-static/range {v24 .. v24}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a6

    .line 1362
    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    move-object/from16 v0, v19

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    move/from16 v0, v16

    invoke-static {v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->centre(III)[F

    move-result-object v2

    .line 1364
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v4, 0x0

    aget v4, v2, v4

    move/from16 v0, v20

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v4

    neg-float v4, v4

    const/4 v5, 0x1

    aget v2, v2, v5

    move/from16 v0, v20

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModSpriteSpace;->local(FF)F

    move-result v2

    neg-float v2, v2

    invoke-virtual {v3, v4, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move/from16 v0, v23

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v2, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1365
    move-object/from16 v0, v19

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v2, :cond_2a2

    const v8, 0x3f19999a    # 0.6f

    .line 1366
    :goto_147
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move-object/from16 v2, v24

    move/from16 v5, v20

    move/from16 v6, v20

    move/from16 v7, v23

    move v9, v8

    move v10, v8

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1367
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v24

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_glow_l"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1af

    move-object/from16 v0, v19

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-nez v2, :cond_1af

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v24

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_glow_l"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const/4 v12, 0x1

    move/from16 v5, v20

    move/from16 v6, v20

    move/from16 v7, v23

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1368
    :cond_1af
    if-eqz v17, :cond_1ee

    .line 1369
    invoke-static/range {v24 .. v24}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    .line 1370
    if-eqz v2, :cond_1ee

    .line 1371
    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, v19

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    sub-long v4, v14, v4

    long-to-float v4, v4

    const/high16 v5, 0x44160000    # 600.0f

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1372
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->flatNext:Z

    .line 1373
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f000000    # 0.5f

    const v10, 0x3e19999a    # 0.15f

    const v6, 0x3f0ccccd    # 0.55f

    mul-float v11, v6, v5

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v5, v20

    move/from16 v6, v20

    move/from16 v7, v23

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    .line 1380
    :cond_1ee
    :goto_1ee
    if-eqz v17, :cond_2f1

    .line 1381
    const-string v2, "fx_verdant_dive_glow"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_2ed

    const-string v2, "fx_verdant_dive_glow"

    .line 1382
    :goto_1fa
    const v3, 0x3ee66666    # 0.45f

    mul-float v6, v20, v3

    .line 1383
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v5, v6, v3

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x3e800000    # 0.25f

    const v11, 0x3f59999a    # 0.85f

    const/4 v12, 0x1

    move/from16 v3, v21

    move/from16 v4, v22

    move/from16 v7, v23

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1384
    const-string v2, "fx_glow"

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v5, v20, v3

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v6, v20, v3

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f0ccccd    # 0.55f

    const v10, 0x3e4ccccd    # 0.2f

    const v11, 0x3ee66666    # 0.45f

    const/4 v12, 0x1

    move/from16 v3, v21

    move/from16 v4, v22

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1388
    :cond_235
    :goto_235
    move-object/from16 v0, v19

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v2, :cond_336

    .line 1389
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fd6666666666666L    # 0.35

    cmpg-double v2, v2, v4

    if-gez v2, :cond_275

    const-string v2, "fx_smoke_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    const/high16 v5, -0x3e600000    # -20.0f

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v5

    add-float v5, v5, v21

    const/high16 v6, -0x3e600000    # -20.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v6

    add-float v6, v6, v22

    const v7, 0x3e23d70a    # 0.16f

    mul-float v7, v7, v20

    const-wide/16 v8, 0x44c

    const v10, 0x3ee66666    # 0.45f

    const v11, 0x3ee66666    # 0.45f

    const v12, 0x3ee66666    # 0.45f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 1390
    :cond_275
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fc70a3d70a3d70aL    # 0.18

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1f

    const-string v2, "fx_sparks_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    const v5, 0x3df5c28f    # 0.12f

    mul-float v7, v20, v5

    const-wide/16 v8, 0x17c

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f59999a    # 0.85f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    move/from16 v5, v21

    move/from16 v6, v22

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_1f

    .line 1394
    :catch_29f
    move-exception v2

    goto/16 :goto_1f

    .line 1365
    :cond_2a2
    const/high16 v8, 0x3f800000    # 1.0f

    goto/16 :goto_147

    .line 1377
    :cond_2a6
    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2de

    const v2, 0x3e99999a    # 0.3f

    :goto_2b0
    mul-float v5, v20, v2

    .line 1378
    const-string v2, "drone_aegis"

    move-object/from16 v0, v19

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v3, :cond_2e2

    const v8, 0x3f19999a    # 0.6f

    :goto_2bd
    move-object/from16 v0, v19

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v3, :cond_2e6

    const v9, 0x3f19999a    # 0.6f

    :goto_2c6
    move-object/from16 v0, v19

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v3, :cond_2ea

    const v10, 0x3f19999a    # 0.6f

    :goto_2cf
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move/from16 v3, v21

    move/from16 v4, v22

    move v6, v5

    move/from16 v7, v23

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_1ee

    .line 1377
    :cond_2de
    const v2, 0x3e75c28f    # 0.24f

    goto :goto_2b0

    .line 1378
    :cond_2e2
    const v8, 0x3f4ccccd    # 0.8f

    goto :goto_2bd

    :cond_2e6
    const v9, 0x3f733333    # 0.95f

    goto :goto_2c6

    :cond_2ea
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_2cf

    .line 1381
    :cond_2ed
    const-string v2, "fx_glow"

    goto/16 :goto_1fa

    .line 1385
    :cond_2f1
    move-object/from16 v0, v19

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-nez v2, :cond_235

    .line 1386
    const-string v2, "fx_glow"

    const v3, 0x3e0f5c29    # 0.14f

    mul-float v5, v20, v3

    const v3, 0x3e0f5c29    # 0.14f

    mul-float v6, v20, v3

    const/4 v7, 0x0

    move-object/from16 v0, v18

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v3, :cond_32b

    const/high16 v8, 0x3f800000    # 1.0f

    :goto_30c
    move-object/from16 v0, v18

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v3, :cond_32f

    const v9, 0x3ee66666    # 0.45f

    :goto_315
    move-object/from16 v0, v18

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v3, :cond_333

    const v10, 0x3e99999a    # 0.3f

    :goto_31e
    const v11, 0x3eb33333    # 0.35f

    const/4 v12, 0x1

    move/from16 v3, v21

    move/from16 v4, v22

    invoke-static/range {v2 .. v12}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto/16 :goto_235

    :cond_32b
    const v8, 0x3ee66666    # 0.45f

    goto :goto_30c

    :cond_32f
    const v9, 0x3f59999a    # 0.85f

    goto :goto_315

    :cond_333
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_31e

    .line 1391
    :cond_336
    move-object/from16 v0, v19

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    move-object/from16 v0, v19

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fbeb851eb851eb8L    # 0.12

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1f

    .line 1392
    const-string v2, "fx_smoke_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    const v5, 0x3df5c28f    # 0.12f

    mul-float v7, v20, v5

    const-wide/16 v8, 0x384

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    move/from16 v5, v21

    move/from16 v6, v22

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V
    :try_end_36c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_36c} :catch_29f

    goto/16 :goto_1f
.end method

.method static droneHull(IFIFFF)F
    .registers 9

    .prologue
    .line 133
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-ne p0, v1, :cond_11

    :goto_5
    mul-float v1, p1, p4

    invoke-static {p2, p5}, Lfr/testudo/spacecorsair/mod/ModDrones;->hullMul(IF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_11
    move p4, p3

    goto :goto_5
.end method

.method private static duel()Z
    .registers 1

    .prologue
    .line 258
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvp:Z

    if-nez v0, :cond_c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvpRoom:Z

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static encodeInfo(IIIFFJFIFFFFI)Ljava/io/ByteArrayOutputStream;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1017
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    const/16 v3, 0x30

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1018
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1019
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1020
    invoke-virtual {v3, p0}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3, p2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1021
    invoke-virtual {v3, p3}, Ljava/io/DataOutputStream;->writeFloat(F)V

    invoke-virtual {v3, p4}, Ljava/io/DataOutputStream;->writeFloat(F)V

    const-wide/32 v4, 0x7fffffff

    invoke-static {v4, v5, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v3, p7}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 1022
    const/4 v4, 0x0

    const/16 v5, 0x3c

    invoke-static {v5, p8}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    move/from16 v0, p9

    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    move/from16 v0, p10

    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    move/from16 v0, p11

    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    move/from16 v0, p12

    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    move/from16 v0, p13

    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1023
    return-object v2
.end method

.method static encodeSlots(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Ljava/io/ByteArrayOutputStream;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 1110
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x10

    invoke-direct {v3, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1111
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-direct {v4, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1112
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1113
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1114
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_54

    move v0, v1

    .line 1115
    :goto_21
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    move v2, v1

    .line 1116
    :goto_25
    if-ge v2, v0, :cond_5b

    .line 1117
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v1, v1, v2

    .line 1118
    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1119
    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3a

    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v6, 0x4

    if-ne v5, v6, :cond_58

    :cond_3a
    iget-wide v6, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iget-wide v8, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    invoke-static {v6, v7, v8, v9}, Lfr/testudo/spacecorsair/mod/ModDrones;->progress(JJ)F

    move-result v1

    .line 1120
    :goto_42
    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x14

    invoke-virtual {v4, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1116
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_25

    .line 1114
    :cond_54
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v0, v0

    goto :goto_21

    .line 1119
    :cond_58
    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_42

    .line 1122
    :cond_5b
    return-object v3
.end method

.method private static enemyCarrier(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;
    .registers 3

    .prologue
    .line 943
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 944
    if-nez v0, :cond_17

    .line 945
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;-><init>()V

    .line 946
    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    .line 947
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 949
    :cond_17
    return-object v0
.end method

.method static enemySkin(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v1, 0x5

    .line 923
    :try_start_1
    const-string v0, "mantis"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_11

    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_12

    .line 928
    :cond_11
    :goto_11
    return-object p2

    .line 924
    :cond_12
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-ge v0, v1, :cond_1e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testEnemy()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 925
    :cond_1e
    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->enemyCarrier(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 926
    const-string v0, "mantis_stage5_hull"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->partsShip(II)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p2, "mantis_stage5_dhull"
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_35} :catch_36

    goto :goto_11

    .line 927
    :catch_36
    move-exception v0

    goto :goto_11
.end method

.method private static enemyTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    .line 959
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 983
    :cond_8
    return-void

    .line 961
    :cond_9
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    monitor-enter v1

    :try_start_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v8

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_29

    .line 962
    array-length v9, v8

    const/4 v0, 0x0

    move v7, v0

    :goto_1a
    if-ge v7, v9, :cond_8

    aget-object v1, v8, v7

    .line 963
    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 964
    if-nez v1, :cond_2c

    const/4 v0, 0x0

    .line 965
    :goto_23
    if-nez v0, :cond_35

    .line 962
    :cond_25
    :goto_25
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_1a

    .line 961
    :catchall_29
    move-exception v0

    :try_start_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw v0

    .line 964
    :cond_2c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    goto :goto_23

    .line 966
    :cond_35
    iget-boolean v2, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v2, :cond_40

    iget v2, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_44

    :cond_40
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->forget(Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_25

    .line 967
    :cond_44
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testEnemy()Z

    move-result v2

    if-eqz v2, :cond_5e

    const/4 v2, 0x5

    .line 968
    :goto_4b
    const/4 v3, 0x5

    if-ge v2, v3, :cond_63

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_25

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    const/4 v1, -0x1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const-string v1, ""

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    goto :goto_25

    .line 967
    :cond_5e
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyStage(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    goto :goto_4b

    .line 969
    :cond_63
    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x0

    iget v5, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    iget v6, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->configure(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;IIIFI)V

    .line 970
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v2

    .line 971
    if-eqz v2, :cond_86

    iget-object v3, v2, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v3, :cond_86

    iget-object v3, v2, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_86

    iget-object v2, v2, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    .line 972
    :cond_86
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->police:Z

    if-eqz v2, :cond_ca

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModPolice;->policeFactionOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    .line 973
    :goto_8e
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    if-ltz v2, :cond_cc

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCapitals;->GUNS:[[Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;

    array-length v4, v4

    if-ge v2, v4, :cond_cc

    :goto_97
    aget-object v2, v3, v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    .line 974
    iget v3, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->bulletDamage:F

    iput v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    .line 975
    const-wide/16 v4, 0x96

    iget-wide v10, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->milleSecBetweenShots:J

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    .line 976
    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->speed:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    .line 977
    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->range:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    .line 978
    const/4 v1, 0x6

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    .line 979
    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->r:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->g:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->b:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    .line 980
    iget v1, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Gun;->fam:I

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    .line 981
    invoke-static {v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->run(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;J)V

    goto/16 :goto_25

    .line 972
    :cond_ca
    const/4 v2, 0x0

    goto :goto_8e

    .line 973
    :cond_cc
    const/4 v2, 0x0

    goto :goto_97
.end method

.method private static feather(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;J)V
    .registers 14

    .prologue
    .line 462
    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    .line 463
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->refit:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->refitTime()F

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->timeMul(IF)F

    move-result v0

    .line 464
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    packed-switch v1, :pswitch_data_1ec

    .line 517
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 519
    :cond_14
    :goto_14
    return-void

    .line 466
    :pswitch_15
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_21

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 467
    :cond_21
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lastTgt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->nextLaunch:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14

    .line 468
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    const-wide/16 v2, 0x1c2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->nextLaunch:J

    .line 469
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->launch(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    goto :goto_14

    .line 474
    :pswitch_3f
    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v1, :cond_49

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    if-eqz v1, :cond_4d

    :cond_49
    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->lost(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V

    goto :goto_14

    .line 475
    :cond_4d
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_58

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->disable(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    goto :goto_14

    .line 476
    :cond_58
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lastTgt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_6b

    const/4 v0, 0x2

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    goto :goto_14

    .line 477
    :cond_6b
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->nearest(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;FF)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v9

    .line 478
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->slotAngle(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)F

    move-result v1

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    long-to-float v0, v2

    const v2, 0x460ca000    # 9000.0f

    div-float/2addr v0, v2

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v2, v0

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v0, :cond_114

    const/4 v0, -0x1

    :goto_86
    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 479
    const v1, 0x3f1eb852    # 0.62f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x430c0000    # 140.0f

    add-float/2addr v1, v2

    .line 480
    iget-object v2, v8, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iget-object v3, v8, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v0, v1

    add-float/2addr v3, v0

    .line 481
    const v4, 0x45228000    # 2600.0f

    const/high16 v5, 0x40a00000    # 5.0f

    move-object v1, p1

    move-wide v6, p2

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModDrones;->move(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;FFFFJ)V

    .line 482
    if-eqz v9, :cond_117

    .line 483
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    iget-object v1, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float/2addr v1, v2

    float-to-double v2, v1

    iget-object v1, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v4, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float/2addr v1, v4

    float-to-double v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x44070000    # 540.0f

    long-to-float v3, p2

    mul-float/2addr v2, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->turn(FFF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    .line 484
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->reload:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->reload:J

    .line 485
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->reload:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_10f

    iget-object v0, v9, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    const v2, 0x3f733333    # 0.95f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_10f

    .line 486
    invoke-static {p0, p1, v9}, Lfr/testudo/spacecorsair/mod/ModDrones;->fire(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;Lfr/testudo/spacecorsair/business/Element;)V

    .line 487
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->reload:J

    .line 492
    :cond_10f
    :goto_10f
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->place(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    goto/16 :goto_14

    .line 478
    :cond_114
    const/4 v0, 0x1

    goto/16 :goto_86

    .line 490
    :cond_117
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    iget v1, v8, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v2, 0x43b40000    # 360.0f

    long-to-float v3, p2

    mul-float/2addr v2, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->turn(FFF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    goto :goto_10f

    .line 496
    :pswitch_129
    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v1, :cond_133

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    if-eqz v1, :cond_138

    :cond_133
    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->lost(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V

    goto/16 :goto_14

    .line 497
    :cond_138
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->attach(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 498
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-eqz v1, :cond_187

    const v4, 0x44d48000    # 1700.0f

    :goto_14c
    const/high16 v5, 0x40e00000    # 7.0f

    move-object v1, p1

    move-wide v6, p2

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModDrones;->move(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;FFFFJ)V

    .line 499
    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    iget v2, v8, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v3, 0x43d20000    # 420.0f

    long-to-float v4, p2

    mul-float/2addr v3, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->turn(FFF)F

    move-result v1

    iput v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    .line 500
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->place(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 501
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v1

    .line 502
    const/high16 v2, 0x42100000    # 36.0f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_182

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v4, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v1, v2, v4

    if-lez v1, :cond_18b

    :cond_182
    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->dock(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V

    goto/16 :goto_14

    .line 498
    :cond_187
    const v4, 0x453b8000    # 3000.0f

    goto :goto_14c

    .line 503
    :cond_18b
    iget-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-nez v0, :cond_14

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lastTgt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_14

    const/4 v0, 0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    goto/16 :goto_14

    .line 507
    :pswitch_1a6
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    .line 508
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp0:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp0:F

    sub-float/2addr v1, v2

    iget-wide v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iget-wide v4, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModDrones;->progress(JJ)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 509
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_14

    .line 510
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v0, 0x0

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    .line 511
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->repairs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->repairs:I

    .line 512
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-nez v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    if-ne p0, v0, :cond_14

    const-string v0, "repair"

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3fc00000    # 1.5f

    const-wide/16 v4, 0x190

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_14

    .line 464
    nop

    :pswitch_data_1ec
    .packed-switch 0x0
        :pswitch_15
        :pswitch_3f
        :pswitch_129
        :pswitch_1a6
    .end packed-switch
.end method

.method private static fire(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;Lfr/testudo/spacecorsair/business/Element;)V
    .registers 19

    .prologue
    .line 860
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->shareMantis(I)F

    move-result v2

    .line 861
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    mul-float/2addr v3, v2

    .line 862
    const/4 v2, 0x0

    cmpg-float v2, v3, v2

    if-lez v2, :cond_1b

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_1c

    .line 892
    :cond_1b
    :goto_1b
    return-void

    .line 863
    :cond_1c
    move-object/from16 v0, p2

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v2

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    div-float/2addr v2, v4

    .line 864
    move-object/from16 v0, p2

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    move-object/from16 v0, p2

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p2

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v6, v7

    mul-float/2addr v2, v6

    add-float/2addr v2, v5

    .line 865
    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float/2addr v2, v5

    float-to-double v6, v2

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float v2, v4, v2

    float-to-double v4, v2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v2, v4

    const/high16 v4, 0x42b40000    # 90.0f

    add-float v11, v2, v4

    .line 867
    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    .line 868
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v2, :cond_12f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    move-object/from16 v0, p0

    if-ne v0, v2, :cond_12f

    .line 869
    move-object/from16 v0, p0

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    .line 870
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    iget v4, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootLifeTime:I

    iget v6, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletA:F

    iget v7, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletR:F

    iget v8, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletG:F

    iget v9, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletB:F

    iget-object v10, v10, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 871
    invoke-virtual/range {v2 .. v10}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    .line 878
    :goto_98
    iget-object v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 879
    iget-object v3, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    neg-float v5, v5

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    float-to-double v4, v11

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 880
    iput v11, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->spin:F

    .line 881
    sget-object v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v3, v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    .line 882
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    move-object/from16 v0, p0

    if-ne v0, v4, :cond_17d

    invoke-static {v3, v2}, Lfr/testudo/spacecorsair/mod/Mod;->addBullet(Ljava/util/List;Ljava/lang/Object;)Z

    .line 884
    :goto_cc
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shots:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shots:I

    .line 885
    const-string v2, "fx_core"

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x42dc0000    # 110.0f

    const/high16 v8, 0x41800000    # 16.0f

    const/high16 v9, 0x428c0000    # 70.0f

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    move-object/from16 v0, p0

    iget v12, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 886
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 887
    if-nez v2, :cond_182

    const/4 v2, 0x0

    move v3, v2

    .line 888
    :goto_103
    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_1b

    .line 889
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    if-ltz v2, :cond_19f

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->SOUND:[Ljava/lang/String;

    array-length v4, v4

    if-ge v2, v4, :cond_19f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->SOUND:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    aget-object v2, v2, v4

    .line 890
    :goto_121
    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v4

    const v4, 0x3fa66666    # 1.3f

    const-wide/16 v6, 0x78

    invoke-static {v2, v3, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_1b

    .line 873
    :cond_12f
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    if-ltz v2, :cond_17b

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    array-length v4, v4

    if-ge v2, v4, :cond_17b

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    aget-object v10, v2, v4

    .line 874
    :goto_146
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    const/4 v4, 0x1

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    .line 875
    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    invoke-virtual/range {v2 .. v10}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v2

    .line 876
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    const v4, 0x3f933333    # 1.15f

    mul-float/2addr v3, v4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    float-to-long v4, v3

    iput-wide v4, v2, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    goto/16 :goto_98

    .line 873
    :cond_17b
    const/4 v10, 0x0

    goto :goto_146

    .line 883
    :cond_17d
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_cc

    .line 887
    :cond_182
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-static {v2, v5, v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->dist(Lfr/testudo/spacecorsair/engine/Vector2;FF)F

    move-result v2

    const/high16 v5, 0x457a0000    # 4000.0f

    div-float/2addr v2, v5

    sub-float v2, v4, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move v3, v2

    goto/16 :goto_103

    .line 889
    :cond_19f
    const-string v2, "gun_medium"

    goto :goto_121
.end method

.method static forget(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    .line 953
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 954
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->SEEN:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 955
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    .line 956
    :cond_12
    return-void
.end method

.method static friendly(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 209
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_c

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->friendly:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static grow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;JF)V
    .registers 7

    .prologue
    .line 616
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 617
    const/4 v0, 0x4

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 618
    long-to-float v0, p2

    mul-float/2addr v0, p4

    float-to-long v0, v0

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    .line 619
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 620
    const/4 v0, 0x0

    iput-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    .line 621
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    .line 622
    return-void
.end method

.method private static guestSend(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 16

    .prologue
    const/4 v1, -0x1

    .line 997
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 998
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDrones;->sendAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f4

    cmp-long v0, v4, v6

    if-ltz v0, :cond_15

    if-eqz p0, :cond_15

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v0, :cond_16

    .line 1014
    :cond_15
    :goto_15
    return-void

    .line 999
    :cond_16
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDrones;->sendAt:J

    .line 1001
    :try_start_18
    new-instance v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-direct {v14}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;-><init>()V

    .line 1002
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v3

    .line 1003
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 1004
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v2

    .line 1005
    if-nez v0, :cond_71

    move v0, v1

    .line 1006
    :goto_32
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testKind()[I

    move-result-object v4

    .line 1007
    if-eqz v4, :cond_3e

    const/4 v0, 0x0

    aget v0, v4, v0

    const/4 v2, 0x1

    aget v2, v4, v2

    .line 1008
    :cond_3e
    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v4

    if-nez v4, :cond_7b

    .line 1009
    :goto_44
    invoke-static {v14, p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->gunOf(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 1010
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 1011
    if-eqz v0, :cond_78

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v4, :cond_78

    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 1012
    :goto_55
    iget v5, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    iget-wide v6, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    iget v8, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    iget v9, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    iget v10, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->gunDps:F

    iget v11, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    iget v12, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    iget v13, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    iget v14, v14, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    invoke-static/range {v1 .. v14}, Lfr/testudo/spacecorsair/mod/ModDrones;->encodeInfo(IIIFFJFIFFFFI)Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->sendDrones(Ljava/io/ByteArrayOutputStream;)V

    goto :goto_15

    .line 1013
    :catch_6f
    move-exception v0

    goto :goto_15

    .line 1005
    :cond_71
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_76} :catch_6f

    move-result v0

    goto :goto_32

    .line 1011
    :cond_78
    const/high16 v4, 0x43c80000    # 400.0f

    goto :goto_55

    :cond_7b
    move v1, v0

    goto :goto_44
.end method

.method private static gunOf(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 334
    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    .line 335
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    if-eqz v0, :cond_13

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    array-length v0, v0

    if-eqz v0, :cond_13

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    aget-object v0, v0, v1

    if-nez v0, :cond_14

    .line 346
    :cond_13
    :goto_13
    return-void

    .line 336
    :cond_14
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->playerCannons:[Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    aget-object v0, v0, v1

    .line 337
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    .line 338
    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootDamage:I

    int-to-float v1, v1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    .line 339
    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootSpeed:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    .line 340
    const/4 v1, 0x1

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->shootLifeTime:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    .line 341
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    .line 342
    const/16 v1, 0x3c

    iget v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->timeBewteenShootInMilli:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v2, v1

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    .line 343
    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletR:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletG:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerCanon;->bulletB:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    .line 344
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->laserSpec:Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWeapons;->family(Lfr/testudo/spacecorsair/business/loot/stuff/laser/LaserSpec;)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    .line 345
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModSkill;->laserDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->gunDps:F

    goto :goto_13
.end method

.method private static hitWith(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 697
    cmpg-float v0, p2, v3

    if-gtz v0, :cond_7

    .line 709
    :goto_6
    return-void

    .line 698
    :cond_7
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-nez v0, :cond_12

    new-instance v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    .line 699
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput-object p0, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 700
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-nez p0, :cond_48

    move v0, v1

    :goto_1b
    iput v0, v2, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->level:I

    .line 701
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 702
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->destroyedOnImpact:Z

    .line 703
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->ignoreImactDecalOnTarget:Z

    .line 704
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput v3, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->mass:F

    .line 705
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;->DEFAULT:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->alterationSpecs:Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    .line 706
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->resolveAlteration()V

    .line 707
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    iput p2, v0, Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;->damage:F

    .line 708
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->shotBeam:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    invoke-virtual {p1, v0}, Lfr/testudo/spacecorsair/business/Element;->applyProjectileHit(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    goto :goto_6

    .line 700
    :cond_48
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->level:I

    goto :goto_1b
.end method

.method private static hostGuestTick(J)V
    .registers 16

    .prologue
    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v6, -0x1

    .line 1070
    sget-object v11, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 1071
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->guestInfo:[B

    .line 1072
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v1, :cond_ac

    sget v1, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-ne v1, v8, :cond_ac

    if-eqz v11, :cond_ac

    iget-boolean v1, v11, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v1, :cond_ac

    if-eqz v0, :cond_ac

    .line 1073
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDrones;->guestInfoAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v1, v2, v4

    if-gez v1, :cond_ac

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->duel()Z

    move-result v1

    if-nez v1, :cond_ac

    move v1, v8

    .line 1075
    :goto_2d
    if-eqz v1, :cond_169

    .line 1076
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModLan;->lastDecl:Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;

    .line 1077
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->limitsNow()Lfr/testudo/spacecorsair/mod/ModLanCheck$Limits;

    move-result-object v9

    .line 1079
    if-eqz v5, :cond_164

    .line 1081
    :try_start_37
    iget-object v1, v5, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->ship:Ljava/lang/String;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLanCheck;->spec(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v1

    .line 1082
    instance-of v2, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v2, :cond_161

    .line 1083
    check-cast v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    .line 1084
    if-nez v1, :cond_ae

    move v1, v6

    .line 1086
    :goto_4a
    const/4 v2, 0x0

    const/16 v3, 0xa

    iget v4, v5, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->refit:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_56} :catch_b5

    move-result v3

    .line 1087
    :try_start_57
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_5a} :catch_15e

    move-result v2

    .line 1090
    :goto_5b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_ba

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v4

    const-string v12, "lan"

    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_ba

    move v4, v8

    .line 1092
    :goto_6e
    if-eqz v5, :cond_8a

    if-eqz v9, :cond_8a

    iget v5, v9, Lfr/testudo/spacecorsair/mod/ModLanCheck$Limits;->expShot:F

    cmpg-float v5, v5, v13

    if-lez v5, :cond_8a

    iget v5, v9, Lfr/testudo/spacecorsair/mod/ModLanCheck$Limits;->expDps:F

    cmpg-float v5, v5, v13

    if-lez v5, :cond_8a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestMaxHull()F

    move-result v5

    cmpg-float v5, v5, v13

    if-lez v5, :cond_8a

    if-ne v1, v6, :cond_bc

    if-nez v4, :cond_bc

    :cond_8a
    move-object v9, v10

    .line 1095
    :goto_8b
    if-nez v9, :cond_d1

    .line 1096
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-eq v0, v6, :cond_a6

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const-string v1, ""

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput-object v10, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    .line 1097
    :cond_a6
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, v7}, Lfr/testudo/spacecorsair/mod/ModDrones;->sendSlots(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Z)V

    .line 1107
    :goto_ab
    return-void

    :cond_ac
    move v1, v7

    .line 1073
    goto :goto_2d

    .line 1084
    :cond_ae
    :try_start_ae
    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I
    :try_end_b3
    .catch Ljava/lang/Throwable; {:try_start_ae .. :try_end_b3} :catch_b5

    move-result v1

    goto :goto_4a

    .line 1088
    :catch_b5
    move-exception v1

    move v3, v7

    :goto_b7
    move v2, v7

    move v1, v6

    goto :goto_5b

    :cond_ba
    move v4, v7

    .line 1090
    goto :goto_6e

    .line 1093
    :cond_bc
    if-eqz v4, :cond_bf

    move v1, v6

    :cond_bf
    iget v4, v9, Lfr/testudo/spacecorsair/mod/ModLanCheck$Limits;->expShot:F

    const v5, 0x3f866666    # 1.05f

    mul-float/2addr v4, v5

    iget v5, v9, Lfr/testudo/spacecorsair/mod/ModLanCheck$Limits;->expDps:F

    const v9, 0x3f866666    # 1.05f

    mul-float/2addr v5, v9

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModDrones;->checkInfo([BIIIFF)[F

    move-result-object v0

    move-object v9, v0

    goto :goto_8b

    .line 1100
    :cond_d1
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    aget v1, v9, v7

    float-to-int v2, v1

    aget v1, v9, v8

    float-to-int v3, v1

    const/4 v1, 0x2

    aget v1, v9, v1

    float-to-int v4, v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestMaxHull()F

    move-result v5

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLan;->lastDecl:Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;

    if-nez v1, :cond_159

    move v6, v8

    :goto_e6
    move-object v1, v11

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->configure(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;IIIFI)V

    .line 1101
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, 0x3

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, 0x4

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, 0x5

    aget v1, v9, v1

    float-to-long v2, v1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->reloadMs:J

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, 0x6

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, 0x7

    aget v1, v9, v1

    float-to-int v1, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    .line 1102
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->speed:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lifeS:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->range:F

    .line 1103
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/16 v1, 0x8

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->gunDps:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/16 v1, 0x9

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->r:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/16 v1, 0xa

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->g:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/16 v1, 0xb

    aget v1, v9, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->b:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/16 v1, 0xc

    aget v1, v9, v1

    float-to-int v1, v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->fam:I

    .line 1104
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput-object v10, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->canon:Lfr/testudo/spacecorsair/business/player/PlayerCanon;

    .line 1105
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->run(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;J)V

    .line 1106
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, v8}, Lfr/testudo/spacecorsair/mod/ModDrones;->sendSlots(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Z)V

    goto/16 :goto_ab

    .line 1100
    :cond_159
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLan;->lastDecl:Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModLanCheck$Decl;->level:I

    goto :goto_e6

    .line 1088
    :catch_15e
    move-exception v1

    goto/16 :goto_b7

    :cond_161
    move v1, v6

    goto/16 :goto_4a

    :cond_164
    move v3, v7

    move v2, v7

    move v1, v6

    goto/16 :goto_5b

    :cond_169
    move-object v9, v10

    goto/16 :goto_8b
.end method

.method static hostileDrone(Ljava/lang/Object;)Z
    .registers 2

    .prologue
    .line 214
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_c

    check-cast p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->friendly:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static hostileTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 442
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_9

    move-object v0, v1

    .line 448
    :cond_8
    :goto_8
    return-object v0

    .line 443
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 444
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_1f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testMark()Z

    move-result v2

    if-eqz v2, :cond_1f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 445
    :cond_1f
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_27

    move-object v0, v1

    goto :goto_8

    .line 446
    :cond_27
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eq v0, v2, :cond_39

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_39

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->friendly(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_4f

    :cond_39
    const/4 v2, 0x1

    .line 447
    :goto_3a
    if-eqz v2, :cond_4d

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v3, v3, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    const v3, 0x453b8000    # 3000.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_8

    :cond_4d
    move-object v0, v1

    goto :goto_8

    .line 446
    :cond_4f
    const/4 v2, 0x0

    goto :goto_3a
.end method

.method static hullArt(Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v4, 0x5

    const/4 v1, 0x0

    .line 1197
    :try_start_2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I

    move-result v2

    .line 1198
    const/4 v0, -0x1

    if-eq v2, v0, :cond_f

    invoke-static {v2, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v0

    if-nez v0, :cond_10

    .line 1204
    :cond_f
    :goto_f
    return-object v1

    .line 1199
    :cond_10
    const/4 v0, 0x1

    if-ne v2, v0, :cond_15

    if-ge p1, v4, :cond_f

    .line 1200
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_stage"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_dhull"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1201
    if-lt p1, v4, :cond_3b

    const/4 v3, 0x5

    invoke-static {p0, v3}, Lfr/testudo/spacecorsair/mod/ModWings;->useParts(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 1202
    :cond_3b
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-static {v2, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->partsShip(II)Z
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_44} :catch_4b

    move-result v2

    if-eqz v2, :cond_49

    :goto_47
    move-object v1, v0

    goto :goto_f

    :cond_49
    move-object v0, v1

    goto :goto_47

    .line 1203
    :catch_4b
    move-exception v0

    goto :goto_f
.end method

.method static hullMul(IF)F
    .registers 5

    .prologue
    .line 123
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public static isAbilityDrone(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 219
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static kindOf(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 110
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 111
    :goto_10
    return v0

    .line 110
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 111
    :cond_14
    const/4 v0, -0x1

    goto :goto_10
.end method

.method static lanIn(Z[B)V
    .registers 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1028
    if-eqz p1, :cond_7

    array-length v0, p1

    if-ge v0, v2, :cond_8

    .line 1031
    :cond_7
    :goto_7
    return-void

    .line 1029
    :cond_8
    if-eqz p0, :cond_17

    aget-byte v0, p1, v1

    if-nez v0, :cond_17

    sput-object p1, Lfr/testudo/spacecorsair/mod/ModDrones;->guestInfo:[B

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDrones;->guestInfoAt:J

    goto :goto_7

    .line 1030
    :cond_17
    if-nez p0, :cond_7

    aget-byte v0, p1, v1

    if-ne v0, v2, :cond_7

    sput-object p1, Lfr/testudo/spacecorsair/mod/ModDrones;->remote:[B

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDrones;->remoteAt:J

    goto :goto_7
.end method

.method static lanReset()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 1034
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->guestInfo:[B

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->remote:[B

    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->sentSig:Ljava/lang/String;

    .line 1035
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v1, -0x1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const-string v1, ""

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    .line 1036
    return-void
.end method

.method private static launch(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 16

    .prologue
    const/high16 v5, 0x42c80000    # 100.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const v8, 0x3e99999a    # 0.3f

    const/4 v3, 0x0

    const/4 v12, 0x1

    .line 768
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->attach(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 769
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    .line 770
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    .line 772
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v2, v2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v4, v4, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 773
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 774
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-ne v0, v12, :cond_ab

    const/high16 v0, 0x43fa0000    # 500.0f

    .line 775
    :goto_5e
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v2, v1

    mul-float/2addr v2, v0

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v4, v4, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    iput v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    .line 776
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v1, v2, v1

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v5

    add-float/2addr v0, v1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    .line 777
    const-wide/16 v0, 0xfa

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x4072c00000000000L    # 300.0

    mul-double/2addr v4, v6

    double-to-long v4, v4

    add-long/2addr v0, v4

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->reload:J

    .line 778
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    .line 779
    const/4 v0, 0x0

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    .line 780
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    .line 781
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_a0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 782
    :cond_a0
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->spawn(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    move-result-object v0

    iput-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    .line 783
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-nez v0, :cond_ae

    .line 789
    :goto_aa
    return-void

    .line 774
    :cond_ab
    const/high16 v0, 0x442f0000    # 700.0f

    goto :goto_5e

    .line 784
    :cond_ae
    iput v12, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 785
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->launches:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->launches:I

    .line 786
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    if-ne p0, v0, :cond_c8

    const-string v1, "bay_launch"

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-ne v0, v12, :cond_11b

    const v0, 0x3f99999a    # 1.2f

    :goto_c3
    const-wide/16 v4, 0xfa

    invoke-static {v1, v8, v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 787
    :cond_c8
    const-string v0, "fx_glow"

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    const/high16 v5, 0x435c0000    # 220.0f

    const/high16 v6, 0x41a00000    # 20.0f

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    mul-float v7, v4, v8

    const v8, 0x3ee66666    # 0.45f

    const v9, 0x3f59999a    # 0.85f

    const v11, 0x3f19999a    # 0.6f

    move v4, v3

    move v13, v12

    invoke-static/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v0, :cond_11e

    const-string v0, "enemy"

    :goto_ef
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-ne v0, v12, :cond_128

    const-string v0, " wing "

    :goto_f9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " launched hp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    goto :goto_aa

    .line 786
    :cond_11b
    const/high16 v0, 0x3fc00000    # 1.5f

    goto :goto_c3

    .line 788
    :cond_11e
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    if-eqz v0, :cond_125

    const-string v0, "guest"

    goto :goto_ef

    :cond_125
    const-string v0, "player"

    goto :goto_ef

    :cond_128
    const-string v0, " feather "

    goto :goto_f9
.end method

.method static log(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1492
    sget v0, Lfr/testudo/spacecorsair/mod/ModDrones;->logs:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModDrones;->logs:I

    const/16 v1, 0x190

    if-ge v0, v1, :cond_22

    const-string v0, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drones "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1493
    :cond_22
    return-void
.end method

.method private static logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 1467
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1468
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDrones;->logNext:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_c

    .line 1487
    :cond_b
    :goto_b
    return-void

    .line 1469
    :cond_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v0

    .line 1470
    if-eqz v0, :cond_b

    const-string v4, "log"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1471
    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDrones;->logNext:J

    .line 1472
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "drones p kind="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " stage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " refit="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->refit:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " D="

    .line 1473
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shot="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shot:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dps="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->gunDps:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " targets="

    .line 1474
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " launches="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->launches:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shots="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shots:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " blasts="

    .line 1475
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->blasts:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " downs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " repairs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->repairs:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1476
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v4, v3

    move v0, v1

    :goto_de
    if-ge v0, v4, :cond_12e

    aget-object v5, v3, v0

    const-string v6, " ["

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " hp="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " left="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v8, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_de

    .line 1477
    :cond_12e
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    monitor-enter v3

    .line 1478
    :try_start_131
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_13b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1479
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 1480
    const-string v5, " | enemy kind="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " launches="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->launches:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " shots="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shots:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " downs="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1481
    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v6, v5

    move v0, v1

    :goto_180
    if-ge v0, v6, :cond_13b

    aget-object v7, v5, v0

    const-string v8, " ["

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " hp="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v7, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_180

    .line 1483
    :cond_1b4
    monitor-exit v3
    :try_end_1b5
    .catchall {:try_start_131 .. :try_end_1b5} :catchall_22d

    .line 1484
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_201

    const-string v0, " | guest kind="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " launches="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->launches:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " shots="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->shots:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " blasts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->blasts:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1485
    :cond_201
    if-eqz p0, :cond_222

    const-string v0, " hull="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1486
    :cond_222
    const-string v0, "CorsairMod"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b

    .line 1483
    :catchall_22d
    move-exception v0

    :try_start_22e
    monitor-exit v3
    :try_end_22f
    .catchall {:try_start_22e .. :try_end_22f} :catchall_22d

    throw v0
.end method

.method private static lost(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V
    .registers 6

    .prologue
    .line 549
    const/4 v0, 0x0

    iput-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    .line 550
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->downMs()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->grow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;JF)V

    .line 553
    :goto_f
    return-void

    .line 551
    :cond_10
    const/4 v0, 0x0

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp0:F

    .line 552
    const/4 v0, 0x3

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->repairMs()J

    move-result-wide v0

    long-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-long v0, v0

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    goto :goto_f
.end method

.method static mantisHull()F
    .registers 4

    .prologue
    .line 82
    const-string v0, "drones.mantis_hull"

    const v1, 0x3db851ec    # 0.09f

    const v2, 0x3a83126f    # 0.001f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static mark(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)V
    .registers 5

    .prologue
    const/4 v1, -0x1

    .line 372
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-eq v0, v1, :cond_9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-nez v0, :cond_a

    .line 380
    :cond_9
    :goto_9
    return-void

    .line 373
    :cond_a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-ne p1, v0, :cond_29

    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-ne v0, v1, :cond_29

    instance-of v0, p2, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_1f

    move-object v0, p2

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->c:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    if-eq v0, p0, :cond_29

    .line 374
    :cond_1f
    invoke-static {p0, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->put(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)V

    .line 375
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engaged:Lfr/testudo/spacecorsair/business/Element;

    .line 376
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engagedAt:J

    goto :goto_9

    .line 377
    :cond_29
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-ne p2, v0, :cond_9

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    if-ne v0, v1, :cond_9

    .line 378
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->put(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_9
.end method

.method static memoryMs()J
    .registers 5

    .prologue
    .line 98
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "drones.memory_s"

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static move(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;FFFFJ)V
    .registers 14

    .prologue
    .line 733
    long-to-float v0, p5

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float v2, v0, v1

    .line 734
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float v0, p1, v0

    mul-float v1, v0, p4

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float v0, p2, v0

    mul-float/2addr v0, p4

    .line 735
    mul-float v3, v1, v1

    mul-float v4, v0, v0

    add-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v3, v4

    .line 736
    cmpl-float v4, v3, p3

    if-lez v4, :cond_25

    div-float v4, p3, v3

    mul-float/2addr v1, v4

    div-float v3, p3, v3

    mul-float/2addr v0, v3

    .line 737
    :cond_25
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 738
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    sub-float/2addr v1, v5

    mul-float/2addr v1, v3

    add-float/2addr v1, v4

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    .line 739
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    sub-float/2addr v0, v4

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    .line 740
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    .line 741
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    .line 742
    return-void
.end method

.method private static nearest(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;FF)Lfr/testudo/spacecorsair/business/Element;
    .registers 9

    .prologue
    .line 429
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v0, :cond_9

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->hostileTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v3

    .line 437
    :cond_8
    return-object v3

    .line 430
    :cond_9
    const/4 v3, 0x0

    .line 431
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 432
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_17
    :goto_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 433
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->valid(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 434
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v1, p1

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v5, p2

    mul-float/2addr v1, v1

    mul-float/2addr v5, v5

    add-float/2addr v1, v5

    .line 435
    cmpg-float v5, v1, v2

    if-gez v5, :cond_3d

    :goto_3a
    move v2, v1

    move-object v3, v0

    .line 436
    goto :goto_17

    :cond_3d
    move v1, v2

    move-object v0, v3

    goto :goto_3a
.end method

.method private static o0(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)F
    .registers 3

    .prologue
    .line 528
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/high16 v1, 0x42b40000    # 90.0f

    add-float/2addr v0, v1

    goto :goto_5
.end method

.method static onHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 4

    .prologue
    .line 363
    if-eqz p1, :cond_4

    if-nez p0, :cond_5

    .line 369
    :cond_4
    :goto_4
    return-void

    .line 364
    :cond_5
    :try_start_5
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 365
    if-eqz v0, :cond_4

    if-eq p0, v0, :cond_4

    .line 366
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v1, v0, p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->mark(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)V

    .line 367
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v1, v0, p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->mark(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_4

    .line 368
    :catch_16
    move-exception v0

    goto :goto_4
.end method

.method static onLevel()V
    .registers 3

    .prologue
    .line 1403
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->reset(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)V

    .line 1404
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->G:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->reset(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)V

    .line 1405
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    monitor-enter v1
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_d} :catch_2a

    .line 1406
    :try_start_d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    goto :goto_17

    .line 1408
    :catchall_27
    move-exception v0

    monitor-exit v1
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_27

    :try_start_29
    throw v0
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_2a} :catch_2a

    .line 1410
    :catch_2a
    move-exception v0

    .line 1411
    :goto_2b
    return-void

    .line 1407
    :cond_2c
    :try_start_2c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1408
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_27

    .line 1409
    :try_start_32
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->SEEN:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_37} :catch_2a

    goto :goto_2b
.end method

.method private static onScreen(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 408
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    if-eqz v2, :cond_11

    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLan;->outsideGuestView(Lfr/testudo/spacecorsair/engine/Vector2;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 409
    :cond_e
    :goto_e
    return v0

    :cond_f
    move v0, v1

    .line 408
    goto :goto_e

    .line 409
    :cond_11
    iget-object v2, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v3

    neg-float v3, v3

    const/high16 v4, 0x43480000    # 200.0f

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModView;->outside(Lfr/testudo/spacecorsair/engine/Vector2;F)Z

    move-result v2

    if-eqz v2, :cond_e

    move v0, v1

    goto :goto_e
.end method

.method static part(III)Ljava/lang/String;
    .registers 5

    .prologue
    .line 1182
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v0, v0, p0

    .line 1183
    const/4 v1, 0x5

    if-lt p1, v1, :cond_23

    const/4 v1, 0x2

    if-ge p2, v1, :cond_23

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p2, :cond_20

    const-string v0, "_stage5_wingL"

    :goto_17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1184
    :goto_1f
    return-object v0

    .line 1183
    :cond_20
    const-string v0, "_stage5_wingR"

    goto :goto_17

    .line 1184
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_stage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f
.end method

.method static partsShip(II)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1188
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v2

    .line 1189
    if-nez v2, :cond_8

    .line 1191
    :cond_7
    :goto_7
    return v0

    :cond_8
    move v1, v0

    .line 1190
    :goto_9
    if-ge v1, v2, :cond_18

    invoke-static {p0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->part(III)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->art(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1191
    :cond_18
    const/4 v0, 0x1

    goto :goto_7
.end method

.method private static place(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 7

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 753
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    .line 754
    if-nez v0, :cond_8

    .line 763
    :goto_7
    return-void

    .line 755
    :cond_8
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 756
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v4, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 757
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->spin:F

    .line 758
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->maxLife:F

    .line 759
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->life:F

    .line 760
    const/high16 v1, 0x42c80000    # 100.0f

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->lifeInPourc:F

    .line 761
    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    .line 762
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->updateSapCoords()V

    goto :goto_7
.end method

.method private static playerTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    const/4 v3, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/4 v1, -0x1

    .line 309
    .line 310
    if-eqz p0, :cond_69

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_69

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v0, v0, v7

    if-lez v0, :cond_69

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v0, :cond_69

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_69

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_69

    .line 311
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->duel()Z

    move-result v0

    if-nez v0, :cond_69

    move v0, v3

    .line 312
    :goto_27
    if-eqz v0, :cond_ac

    .line 313
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v0

    .line 314
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v4

    .line 315
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v2

    .line 316
    if-nez v0, :cond_6b

    move v0, v1

    .line 317
    :goto_3e
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testKind()[I

    move-result-object v6

    .line 318
    if-eqz v6, :cond_a9

    aget v2, v6, v5

    aget v0, v6, v3

    move v3, v0

    move v5, v2

    .line 319
    :goto_4a
    invoke-static {v5, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v0

    if-nez v0, :cond_a7

    move v2, v1

    .line 321
    :goto_51
    if-ne v2, v1, :cond_72

    .line 322
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-eq v0, v1, :cond_68

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const-string v1, ""

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    .line 330
    :cond_68
    :goto_68
    return-void

    :cond_69
    move v0, v5

    .line 311
    goto :goto_27

    .line 316
    :cond_6b
    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I

    move-result v0

    goto :goto_3e

    .line 325
    :cond_72
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v6, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModDrones;->configure(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;IIIFI)V

    .line 326
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 327
    if-eqz v0, :cond_9c

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_9c

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    cmpl-float v1, v1, v7

    if-lez v1, :cond_9c

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    .line 328
    :cond_9c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->gunOf(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 329
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->run(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;J)V

    goto :goto_68

    :cond_a7
    move v2, v5

    goto :goto_51

    :cond_a9
    move v3, v2

    move v5, v0

    goto :goto_4a

    :cond_ac
    move v4, v5

    move v3, v5

    move v2, v1

    goto :goto_51
.end method

.method static policeBuilt(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Ljava/lang/String;Z)V
    .registers 5

    .prologue
    .line 914
    :try_start_0
    const-string v0, "mantis"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 918
    :goto_8
    return-void

    .line 915
    :cond_9
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->enemyCarrier(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    move-result-object v0

    .line 916
    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->police:Z
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_8

    .line 917
    :catch_11
    move-exception v0

    goto :goto_8
.end method

.method static progress(JJ)F
    .registers 8

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 148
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

    sub-float v2, v0, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_8
.end method

.method private static prune(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)V
    .registers 9

    .prologue
    .line 389
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->memoryMs()J

    move-result-wide v2

    .line 390
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e
    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 391
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 392
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/business/Element;

    .line 393
    if-eqz v1, :cond_39

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    sub-long v0, v6, v0

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    :cond_39
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_e

    .line 395
    :cond_3d
    return-void
.end method

.method private static put(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 383
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 384
    if-nez v0, :cond_18

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    const/4 v1, 0x1

    new-array v1, v1, [J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    aput-wide v2, v1, v4

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    :goto_17
    return-void

    .line 385
    :cond_18
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    aput-wide v2, v0, v4

    goto :goto_17
.end method

.method static radiusOf(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 4

    .prologue
    const/high16 v0, 0x42200000    # 40.0f

    .line 851
    :try_start_2
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    .line 852
    if-nez v1, :cond_9

    .line 854
    :goto_8
    return v0

    .line 852
    :cond_9
    iget v2, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_15

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    goto :goto_8

    .line 853
    :catch_15
    move-exception v1

    goto :goto_8
.end method

.method static refitHull()F
    .registers 4

    .prologue
    .line 96
    const-string v0, "drones.refit_hull"

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static refitTime()F
    .registers 4

    .prologue
    .line 97
    const-string v0, "drones.refit_time"

    const v1, 0x3e19999a    # 0.15f

    const/4 v2, 0x0

    const v3, 0x3f666666    # 0.9f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static regrowMs()J
    .registers 5

    .prologue
    .line 90
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "drones.verdant_regrow_s"

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static remoteSlots()[I
    .registers 11

    .prologue
    const/4 v0, 0x0

    const/4 v10, 0x4

    const/4 v9, 0x2

    const/4 v1, 0x0

    const/4 v8, 0x1

    .line 1141
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->remote:[B

    .line 1142
    if-eqz v2, :cond_19

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModDrones;->remoteAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xbb8

    cmp-long v3, v4, v6

    if-gtz v3, :cond_19

    array-length v3, v2

    if-ge v3, v10, :cond_1a

    .line 1148
    :cond_19
    return-object v0

    .line 1143
    :cond_1a
    const/4 v3, 0x3

    aget-byte v3, v2, v3

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1144
    array-length v4, v2

    mul-int/lit8 v5, v3, 0x2

    add-int/lit8 v5, v5, 0x4

    if-lt v4, v5, :cond_19

    aget-byte v4, v2, v8

    if-ltz v4, :cond_19

    aget-byte v4, v2, v8

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_19

    aget-byte v4, v2, v9

    if-lt v4, v8, :cond_19

    aget-byte v4, v2, v9

    const/4 v5, 0x5

    if-gt v4, v5, :cond_19

    .line 1145
    mul-int/lit8 v0, v3, 0x2

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    .line 1146
    aget-byte v4, v2, v8

    aput v4, v0, v1

    aget-byte v4, v2, v9

    aput v4, v0, v8

    .line 1147
    :goto_4e
    if-ge v1, v3, :cond_19

    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x2

    mul-int/lit8 v5, v1, 0x2

    add-int/lit8 v5, v5, 0x4

    aget-byte v5, v2, v5

    aput v5, v0, v4

    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x3

    mul-int/lit8 v5, v1, 0x2

    add-int/lit8 v5, v5, 0x5

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_4e
.end method

.method static removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 3

    .prologue
    .line 842
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    .line 843
    const/4 v1, 0x0

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    .line 844
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    if-nez v1, :cond_e

    .line 845
    :try_start_b
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->remove()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_e} :catch_f

    .line 847
    :cond_e
    :goto_e
    return-void

    .line 845
    :catch_f
    move-exception v1

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    goto :goto_e
.end method

.method static repairMs()J
    .registers 5

    .prologue
    .line 83
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "drones.mantis_repair_s"

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static reset(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)V
    .registers 11

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1414
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->refit:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->refitTime()F

    move-result v3

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->timeMul(IF)F

    move-result v4

    .line 1415
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v6, v5

    move v3, v1

    :goto_10
    if-ge v3, v6, :cond_5c

    aget-object v7, v5, v3

    .line 1416
    iget v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    if-eq v0, v2, :cond_1d

    iget v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v8, 0x2

    if-ne v0, v8, :cond_31

    :cond_1d
    move v0, v2

    .line 1417
    :goto_1e
    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModDrones;->removeEl(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 1418
    if-eqz v0, :cond_2d

    .line 1419
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-ne v0, v2, :cond_33

    iput v1, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    iget v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 1415
    :cond_2d
    :goto_2d
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_10

    :cond_31
    move v0, v1

    .line 1416
    goto :goto_1e

    .line 1420
    :cond_33
    iget-boolean v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    if-nez v0, :cond_3f

    iget v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    cmpg-float v0, v0, v8

    if-gez v0, :cond_59

    :cond_3f
    const/4 v0, 0x0

    iget v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v0, v8}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp0:F

    const/4 v0, 0x3

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->repairMs()J

    move-result-wide v8

    long-to-float v0, v8

    mul-float/2addr v0, v4

    float-to-long v8, v0

    iput-wide v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iput-wide v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    iput-boolean v1, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    goto :goto_2d

    .line 1421
    :cond_59
    iput v1, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    goto :goto_2d

    .line 1424
    :cond_5c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->recent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1425
    const/4 v0, 0x0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engaged:Lfr/testudo/spacecorsair/business/Element;

    .line 1426
    return-void
.end method

.method private static run(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;J)V
    .registers 10

    .prologue
    .line 349
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    .line 350
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->prune(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)V

    .line 351
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->anyTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 352
    if-eqz v0, :cond_12

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->lastTgt:J

    .line 353
    :cond_12
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_16
    if-ge v0, v2, :cond_29

    aget-object v3, v1, v0

    .line 354
    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_25

    invoke-static {p0, v3, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->wing(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;J)V

    .line 353
    :goto_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 355
    :cond_25
    invoke-static {p0, v3, p1, p2}, Lfr/testudo/spacecorsair/mod/ModDrones;->feather(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;J)V

    goto :goto_22

    .line 357
    :cond_29
    return-void
.end method

.method private static sendSlots(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Z)V
    .registers 10

    .prologue
    .line 1127
    :try_start_0
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_9

    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    .line 1137
    :cond_9
    :goto_9
    return-void

    .line 1128
    :cond_a
    if-nez p1, :cond_16

    const-string v0, ""

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->sentSig:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1129
    :cond_16
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->encodeSlots(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Ljava/io/ByteArrayOutputStream;

    move-result-object v1

    .line 1130
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    .line 1131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1132
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->sentSig:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_38

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDrones;->sendAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3e8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_9

    :cond_38
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModDrones;->sendAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xc8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_9

    .line 1133
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModDrones;->sendAt:J

    .line 1134
    if-eqz p1, :cond_4e

    :goto_46
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->sentSig:Ljava/lang/String;

    .line 1135
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLan;->sendDrones(Ljava/io/ByteArrayOutputStream;)V

    goto :goto_9

    .line 1136
    :catch_4c
    move-exception v0

    goto :goto_9

    .line 1134
    :cond_4e
    const-string v0, ""
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_50} :catch_4c

    goto :goto_46
.end method

.method static shareMantis(I)F
    .registers 5

    .prologue
    const/high16 v3, 0x40a00000    # 5.0f

    const/4 v2, 0x0

    .line 78
    const/4 v0, 0x5

    if-lt p0, v0, :cond_10

    const-string v0, "drones.mantis_s5"

    const v1, 0x3ee66666    # 0.45f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    .line 80
    :goto_f
    return v0

    .line 79
    :cond_10
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    const-string v0, "drones.mantis_s4"

    const v1, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    goto :goto_f

    .line 80
    :cond_1d
    const-string v0, "drones.mantis_s3"

    const v1, 0x3ecccccd    # 0.4f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    goto :goto_f
.end method

.method private static shotDown(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V
    .registers 21

    .prologue
    .line 625
    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->downs:I

    .line 626
    const-string v4, "fx_glow"

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x43700000    # 240.0f

    const/high16 v10, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget v11, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    const v12, 0x3ecccccd    # 0.4f

    mul-float/2addr v11, v12

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f19999a    # 0.6f

    const/high16 v14, 0x3e800000    # 0.25f

    const v15, 0x3f59999a    # 0.85f

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 627
    const-string v4, "fx_boom_small_sheet"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    if-eqz v4, :cond_99

    const-string v4, "fx_boom_small_sheet"

    const/16 v5, 0x8

    const/16 v6, 0x40

    move-object/from16 v0, p1

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    const v10, 0x3eb33333    # 0.35f

    mul-float/2addr v9, v10

    const-wide/16 v10, 0x258

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f733333    # 0.95f

    const v14, 0x3f666666    # 0.9f

    const/4 v15, 0x1

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 629
    :goto_5f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->guest:Z

    if-eqz v4, :cond_b7

    const-string v4, "guest"

    :goto_6c
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " wing "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " shot down"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    .line 630
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->downMs()J

    move-result-wide v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-static {v0, v1, v4, v5, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->grow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;JF)V

    .line 631
    return-void

    .line 628
    :cond_99
    move-object/from16 v0, p1

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    move-object/from16 v0, p1

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v6, v7

    const/high16 v7, 0x43fa0000    # 500.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v10, 0x3ecccccd    # 0.4f

    invoke-static/range {v4 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->boom(FFFFFFF)V

    goto :goto_5f

    .line 629
    :cond_b7
    const-string v4, "player"

    goto :goto_6c
.end method

.method static skillText(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 102
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->kindOf(Ljava/lang/String;)I

    move-result v0

    .line 103
    if-nez v0, :cond_d

    const-string v0, "<b>Feather drones</b> (Mantis): from refit stage 3 the rear feathers launch at anything on screen you shot or that shot you in the last 5 s and fire your turret\'s shots: one pair at 40% of a turret at stage 3, a stronger pair at 55% at stage 4, two pairs at 45% at stage 5. Each feather has 9% of your hull; a disabled one flies home and repairs for 6 s. Refits up to level 10: +50% drone hull, 15% faster repairs."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    :goto_c
    return-object v0

    .line 104
    :cond_d
    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    const-string v0, "<b>Kamikaze wings</b> (Verdant): a wing launches on its own at the target you are shooting within 2,500 and blows up: radius 500, 4 s of your gun damage (40 / 55 / 70 / 85 / 100% by refit stage; at most 1.5% of a titan, flagship, capital or boss), throws destroyers and smaller back. One wing at stages 1-3, two at 4-5; each has 15% of your hull and regrows in 11 s (7 s if shot down). Refits up to level 10: +50% wing hull, 15% faster regrowth."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 105
    :cond_17
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static slotAngle(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)F
    .registers 6

    .prologue
    .line 523
    const/4 v0, 0x1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 524
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->o0(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)F

    move-result v1

    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    int-to-float v2, v2

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v2, v3

    int-to-float v0, v0

    div-float v0, v2, v0

    add-float/2addr v0, v1

    return v0
.end method

.method private static spawn(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)Lfr/testudo/spacecorsair/mod/ModDrones$Drone;
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v0, 0x0

    .line 793
    :try_start_3
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    if-nez v1, :cond_c

    .line 827
    :cond_b
    :goto_b
    return-object v0

    .line 794
    :cond_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->standIn()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v4

    .line 795
    if-eqz v4, :cond_b

    .line 796
    sget-object v5, Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpecByLevel;->BasciEnnemisSpec:[Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;

    .line 797
    const/4 v1, 0x1

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->level:I

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 798
    const/4 v1, 0x0

    array-length v7, v5

    add-int/lit8 v7, v7, -0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 799
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;-><init>()V

    .line 800
    iget-boolean v8, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-nez v8, :cond_31

    move v2, v3

    :cond_31
    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->friendly:Z

    .line 801
    iput-object p0, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->c:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 802
    iput-object p1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->s:Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    .line 803
    iput-object v4, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->d:Lfr/testudo/spacecorsair/display/Drawable;

    .line 804
    const/high16 v4, 0x42700000    # 60.0f

    iget v8, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-ne v2, v3, :cond_bf

    const v2, 0x3e8f5c29    # 0.28f

    :goto_44
    mul-float/2addr v2, v8

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 805
    new-instance v3, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v3, v2, v2}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    iput-object v3, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->phys:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 806
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModV34;->want(I)V

    .line 807
    aget-object v2, v5, v7

    invoke-virtual {v1, v2, v7}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->initLevelConfig(Lfr/testudo/spacecorsair/business/ennemis/EnnemisSpec;I)Lfr/testudo/spacecorsair/business/ennemis/BasicEnnemyShip;

    .line 808
    const/4 v2, 0x1

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->disableIa:Z

    .line 809
    const/4 v2, 0x0

    iput-object v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 810
    const-wide v2, 0x1fffffffffffffffL

    iput-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->milleSecBetweenShots:J

    .line 811
    const/4 v2, 0x0

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->bulletDamage:F

    .line 812
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->maxLife:F

    .line 813
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->life:F

    .line 814
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->life:F

    mul-float/2addr v2, v3

    iget v3, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->maxLife:F

    div-float/2addr v2, v3

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->lifeInPourc:F

    .line 815
    const/4 v2, 0x0

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->xp:I

    .line 816
    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootConfig;->NONE:Lfr/testudo/spacecorsair/business/loot/LootConfig;

    iput-object v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->lootConfig:Lfr/testudo/spacecorsair/business/loot/LootConfig;

    .line 817
    const/4 v2, 0x0

    iput-object v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->specificName:Ljava/lang/String;

    .line 818
    iget-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->friendly:Z

    if-eqz v2, :cond_a2

    const v2, 0x3e99999a    # 0.3f

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->radarColorR:F

    const v2, 0x3f59999a    # 0.85f

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->radarColorG:F

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->radarColorB:F

    .line 819
    :cond_a2
    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v4, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 820
    iget v2, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->spin:F

    .line 821
    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 822
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->updateSapCoords()V

    .line 823
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->addToCurrentLevel()V
    :try_end_bc
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_bc} :catch_c3

    move-object v0, v1

    .line 824
    goto/16 :goto_b

    .line 804
    :cond_bf
    const v2, 0x3e6147ae    # 0.22f

    goto :goto_44

    .line 825
    :catch_c3
    move-exception v1

    .line 826
    sget v2, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    const/4 v3, 0x5

    if-ge v2, v3, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "spawn error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    goto/16 :goto_b
.end method

.method private static standIn()Lfr/testudo/spacecorsair/display/Drawable;
    .registers 4

    .prologue
    const/high16 v3, 0x432a0000    # 170.0f

    .line 833
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->stand:Lfr/testudo/spacecorsair/display/Drawable;

    if-nez v0, :cond_1d

    .line 834
    const-string v0, "drone_aegis"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    .line 835
    if-nez v0, :cond_10

    const/4 v0, 0x0

    .line 838
    :goto_f
    return-object v0

    .line 836
    :cond_10
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModArt$Art;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v2, v3, v3}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lfr/testudo/spacecorsair/mod/ModArt$Art;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;Z)V

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->stand:Lfr/testudo/spacecorsair/display/Drawable;

    .line 838
    :cond_1d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->stand:Lfr/testudo/spacecorsair/display/Drawable;

    goto :goto_f
.end method

.method public static subTurretHit(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 224
    instance-of v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-nez v1, :cond_6

    .line 226
    :cond_5
    :goto_5
    return v0

    .line 225
    :cond_6
    check-cast p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->s:Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    .line 226
    if-eqz v1, :cond_5

    iget v0, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    const-string v1, "drones.sub_hit"

    const v2, 0x3eae147b    # 0.34f

    const v3, 0x3c23d70a    # 0.01f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_5
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 8

    .prologue
    const/4 v6, -0x1

    const v3, 0x3e99999a    # 0.3f

    .line 1438
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v0

    .line 1439
    if-eqz v0, :cond_c

    if-nez p0, :cond_d

    .line 1456
    :cond_c
    :goto_c
    return-void

    .line 1440
    :cond_d
    const-string v1, "god"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gez v1, :cond_23

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v3

    iput v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 1441
    :cond_23
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->testSeen:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testSeen:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "test switch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    .line 1442
    :cond_43
    const-string v1, "mark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-eq v0, v6, :cond_c

    .line 1443
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1444
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->enemiesInto(Ljava/util/List;)V

    .line 1445
    const/4 v3, 0x0

    .line 1446
    const v1, 0x451c4000    # 2500.0f

    .line 1447
    const/4 v0, 0x0

    move v4, v0

    :goto_61
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_9d

    .line 1448
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 1449
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_b7

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-nez v2, :cond_b7

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    if-ne v2, v6, :cond_b7

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->onScreen(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_8f

    move-object v0, v3

    .line 1447
    :goto_8a
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v3, v0

    goto :goto_61

    .line 1450
    :cond_8f
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 1451
    cmpg-float v5, v2, v1

    if-gez v5, :cond_b7

    move v1, v2

    goto :goto_8a

    .line 1453
    :cond_9d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->testList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1454
    if-eqz v3, :cond_c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->put(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iput-object v3, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engaged:Lfr/testudo/spacecorsair/business/Element;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engagedAt:J

    goto/16 :goto_c

    :cond_b7
    move-object v0, v3

    goto :goto_8a
.end method

.method private static testEnemy()Z
    .registers 2

    .prologue
    .line 932
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v0

    .line 933
    if-eqz v0, :cond_10

    const-string v1, "enemy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static testFoe()Z
    .registers 2

    .prologue
    .line 938
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v0

    .line 939
    if-eqz v0, :cond_10

    const-string v1, "foe"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static testKind()[I
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 242
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v3

    .line 243
    if-nez v3, :cond_a

    move-object v0, v2

    .line 254
    :goto_9
    return-object v0

    :cond_a
    move v0, v1

    .line 244
    :goto_b
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_4e

    .line 245
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 246
    if-gez v4, :cond_1d

    .line 244
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 247
    :cond_1d
    const/4 v2, 0x5

    .line 248
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_44

    .line 249
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 250
    const/16 v4, 0x31

    if-lt v3, v4, :cond_44

    const/16 v4, 0x35

    if-gt v3, v4, :cond_44

    add-int/lit8 v2, v3, -0x30

    .line 252
    :cond_44
    const/4 v3, 0x2

    new-array v3, v3, [I

    aput v0, v3, v1

    const/4 v0, 0x1

    aput v2, v3, v0

    move-object v0, v3

    goto :goto_9

    :cond_4e
    move-object v0, v2

    .line 254
    goto :goto_9
.end method

.method private static testMark()Z
    .registers 2

    .prologue
    .line 1462
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->tv()Ljava/lang/String;

    move-result-object v0

    .line 1463
    if-eqz v0, :cond_10

    const-string v1, "mark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 10

    .prologue
    const-wide/16 v0, 0x64

    const-wide/16 v2, 0x0

    const/4 v5, -0x1

    .line 291
    cmp-long v4, p1, v2

    if-gez v4, :cond_65

    .line 292
    :goto_9
    cmp-long v4, v2, v0

    if-lez v4, :cond_63

    .line 293
    :goto_d
    :try_start_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 294
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 295
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    if-eq v2, v5, :cond_31

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v3, -0x1

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const-string v3, ""

    iput-object v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->sig:Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    const/4 v3, 0x0

    iput-object v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    .line 296
    :cond_31
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->guestSend(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 300
    :goto_34
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->hostGuestTick(J)V

    .line 301
    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->enemyTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    .line 302
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 306
    :cond_3d
    :goto_3d
    return-void

    .line 298
    :cond_3e
    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->playerTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_41} :catch_42

    goto :goto_34

    .line 303
    :catch_42
    move-exception v0

    .line 304
    sget v1, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModDrones;->errLogs:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_3d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tick error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->log(Ljava/lang/String;)V

    goto :goto_3d

    :cond_63
    move-wide v0, v2

    goto :goto_d

    :cond_65
    move-wide v2, p1

    goto :goto_9
.end method

.method static timeMul(IF)F
    .registers 5

    .prologue
    .line 128
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    return v0
.end method

.method private static trail(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 712
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    if-lez v0, :cond_26

    .line 713
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    aget v0, v0, v5

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    aget v1, v1, v6

    .line 714
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float v2, v0, v2

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, v2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float v2, v1, v2

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float/2addr v1, v3

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x45610000    # 3600.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_26

    .line 719
    :goto_25
    return-void

    .line 716
    :cond_26
    const/4 v0, 0x7

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_2d
    if-lez v0, :cond_50

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v2, v0, 0x2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v4, v0, 0x2

    add-int/lit8 v4, v4, -0x2

    aget v3, v3, v4

    aput v3, v1, v2

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v2, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    mul-int/lit8 v4, v0, 0x2

    add-int/lit8 v4, v4, -0x1

    aget v3, v3, v4

    aput v3, v1, v2

    add-int/lit8 v0, v0, -0x1

    goto :goto_2d

    .line 717
    :cond_50
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    aput v1, v0, v5

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    aput v1, v0, v6

    .line 718
    const/16 v0, 0x8

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trailN:I

    goto :goto_25
.end method

.method private static turn(FFF)F
    .registers 5

    .prologue
    .line 745
    sub-float v0, p1, p0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLive;->normDelta(F)F

    move-result v0

    .line 746
    cmpl-float v1, v0, p2

    if-lez v1, :cond_b

    move v0, p2

    .line 747
    :cond_b
    neg-float v1, p2

    cmpg-float v1, v0, v1

    if-gez v1, :cond_11

    neg-float v0, p2

    .line 748
    :cond_11
    add-float/2addr v0, p0

    return v0
.end method

.method static tv()Ljava/lang/String;
    .registers 6

    .prologue
    .line 235
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 236
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModDrones;->tvAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_18

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tvAt:J

    const-string v0, "corsair_drones"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tvCache:Ljava/lang/String;

    .line 237
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->tvCache:Ljava/lang/String;

    return-object v0
.end method

.method public static under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 16

    .prologue
    const/4 v12, 0x0

    .line 1238
    if-eqz p0, :cond_f

    :try_start_3
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_10

    .line 1271
    :cond_f
    :goto_f
    return-void

    .line 1239
    :cond_10
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v0

    .line 1240
    if-eqz v0, :cond_f

    iget-object v1, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_f

    .line 1241
    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    .line 1242
    sget-object v13, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenCenter:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1244
    const/4 v0, 0x0

    .line 1245
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v1

    if-eqz v1, :cond_87

    .line 1246
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->remoteSlots()[I

    move-result-object v0

    .line 1247
    if-eqz v0, :cond_f

    .line 1248
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v4, v0, v2

    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    div-int/lit8 v2, v2, 0x2

    move v3, v2

    .line 1255
    :goto_39
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {v2, v4}, Lfr/testudo/spacecorsair/mod/ModV35;->form(Ljava/lang/String;I)I

    move-result v2

    .line 1256
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-static {v4, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->hullArt(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_55

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->ARTS:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-static {v4, v2}, Lfr/testudo/spacecorsair/mod/ModWings;->useParts(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 1257
    :cond_55
    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->count(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 1258
    const/4 v3, 0x1

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_60} :catch_cf

    move v3, v12

    .line 1260
    :goto_61
    if-ge v3, v14, :cond_ca

    .line 1261
    if-eqz v0, :cond_a3

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x2

    :try_start_69
    aget v4, v0, v4

    .line 1262
    :goto_6b
    if-eqz v0, :cond_ac

    mul-int/lit8 v5, v3, 0x2

    add-int/lit8 v5, v5, 0x3

    aget v5, v0, v5

    int-to-float v5, v5

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v5, v6

    .line 1263
    :goto_77
    iget v6, v13, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v7, v13, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v8, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-wide v10, v10, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    invoke-static/range {v1 .. v11}, Lfr/testudo/spacecorsair/mod/ModDrones;->docked(IIIIFFFFFJ)V
    :try_end_84
    .catchall {:try_start_69 .. :try_end_84} :catchall_d4

    .line 1260
    add-int/lit8 v3, v3, 0x1

    goto :goto_61

    .line 1251
    :cond_87
    :try_start_87
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    if-ne v1, p0, :cond_f

    .line 1252
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v2, v2
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_87 .. :try_end_a1} :catch_cf

    move v3, v2

    goto :goto_39

    .line 1261
    :cond_a3
    :try_start_a3
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v4, v4, v3

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    goto :goto_6b

    .line 1262
    :cond_ac
    const/4 v5, 0x3

    if-eq v4, v5, :cond_b2

    const/4 v5, 0x4

    if-ne v4, v5, :cond_c7

    :cond_b2
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v5, v5, v3

    iget-wide v6, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v5, v5, v3

    iget-wide v10, v5, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    invoke-static {v6, v7, v10, v11}, Lfr/testudo/spacecorsair/mod/ModDrones;->progress(JJ)F
    :try_end_c5
    .catchall {:try_start_a3 .. :try_end_c5} :catchall_d4

    move-result v5

    goto :goto_77

    :cond_c7
    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_77

    .line 1266
    :cond_ca
    const/4 v0, 0x0

    :try_start_cb
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z
    :try_end_cd
    .catch Ljava/lang/Throwable; {:try_start_cb .. :try_end_cd} :catch_cf

    goto/16 :goto_f

    .line 1268
    :catch_cf
    move-exception v0

    .line 1269
    sput-boolean v12, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    goto/16 :goto_f

    .line 1266
    :catchall_d4
    move-exception v0

    const/4 v1, 0x0

    :try_start_d6
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModFx;->relative:Z

    .line 1267
    throw v0
    :try_end_d9
    .catch Ljava/lang/Throwable; {:try_start_d6 .. :try_end_d9} :catch_cf
.end method

.method static underEnemy(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 15

    .prologue
    const/4 v5, 0x0

    .line 1276
    :try_start_1
    instance-of v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_5d

    instance-of v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-nez v2, :cond_5d

    .line 1277
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v3

    .line 1278
    if-nez v3, :cond_66

    const/4 v2, 0x0

    .line 1279
    :goto_10
    if-eqz v2, :cond_5d

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->SEEN:Ljava/util/Map;

    invoke-interface {v4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v2, :cond_5d

    .line 1280
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModDrones;->SEEN:Ljava/util/Map;

    invoke-interface {v4, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1281
    iget-object v2, v3, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v4

    .line 1282
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 1283
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->testFoe()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_69

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_69

    const/4 v3, 0x1

    .line 1284
    :goto_40
    const-string v6, "mantis"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4a

    if-eqz v3, :cond_6b

    :cond_4a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_6b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_6b

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v2, v0

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDrones;->enemyCarrier(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 1288
    :cond_5d
    :goto_5d
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7c

    .line 1298
    :cond_65
    :goto_65
    return-void

    .line 1278
    :cond_66
    iget-object v2, v3, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_10

    :cond_69
    move v3, v5

    .line 1283
    goto :goto_40

    .line 1285
    :cond_6b
    if-eqz v2, :cond_5d

    iget-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->police:Z

    if-nez v3, :cond_5d

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->drop()V

    goto :goto_5d

    .line 1295
    :catch_7a
    move-exception v2

    goto :goto_65

    .line 1289
    :cond_7c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 1290
    if-eqz v2, :cond_65

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_65

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_65

    .line 1291
    :goto_8f
    iget-object v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    array-length v3, v3

    if-ge v5, v3, :cond_65

    .line 1292
    iget-object v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->slots:[Lfr/testudo/spacecorsair/mod/ModDrones$Slot;

    aget-object v7, v3, v5

    .line 1293
    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->kind:I

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->stage:I

    iget v6, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    iget v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_bf

    iget-wide v8, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    iget-wide v10, v7, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->total:J

    invoke-static {v8, v9, v10, v11}, Lfr/testudo/spacecorsair/mod/ModDrones;->progress(JJ)F

    move-result v7

    :goto_ab
    iget-object v8, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v9, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v10, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iget v11, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->D:F

    iget-wide v12, v2, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModDrones;->docked(IIIIFFFFFJ)V
    :try_end_bc
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_bc} :catch_7a

    .line 1291
    add-int/lit8 v5, v5, 0x1

    goto :goto_8f

    .line 1293
    :cond_bf
    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_ab
.end method

.method private static valid(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 416
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 418
    :goto_7
    return v0

    .line 417
    :cond_8
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_7

    .line 418
    :cond_e
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->onScreen(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    goto :goto_7
.end method

.method static verdantBigPct()F
    .registers 4

    .prologue
    .line 88
    const-string v0, "drones.verdant_big_pct"

    const v1, 0x3c75c28f    # 0.015f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantHull()F
    .registers 4

    .prologue
    .line 89
    const-string v0, "drones.verdant_hull"

    const v1, 0x3e19999a    # 0.15f

    const v2, 0x3a83126f    # 0.001f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantPush()F
    .registers 4

    .prologue
    .line 86
    const-string v0, "drones.verdant_push"

    const/high16 v1, 0x442f0000    # 700.0f

    const/4 v2, 0x0

    const v3, 0x459c4000    # 5000.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantRadius()F
    .registers 4

    .prologue
    .line 85
    const-string v0, "drones.verdant_radius"

    const/high16 v1, 0x43fa0000    # 500.0f

    const/high16 v2, 0x42480000    # 50.0f

    const v3, 0x453b8000    # 3000.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantRange()F
    .registers 4

    .prologue
    .line 84
    const-string v0, "drones.verdant_range"

    const v1, 0x451c4000    # 2500.0f

    const/high16 v2, 0x43480000    # 200.0f

    const v3, 0x461c4000    # 10000.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantSeconds()F
    .registers 4

    .prologue
    .line 87
    const-string v0, "drones.verdant_dps_s"

    const/high16 v1, 0x40800000    # 4.0f

    const/4 v2, 0x0

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static verdantStage(I)F
    .registers 5

    .prologue
    .line 93
    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drones.verdant_s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModDrones;->V_STAGE:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v1, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static wing(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;J)V
    .registers 16

    .prologue
    .line 569
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->refit:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->refitTime()F

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->timeMul(IF)F

    move-result v1

    .line 570
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    packed-switch v0, :pswitch_data_14a

    .line 611
    :pswitch_f
    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 613
    :cond_12
    :goto_12
    return-void

    .line 572
    :pswitch_13
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    iget v1, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1f

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    .line 573
    :cond_1f
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->nextLaunch:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_12

    .line 574
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->wingTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 575
    if-eqz v0, :cond_12

    .line 576
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    const-wide/16 v4, 0x1c2

    add-long/2addr v2, v4

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->nextLaunch:J

    .line 577
    iput-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    .line 578
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->launch(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    goto :goto_12

    .line 582
    :pswitch_3a
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    if-eqz v0, :cond_44

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModDrones$Drone;->removed:Z

    if-eqz v0, :cond_48

    :cond_44
    invoke-static {p0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->lost(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V

    goto :goto_12

    .line 583
    :cond_48
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_53

    invoke-static {p0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->shotDown(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;F)V

    goto :goto_12

    .line 584
    :cond_53
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_61

    .line 585
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDrones;->wingTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 586
    iput-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    .line 588
    :cond_61
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_79

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tx:F

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->ty:F

    .line 589
    :cond_79
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v4, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->since:J

    sub-long/2addr v2, v4

    .line 590
    const v0, 0x453b8000    # 3000.0f

    const/high16 v4, 0x44160000    # 600.0f

    const/high16 v5, 0x45480000    # 3200.0f

    long-to-float v6, v2

    mul-float/2addr v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 591
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tx:F

    iget v5, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    sub-float/2addr v0, v5

    iget v5, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->ty:F

    iget v6, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    sub-float/2addr v5, v6

    mul-float v6, v0, v0

    mul-float v7, v5, v5

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 592
    float-to-double v8, v5

    float-to-double v10, v0

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v8

    double-to-float v0, v8

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v5, v0

    .line 593
    iget v7, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    const-wide/16 v8, 0xfa

    cmp-long v0, v2, v8

    if-gez v0, :cond_12c

    const/high16 v0, 0x42f00000    # 120.0f

    :goto_bc
    long-to-float v8, p2

    mul-float/2addr v0, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v0, v8

    invoke-static {v7, v5, v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->turn(FFF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    .line 594
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->rot:F

    const/high16 v5, 0x42b40000    # 90.0f

    sub-float/2addr v0, v5

    float-to-double v8, v0

    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    .line 595
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v0, v10

    mul-float/2addr v0, v4

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    .line 596
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v0, v8

    mul-float/2addr v0, v4

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    .line 597
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    iget v5, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vx:F

    long-to-float v7, p2

    mul-float/2addr v5, v7

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v5, v7

    add-float/2addr v0, v5

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->x:F

    .line 598
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    iget v5, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->vy:F

    long-to-float v7, p2

    mul-float/2addr v5, v7

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v5, v7

    add-float/2addr v0, v5

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->y:F

    .line 599
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->trail(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 600
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->place(Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    .line 601
    const/high16 v0, 0x42200000    # 40.0f

    long-to-float v5, p2

    mul-float/2addr v4, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    add-float/2addr v4, v0

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_12f

    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->tgt:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDrones;->radiusOf(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v0

    :goto_115
    add-float/2addr v0, v4

    .line 602
    cmpg-float v0, v6, v0

    if-lez v0, :cond_120

    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-lez v0, :cond_12

    :cond_120
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDrones;->blow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;)V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->regrowMs()J

    move-result-wide v2

    invoke-static {p0, p1, v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->grow(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/mod/ModDrones$Slot;JF)V

    goto/16 :goto_12

    .line 593
    :cond_12c
    const/high16 v0, 0x43d20000    # 420.0f

    goto :goto_bc

    .line 601
    :cond_12f
    const/4 v0, 0x0

    goto :goto_115

    .line 606
    :pswitch_131
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    .line 607
    iget-wide v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_12

    const/4 v0, 0x0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hpMax:F

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->hp:F

    const/4 v0, 0x0

    iput-boolean v0, p1, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->down:Z

    goto/16 :goto_12

    .line 570
    :pswitch_data_14a
    .packed-switch 0x0
        :pswitch_13
        :pswitch_3a
        :pswitch_f
        :pswitch_f
        :pswitch_131
    .end packed-switch
.end method

.method static wingAway(Lfr/testudo/spacecorsair/business/Element;Z)Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1211
    if-eqz p1, :cond_21

    move v3, v2

    .line 1212
    :goto_5
    if-nez p0, :cond_3c

    .line 1213
    :try_start_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->guestActive()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->remoteSlots()[I

    move-result-object v0

    .line 1214
    :goto_11
    if-eqz v0, :cond_35

    .line 1215
    const/4 v4, 0x1

    aget v4, v0, v4

    const/4 v5, 0x5

    if-lt v4, v5, :cond_20

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x2

    array-length v5, v0

    if-lt v4, v5, :cond_25

    .line 1224
    :cond_20
    :goto_20
    return v2

    :cond_21
    move v3, v1

    .line 1211
    goto :goto_5

    .line 1213
    :cond_23
    const/4 v0, 0x0

    goto :goto_11

    .line 1216
    :cond_25
    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x2

    aget v0, v0, v3

    .line 1217
    if-eqz v0, :cond_33

    const/4 v3, 0x3

    if-eq v0, v3, :cond_33

    move v0, v1

    :goto_31
    move v2, v0

    goto :goto_20

    :cond_33
    move v0, v2

    goto :goto_31

    .line 1219
    :cond_35
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->P:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->away(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;I)Z

    move-result v2

    goto :goto_20

    .line 1221
    :cond_3c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDrones;->ENEMY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

    .line 1222
    if-eqz v0, :cond_4e

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDrones;->away(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;I)Z
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_49} :catch_50

    move-result v0

    if-eqz v0, :cond_4e

    :goto_4c
    move v2, v1

    goto :goto_20

    :cond_4e
    move v1, v2

    goto :goto_4c

    .line 1223
    :catch_50
    move-exception v0

    goto :goto_20
.end method

.method private static wingTarget(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;)Lfr/testudo/spacecorsair/business/Element;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 453
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->hostile:Z

    if-eqz v1, :cond_6

    .line 457
    :cond_5
    :goto_5
    return-object v0

    .line 454
    :cond_6
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engaged:Lfr/testudo/spacecorsair/business/Element;

    .line 455
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->clock:J

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->engagedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_5

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModDrones;->onScreen(Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 456
    iget-object v2, v1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;->owner:Lfr/testudo/spacecorsair/business/Element;

    iget-object v3, v3, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModDrones;->verdantRange()F

    move-result v3

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_5

    move-object v0, v1

    .line 457
    goto :goto_5
.end method
