.class public final Lfr/testudo/spacecorsair/mod/ModIronclad;
.super Ljava/lang/Object;
.source "ModIronclad.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;,
        Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;
    }
.end annotation


# static fields
.field static final ARMOUR:F = 1.5f

.field static final BANDS:I = 0x8

.field static final BROOD_CUT:F = 0.75f

.field static final DRONE_HIT:F = 0.34f

.field static final ENEMY_ARMOUR:F = 0.75f

.field static final ENEMY_BANDS:I = 0x4

.field static final FACTION:Ljava/lang/String; = "ironclad"

.field static final GUN_MS:J = 0x3e8L

.field static final GUN_SHARE:F = 0.05f

.field static final LV_LO:F = 0.5f

.field static final LV_TOP:I = 0x28

.field static final MAXG:I = 0x8

.field static final MISSILE_MS:J = 0x5dcL

.field private static final NPC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;",
            ">;"
        }
    .end annotation
.end field

.field static final P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

.field static final RANGE:F = 900.0f

.field static final REPAIR_CAP:I = 0x7530

.field static final REPAIR_L:I = 0x7530

.field static final REPAIR_M:I = 0x4e20

.field static final REPAIR_S:I = 0x2710

.field static final SENTINEL:Ljava/lang/String; = "secret_ironclad"

.field static final SHOT_SPEED:F = 14.0f

.field static final SPEED:F = 0.35f

.field static final SPLIT:F = 0.75f

.field static volatile armourChanged:Z

.field private static bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

.field private static barA:I

.field private static barB:I

.field private static barFor:Ljava/lang/Object;

.field private static barText:Ljava/lang/String;

.field private static final chips:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/projectiles/Projectile;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field static clock:J

.field private static curKey:Ljava/lang/String;

.field private static dpsAt:J

.field private static dpsCache:F

.field private static final drones:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static errLogs:I

.field private static forceBase:F

.field private static forcePs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

.field private static forceSet:F

.field private static forceWant:F

.field static volatile foundryOk:Z

.field private static final gTmp:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final gTmp2:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static halfDone:Z

.field private static hitNext:J

.field private static final hostiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field static volatile hudBar:Z

.field private static lastHitAt:J

.field private static lastHitByPlayer:Lfr/testudo/spacecorsair/business/Element;

.field private static logNext:J

.field private static logs:I

.field private static missileNext:J

.field private static final missiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/business/projectiles/Missile;",
            ">;"
        }
    .end annotation
.end field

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

.field private static onAt:J

.field private static final own:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            ">;"
        }
    .end annotation
.end field

.field private static saveAt:J

.field private static savedFrac:F

.field private static volatile snap:Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

.field private static subTurretHit:Ljava/lang/reflect/Method;

.field private static subTurretLooked:Z

.field private static testNpc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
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
    .registers 9

    .prologue
    const-wide/high16 v2, -0x4000000000000000L    # -2.0

    const/4 v4, 0x0

    const/4 v8, 0x1

    const/4 v5, -0x1

    const/high16 v7, -0x40800000    # -1.0f

    .line 174
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    invoke-direct {v0, v8}, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;-><init>(Z)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 175
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    .line 182
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->own:Ljava/util/List;

    .line 197
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    const/4 v1, 0x0

    move v6, v4

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;-><init>(Lfr/testudo/spacecorsair/business/player/PlayerShip;JZIZ)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap:Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    .line 198
    sput-boolean v8, Lfr/testudo/spacecorsair/mod/ModIronclad;->foundryOk:Z

    .line 228
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcCache:Ljava/util/Map;

    .line 304
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 305
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 329
    sput v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->savedFrac:F

    .line 332
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->onAt:J

    .line 478
    sput v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    sput v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceSet:F

    sput v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceWant:F

    .line 493
    const-wide/16 v0, -0x2710

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->dpsAt:J

    .line 590
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->chips:Ljava/util/Map;

    .line 872
    sput-boolean v8, Lfr/testudo/spacecorsair/mod/ModIronclad;->hudBar:Z

    .line 876
    sput v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->barA:I

    sput v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->barB:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static abilityDroneHit(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 720
    :try_start_1
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretLooked:Z

    if-nez v0, :cond_2b

    .line 721
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretLooked:Z

    .line 722
    const-string v0, "fr.testudo.spacecorsair.mod.ModDrones"

    const/4 v2, 0x0

    const-class v3, Lfr/testudo/spacecorsair/mod/ModIronclad;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v0, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 723
    const-string v2, "subTurretHit"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Lfr/testudo/spacecorsair/business/Element;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretHit:Ljava/lang/reflect/Method;

    .line 724
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretHit:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 726
    :cond_2b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretHit:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3f

    const-string v0, "Drone"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 730
    :cond_3f
    :goto_3f
    return v1

    .line 727
    :cond_40
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->subTurretHit:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 728
    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_59

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_56} :catch_5b

    move-result v0

    :goto_57
    move v1, v0

    goto :goto_3f

    :cond_59
    move v0, v1

    goto :goto_57

    .line 729
    :catch_5b
    move-exception v0

    goto :goto_3f
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .prologue
    .line 51
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairNow()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static aimIdle(Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;J)V
    .registers 10

    .prologue
    .line 624
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x8

    if-ge v0, v1, :cond_19

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    aget-wide v2, v1, v0

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_16

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    aget-wide v2, v1, v0

    sub-long/2addr v2, p1

    aput-wide v2, v1, v0

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 625
    :cond_19
    return-void
.end method

.method private static alive(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 534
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

.method private static angTo(FFFF)F
    .registers 8

    .prologue
    .line 681
    sub-float v0, p3, p1

    float-to-double v0, v0

    sub-float v2, p2, p0

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    add-float/2addr v0, v1

    return v0
.end method

.method static armour()F
    .registers 4

    .prologue
    .line 68
    const-string v0, "ironclad.armour"

    const/high16 v1, 0x3fc00000    # 1.5f

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static band(FI)I
    .registers 6

    .prologue
    .line 136
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v2

    sub-float/2addr v1, v2

    int-to-float v2, p1

    mul-float/2addr v1, v2

    const v2, 0x38d1b717    # 1.0E-4f

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static brood(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 549
    :try_start_1
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isAlly(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_d
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBrood(Lfr/testudo/spacecorsair/business/Element;)Z
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_15

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    const/4 v0, 0x1

    .line 551
    :cond_14
    :goto_14
    return v0

    .line 550
    :catch_15
    move-exception v1

    goto :goto_14
.end method

.method static broodCut()F
    .registers 4

    .prologue
    .line 74
    const-string v0, "ironclad.brood_cut"

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static chip(FFJ)F
    .registers 8

    .prologue
    .line 131
    const/4 v0, 0x0

    mul-float v1, p0, p1

    long-to-float v2, p2

    mul-float/2addr v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static clamp01(F)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 150
    cmpg-float v2, p0, v0

    if-gez v2, :cond_9

    move p0, v0

    :cond_8
    :goto_8
    return p0

    :cond_9
    cmpl-float v0, p0, v1

    if-lez v0, :cond_8

    move p0, v1

    goto :goto_8
.end method

.method private static classNow(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 2

    .prologue
    .line 395
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->cls:I

    return v0
.end method

.method public static damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 10

    .prologue
    const/4 v4, 0x0

    .line 274
    if-eqz p0, :cond_f

    cmpg-float v1, p1, v4

    if-lez v1, :cond_f

    :try_start_7
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    if-nez v1, :cond_f

    instance-of v1, p0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v1, :cond_10

    .line 300
    :cond_f
    :goto_f
    return p1

    .line 277
    :cond_10
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v1, :cond_76

    .line 278
    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v1, v0

    .line 279
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v2, v2, v4

    if-lez v2, :cond_f

    .line 280
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 281
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armour()F

    move-result v3

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v3

    .line 288
    :goto_2d
    cmpg-float v3, v1, v4

    if-lez v3, :cond_f

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    cmpg-float v3, v3, v4

    if-lez v3, :cond_f

    .line 289
    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    mul-float/2addr v3, v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->splitShare()F

    move-result v4

    invoke-static {p1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModIronclad;->split(FFF)[F

    move-result-object v3

    .line 290
    const/4 v4, 0x1

    aget v4, v3, v4

    div-float v1, v4, v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v1

    iput v1, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    .line 291
    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    iget-boolean v1, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    if-eqz v1, :cond_8e

    const/16 v1, 0x8

    :goto_55
    invoke-static {v4, v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->band(FI)I

    move-result v1

    .line 292
    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    if-le v1, v4, :cond_6b

    .line 293
    iget-object v4, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v5, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    sub-int v5, v1, v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    .line 294
    iput v1, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    .line 295
    invoke-static {p0, v2, p2, p3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->hitSpot(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 297
    :cond_6b
    iget-boolean v1, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    if-eqz v1, :cond_72

    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourChanged:Z

    .line 298
    :cond_72
    const/4 v1, 0x0

    aget p1, v3, v1

    goto :goto_f

    .line 283
    :cond_76
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_f

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v1, v1, v4

    if-lez v1, :cond_f

    .line 284
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->npc(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    move-result-object v2

    .line 285
    if-eqz v2, :cond_f

    .line 286
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->enemyArmour()F

    move-result v1

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_8c} :catch_90

    mul-float/2addr v1, v3

    goto :goto_2d

    .line 291
    :cond_8e
    const/4 v1, 0x4

    goto :goto_55

    .line 299
    :catch_90
    move-exception v1

    goto/16 :goto_f
.end method

.method static died(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 2

    .prologue
    .line 867
    if-eqz p0, :cond_10

    :try_start_2
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-nez v0, :cond_10

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcCache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_11

    .line 869
    :cond_10
    :goto_10
    return-void

    .line 868
    :catch_11
    move-exception v0

    goto :goto_10
.end method

.method private static down(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/projectiles/Missile;)V
    .registers 22

    .prologue
    .line 685
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p5

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v0, p3

    move/from16 v1, p4

    invoke-static {v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModIronclad;->angTo(FFFF)F

    move-result v3

    aput v3, v2, p2

    .line 686
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tx:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v3, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->ty:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v3, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tracer:[J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    aput-wide v4, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    aput-wide v4, v2, p2

    .line 687
    const/4 v2, 0x0

    move-object/from16 v0, p5

    iput v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->radiusDamage:F

    .line 688
    const/4 v2, 0x0

    move-object/from16 v0, p5

    iput v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->damage:F

    .line 689
    const-wide/16 v2, 0x0

    move-object/from16 v0, p5

    iput-wide v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->lifeTimeInMilli:J

    .line 690
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->downs:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->downs:I

    .line 691
    const-string v2, "fx_core"

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p5

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x435c0000    # 220.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x430c0000    # 140.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f400000    # 0.75f

    const v12, 0x3eb33333    # 0.35f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x1

    const/4 v15, 0x1

    invoke-static/range {v2 .. v15}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 692
    const-string v2, "fx_sparks_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    move-object/from16 v0, p5

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p5

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x42b40000    # 90.0f

    const-wide/16 v8, 0x168

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ee66666    # 0.45f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 693
    const-string v3, "wpn_auto"

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_100

    const v2, 0x3eb33333    # 0.35f

    :goto_ac
    const/high16 v4, 0x3fc00000    # 1.5f

    const-wide/16 v6, 0x78

    invoke-static {v3, v2, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 694
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->downs:I

    const/16 v3, 0x14

    if-gt v2, v3, :cond_ff

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    if-eqz v2, :cond_104

    const-string v2, "player"

    :goto_c8
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " shot down "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p5 .. p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 695
    :cond_ff
    return-void

    .line 693
    :cond_100
    const v2, 0x3e6147ae    # 0.22f

    goto :goto_ac

    .line 694
    :cond_104
    const-string v2, "npc"

    goto :goto_c8
.end method

.method private static draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 26

    .prologue
    .line 763
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v20

    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v21

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 764
    const/4 v4, 0x0

    cmpg-float v4, v5, v4

    if-gtz v4, :cond_12

    .line 784
    :cond_11
    return-void

    .line 765
    :cond_12
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v4

    :goto_1b
    if-lez v4, :cond_2b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move/from16 v3, v21

    invoke-static {v0, v1, v2, v3, v5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->shed(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;FFF)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_1b

    .line 766
    :cond_2b
    const/16 v4, 0x8

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v22

    .line 767
    if-lez v22, :cond_11

    .line 768
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunTex()Ljava/lang/String;

    move-result-object v4

    .line 769
    const/high16 v6, 0x41600000    # 14.0f

    const/high16 v7, 0x42280000    # 42.0f

    const v8, 0x3d99999a    # 0.075f

    mul-float/2addr v5, v8

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 770
    const/4 v5, 0x0

    move/from16 v19, v5

    :goto_4e
    move/from16 v0, v19

    move/from16 v1, v22

    if-ge v0, v1, :cond_11

    .line 771
    move/from16 v0, v19

    move/from16 v1, v22

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->slot(II)[F

    move-result-object v5

    .line 772
    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v9, 0x0

    aget v9, v5, v9

    mul-float v9, v9, v20

    const/4 v10, 0x1

    aget v5, v5, v10

    mul-float v5, v5, v21

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v6, v8, v9, v5, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 773
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 774
    move-object/from16 v0, p1

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    aget v8, v8, v19

    invoke-static {v8}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_96

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    move-object/from16 v0, p1

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    aget-wide v10, v10, v19

    sub-long/2addr v8, v10

    const-wide/16 v10, 0xbb8

    cmp-long v8, v8, v10

    if-lez v8, :cond_144

    :cond_96
    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    .line 775
    :goto_9a
    const v10, 0x3f59999a    # 0.85f

    const v11, 0x3f51eb85    # 0.82f

    const v12, 0x3f47ae14    # 0.78f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    move v8, v7

    invoke-static/range {v4 .. v14}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 776
    const/4 v8, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    sget-wide v12, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    move-object/from16 v0, p1

    iget-object v11, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    aget-wide v14, v11, v19

    sub-long/2addr v12, v14

    long-to-float v11, v12

    const/high16 v12, 0x42dc0000    # 110.0f

    div-float/2addr v11, v12

    sub-float/2addr v10, v11

    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 777
    const/4 v8, 0x0

    cmpl-float v8, v17, v8

    if-lez v8, :cond_fd

    .line 778
    sget-object v8, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v10, 0x0

    neg-float v11, v7

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v12

    invoke-virtual {v8, v10, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v8

    float-to-double v10, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    invoke-virtual {v8, v10, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 779
    const-string v8, "fx_core"

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v9, v9, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v9, v5

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v10, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v10, v6

    const v11, 0x3f4ccccd    # 0.8f

    mul-float/2addr v11, v7

    mul-float v11, v11, v17

    const v12, 0x3f4ccccd    # 0.8f

    mul-float/2addr v12, v7

    mul-float v12, v12, v17

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f400000    # 0.75f

    const v16, 0x3eb33333    # 0.35f

    const/16 v18, 0x1

    invoke-static/range {v8 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 781
    :cond_fd
    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    sget-wide v10, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    move-object/from16 v0, p1

    iget-object v12, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tracer:[J

    aget-wide v12, v12, v19

    sub-long/2addr v10, v12

    long-to-float v10, v10

    const/high16 v11, 0x42b40000    # 90.0f

    div-float/2addr v10, v11

    sub-float/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 782
    const/4 v8, 0x0

    cmpl-float v8, v9, v8

    if-lez v8, :cond_13e

    const-string v8, "fx_beam"

    move-object/from16 v0, p1

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tx:[F

    aget v11, v10, v19

    move-object/from16 v0, p1

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->ty:[F

    aget v12, v10, v19

    const v10, 0x3e3851ec    # 0.18f

    mul-float v13, v7, v10

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f4ccccd    # 0.8f

    const v16, 0x3ee66666    # 0.45f

    const v10, 0x3f4ccccd    # 0.8f

    mul-float v17, v10, v9

    const/16 v18, 0x1

    move v9, v5

    move v10, v6

    invoke-static/range {v8 .. v18}, Lfr/testudo/spacecorsair/mod/ModFx;->strip(Ljava/lang/String;FFFFFFFFFZ)V

    .line 770
    :cond_13e
    add-int/lit8 v5, v19, 0x1

    move/from16 v19, v5

    goto/16 :goto_4e

    .line 774
    :cond_144
    move-object/from16 v0, p1

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    aget v9, v8, v19

    goto/16 :goto_9a
.end method

.method private static drone(Lfr/testudo/spacecorsair/business/Element;ZF)Lfr/testudo/spacecorsair/business/Element;
    .registers 9

    .prologue
    .line 644
    const/4 v3, 0x0

    .line 646
    const/4 v0, 0x0

    move v4, v0

    move v2, p2

    :goto_4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_4f

    .line 647
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 648
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_21

    move v1, v2

    move-object v0, v3

    .line 646
    :cond_1c
    :goto_1c
    add-int/lit8 v4, v4, 0x1

    move v2, v1

    move-object v3, v0

    goto :goto_4

    .line 649
    :cond_21
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    .line 650
    if-ne p1, v1, :cond_2a

    move v1, v2

    move-object v0, v3

    goto :goto_1c

    .line 651
    :cond_2a
    if-eqz p1, :cond_40

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    move-object v1, v0

    check-cast v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-object v1, v1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_40

    move v1, v2

    move-object v0, v3

    goto :goto_1c

    .line 652
    :cond_40
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    .line 653
    cmpg-float v5, v1, v2

    if-ltz v5, :cond_1c

    move v1, v2

    move-object v0, v3

    goto :goto_1c

    .line 655
    :cond_4f
    return-object v3
.end method

.method static droneHit(FZFF)F
    .registers 6

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 126
    mul-float v1, p0, p2

    if-eqz p1, :cond_7

    sub-float/2addr v0, p3

    :cond_7
    mul-float/2addr v0, v1

    return v0
.end method

.method static droneHitShare()F
    .registers 4

    .prologue
    .line 73
    const-string v0, "ironclad.drone_hit"

    const v1, 0x3eae147b    # 0.34f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static enemyArmour()F
    .registers 4

    .prologue
    .line 69
    const-string v0, "ironclad.enemy_armour"

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static enemyTarget(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;F)Lfr/testudo/spacecorsair/business/Element;
    .registers 5

    .prologue
    .line 673
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 674
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    cmpg-float v1, v1, p1

    if-gez v1, :cond_1b

    .line 677
    :cond_1a
    :goto_1a
    return-object v0

    .line 675
    :cond_1b
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 676
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v1, :cond_35

    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v1

    cmpg-float v1, v1, p1

    if-ltz v1, :cond_1a

    .line 677
    :cond_35
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method private static engaged(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Z
    .registers 3

    .prologue
    .line 573
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 574
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    const v1, 0x451c4000    # 2500.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1f

    const/4 v0, 0x1

    :goto_1e
    return v0

    :cond_1f
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method private static fracNow()F
    .registers 2

    .prologue
    .line 405
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->keyNow()Ljava/lang/String;

    move-result-object v0

    .line 406
    if-eqz v0, :cond_13

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    :goto_12
    return v0

    :cond_13
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->load(Ljava/lang/String;)F

    move-result v0

    goto :goto_12
.end method

.method static gunCount(IZ)I
    .registers 5

    .prologue
    const/4 v1, 0x6

    const/4 v0, 0x4

    .line 99
    if-nez p1, :cond_9

    if-eq p0, v1, :cond_9

    const/4 v2, 0x5

    if-ne p0, v2, :cond_c

    :cond_9
    const/16 v0, 0x8

    .line 101
    :cond_b
    :goto_b
    return v0

    .line 100
    :cond_c
    if-eq p0, v0, :cond_11

    const/4 v2, 0x3

    if-ne p0, v2, :cond_b

    :cond_11
    move v0, v1

    goto :goto_b
.end method

.method static gunMs()J
    .registers 5

    .prologue
    .line 77
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "ironclad.gun_s"

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method static gunShare()F
    .registers 4

    .prologue
    .line 72
    const-string v0, "ironclad.gun_share"

    const v1, 0x3d4ccccd    # 0.05f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static gunTex()Ljava/lang/String;
    .registers 2

    .prologue
    .line 757
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->familyTurretName(II)Ljava/lang/String;

    move-result-object v0

    .line 758
    if-eqz v0, :cond_9

    :goto_8
    return-object v0

    :cond_9
    const-string v0, "fx_core"

    goto :goto_8
.end method

.method private static guns(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;JZF)V
    .registers 22

    .prologue
    .line 602
    const/16 v2, 0x8

    move-object/from16 v0, p1

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 603
    if-gtz v11, :cond_d

    .line 621
    :cond_c
    return-void

    .line 604
    :cond_d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->range()F

    move-result v12

    .line 605
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v3

    .line 606
    if-nez v3, :cond_3b

    const/high16 v2, 0x43480000    # 200.0f

    move v10, v2

    :goto_1a
    if-nez v3, :cond_41

    const/high16 v2, 0x43480000    # 200.0f

    move v9, v2

    .line 607
    :goto_1f
    const/4 v4, 0x0

    :goto_20
    if-ge v4, v11, :cond_c

    .line 608
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    aget-wide v6, v2, v4

    sub-long v6, v6, p2

    aput-wide v6, v2, v4

    .line 609
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    aget-wide v2, v2, v4

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-lez v2, :cond_47

    .line 607
    :goto_38
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 606
    :cond_3b
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    move v10, v2

    goto :goto_1a

    :cond_41
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    move v9, v2

    goto :goto_1f

    .line 610
    :cond_47
    invoke-static {v4, v11}, Lfr/testudo/spacecorsair/mod/ModIronclad;->slot(II)[F

    move-result-object v2

    .line 611
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    const/4 v6, 0x0

    aget v6, v2, v6

    mul-float/2addr v6, v10

    const/4 v7, 0x1

    aget v2, v2, v7

    mul-float/2addr v2, v9

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v5, v6, v2, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 612
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 613
    move-object/from16 v0, p0

    move/from16 v1, p4

    invoke-static {v0, v1, v12}, Lfr/testudo/spacecorsair/mod/ModIronclad;->missile(Lfr/testudo/spacecorsair/business/Element;ZF)Lfr/testudo/spacecorsair/business/projectiles/Missile;

    move-result-object v7

    .line 614
    if-eqz v7, :cond_84

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModIronclad;->down(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/projectiles/Missile;)V

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->missileMs()J

    move-result-wide v6

    aput-wide v6, v2, v4

    goto :goto_38

    .line 615
    :cond_84
    move-object/from16 v0, p0

    move/from16 v1, p4

    invoke-static {v0, v1, v12}, Lfr/testudo/spacecorsair/mod/ModIronclad;->drone(Lfr/testudo/spacecorsair/business/Element;ZF)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v7

    .line 616
    if-eqz v7, :cond_a0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModIronclad;->hitDrone(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/Element;)V

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunMs()J

    move-result-wide v6

    aput-wide v6, v2, v4

    goto :goto_38

    .line 617
    :cond_a0
    if-eqz p4, :cond_d0

    move-object/from16 v0, p0

    invoke-static {v0, v12}, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostile(Lfr/testudo/spacecorsair/business/Element;F)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v7

    .line 618
    :goto_a8
    if-eqz v7, :cond_d9

    const/4 v2, 0x0

    cmpl-float v2, p5, v2

    if-lez v2, :cond_d9

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunShare()F

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunMs()J

    move-result-wide v14

    move/from16 v0, p5

    invoke-static {v0, v2, v14, v15}, Lfr/testudo/spacecorsair/mod/ModIronclad;->chip(FFJ)F

    move-result v8

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v8}, Lfr/testudo/spacecorsair/mod/ModIronclad;->shoot(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/Element;F)V

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunMs()J

    move-result-wide v6

    aput-wide v6, v2, v4

    goto/16 :goto_38

    :cond_d0
    move-object/from16 v2, p0

    .line 617
    check-cast v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {v2, v12}, Lfr/testudo/spacecorsair/mod/ModIronclad;->enemyTarget(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;F)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v7

    goto :goto_a8

    .line 619
    :cond_d9
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    const-wide/16 v6, 0xc8

    aput-wide v6, v2, v4

    goto/16 :goto_38
.end method

.method private static hitDrone(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/Element;)V
    .registers 21

    .prologue
    .line 698
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p5

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v0, p3

    move/from16 v1, p4

    invoke-static {v0, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModIronclad;->angTo(FFFF)F

    move-result v3

    aput v3, v2, p2

    .line 699
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tx:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    aput v3, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->ty:[F

    move-object/from16 v0, p5

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    aput v3, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tracer:[J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    aput-wide v4, v2, p2

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    aput-wide v4, v2, p2

    .line 700
    move-object/from16 v0, p5

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static/range {p5 .. p5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->brood(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->droneHitShare()F

    move-result v4

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->broodCut()F

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->droneHit(FZFF)F

    move-result v3

    .line 701
    move-object/from16 v0, p5

    iget v14, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 702
    invoke-static/range {p5 .. p5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->abilityDroneHit(Lfr/testudo/spacecorsair/business/Element;)F

    move-result v2

    .line 703
    const/4 v4, 0x0

    cmpl-float v4, v2, v4

    if-lez v4, :cond_10e

    .line 704
    :goto_63
    const/4 v3, 0x0

    move-object/from16 v0, p5

    invoke-virtual {v0, v2, p0, v3}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 705
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->droneHits:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p1

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->droneHits:I

    .line 706
    const-string v2, "fx_sparks_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    move-object/from16 v0, p5

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p5

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x428c0000    # 70.0f

    const-wide/16 v8, 0x12c

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ee66666    # 0.45f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 707
    const-string v3, "wpn_auto"

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_104

    const v2, 0x3eb33333    # 0.35f

    :goto_9d
    const v4, 0x3fb33333    # 1.4f

    const-wide/16 v6, 0x78

    invoke-static {v3, v2, v4, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 708
    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->droneHits:I

    const/16 v3, 0x14

    if-gt v2, v3, :cond_103

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p1

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    if-eqz v2, :cond_108

    const-string v2, "player"

    :goto_ba
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " drone hit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p5

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p5

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p5 .. p5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->brood(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_10b

    const-string v2, " brood"

    :goto_f8
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 709
    :cond_103
    return-void

    .line 707
    :cond_104
    const v2, 0x3e6147ae    # 0.22f

    goto :goto_9d

    .line 708
    :cond_108
    const-string v2, "npc"

    goto :goto_ba

    :cond_10b
    const-string v2, ""

    goto :goto_f8

    :cond_10e
    move v2, v3

    goto/16 :goto_63
.end method

.method private static hitSpot(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 10

    .prologue
    const v5, 0x3f19999a    # 0.6f

    const/4 v4, 0x0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    .line 309
    if-eqz p3, :cond_29

    :try_start_8
    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v0, :cond_29

    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 310
    :goto_e
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 311
    if-eqz v0, :cond_16

    if-nez v1, :cond_32

    :cond_16
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    sub-double/2addr v0, v2

    double-to-float v0, v0

    mul-float/2addr v0, v5

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hu:F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    sub-double/2addr v0, v2

    double-to-float v0, v0

    mul-float/2addr v0, v5

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hv:F

    .line 320
    :cond_28
    :goto_28
    return-void

    .line 309
    :cond_29
    if-eqz p2, :cond_30

    if-eq p2, p0, :cond_30

    iget-object v0, p2, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_e

    :cond_30
    const/4 v0, 0x0

    goto :goto_e

    .line 312
    :cond_32
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimW(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModScars;->dimH(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    .line 313
    cmpg-float v3, v2, v4

    if-lez v3, :cond_28

    cmpg-float v3, v1, v4

    if-lez v3, :cond_28

    .line 314
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v5

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v0, v5

    invoke-virtual {v3, v4, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-virtual {v0, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 315
    const v0, -0x41333333    # -0.4f

    const v3, 0x3ecccccd    # 0.4f

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float v2, v4, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hu:F

    .line 316
    const v0, -0x41333333    # -0.4f

    const v2, 0x3ecccccd    # 0.4f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->gTmp:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v1, v3, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hv:F
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8d} :catch_8e

    goto :goto_28

    .line 317
    :catch_8e
    move-exception v0

    goto :goto_28
.end method

.method private static hostile(Lfr/testudo/spacecorsair/business/Element;F)Lfr/testudo/spacecorsair/business/Element;
    .registers 8

    .prologue
    .line 659
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitByPlayer:Lfr/testudo/spacecorsair/business/Element;

    .line 660
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xfa0

    cmp-long v0, v0, v4

    if-gez v0, :cond_2e

    iget-object v0, v3, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v0

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerMayShoot(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 669
    :cond_2d
    return-object v3

    .line 661
    :cond_2e
    const/4 v3, 0x0

    .line 663
    const/4 v0, 0x0

    move v4, v0

    move v1, p1

    :goto_32
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_2d

    .line 664
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 665
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerMayShoot(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_54

    move-object v0, v3

    .line 663
    :goto_4f
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v3, v0

    goto :goto_32

    .line 666
    :cond_54
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 667
    cmpg-float v5, v2, v1

    if-gez v5, :cond_62

    move v1, v2

    goto :goto_4f

    :cond_62
    move-object v0, v3

    goto :goto_4f
.end method

.method static hud(Ljavax/microedition/khronos/opengles/GL10;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 12

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    .line 881
    :try_start_2
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hudBar:Z

    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    if-nez v0, :cond_13

    .line 898
    :cond_12
    :goto_12
    return-void

    .line 882
    :cond_13
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    .line 883
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    if-eqz v1, :cond_1d

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->barFor:Ljava/lang/Object;

    if-eq v1, v0, :cond_4f

    .line 884
    :cond_1d
    new-instance v1, Lfr/testudo/spacecorsair/display/hud/InfoBar;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v5, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->height:F

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    const/high16 v5, 0x40a00000    # 5.0f

    sub-float/2addr v4, v5

    invoke-direct {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    iget v3, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->witdh:F

    float-to-int v3, v3

    const/4 v4, 0x6

    invoke-direct {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/display/hud/InfoBar;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;II)V

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    .line 885
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    const v2, 0x3f733333    # 0.95f

    const v3, 0x3f47ae14    # 0.78f

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3f5c28f6    # 0.86f

    invoke-virtual {v1, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/display/hud/InfoBar;->setValueColor(FFFF)V

    .line 886
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->barFor:Ljava/lang/Object;

    .line 888
    :cond_4f
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    const/high16 v2, 0x42c80000    # 100.0f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/display/hud/InfoBar;->setValue(F)V

    .line 889
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->bar:Lfr/testudo/spacecorsair/display/hud/InfoBar;

    invoke-virtual {v1, p0}, Lfr/testudo/spacecorsair/display/hud/InfoBar;->draw(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 890
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armour()F

    move-result v2

    mul-float/2addr v1, v2

    iget v2, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->armour()F

    move-result v2

    iget v3, p1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 891
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->barText:Ljava/lang/String;

    if-eqz v3, :cond_87

    sget v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->barA:I

    if-ne v1, v3, :cond_87

    sget v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->barB:I

    if-eq v2, v3, :cond_b4

    :cond_87
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ARMOUR"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->barText:Ljava/lang/String;

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->barA:I

    sput v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->barB:I

    .line 892
    :cond_b4
    iget-object v1, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v2, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->witdh:F

    div-float/2addr v2, v6

    add-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    add-float/2addr v1, v2

    float-to-int v2, v1

    .line 893
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->barText:Ljava/lang/String;

    sget v3, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenWidthY:I

    iget-object v4, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->centerPosition:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v0, v0, Lfr/testudo/spacecorsair/display/hud/InfoBar;->height:F

    div-float/2addr v0, v6

    sub-float v0, v4, v0

    const/high16 v4, 0x40a00000    # 5.0f

    sub-float/2addr v0, v4

    float-to-int v0, v0

    sub-int v0, v3, v0

    add-int/lit8 v3, v0, -0x7

    const v4, 0x3f733333    # 0.95f

    const v5, 0x3f47ae14    # 0.78f

    const v6, 0x3f4ccccd    # 0.8f

    const v7, 0x3f5c28f6    # 0.86f

    const/4 v8, 0x1

    sget-object v9, Lfr/testudo/spacecorsair/textengine/TextSize;->LITTLE:Lfr/testudo/spacecorsair/textengine/TextSize;

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lfr/testudo/spacecorsair/engine/GameRenderer;->drawText(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IIFFFFZLfr/testudo/spacecorsair/textengine/TextSize;)V
    :try_end_e8
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_e8} :catch_ea

    goto/16 :goto_12

    .line 895
    :catch_ea
    move-exception v0

    goto/16 :goto_12
.end method

.method private static keyNow()Ljava/lang/String;
    .registers 3

    .prologue
    .line 399
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 400
    if-nez v0, :cond_8

    const/4 v0, 0x0

    :goto_7
    return-object v0

    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v68_armour_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7
.end method

.method static levelFactor(I)F
    .registers 4

    .prologue
    const/high16 v2, 0x3f000000    # 0.5f

    .line 113
    add-int/lit8 v0, p0, -0x1

    int-to-float v0, v0

    const/high16 v1, 0x421c0000    # 39.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v0

    .line 114
    mul-float/2addr v0, v2

    add-float/2addr v0, v2

    return v0
.end method

.method private static lists(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 557
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->own:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 558
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v2, v3

    .line 559
    :goto_1e
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_a9

    .line 560
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 561
    if-eqz v0, :cond_30

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_34

    .line 559
    :cond_30
    :goto_30
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1e

    .line 562
    :cond_34
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    if-eqz v1, :cond_49

    move-object v1, v0

    check-cast v1, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->missileAlive(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z

    move-result v1

    if-eqz v1, :cond_30

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 563
    :cond_49
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v1, :cond_30

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/Element;->isParticule:Z

    if-nez v1, :cond_30

    instance-of v1, v0, Lfr/testudo/spacecorsair/business/world/Mine;

    if-nez v1, :cond_30

    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v5, 0x0

    cmpg-float v1, v1, v5

    if-lez v1, :cond_30

    if-eq v0, p0, :cond_30

    .line 564
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->isAlly(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_76

    :cond_6a
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_76

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBrood(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_7f

    :cond_76
    const/4 v1, 0x1

    .line 565
    :goto_77
    if-eqz v1, :cond_81

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_7f
    move v1, v3

    .line 564
    goto :goto_77

    .line 566
    :cond_81
    instance-of v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_96

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcIronclad(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_96

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->npc(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    move-result-object v1

    if-eqz v1, :cond_96

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->own:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 567
    :cond_96
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_30

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->standing(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    const/4 v5, -0x1

    if-ne v1, v5, :cond_30

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 569
    :cond_a9
    return-void
.end method

.method private static load(Ljava/lang/String;)F
    .registers 3

    .prologue
    .line 335
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 336
    if-eqz v0, :cond_8

    if-nez p0, :cond_b

    :cond_8
    const/high16 v0, 0x3f800000    # 1.0f

    .line 337
    :goto_a
    return v0

    :cond_b
    const/16 v1, 0x3e8

    invoke-static {v0, p0, v1}, Lfr/testudo/spacecorsair/mod/ModQol;->saved(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v0

    goto :goto_a
.end method

.method private static log(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1026
    sget v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->logs:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->logs:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_22

    const-string v0, "CorsairMod"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ironclad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    :cond_22
    return-void
.end method

.method private static logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const/4 v4, 0x0

    .line 998
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 999
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->logNext:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_c

    .line 1023
    :cond_b
    :goto_b
    return-void

    .line 1000
    :cond_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->tv()Ljava/lang/String;

    move-result-object v2

    .line 1001
    if-eqz v2, :cond_b

    const-string v3, "log"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1002
    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->logNext:J

    .line 1003
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-result-object v0

    .line 1004
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ironclad p on="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->on:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cls="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->cls:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " armour="

    .line 1005
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% hull="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    move-result-object v0

    const-string v1, " force="

    .line 1006
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxPouseeForce:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " base="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " guns="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " shots="

    .line 1007
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " downs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->downs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " droneHits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->droneHits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " price="

    .line 1008
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairPrice()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " missiles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " drones="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->drones:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hostiles="

    .line 1009
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->hostiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1010
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iput v4, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    .line 1011
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    monitor-enter v3

    .line 1012
    :try_start_10a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_114
    :goto_114
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ae

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1013
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 1014
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 1015
    if-eqz v0, :cond_114

    iget-boolean v5, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v5, :cond_114

    .line 1016
    const-string v5, " | npc "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " armour="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "% life="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 1017
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " guns="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " shots="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " downs="

    .line 1018
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->downs:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " droneHits="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->droneHits:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1019
    const/4 v0, 0x0

    iput v0, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    goto/16 :goto_114

    .line 1021
    :catchall_1ab
    move-exception v0

    monitor-exit v3
    :try_end_1ad
    .catchall {:try_start_10a .. :try_end_1ad} :catchall_1ab

    throw v0

    :cond_1ae
    :try_start_1ae
    monitor-exit v3
    :try_end_1af
    .catchall {:try_start_1ae .. :try_end_1af} :catchall_1ab

    .line 1022
    const-string v0, "CorsairMod"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b
.end method

.method private static missile(Lfr/testudo/spacecorsair/business/Element;ZF)Lfr/testudo/spacecorsair/business/projectiles/Missile;
    .registers 9

    .prologue
    .line 629
    const/4 v3, 0x0

    .line 631
    const/4 v0, 0x0

    move v4, v0

    move v1, p2

    :goto_4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_5c

    .line 632
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missiles:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;

    .line 633
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->missileAlive(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z

    move-result v2

    if-eqz v2, :cond_5d

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_5d

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-ne v2, p0, :cond_28

    move-object v0, v3

    .line 631
    :goto_23
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v3, v0

    goto :goto_4

    .line 634
    :cond_28
    if-eqz p1, :cond_34

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_3e

    move-object v0, v3

    goto :goto_23

    :cond_34
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_3e

    move-object v0, v3

    goto :goto_23

    .line 635
    :cond_3e
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 636
    if-eqz v2, :cond_4e

    if-eq v2, p0, :cond_4e

    if-eqz p1, :cond_5d

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_4e

    move-object v0, v3

    goto :goto_23

    .line 637
    :cond_4e
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 638
    cmpg-float v5, v2, v1

    if-gez v5, :cond_5d

    move v1, v2

    goto :goto_23

    .line 640
    :cond_5c
    return-object v3

    :cond_5d
    move-object v0, v3

    goto :goto_23
.end method

.method private static missileAlive(Lfr/testudo/spacecorsair/business/projectiles/Missile;)Z
    .registers 5

    .prologue
    .line 538
    if-eqz p0, :cond_10

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->removed:Z

    if-nez v0, :cond_10

    iget-wide v0, p0, Lfr/testudo/spacecorsair/business/projectiles/Missile;->lifeTimeInMilli:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static missileMs()J
    .registers 5

    .prologue
    .line 76
    const/high16 v0, 0x447a0000    # 1000.0f

    const-string v1, "ironclad.missile_s"

    const/high16 v2, 0x3fc00000    # 1.5f

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method private static npc(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;
    .registers 8

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 251
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcIronclad(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_b

    const/4 v1, 0x0

    .line 263
    :cond_a
    :goto_a
    return-object v1

    .line 252
    :cond_b
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 253
    if-nez v1, :cond_35

    .line 254
    new-instance v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    invoke-direct {v3, v5}, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;-><init>(Z)V

    .line 255
    const/4 v2, -0x1

    .line 256
    :try_start_1b
    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v1, v0

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_22} :catch_32

    move-result v1

    .line 257
    :goto_23
    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->cls:I

    .line 258
    invoke-static {v1, v5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunCount(IZ)I

    move-result v1

    iput v1, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    .line 259
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v3

    .line 260
    goto :goto_a

    .line 256
    :catch_32
    move-exception v1

    move v1, v2

    goto :goto_23

    .line 260
    :cond_35
    iget v2, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    cmpg-float v2, v2, v6

    if-gez v2, :cond_a

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    iget v3, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v4, 0x3f7fbe77    # 0.999f

    mul-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_a

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_a

    .line 261
    iput v6, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    iput v5, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    iget-object v2, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_a
.end method

.method static npcIronclad(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 13

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 232
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v0, :cond_12

    :cond_10
    move v0, v2

    .line 247
    :goto_11
    return v0

    .line 233
    :cond_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 234
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcCache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 235
    if-eqz v0, :cond_34

    aget-wide v8, v0, v1

    sub-long v8, v6, v8

    const-wide/16 v10, 0xbb8

    cmp-long v3, v8, v10

    if-gez v3, :cond_34

    aget-wide v6, v0, v2

    cmp-long v0, v6, v4

    if-eqz v0, :cond_32

    move v0, v1

    goto :goto_11

    :cond_32
    move v0, v2

    goto :goto_11

    .line 238
    :cond_34
    :try_start_34
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_5e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_5e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-nez v0, :cond_5e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->isPoliceTitan(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    .line 239
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBrood(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_7f

    :cond_5e
    move v0, v2

    .line 242
    :goto_5f
    if-nez v0, :cond_6e

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    if-eqz v3, :cond_6e

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v3, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_6a} :catch_a1

    move-result v3

    if-eqz v3, :cond_6e

    move v0, v1

    .line 246
    :cond_6e
    :goto_6e
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcCache:Ljava/util/Map;

    const/4 v8, 0x2

    new-array v8, v8, [J

    if-eqz v0, :cond_77

    const-wide/16 v4, 0x1

    :cond_77
    aput-wide v4, v8, v2

    aput-wide v6, v8, v1

    invoke-interface {v3, p0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 240
    :cond_7f
    :try_start_7f
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSector;->sectorPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_96

    :cond_8b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->policeFactionOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_94

    move v0, v1

    goto :goto_5f

    :cond_94
    move v0, v2

    goto :goto_5f

    .line 241
    :cond_96
    const-string v0, "ironclad"

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionOf(Lfr/testudo/spacecorsair/business/Element;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_9f} :catch_a1

    move-result v0

    goto :goto_5f

    .line 243
    :catch_a1
    move-exception v0

    move v0, v2

    .line 244
    goto :goto_6e
.end method

.method static over(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 3

    .prologue
    .line 845
    if-eqz p1, :cond_14

    :try_start_2
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_14

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_15

    .line 850
    :cond_14
    :goto_14
    return-void

    .line 846
    :cond_15
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    invoke-static {p0, v0, p1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;Lfr/testudo/spacecorsair/display/Drawable;)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1a} :catch_1b

    goto :goto_14

    .line 847
    :catch_1b
    move-exception v0

    goto :goto_14
.end method

.method static overEnemy(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    .line 855
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 856
    if-eqz v0, :cond_14

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_14

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcIronclad(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 862
    :cond_14
    :goto_14
    return-void

    .line 857
    :cond_15
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 858
    if-eqz v1, :cond_14

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->draw(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;Lfr/testudo/spacecorsair/display/Drawable;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e} :catch_1f

    goto :goto_14

    .line 859
    :catch_1f
    move-exception v0

    goto :goto_14
.end method

.method public static playerDestroyed(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 2

    .prologue
    .line 373
    if-eqz p0, :cond_b

    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerDied()V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_b} :catch_c

    .line 377
    :cond_b
    :goto_b
    return-void

    .line 374
    :catch_c
    move-exception v0

    goto :goto_b
.end method

.method static playerDied()V
    .registers 5

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    .line 384
    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    if-eqz v0, :cond_11

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->onAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    .line 391
    :cond_11
    :goto_11
    return-void

    .line 385
    :cond_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    cmpg-float v0, v0, v4

    if-gez v0, :cond_34

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "death: armour restored from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 386
    :cond_34
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 387
    const/4 v0, 0x1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->save(Z)Z
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_4b} :catch_4c

    goto :goto_11

    .line 388
    :catch_4c
    move-exception v0

    goto :goto_11
.end method

.method static playerHit(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 8

    .prologue
    .line 583
    if-eqz p1, :cond_29

    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->chips:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 584
    :goto_a
    if-eqz v0, :cond_2b

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long v0, v2, v0

    const-wide/16 v2, 0xfa

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->range()F

    move-result v4

    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v4, v5

    const v5, 0x3fb33333    # 1.4f

    div-float/2addr v4, v5

    float-to-long v4, v4

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gtz v0, :cond_2b

    .line 587
    :cond_28
    :goto_28
    return-void

    .line 583
    :cond_29
    const/4 v0, 0x0

    goto :goto_a

    .line 585
    :cond_2b
    if-eqz p1, :cond_28

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_28

    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_28

    if-eqz p0, :cond_28

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_28

    sput-object p0, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitByPlayer:Lfr/testudo/spacecorsair/business/Element;

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitAt:J
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_43} :catch_44

    goto :goto_28

    .line 586
    :catch_44
    move-exception v0

    goto :goto_28
.end method

.method private static playerMayShoot(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 9

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 594
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v0, :cond_7

    .line 598
    :cond_6
    :goto_6
    return v2

    :cond_7
    move-object v0, p0

    .line 595
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 596
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSector;->sectorPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    :cond_1c
    move v3, v2

    .line 597
    :goto_1d
    if-eqz v3, :cond_6

    .line 598
    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerSide(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_36

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitByPlayer:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v0, :cond_3b

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->lastHitAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xfa0

    cmp-long v0, v4, v6

    if-gez v0, :cond_3b

    :cond_36
    move v0, v2

    :goto_37
    move v2, v0

    goto :goto_6

    :cond_39
    move v3, v1

    .line 596
    goto :goto_1d

    :cond_3b
    move v0, v1

    .line 598
    goto :goto_37
.end method

.method static playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z
    .registers 2

    .prologue
    .line 202
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-result-object v0

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->on:Z

    return v0
.end method

.method private static playerSide(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 543
    if-eqz p0, :cond_e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static price(FIII)I
    .registers 8

    .prologue
    .line 119
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v1

    sub-float/2addr v0, v1

    .line 120
    const v1, 0x3a03126f    # 5.0E-4f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_10

    const/4 v0, 0x0

    .line 121
    :goto_f
    return v0

    :cond_10
    const/4 v1, 0x1

    int-to-float v2, p1

    mul-float/2addr v0, v2

    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->levelFactor(I)F

    move-result v2

    mul-float/2addr v0, v2

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_f
.end method

.method static range()F
    .registers 4

    .prologue
    .line 75
    const-string v0, "ironclad.range"

    const/high16 v1, 0x44610000    # 900.0f

    const/high16 v2, 0x42c80000    # 100.0f

    const v3, 0x459c4000    # 5000.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static repairAsk(Landroid/app/Activity;)V
    .registers 7

    .prologue
    .line 432
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairPrice()I

    move-result v0

    .line 433
    if-gez v0, :cond_7

    .line 453
    :goto_6
    return-void

    .line 434
    :cond_7
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->fracNow()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 435
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Repair armour?"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Armour at {0}%. Refit the missing plates for {1} credits?"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 436
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    const/4 v1, 0x1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFaction;->credits(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v1

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Repair"

    .line 437
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModIronclad$1;

    invoke-direct {v2, p0}, Lfr/testudo/spacecorsair/mod/ModIronclad$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Not now"

    .line 449
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_59} :catch_5a

    goto :goto_6

    .line 450
    :catch_5a
    move-exception v0

    goto :goto_6
.end method

.method static repairBase(IZIII)I
    .registers 6

    .prologue
    .line 106
    if-nez p1, :cond_8

    const/4 v0, 0x6

    if-eq p0, v0, :cond_8

    const/4 v0, 0x5

    if-ne p0, v0, :cond_a

    :cond_8
    move p2, p4

    .line 108
    :cond_9
    :goto_9
    return p2

    .line 107
    :cond_a
    const/4 v0, 0x4

    if-eq p0, v0, :cond_10

    const/4 v0, 0x3

    if-ne p0, v0, :cond_9

    :cond_10
    move p2, p3

    goto :goto_9
.end method

.method static repairCap()I
    .registers 4

    .prologue
    .line 81
    const-string v0, "ironclad.repair_cap"

    const/16 v1, 0x7530

    const/4 v2, 0x0

    const v3, 0xf4240

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    return v0
.end method

.method static repairL()I
    .registers 4

    .prologue
    .line 80
    const-string v0, "ironclad.repair_l"

    const/16 v1, 0x7530

    const/4 v2, 0x0

    const v3, 0xf4240

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    return v0
.end method

.method static repairLabel()Ljava/lang/String;
    .registers 4

    .prologue
    .line 425
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairPrice()I

    move-result v0

    .line 426
    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 427
    :goto_7
    return-object v0

    :cond_8
    const-string v1, "Repair armour ({0} cr)"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFaction;->credits(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLang;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7
.end method

.method static repairM()I
    .registers 4

    .prologue
    .line 79
    const-string v0, "ironclad.repair_m"

    const/16 v1, 0x4e20

    const/4 v2, 0x0

    const v3, 0xf4240

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    return v0
.end method

.method private static repairNow()Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 457
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 458
    if-eqz v1, :cond_b

    iget-boolean v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v2, :cond_12

    :cond_b
    const-string v1, "Dock at a station to repair armour."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 472
    :cond_11
    :goto_11
    return-object v0

    .line 459
    :cond_12
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 460
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->sync(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 461
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairPrice()I

    move-result v1

    .line 462
    if-ltz v1, :cond_11

    .line 463
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 464
    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v4

    int-to-long v6, v1

    cmp-long v3, v4, v6

    if-gez v3, :cond_37

    const-string v1, "Not enough credits for the armour repair."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 465
    :cond_37
    invoke-virtual {v2, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeCredit(I)V

    .line 466
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    .line 467
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/4 v4, 0x0

    iput v4, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 468
    const/4 v3, 0x1

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->save(Z)Z

    .line 469
    const-string v3, "ironclad"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "armour repaired "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "% -> 100% for "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cr"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    const-string v1, "Armour repaired."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_89} :catch_8b

    move-result-object v0

    goto :goto_11

    .line 471
    :catch_8b
    move-exception v1

    goto :goto_11
.end method

.method static repairPrice()I
    .registers 8

    .prologue
    const/4 v0, -0x1

    .line 412
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 413
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-result-object v2

    .line 414
    if-eqz v1, :cond_f

    iget-boolean v1, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->on:Z

    if-nez v1, :cond_10

    .line 419
    :cond_f
    :goto_f
    return v0

    .line 415
    :cond_10
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->playerLevel()I

    move-result v1

    .line 416
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->fracNow()F

    move-result v3

    iget v4, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->cls:I

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->sentinel:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairS()I

    move-result v5

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairM()I

    move-result v6

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairL()I

    move-result v7

    invoke-static {v4, v2, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairBase(IZIII)I

    move-result v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairCap()I

    move-result v4

    invoke-static {v3, v2, v1, v4}, Lfr/testudo/spacecorsair/mod/ModIronclad;->price(FIII)I
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_33} :catch_38

    move-result v1

    .line 417
    if-lez v1, :cond_f

    move v0, v1

    goto :goto_f

    .line 418
    :catch_38
    move-exception v1

    goto :goto_f
.end method

.method static repairS()I
    .registers 4

    .prologue
    .line 78
    const-string v0, "ironclad.repair_s"

    const/16 v1, 0x2710

    const/4 v2, 0x0

    const v3, 0xf4240

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    return v0
.end method

.method private static save(Z)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 343
    :try_start_2
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    if-nez v2, :cond_7

    .line 353
    :cond_6
    :goto_6
    return v0

    .line 344
    :cond_7
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sget v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->savedFrac:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3a03126f    # 5.0E-4f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_6

    .line 345
    if-nez p0, :cond_28

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->saveAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_28

    move v0, v1

    goto :goto_6

    .line 346
    :cond_28
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 347
    if-nez v2, :cond_30

    move v0, v1

    goto :goto_6

    .line 348
    :cond_30
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v4, v4, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 349
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sput v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->savedFrac:F

    .line 350
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->saveAt:J
    :try_end_52
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_52} :catch_53

    goto :goto_6

    .line 352
    :catch_53
    move-exception v0

    move v0, v1

    .line 353
    goto :goto_6
.end method

.method private static shed(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;FFF)V
    .registers 31

    .prologue
    .line 788
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v4

    if-nez v4, :cond_7

    .line 818
    :goto_6
    return-void

    .line 789
    :cond_7
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    move-object/from16 v0, p1

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hu:F

    mul-float v6, v6, p2

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v7

    move-object/from16 v0, p1

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->hv:F

    mul-float v7, v7, p3

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v8

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v4, v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 790
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move/from16 v19, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->tmp2:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v20, v0

    .line 791
    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float v6, v19, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v5, v20, v4

    .line 792
    mul-float v4, v6, v6

    mul-float v7, v5, v5

    add-float/2addr v4, v7

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v4, v8

    .line 793
    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v7, v4, v7

    if-gez v7, :cond_5a

    const/4 v6, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    .line 794
    :cond_5a
    div-float v21, v6, v4

    div-float v22, v5, v4

    .line 795
    const-string v4, "fx_hull_plate_1"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    if-eqz v4, :cond_121

    const/4 v4, 0x1

    move/from16 v17, v4

    .line 796
    :goto_69
    const/high16 v4, 0x43c80000    # 400.0f

    cmpl-float v4, p4, v4

    if-lez v4, :cond_126

    const/4 v4, 0x3

    move/from16 v16, v4

    .line 797
    :goto_72
    const/high16 v4, 0x43c80000    # 400.0f

    cmpl-float v4, p4, v4

    if-lez v4, :cond_12b

    const v4, 0x3de147ae    # 0.11f

    :goto_7b
    mul-float v23, p4, v4

    .line 798
    const/4 v4, 0x0

    :goto_7e
    move/from16 v0, v16

    if-ge v4, v0, :cond_143

    .line 799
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

    const-wide v10, 0x3ff6666666666666L    # 1.4

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    .line 800
    const v5, 0x3e4ccccd    # 0.2f

    const v8, 0x3e99999a    # 0.3f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    mul-float v5, v5, p4

    .line 801
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v8, v10

    double-to-float v8, v8

    mul-float v8, v8, v23

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v8, v9

    add-float v9, v19, v8

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v10, v12

    double-to-float v8, v10

    mul-float v8, v8, v23

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v8, v10

    add-float v10, v20, v8

    .line 802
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

    .line 803
    const/high16 v5, 0x3f400000    # 0.75f

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    double-to-float v7, v12

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float v11, v23, v5

    .line 804
    if-eqz v17, :cond_130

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

    const-wide/16 v12, 0xc80

    invoke-static/range {v5 .. v15}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    .line 798
    :goto_11d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_7e

    .line 795
    :cond_121
    const/4 v4, 0x0

    move/from16 v17, v4

    goto/16 :goto_69

    .line 796
    :cond_126
    const/4 v4, 0x2

    move/from16 v16, v4

    goto/16 :goto_72

    .line 797
    :cond_12b
    const v4, 0x3e19999a    # 0.15f

    goto/16 :goto_7b

    .line 805
    :cond_130
    const-string v5, "debris_sheet"

    const/4 v6, 0x4

    const/4 v7, 0x4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    const-wide/high16 v24, 0x4030000000000000L    # 16.0

    mul-double v12, v12, v24

    double-to-int v8, v12

    const-wide/16 v12, 0xc80

    invoke-static/range {v5 .. v15}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    goto :goto_11d

    .line 807
    :cond_143
    const-string v4, "fx_armour_chip_01"

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v4

    if-eqz v4, :cond_1de

    .line 808
    const/4 v4, 0x0

    move/from16 v18, v4

    :goto_14e
    const/4 v4, 0x4

    move/from16 v0, v18

    if-ge v0, v4, :cond_1de

    .line 809
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x4038000000000000L    # 24.0

    mul-double/2addr v4, v6

    double-to-int v4, v4

    add-int/lit8 v4, v4, 0x1

    .line 810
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

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v10

    add-double/2addr v8, v6

    .line 811
    const v5, 0x3ecccccd    # 0.4f

    const v6, 0x3ecccccd    # 0.4f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v7, v10

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float v5, v5, p4

    .line 812
    const/16 v6, 0xa

    if-ge v4, v6, :cond_1ca

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fx_armour_chip_0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_198
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v7, v6, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float v8, v6, v5

    const/high16 v9, 0x442f0000    # 700.0f

    const v5, 0x3cf5c28f    # 0.03f

    mul-float v10, p4, v5

    const v5, 0x3ca3d70a    # 0.02f

    mul-float v11, p4, v5

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const/16 v17, 0x1

    move/from16 v5, v19

    move/from16 v6, v20

    invoke-static/range {v4 .. v17}, Lfr/testudo/spacecorsair/mod/ModFx;->part(Ljava/lang/String;FFFFFFFFFFFZZ)V

    .line 808
    add-int/lit8 v4, v18, 0x1

    move/from16 v18, v4

    goto :goto_14e

    .line 812
    :cond_1ca
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fx_armour_chip_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_198

    .line 815
    :cond_1de
    const-string v4, "fx_sparks_sheet"

    const/4 v5, 0x4

    const/16 v6, 0x10

    const v7, 0x3fa66666    # 1.3f

    mul-float v9, v23, v7

    const-wide/16 v10, 0x1a4

    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3f333333    # 0.7f

    const v14, 0x3ecccccd    # 0.4f

    const/4 v15, 0x1

    move/from16 v7, v19

    move/from16 v8, v20

    invoke-static/range {v4 .. v15}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 816
    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModScars;->plateMark(Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 817
    const-string v4, "hull_breach"

    const v5, 0x3e99999a    # 0.3f

    const v6, 0x3fa66666    # 1.3f

    const-wide/16 v8, 0x190

    invoke-static {v4, v5, v6, v8, v9}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_6
.end method

.method private static shoot(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;IFFLfr/testudo/spacecorsair/business/Element;F)V
    .registers 17

    .prologue
    .line 736
    const/4 v0, 0x0

    cmpg-float v0, p6, v0

    if-gtz v0, :cond_6

    .line 753
    :goto_5
    return-void

    .line 737
    :cond_6
    iget-object v0, p5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, p3

    float-to-double v0, v0

    iget-object v2, p5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, p4

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 738
    const/high16 v1, 0x44af0000    # 1400.0f

    div-float/2addr v0, v1

    .line 739
    iget-object v1, p5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p5, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iget-object v2, p5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, p5, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    .line 740
    invoke-static {p3, p4, v1, v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->angTo(FFFF)F

    move-result v9

    .line 741
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    aput v9, v0, p2

    .line 742
    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newEnnergyBullet()Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v0

    const/4 v2, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3eb33333    # 0.35f

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWeapons;->TAG:[Lfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;

    const/4 v3, 0x1

    aget-object v8, v1, v3

    move/from16 v1, p6

    move-object v3, p0

    .line 743
    invoke-virtual/range {v0 .. v8}, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->init(FILfr/testudo/spacecorsair/business/Element;FFFFLfr/testudo/spacecorsair/business/loot/stuff/alteration/AlterationSpecs;)Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;

    move-result-object v0

    .line 744
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->range()F

    move-result v1

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v1, v2

    const v2, 0x3fb33333    # 1.4f

    div-float/2addr v1, v2

    float-to-long v2, v1

    iput-wide v2, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->lifeTimeInMilli:J

    .line 745
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p3, p4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 746
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    const/high16 v3, -0x3ea00000    # -14.0f

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    float-to-double v2, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 747
    iput v9, v0, Lfr/testudo/spacecorsair/business/projectiles/EnergyBullet;->spin:F

    .line 748
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 749
    iget-boolean v1, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    if-eqz v1, :cond_97

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->chips:Ljava/util/Map;

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 750
    :cond_97
    iget-object v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    aput-wide v2, v0, p2

    .line 751
    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->shots:I

    .line 752
    const-string v1, "wpn_auto"

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_b5

    const/high16 v0, 0x3e800000    # 0.25f

    :goto_ab
    const v2, 0x3fcccccd    # 1.6f

    const-wide/16 v4, 0xa0

    invoke-static {v1, v0, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    goto/16 :goto_5

    :cond_b5
    const v0, 0x3e19999a    # 0.15f

    goto :goto_ab
.end method

.method static skillText()Ljava/lang/String;
    .registers 1

    .prologue
    .line 324
    const-string v0, "<b>Ironclad armour</b> (faction passive): armour worth 150% of the hull takes 75% of every hit until it is gone (250% hull in all). Plates break off as it drops and the ship gets faster, up to +35% at no armour. Armour comes back on death or by a station repair. Sub-turrets chip at anything in range, kill drones in 3 hits and shoot down incoming missiles."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static slot(II)[F
    .registers 9

    .prologue
    const/4 v4, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    .line 141
    add-int/lit8 v0, p1, 0x1

    div-int/lit8 v0, v0, 0x2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 142
    div-int/lit8 v3, p0, 0x2

    .line 143
    if-ne v2, v6, :cond_2e

    const v0, -0x41f0a3d7    # -0.14f

    move v1, v0

    .line 144
    :goto_13
    if-ne v2, v6, :cond_3a

    const v0, 0x3e23d70a    # 0.16f

    .line 145
    :goto_18
    if-ne v2, v5, :cond_44

    const/4 v0, 0x0

    move v1, v0

    .line 146
    :goto_1c
    if-nez v3, :cond_4e

    const v0, 0x3e051eb8    # 0.13f

    .line 147
    :goto_21
    new-array v2, v6, [F

    const/4 v3, 0x0

    rem-int/lit8 v4, p0, 0x2

    if-nez v4, :cond_29

    neg-float v0, v0

    :cond_29
    aput v0, v2, v3

    aput v1, v2, v5

    return-object v2

    .line 143
    :cond_2e
    if-ne v2, v4, :cond_35

    const v0, -0x418a3d71    # -0.24f

    move v1, v0

    goto :goto_13

    :cond_35
    const v0, -0x4170a3d7    # -0.28f

    move v1, v0

    goto :goto_13

    .line 144
    :cond_3a
    if-ne v2, v4, :cond_40

    const v0, 0x3e6147ae    # 0.22f

    goto :goto_18

    :cond_40
    const v0, 0x3e99999a    # 0.3f

    goto :goto_18

    .line 145
    :cond_44
    sub-float/2addr v0, v1

    int-to-float v4, v3

    mul-float/2addr v0, v4

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    move v1, v0

    goto :goto_1c

    .line 146
    :cond_4e
    const v0, 0x3e2e147b    # 0.17f

    goto :goto_21
.end method

.method private static snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;
    .registers 11

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 207
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap:Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    .line 208
    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->ps:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v5, :cond_18

    iget-wide v6, v4, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->at:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0xc8

    cmp-long v5, v6, v8

    if-gez v5, :cond_18

    move-object v0, v4

    .line 225
    :goto_17
    return-object v0

    .line 210
    :cond_18
    const/4 v4, -0x1

    .line 212
    if-eqz p0, :cond_98

    :try_start_1b
    iget-boolean v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v5, :cond_98

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v5, :cond_98

    sget-object v5, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v5, v5, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v5, :cond_98

    .line 213
    iget-object v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v5

    .line 214
    if-eqz v5, :cond_63

    iget v4, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 215
    :goto_33
    if-eqz v5, :cond_6a

    const-string v6, "secret_ironclad"

    iget-object v7, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_3c} :catch_8d

    move-result v6

    if-eqz v6, :cond_6a

    move v6, v0

    .line 216
    :goto_40
    :try_start_40
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->tv()Ljava/lang/String;

    move-result-object v7

    .line 217
    if-eqz v7, :cond_6c

    const-string v8, "force"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_6c

    const-string v5, "sentinel"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_53} :catch_92

    move-result v1

    if-eqz v1, :cond_95

    move v5, v4

    move v6, v0

    move v7, v0

    :goto_59
    move v4, v7

    .line 223
    :goto_5a
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;-><init>(Lfr/testudo/spacecorsair/business/player/PlayerShip;JZIZ)V

    .line 224
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap:Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    goto :goto_17

    .line 214
    :cond_63
    :try_start_63
    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_68} :catch_8d

    move-result v4

    goto :goto_33

    :cond_6a
    move v6, v1

    .line 215
    goto :goto_40

    .line 218
    :cond_6c
    if-eqz v5, :cond_8b

    :try_start_6e
    const-string v7, "ironclad"

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8b

    sget-boolean v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->foundryOk:Z

    if-nez v7, :cond_88

    const-string v7, "foundry"

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_6e .. :try_end_85} :catch_92

    move-result v5

    if-nez v5, :cond_8b

    :cond_88
    :goto_88
    move v5, v4

    move v7, v0

    goto :goto_59

    :cond_8b
    move v0, v1

    goto :goto_88

    .line 220
    :catch_8d
    move-exception v0

    move v5, v4

    move v6, v1

    :goto_90
    move v4, v1

    .line 221
    goto :goto_5a

    .line 220
    :catch_92
    move-exception v0

    move v5, v4

    goto :goto_90

    :cond_95
    move v5, v4

    move v7, v0

    goto :goto_59

    :cond_98
    move v5, v4

    move v6, v1

    move v7, v1

    goto :goto_59
.end method

.method private static speed(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 481
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxPouseeForce:F

    .line 482
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forcePs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eq v0, p0, :cond_14

    sput-object p0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forcePs:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    .line 484
    :cond_b
    :goto_b
    sget v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_23

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceSet:F

    .line 489
    :goto_13
    return-void

    .line 483
    :cond_14
    sget v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceSet:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceWant:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_b

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    goto :goto_b

    .line 485
    :cond_23
    sget v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceBase:F

    if-eqz p1, :cond_45

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->speedMax()F

    move-result v3

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->speedMult(FF)F

    move-result v0

    :goto_33
    mul-float/2addr v0, v2

    .line 486
    cmpl-float v2, v1, v4

    if-lez v2, :cond_3e

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_3e

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxPouseeForce:F

    .line 487
    :cond_3e
    sput v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceWant:F

    .line 488
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxPouseeForce:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->forceSet:F

    goto :goto_13

    .line 485
    :cond_45
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_33
.end method

.method static speedMax()F
    .registers 4

    .prologue
    .line 71
    const-string v0, "ironclad.speed"

    const v1, 0x3eb33333    # 0.35f

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method static speedMult(FF)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 94
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->clamp01(F)F

    move-result v0

    sub-float v0, v1, v0

    mul-float/2addr v0, p1

    add-float/2addr v0, v1

    return v0
.end method

.method static split(FFF)[F
    .registers 9

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 86
    cmpg-float v0, p0, v2

    if-lez v0, :cond_c

    cmpg-float v0, p1, v2

    if-gtz v0, :cond_1b

    :cond_c
    new-array v0, v5, [F

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v0, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v0, v4

    .line 89
    :goto_1a
    return-object v0

    .line 87
    :cond_1b
    mul-float v1, p0, p2

    sub-float v0, p0, v1

    .line 88
    cmpl-float v2, v1, p1

    if-lez v2, :cond_26

    sub-float/2addr v1, p1

    add-float/2addr v0, v1

    move v1, p1

    .line 89
    :cond_26
    new-array v2, v5, [F

    aput v0, v2, v3

    sub-float v0, p1, v1

    aput v0, v2, v4

    move-object v0, v2

    goto :goto_1a
.end method

.method static splitShare()F
    .registers 4

    .prologue
    .line 70
    const-string v0, "ironclad.split"

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static sync(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    .line 359
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->keyNow()Ljava/lang/String;

    move-result-object v0

    .line 360
    if-nez v0, :cond_b

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    if-nez v1, :cond_13

    .line 368
    :cond_a
    :goto_a
    return-void

    .line 360
    :cond_b
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 361
    :cond_13
    const/4 v1, 0x1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->save(Z)Z

    .line 362
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->curKey:Ljava/lang/String;

    .line 363
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->load(Ljava/lang/String;)F

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    .line 364
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->savedFrac:F

    .line 365
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->band(FI)I

    move-result v2

    iput v2, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    .line 366
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->pending:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 367
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hull "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " armour="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    goto :goto_a
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    const v9, 0x451c4000    # 2500.0f

    const/high16 v5, 0x3f000000    # 0.5f

    const v4, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    .line 919
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->tv()Ljava/lang/String;

    move-result-object v3

    .line 920
    if-eqz v3, :cond_12

    if-nez p0, :cond_13

    .line 952
    :cond_12
    :goto_12
    return-void

    .line 921
    :cond_13
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testSeen:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    sput-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->testSeen:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "test switch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 922
    :cond_33
    const-string v0, "god"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_49

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v0, v4

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 923
    :cond_49
    const-string v0, "half"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_77

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->halfDone:Z

    if-nez v0, :cond_77

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_77

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->halfDone:Z

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->sync(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iput v5, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/16 v1, 0x8

    invoke-static {v5, v1}, Lfr/testudo/spacecorsair/mod/ModIronclad;->band(FI)I

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourChanged:Z

    const-string v0, "test armour 50%"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 924
    :cond_77
    const-string v0, "npc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_110

    .line 925
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    if-nez v0, :cond_8a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    .line 926
    :cond_8a
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v4, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v1, v2

    .line 927
    :goto_93
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_110

    .line 928
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 929
    instance-of v5, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v5, :cond_bd

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-eqz v5, :cond_bd

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_bd

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v5

    if-nez v5, :cond_bd

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c1

    .line 927
    :cond_bd
    :goto_bd
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_93

    .line 930
    :cond_c1
    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v5

    cmpl-float v5, v5, v9

    if-gtz v5, :cond_bd

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xc

    if-gt v5, v6, :cond_bd

    .line 931
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 932
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModIronclad;->npcCache:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 933
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "test npc ironclad "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " hull="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    goto :goto_bd

    .line 936
    :cond_110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 937
    const-string v0, "aggro"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15d

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_15d

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_15d

    .line 938
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 939
    :goto_12e
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_15d

    .line 940
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 941
    instance-of v6, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v6, :cond_15a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-eqz v6, :cond_15a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v6

    if-nez v6, :cond_15a

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v6

    cmpg-float v6, v6, v9

    if-gez v6, :cond_15a

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iput-object p0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 939
    :cond_15a
    add-int/lit8 v2, v2, 0x1

    goto :goto_12e

    .line 944
    :cond_15d
    const-string v0, "hit"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17d

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hitNext:J

    cmp-long v0, v4, v0

    if-ltz v0, :cond_17d

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_17d

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_17d

    .line 945
    const-wide/16 v0, 0x5dc

    add-long/2addr v0, v4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->hitNext:J

    .line 946
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->testHits(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 948
    :cond_17d
    const-string v0, "missile"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missileNext:J

    cmp-long v0, v4, v0

    if-ltz v0, :cond_12

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_12

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_12

    .line 949
    const-wide/16 v0, 0xfa0

    add-long/2addr v0, v4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->missileNext:J

    .line 950
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->testMissile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto/16 :goto_12
.end method

.method private static testHits(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 11

    .prologue
    const/high16 v9, 0x447a0000    # 1000.0f

    const/high16 v8, 0x42c80000    # 100.0f

    const/high16 v7, 0x41200000    # 10.0f

    const/4 v6, 0x0

    .line 957
    :try_start_7
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    .line 958
    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 959
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v3

    .line 960
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->tv()Ljava/lang/String;

    move-result-object v3

    const-string v4, "god"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_34

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    cmpg-float v3, v3, v6

    if-gtz v3, :cond_34

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v5, 0x3e9eb852    # 0.31f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 961
    :cond_34
    cmpl-float v3, v0, v6

    if-lez v3, :cond_3d

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 962
    :cond_3d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "test hit player armour "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% hull "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bands="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " price="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->repairPrice()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    .line 963
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    if-nez v0, :cond_ae

    .line 977
    :cond_ad
    :goto_ad
    return-void

    .line 964
    :cond_ae
    const/4 v0, 0x0

    move v3, v0

    :goto_b0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_ad

    .line 965
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->testNpc:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 966
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_ca

    .line 964
    :goto_c6
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_b0

    .line 967
    :cond_ca
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 968
    if-nez v1, :cond_177

    const/high16 v1, 0x3f800000    # 1.0f

    move v2, v1

    :goto_d7
    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 969
    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v5

    const/4 v5, 0x0

    invoke-virtual {v0, v1, p0, v5}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    .line 970
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 971
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "test hit npc "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " armour "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "% -> "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v1, :cond_17c

    const-string v2, "none"

    :goto_11b
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " hull "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 972
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v1, :cond_197

    const-string v0, ""

    :goto_151
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 971
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V
    :try_end_15c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_15c} :catch_15e

    goto/16 :goto_c6

    .line 974
    :catch_15e
    move-exception v0

    .line 975
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "test hit failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    goto/16 :goto_ad

    .line 968
    :cond_177
    :try_start_177
    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    move v2, v1

    goto/16 :goto_d7

    .line 971
    :cond_17c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "%"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_11b

    .line 972
    :cond_197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " bands="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->bands:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1ab
    .catch Ljava/lang/Throwable; {:try_start_177 .. :try_end_1ab} :catch_15e

    move-result-object v0

    goto :goto_151
.end method

.method private static testMissile(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const/4 v4, 0x0

    .line 981
    const/4 v3, 0x0

    .line 982
    const v1, 0x4e6e6b28    # 1.0E9f

    .line 983
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    move v5, v4

    .line 984
    :goto_e
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_3e

    .line 985
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 986
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_7a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->alive(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_30

    move-object v0, v3

    .line 984
    :goto_2b
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move-object v3, v0

    goto :goto_e

    .line 987
    :cond_30
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 988
    cmpg-float v7, v2, v1

    if-gez v7, :cond_7a

    move v1, v2

    goto :goto_2b

    .line 990
    :cond_3e
    if-eqz v3, :cond_60

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModMissile;->policeMissile(Lfr/testudo/spacecorsair/business/Element;F)Z

    move-result v0

    if-eqz v0, :cond_60

    const/4 v0, 0x1

    .line 991
    :goto_49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "test missile launched="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5f} :catch_62

    .line 995
    :goto_5f
    return-void

    :cond_60
    move v0, v4

    .line 990
    goto :goto_49

    .line 992
    :catch_62
    move-exception v0

    .line 993
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "test missile failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    goto :goto_5f

    :cond_7a
    move-object v0, v3

    goto :goto_2b
.end method

.method static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 18

    .prologue
    const-wide/16 v10, 0x0

    const/4 v2, 0x1

    const/4 v9, 0x0

    const/4 v8, 0x0

    .line 497
    cmp-long v3, p1, v10

    if-gez v3, :cond_10f

    move-wide v4, v10

    .line 498
    :goto_a
    :try_start_a
    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    add-long/2addr v6, v4

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    .line 499
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 500
    if-nez p0, :cond_15

    .line 531
    :cond_14
    :goto_14
    return-void

    .line 501
    :cond_15
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v3

    if-eqz v3, :cond_be

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v3, :cond_be

    move v3, v2

    .line 502
    :goto_20
    if-eqz v3, :cond_2f

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->sync(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    iget v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_2f

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->onAt:J

    .line 503
    :cond_2f
    if-eqz v3, :cond_c1

    iget v6, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_c1

    :goto_37
    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->speed(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V

    .line 504
    if-eqz v3, :cond_62

    .line 505
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->snap(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;

    move-result-object v2

    .line 506
    sget-object v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v7, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->cls:I

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->sentinel:Z

    invoke-static {v7, v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->gunCount(IZ)I

    move-result v2

    iput v2, v6, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->guns:I

    .line 507
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourChanged:Z

    if-nez v2, :cond_54

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-eqz v2, :cond_62

    .line 508
    :cond_54
    const/4 v2, 0x0

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourChanged:Z

    .line 509
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->save(Z)Z

    move-result v2

    if-nez v2, :cond_62

    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->armourChanged:Z

    .line 512
    :cond_62
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_14

    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_14

    .line 513
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->lists(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 514
    if-eqz v3, :cond_a0

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v2, :cond_a0

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpl-float v2, v2, v8

    if-lez v2, :cond_a0

    .line 515
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModIronclad;->dpsAt:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x3e8

    cmp-long v2, v2, v6

    if-lez v2, :cond_97

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->dpsAt:J

    const/4 v2, 0x0

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModFitting;->fittedDps(Lfr/testudo/spacecorsair/business/player/PlayerShip;)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->dpsCache:F

    .line 516
    :cond_97
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    const/4 v6, 0x1

    sget v7, Lfr/testudo/spacecorsair/mod/ModIronclad;->dpsCache:F

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModIronclad;->guns(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;JZF)V

    .line 518
    :cond_a0
    :goto_a0
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->own:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v9, v2, :cond_10a

    .line 519
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->own:Ljava/util/List;

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/business/Element;

    .line 520
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->NPC:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    .line 521
    if-nez v3, :cond_c4

    .line 518
    :goto_ba
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    goto :goto_a0

    :cond_be
    move v3, v9

    .line 501
    goto/16 :goto_20

    :cond_c1
    move v2, v9

    .line 503
    goto/16 :goto_37

    .line 522
    :cond_c4
    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v6, v0

    .line 523
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModIronclad;->engaged(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)Z

    move-result v7

    if-nez v7, :cond_f4

    invoke-static {v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModIronclad;->aimIdle(Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;J)V
    :try_end_d1
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_d1} :catch_d2

    goto :goto_ba

    .line 528
    :catch_d2
    move-exception v2

    .line 529
    sget v3, Lfr/testudo/spacecorsair/mod/ModIronclad;->errLogs:I

    add-int/lit8 v4, v3, 0x1

    sput v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->errLogs:I

    const/4 v4, 0x5

    if-ge v3, v4, :cond_14

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tick error "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModIronclad;->log(Ljava/lang/String;)V

    goto/16 :goto_14

    .line 524
    :cond_f4
    :try_start_f4
    iget-wide v12, v6, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->milleSecBetweenShots:J

    cmp-long v7, v12, v10

    if-lez v7, :cond_108

    iget v7, v6, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->bulletDamage:F

    const/high16 v12, 0x447a0000    # 1000.0f

    mul-float/2addr v7, v12

    iget-wide v12, v6, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->milleSecBetweenShots:J

    long-to-float v6, v12

    div-float/2addr v7, v6

    .line 525
    :goto_103
    const/4 v6, 0x0

    invoke-static/range {v2 .. v7}, Lfr/testudo/spacecorsair/mod/ModIronclad;->guns(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;JZF)V

    goto :goto_ba

    :cond_108
    move v7, v8

    .line 524
    goto :goto_103

    .line 527
    :cond_10a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->logLine(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_10d
    .catch Ljava/lang/Throwable; {:try_start_f4 .. :try_end_10d} :catch_d2

    goto/16 :goto_14

    :cond_10f
    move-wide/from16 v4, p1

    goto/16 :goto_a
.end method

.method private static tv()Ljava/lang/String;
    .registers 6

    .prologue
    .line 913
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 914
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModIronclad;->tvAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_18

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->tvAt:J

    const-string v0, "corsair_ironclad"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->tvCache:Ljava/lang/String;

    .line 915
    :cond_18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->tvCache:Ljava/lang/String;

    return-object v0
.end method

.method static under(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 13

    .prologue
    const v8, 0x3f866666    # 1.05f

    const/4 v2, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 823
    :try_start_6
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerOn(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_16

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_17

    .line 840
    :cond_16
    :goto_16
    return-void

    .line 824
    :cond_17
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModIronclad;->P:Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    sub-float v0, v1, v0

    .line 825
    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_16

    .line 826
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v1

    .line 827
    if-eqz v1, :cond_16

    .line 828
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v1

    .line 829
    const v2, 0x3f59999a    # 0.85f

    const v3, 0x3e19999a    # 0.15f

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModIronclad;->clock:J

    long-to-double v4, v4

    const-wide v6, 0x4070400000000000L    # 260.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 830
    const v3, 0x3d75c28f    # 0.06f

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    mul-float v9, v3, v2

    .line 831
    const v2, 0x3faccccd    # 1.35f

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    mul-float v3, v1, v0

    .line 832
    const-string v0, "fx_ironclad_speed_aura"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    if-eqz v0, :cond_7b

    .line 833
    const-string v0, "fx_ironclad_speed_aura"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v5, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->spin:F

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f51eb85    # 0.82f

    const v8, 0x3ee66666    # 0.45f

    const/4 v10, 0x1

    move v4, v3

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    goto :goto_16

    .line 837
    :catch_79
    move-exception v0

    goto :goto_16

    .line 835
    :cond_7b
    const-string v0, "fx_glow"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float v11, v3, v8

    mul-float v4, v3, v8

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f4ccccd    # 0.8f

    const v8, 0x3ee66666    # 0.45f

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v9, v3

    const/4 v10, 0x1

    move v3, v11

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_9b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9b} :catch_79

    goto/16 :goto_16
.end method
