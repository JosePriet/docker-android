.class public final Lfr/testudo/spacecorsair/mod/ModCcef;
.super Ljava/lang/Object;
.source "ModCcef.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModCcef$Tint;
    }
.end annotation


# static fields
.field public static final ACH:Ljava/lang/String; = "escapeCertainDeath"

.field public static final AI:Z = true

.field static final B:F = 1.0f

.field public static final CLEARS_PER_EXTRA:I = 0x2

.field public static final DMG_TAKEN:F = 0.5f

.field public static final EVADE_KILLS:I = 0x2

.field public static final FOLLOW_SECTORS:I = 0x5

.field static final G:F = 0.9f

.field public static final HIDE_MAX:F = 2.0f

.field static final HUNT:I = 0x3

.field static final LAND_TRIES:I = 0x1e

.field static final NONE:I = 0x0

.field public static final ON:Z = true

.field static final PENDING:I = 0x1

.field public static final PLAYER_AGILITY:F = 1.1f

.field public static final PLAYER_DMG:F = 1.15f

.field public static final PREY_CHANCE:F = 0.5f

.field public static final PREY_CHECK_MS:J = 0xbb8L

.field public static final PREY_RANGE:F = 1500.0f

.field static final R:F = 0.25f

.field public static final REWARD_ALIEN:I = 0x14

.field public static final REWARD_CREDITS:I = 0x989680

.field public static final REWARD_FACTION_CORES:I = 0x2

.field public static final REWARD_NEUTRAL_CORES:I = 0xa

.field public static final SCALE_PER_CLEAR:F = 0.05f

.field public static final SPEED:F = 1.35f

.field static final SQUAD:[I

.field public static final SURVIVE_MS:J = 0x1d4c0L

.field public static final SWEEP_CHANCE:F = 0.1f

.field static final SWEEP_DELAY_MS:J = 0x3a98L

.field static final SWEEP_IDLE_MS:J = 0x2710L

.field static final SWEEP_MAX_MS:J = 0x2bf20L

.field public static final SWEEP_MIN_TOP:I = 0x14

.field static final SWEEP_RETRY_MS:J = 0x1388L

.field static final SWEEP_TRIES:I = 0xc

.field static final TINT_B:F = 0.68f

.field static final TINT_G:F = 0.62f

.field static final TINT_R:F = 0.56f

.field public static final TURN:F = 1.3f

.field static final WARP:I = 0x2

.field public static final WARP_IN_MS:J = 0x4e20L

.field public static final WARP_MULT:F = 1.5f

.field private static achGiven:Z

.field private static final at:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static awardLoaded:Z

.field private static clock:J

.field private static diedSinceTitan:Z

.field private static fi:I

.field private static final goal:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static guestPrime:Z

.field private static hops:I

.field private static volatile hostChase:Z

.field private static volatile hostChaseAt:J

.field private static kills:I

.field private static landTries:I

.field private static landed:Z

.field private static lastLevel:Ljava/lang/Object;

.field private static final lb:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static lv:I

.field private static volatile members:[Ljava/lang/Object;

.field private static phase:I

.field private static final portals:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/world/Portal;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static preyScan:J

.field private static restored:Z

.field private static retryAt:J

.field private static shotScan:J

.field private static final shots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/projectiles/Projectile;",
            ">;"
        }
    .end annotation
.end field

.field private static slowTimer:J

.field private static final squad:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/ennemis/Ennemis;",
            ">;"
        }
    .end annotation
.end field

.field private static final st:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field private static sweepClock:J

.field private static sweepIdle:J

.field private static sweepLeft:J

.field private static sweepPhase:I

.field private static sweepTries:I

.field private static final sweepers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/ennemis/Ennemis;",
            ">;"
        }
    .end annotation
.end field

.field private static testAt:J

.field private static testOn:Z

.field private static testSweep:Z

.field private static final tints:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lfr/testudo/spacecorsair/display/Drawable;",
            "Lfr/testudo/spacecorsair/mod/ModCcef$Tint;",
            ">;"
        }
    .end annotation
.end field

.field private static titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

.field private static titanLife:F

.field private static titanToLand:Z

.field private static final toLand:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final toLandLife:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final txt:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static victory:Ljava/lang/String;

.field private static warpLeft:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 76
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_6c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    .line 162
    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 165
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    .line 170
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    .line 177
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    .line 178
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->portals:Ljava/util/WeakHashMap;

    .line 179
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 227
    new-array v0, v1, [Ljava/lang/Object;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->members:[Ljava/lang/Object;

    .line 255
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    .line 900
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    .line 1053
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->tints:Ljava/util/WeakHashMap;

    .line 1077
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1112
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->txt:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void

    .line 76
    nop

    :array_6c
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static achText(Lfr/testudo/spacecorsair/game/achievements/Achievement;Z)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 1146
    if-eqz p0, :cond_f

    :try_start_3
    const-string v1, "escapeCertainDeath"

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/game/achievements/Achievement;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 1149
    :cond_f
    :goto_f
    return-object v0

    .line 1147
    :cond_10
    if-eqz p1, :cond_19

    const-string v1, "Survive a CCEF hunt for 120 seconds, or destroy the squad."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_19
    const-string v1, "Escape from Certain Death"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_1e} :catch_20

    move-result-object v0

    goto :goto_f

    .line 1148
    :catch_20
    move-exception v1

    goto :goto_f
.end method

.method private static achieve()V
    .registers 3

    .prologue
    .line 1135
    :try_start_0
    const-string v0, "escapeCertainDeath"

    invoke-static {v0}, Lfr/testudo/spacecorsair/game/achievements/Achievement;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/game/achievements/Achievement;

    move-result-object v0

    .line 1136
    iget-boolean v1, v0, Lfr/testudo/spacecorsair/game/achievements/Achievement;->done:Z

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/game/achievements/Achievement;->setCompleted()V

    .line 1137
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "achievement done="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/achievements/Achievement;->done:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_25} :catch_26

    .line 1141
    :goto_25
    return-void

    .line 1138
    :catch_26
    move-exception v0

    .line 1139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "achievement missing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_25
.end method

.method public static ai(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;J)Z
    .registers 16

    .prologue
    .line 974
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_10
    const/4 v0, 0x0

    .line 1005
    :goto_11
    return v0

    .line 976
    :cond_12
    :try_start_12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 977
    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 978
    if-eqz v5, :cond_22

    iget-boolean v1, v5, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v1, :cond_24

    :cond_22
    const/4 v0, 0x1

    goto :goto_11

    .line 979
    :cond_24
    iget v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v3, v1, v2

    iget v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    .line 980
    iget-boolean v2, v5, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_39

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-ne v5, v2, :cond_e7

    :cond_39
    const/4 v2, 0x1

    .line 981
    :goto_3a
    if-eqz v2, :cond_fc

    sget v4, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModCcef;->evasive(I)Z

    move-result v4

    if-eqz v4, :cond_fc

    .line 985
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->defaultRadius()F

    move-result v2

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v4

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v6, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->distanceShoot:F

    invoke-static {v2, v4, v6}, Lfr/testudo/spacecorsair/mod/ModCcef;->hideRadius(FFF)F

    move-result v2

    .line 986
    const/4 v4, 0x1

    aget v6, v0, v4

    long-to-float v7, p1

    sub-float/2addr v6, v7

    aput v6, v0, v4

    .line 987
    const/4 v4, 0x1

    aget v4, v0, v4

    const/4 v6, 0x0

    cmpg-float v4, v4, v6

    if-gtz v4, :cond_7f

    const/4 v6, 0x0

    const/4 v4, 0x0

    aget v4, v0, v4

    const/4 v7, 0x0

    cmpl-float v4, v4, v7

    if-nez v4, :cond_ea

    const/high16 v4, 0x3f800000    # 1.0f

    :goto_6e
    aput v4, v0, v6

    const/4 v6, 0x1

    const/4 v4, 0x0

    aget v4, v0, v4

    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v7

    if-nez v4, :cond_ec

    const v4, 0x451c4000    # 2500.0f

    :goto_7d
    aput v4, v0, v6

    .line 988
    :cond_7f
    const/4 v4, 0x0

    cmpl-float v4, v2, v4

    if-lez v4, :cond_113

    const/4 v4, 0x0

    aget v4, v0, v4

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-nez v4, :cond_113

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    .line 995
    :goto_90
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v6, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v3, v4, v6, v2, v1}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->rangePoint(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FF)V

    .line 997
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v3, v5, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v2, v3

    .line 998
    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v4, v1, v1

    mul-float v5, v2, v2

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 999
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    neg-float v2, v2

    div-float/2addr v2, v3

    const/high16 v5, 0x43820000    # 260.0f

    mul-float/2addr v2, v5

    const/4 v5, 0x3

    aget v5, v0, v5

    mul-float/2addr v2, v5

    div-float/2addr v1, v3

    const/high16 v3, 0x43820000    # 260.0f

    mul-float/2addr v1, v3

    const/4 v3, 0x3

    aget v3, v0, v3

    mul-float/2addr v1, v3

    invoke-virtual {v4, v2, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1000
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->speed()F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {p0, v1, p1, p2, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->steer(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/engine/Vector2;JF)V

    .line 1001
    invoke-static {p0, v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModCcef;->dodge(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;[FJ)V

    .line 1002
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModElite;->dash(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;J)V

    .line 1003
    const/4 v0, 0x1

    goto/16 :goto_11

    .line 980
    :cond_e7
    const/4 v2, 0x0

    goto/16 :goto_3a

    .line 987
    :cond_ea
    const/4 v4, 0x0

    goto :goto_6e

    :cond_ec
    const v4, 0x453b8000    # 3000.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide v10, 0x409f400000000000L    # 2000.0

    mul-double/2addr v8, v10

    double-to-float v7, v8

    add-float/2addr v4, v7

    goto :goto_7d

    .line 989
    :cond_fc
    if-eqz v2, :cond_113

    .line 992
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModView;->radius()F

    move-result v2

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->screenFar(FF)F

    move-result v1

    .line 993
    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F
    :try_end_10d
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_10d} :catch_10f

    move-result v2

    goto :goto_90

    .line 1004
    :catch_10f
    move-exception v0

    .line 1005
    const/4 v0, 0x0

    goto/16 :goto_11

    :cond_113
    move v2, v3

    goto/16 :goto_90
.end method

.method private static aim(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;ILfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    const/4 v3, 0x1

    const/4 v8, 0x0

    const/4 v7, 0x2

    .line 921
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 922
    if-nez v0, :cond_e

    .line 940
    :cond_d
    :goto_d
    return-void

    .line 923
    :cond_e
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->guest()Lfr/testudo/spacecorsair/business/Element;

    move-result-object v4

    .line 924
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->guestPrime:Z

    if-eqz v1, :cond_97

    if-eqz v4, :cond_97

    move-object v2, p2

    move-object v1, v4

    .line 925
    :goto_1a
    if-eqz v2, :cond_23

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCcef;->secondarySlot(I)Z

    move-result v4

    if-eqz v4, :cond_23

    move-object v1, v2

    .line 926
    :cond_23
    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 927
    if-eqz v4, :cond_90

    if-eq v4, p2, :cond_90

    if-eq v4, v2, :cond_90

    instance-of v2, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_90

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_90

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_90

    iget-boolean v2, v4, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_90

    iget v2, v4, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpl-float v2, v2, v8

    if-lez v2, :cond_90

    move v2, v3

    .line 928
    :goto_46
    aget v5, v0, v7

    long-to-float v6, p3

    sub-float/2addr v5, v6

    aput v5, v0, v7

    .line 929
    aget v5, v0, v7

    cmpg-float v5, v5, v8

    if-gtz v5, :cond_85

    .line 930
    const v5, 0x453b8000    # 3000.0f

    aput v5, v0, v7

    .line 931
    if-nez v2, :cond_85

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v6, v8

    if-gez v0, :cond_85

    .line 932
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->prey(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v0

    .line 933
    if-eqz v0, :cond_85

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prey "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    move v2, v3

    .line 936
    :cond_85
    if-nez v2, :cond_d

    if-eq v4, v1, :cond_d

    .line 937
    if-ne v1, p2, :cond_92

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initChasePlayer()Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    goto/16 :goto_d

    .line 927
    :cond_90
    const/4 v2, 0x0

    goto :goto_46

    .line 938
    :cond_92
    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    goto/16 :goto_d

    :cond_97
    move-object v2, v4

    move-object v1, p2

    goto :goto_1a
.end method

.method private static armSweep(J)V
    .registers 4

    .prologue
    .line 303
    const/4 v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    .line 304
    sput-wide p0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepLeft:J

    .line 305
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepTries:I

    .line 306
    return-void
.end method

.method private static arrival(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 7

    .prologue
    .line 608
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v1, 0x0

    const/high16 v2, -0x3ab80000    # -3200.0f

    invoke-direct {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    .line 609
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    return-object v0
.end method

.method private static boost(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 3

    .prologue
    const v1, 0x3f8ccccd    # 1.1f

    .line 781
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationAgilityDuree:I

    if-lez v0, :cond_d

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationAgilityValue:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_13

    .line 782
    :cond_d
    iput v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationAgilityValue:F

    .line 783
    const/16 v0, 0xfa

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->alterationAgilityDuree:I

    .line 785
    :cond_13
    return-void
.end method

.method public static calm(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)Z
    .registers 7

    .prologue
    const/high16 v5, 0x45fa0000    # 8000.0f

    .line 871
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-eqz v0, :cond_1c

    if-eqz p0, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-eqz v0, :cond_1e

    :cond_1c
    const/4 v0, 0x0

    .line 886
    :goto_1d
    return v0

    .line 873
    :cond_1e
    :try_start_1e
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 874
    const/4 v1, 0x0

    iput-object v1, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 875
    sget-object v1, Lfr/testudo/spacecorsair/business/world/civil/CivilState;->ESCAPE:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    iput-object v1, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    .line 876
    if-eqz v0, :cond_65

    .line 877
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->subtract(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 878
    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/engine/Vector2;->length()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 879
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v3, v0

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v0, v4, v0

    mul-float/2addr v0, v5

    add-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 880
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->goal:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->setEscapePoint(Lfr/testudo/spacecorsair/engine/Vector2;)V

    .line 882
    :cond_65
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->onChaseStop()V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_68} :catch_6a

    .line 886
    :goto_68
    const/4 v0, 0x1

    goto :goto_1d

    .line 883
    :catch_6a
    move-exception v0

    goto :goto_68
.end method

.method public static chase()Z
    .registers 2

    .prologue
    .line 184
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_a

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static chaseForGuest()Z
    .registers 1

    .prologue
    .line 210
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-eqz v0, :cond_c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvp:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static clearPolice()V
    .registers 5

    .prologue
    .line 856
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 857
    iget-object v3, v2, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 858
    const/4 v0, 0x0

    move v1, v0

    :goto_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_36

    .line 859
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 860
    if-eqz v0, :cond_28

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v4, :cond_28

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v4

    if-nez v4, :cond_2c

    .line 858
    :cond_28
    :goto_28
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 861
    :cond_2c
    const/4 v4, 0x1

    iput-boolean v4, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    .line 862
    iget-object v4, v2, Lfr/testudo/spacecorsair/game/levels/Level;->toDelete:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_34} :catch_35

    goto :goto_28

    .line 864
    :catch_35
    move-exception v0

    .line 867
    :cond_36
    return-void
.end method

.method private static clearSweep(Z)V
    .registers 18

    .prologue
    .line 377
    if-eqz p0, :cond_47

    .line 379
    :try_start_2
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v15, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 380
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_e
    :goto_e
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v14, v0

    .line 381
    iget-boolean v2, v14, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v2, :cond_e

    .line 382
    const-string v2, "fx_shock"

    const/4 v3, 0x1

    const/4 v4, 0x1

    iget-object v5, v14, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v14, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v7, 0x44610000    # 900.0f

    const-wide/16 v8, 0x258

    const/high16 v10, 0x3e800000    # 0.25f

    const v11, 0x3f666666    # 0.9f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 383
    const/4 v2, 0x1

    iput-boolean v2, v14, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    .line 384
    if-eqz v15, :cond_e

    iget-object v2, v15, Lfr/testudo/spacecorsair/game/levels/Level;->toDelete:Ljava/util/List;

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_45} :catch_46

    goto :goto_e

    .line 386
    :catch_46
    move-exception v2

    .line 390
    :cond_47
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5e

    const/4 v2, 0x1

    .line 391
    :goto_50
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 392
    const/4 v3, 0x0

    sput v3, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    .line 393
    if-eqz v2, :cond_5d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 394
    :cond_5d
    return-void

    .line 390
    :cond_5e
    const/4 v2, 0x0

    goto :goto_50
.end method

.method static clears()I
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 1155
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1156
    if-nez v1, :cond_8

    :goto_7
    return v0

    :cond_8
    const-string v2, "ccef_clears"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_7
.end method

.method private static criminal(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 265
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v1, :cond_28

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_28

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 268
    :cond_28
    :goto_28
    return v0

    .line 266
    :cond_29
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    if-nez v1, :cond_28

    .line 267
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->isMissionObjective:Z

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSector;->factionShip(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 268
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-nez v1, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->kindOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    if-gez v1, :cond_28

    const/4 v0, 0x1

    goto :goto_28
.end method

.method public static damageIn(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)F
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 790
    if-eqz p2, :cond_e

    :try_start_3
    iget-object v1, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v1, :cond_e

    if-eqz p0, :cond_e

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_f

    .line 797
    :cond_e
    :goto_e
    return p1

    .line 791
    :cond_f
    iget-object v1, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v1, :cond_1d

    iget-object v1, p2, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 792
    :cond_1d
    :goto_1d
    if-eqz v0, :cond_28

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isSweeper(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->provoke()V

    .line 793
    :cond_28
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 794
    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 795
    const/4 v0, 0x1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {p1, v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->playerHit(FZZ)F
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_42} :catch_46

    move-result p1

    goto :goto_e

    .line 791
    :cond_44
    const/4 v0, 0x0

    goto :goto_1d

    .line 796
    :catch_46
    move-exception v0

    goto :goto_e
.end method

.method static dmgTaken()F
    .registers 4

    .prologue
    .line 106
    const-string v0, "ccef.dmg_taken"

    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3d4ccccd    # 0.05f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method private static dodge(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;[FJ)V
    .registers 14

    .prologue
    .line 1020
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42700000    # 60.0f

    add-float v2, v0, v1

    .line 1021
    const/4 v0, 0x0

    move v1, v0

    :goto_f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_c1

    .line 1022
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 1023
    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->removed:Z

    if-eqz v3, :cond_27

    .line 1021
    :cond_23
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f

    .line 1024
    :cond_27
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v3, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v4, v5

    .line 1025
    iget-object v5, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v5, v6

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v6, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float v6, v0, v6

    .line 1026
    mul-float v0, v5, v5

    mul-float v7, v6, v6

    add-float/2addr v0, v7

    .line 1027
    const v7, 0x3c23d70a    # 0.01f

    cmpg-float v7, v0, v7

    if-ltz v7, :cond_23

    .line 1028
    mul-float v7, v3, v5

    mul-float v8, v4, v6

    add-float/2addr v7, v8

    div-float/2addr v7, v0

    .line 1029
    const/4 v8, 0x0

    cmpg-float v8, v7, v8

    if-ltz v8, :cond_23

    const/high16 v8, 0x42a00000    # 80.0f

    cmpl-float v8, v7, v8

    if-gtz v8, :cond_23

    .line 1030
    mul-float v8, v5, v7

    sub-float/2addr v3, v8

    mul-float/2addr v7, v6

    sub-float/2addr v4, v7

    .line 1031
    mul-float v7, v3, v3

    mul-float v8, v4, v4

    add-float/2addr v7, v8

    mul-float v8, v2, v2

    const/high16 v9, 0x40100000    # 2.25f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-gtz v7, :cond_23

    .line 1032
    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v1, v0

    .line 1033
    neg-float v0, v6

    mul-float/2addr v0, v3

    mul-float v2, v4, v5

    add-float/2addr v0, v2

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_c2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1034
    :goto_8e
    const/high16 v2, 0x3f800000    # 1.0f

    long-to-float v3, p2

    const/high16 v4, 0x42f00000    # 120.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40600000    # 3.5f

    mul-float/2addr v2, v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->speed()F

    move-result v3

    mul-float/2addr v2, v3

    .line 1035
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    neg-float v4, v6

    div-float/2addr v4, v1

    mul-float/2addr v4, v2

    mul-float/2addr v4, v0

    div-float v1, v5, v1

    mul-float/2addr v1, v2

    mul-float/2addr v0, v1

    invoke-virtual {v3, v4, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1036
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3f947ae147ae147bL    # 0.02

    cmpg-double v0, v0, v2

    if-gez v0, :cond_c1

    const/4 v0, 0x3

    const/4 v1, 0x3

    aget v1, p1, v1

    neg-float v1, v1

    aput v1, p1, v0

    .line 1039
    :cond_c1
    return-void

    .line 1033
    :cond_c2
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_8e
.end method

.method public static doomScale(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 3

    .prologue
    .line 818
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-nez v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    :cond_b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->dmgTaken()F

    move-result v0

    :goto_15
    return v0

    :cond_16
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_15
.end method

.method static drawOver(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)V
    .registers 14

    .prologue
    const v8, 0x3f19999a    # 0.6f

    const/high16 v9, 0x3f800000    # 1.0f

    .line 1116
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    if-eqz v0, :cond_f

    .line 1130
    :cond_e
    :goto_e
    return-void

    .line 1118
    :cond_f
    const-wide/16 v0, 0x0

    :try_start_11
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    const-wide/16 v4, 0x3e7

    add-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HOSTILE WARP SIGNATURES: "

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1120
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/textengine/GLText;->getLength(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 1121
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->txt:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    neg-float v0, v0

    mul-float v2, p1, v8

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v2, v4

    invoke-virtual {v1, v0, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1122
    const v0, 0x3ecccccd    # 0.4f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide/high16 v6, 0x405e000000000000L    # 120.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float/2addr v0, v1

    add-float v7, v8, v0

    .line 1123
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->txt:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x0

    const/high16 v4, 0x3e800000    # 0.25f

    const v5, 0x3f666666    # 0.9f

    const/high16 v6, 0x3f800000    # 1.0f

    sget-object v8, Lfr/testudo/spacecorsair/textengine/TextSize;->LARGE:Lfr/testudo/spacecorsair/textengine/TextSize;

    invoke-virtual/range {v0 .. v8}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addTextToTextWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLjava/lang/String;FFFFLfr/testudo/spacecorsair/textengine/TextSize;)V

    .line 1124
    const/4 v0, 0x0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    long-to-float v1, v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->warpInMs()J

    move-result-wide v2

    long-to-float v2, v2

    div-float/2addr v1, v2

    sub-float v1, v9, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1125
    const-string v0, "marker_hostile"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, 0x44160000    # 600.0f

    const/high16 v4, 0x44c80000    # 1600.0f

    mul-float/2addr v4, v9

    add-float/2addr v3, v4

    const/high16 v4, 0x44160000    # 600.0f

    const/high16 v5, 0x44c80000    # 1600.0f

    mul-float/2addr v5, v9

    add-float/2addr v4, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-float v5, v6

    const/high16 v6, 0x40a00000    # 5.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x43b40000    # 360.0f

    rem-float/2addr v5, v6

    const/high16 v6, 0x3e800000    # 0.25f

    const v7, 0x3f666666    # 0.9f

    const/high16 v8, 0x3f800000    # 1.0f

    const v10, 0x3eb33333    # 0.35f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v9, v11

    add-float/2addr v9, v10

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->sprR(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1126
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3fb47ae147ae147bL    # 0.08

    cmpg-double v0, v0, v2

    if-gez v0, :cond_e

    const-string v0, "fx_shock"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v2, -0x3c060000    # -500.0f

    const/high16 v3, 0x43fa0000    # 500.0f

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v2

    add-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v3, -0x3c060000    # -500.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModFx;->rnd(FF)F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x43fa0000    # 500.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3e800000    # 0.25f

    const v7, 0x3f666666    # 0.9f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V
    :try_end_f3
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_f3} :catch_f5

    goto/16 :goto_e

    .line 1127
    :catch_f5
    move-exception v0

    goto/16 :goto_e
.end method

.method private static dress(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;IF)V
    .registers 6

    .prologue
    .line 671
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    mul-float/2addr v0, p2

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    .line 672
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    .line 673
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->bulletDamage:F

    mul-float/2addr v0, p2

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->bulletDamage:F

    .line 674
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->pouseeForce:F

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->speed()F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->pouseeForce:F

    .line 675
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxTurnFactor:F

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxTurnFactor:F

    .line 676
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV34;->bigShield:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;

    .line 677
    if-eqz v0, :cond_37

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cap:F

    mul-float/2addr v1, p2

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cap:F

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cap:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cur:F

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->rate:F

    mul-float/2addr v1, p2

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->rate:F

    .line 678
    :cond_37
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    if-eqz v0, :cond_4b

    move-object v0, p0

    .line 679
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 680
    if-eqz v0, :cond_4b

    iget v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    mul-float/2addr v1, p2

    iput v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    iget v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    iput v1, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    .line 682
    :cond_4b
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModPolice;->className(I)Ljava/lang/String;

    move-result-object v0

    .line 683
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v1

    if-eqz v1, :cond_6e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " CCEF"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_68
    iput-object v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificName:Ljava/lang/String;

    .line 684
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->specificNameDecalX:I

    .line 685
    return-void

    .line 683
    :cond_6e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CCEF "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_68
.end method

.method static dropHidden(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 803
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->members:[Ljava/lang/Object;

    array-length v0, v0

    if-eqz v0, :cond_d

    if-nez p0, :cond_e

    .line 814
    :cond_d
    :goto_d
    return-void

    .line 805
    :cond_e
    :try_start_e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_15
    if-ltz v1, :cond_d

    .line 806
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 807
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v2, :cond_23

    .line 805
    :cond_1f
    :goto_1f
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_15

    .line 808
    :cond_23
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    .line 809
    if-eqz v0, :cond_1f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eq v0, v2, :cond_1f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModView;->outside(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_3c} :catch_3d

    goto :goto_1f

    .line 811
    :catch_3d
    move-exception v0

    goto :goto_d
.end method

.method private static end(Ljava/lang/String;Z)V
    .registers 8

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "end: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 740
    sput v4, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 741
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 742
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 743
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    .line 745
    :try_start_26
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 746
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_32
    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v3, :cond_32

    const/4 v3, 0x1

    iput-boolean v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-eqz v1, :cond_32

    iget-object v3, v1, Lfr/testudo/spacecorsair/game/levels/Level;->toDelete:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_4c} :catch_4d

    goto :goto_32

    .line 747
    :catch_4d
    move-exception v0

    .line 750
    :cond_4e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_5b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v0, :cond_5b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->standDown()V

    .line 751
    :cond_5b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 752
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 753
    sput-object v5, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 754
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 755
    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    .line 756
    invoke-static {v5, v4}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V

    .line 757
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V

    .line 758
    if-eqz p1, :cond_7d

    .line 759
    :try_start_74
    const-string v0, "The hunters have lost your trail."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_74 .. :try_end_7d} :catch_7e

    .line 761
    :cond_7d
    :goto_7d
    return-void

    .line 759
    :catch_7e
    move-exception v0

    goto :goto_7d
.end method

.method public static evasive(I)Z
    .registers 2

    .prologue
    .line 116
    const/4 v0, 0x2

    if-lt p0, v0, :cond_5

    const/4 v0, 0x1

    :goto_4
    return v0

    :cond_5
    const/4 v0, 0x0

    goto :goto_4
.end method

.method public static extras(I)I
    .registers 2

    .prologue
    .line 89
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public static follows(I)Z
    .registers 2

    .prologue
    .line 138
    const/4 v0, 0x5

    if-ge p0, v0, :cond_5

    const/4 v0, 0x1

    :goto_4
    return v0

    :cond_5
    const/4 v0, 0x0

    goto :goto_4
.end method

.method private static guest()Lfr/testudo/spacecorsair/business/Element;
    .registers 3

    .prologue
    .line 943
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLan;->proxy:Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 944
    if-eqz v0, :cond_10

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v1, :cond_10

    iget v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_10

    :goto_f
    return-object v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static guestChase()Z
    .registers 6

    .prologue
    .line 205
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_19

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_19

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hostChase:Z

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->hostChaseAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModCcef;->guestFresh(ZJJ)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method public static guestFresh(ZJJ)Z
    .registers 10

    .prologue
    .line 200
    if-eqz p0, :cond_c

    sub-long v0, p3, p1

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public static hideRadius(FFF)F
    .registers 5

    .prologue
    .line 132
    const v0, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, p0

    add-float/2addr v0, p1

    .line 133
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p2

    cmpl-float v1, v0, v1

    if-lez v1, :cond_d

    const/4 v0, 0x0

    :cond_d
    return v0
.end method

.method static hostChase(Z)V
    .registers 3

    .prologue
    .line 194
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModCcef;->hostChase:Z

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hostChaseAt:J

    .line 196
    return-void
.end method

.method static immune(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 766
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareDuree:I

    .line 767
    iput v1, p0, Lfr/testudo/spacecorsair/business/Element;->alterationSnareValue:F

    .line 768
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationAgilityDuree:I

    .line 769
    iput v1, p0, Lfr/testudo/spacecorsair/business/Element;->alterationAgilityValue:F

    .line 770
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationPoisonDuree:I

    .line 771
    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->alterationReloadDuree:I

    .line 772
    iput v1, p0, Lfr/testudo/spacecorsair/business/Element;->alterationReloadValue:F

    .line 773
    return-void
.end method

.method public static immuneTo(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 3

    .prologue
    .line 777
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-nez v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_13

    :cond_b
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method public static isCcef(Ljava/lang/Object;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 439
    if-nez p0, :cond_4

    .line 442
    :cond_3
    :goto_3
    return v1

    .line 440
    :cond_4
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->members:[Ljava/lang/Object;

    move v0, v1

    .line 441
    :goto_7
    array-length v3, v2

    if-ge v0, v3, :cond_3

    aget-object v3, v2, v0

    if-ne v3, p0, :cond_10

    const/4 v1, 0x1

    goto :goto_3

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_7
.end method

.method private static isSweeper(Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 260
    if-eqz p0, :cond_11

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public static jumpTime(I)I
    .registers 2

    .prologue
    .line 828
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockdown()Z

    move-result v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->warpTime(IZ)I

    move-result v0

    return v0
.end method

.method private static land(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 15

    .prologue
    .line 613
    const/4 v0, 0x3

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 614
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    if-nez v0, :cond_39

    const/4 v0, 0x1

    move v1, v0

    .line 615
    :goto_9
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->scale(I)F

    move-result v7

    .line 616
    const/4 v2, 0x0

    .line 617
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_1b
    if-ltz v3, :cond_f8

    .line 618
    sget v4, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget v5, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    const/4 v6, 0x1

    invoke-static {v4, v0, v5, v6}, Lfr/testudo/spacecorsair/mod/ModPolice;->build(IIIZ)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v4

    .line 619
    if-nez v4, :cond_3c

    move v0, v2

    .line 617
    :goto_35
    add-int/lit8 v3, v3, -0x1

    move v2, v0

    goto :goto_1b

    .line 614
    :cond_39
    const/4 v0, 0x0

    move v1, v0

    goto :goto_9

    .line 620
    :cond_3c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v4, v0, v7}, Lfr/testudo/spacecorsair/mod/ModCcef;->dress(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;IF)V

    .line 621
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_f1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 622
    :goto_5f
    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v5, v0, v5

    if-gez v5, :cond_7a

    iget v5, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    mul-float/2addr v5, v0

    iput v5, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v0, v5

    iput v0, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->lifeInPourc:F

    iget-object v0, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    if-eqz v0, :cond_7a

    iget-object v0, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->lifeBar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

    iget v5, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->lifeInPourc:F

    invoke-virtual {v0, v5}, Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;->setValue(F)V

    .line 623
    :cond_7a
    iget-object v0, v4, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide v10, 0x408c200000000000L    # 900.0

    mul-double/2addr v8, v10

    const-wide v10, 0x407c200000000000L    # 450.0

    sub-double/2addr v8, v10

    double-to-float v5, v8

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    const-wide v10, 0x408c200000000000L    # 900.0

    mul-double/2addr v8, v10

    const-wide v10, 0x407c200000000000L    # 450.0

    sub-double/2addr v8, v10

    double-to-float v6, v8

    invoke-virtual {v0, v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 624
    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->updateSapCoords()V

    .line 625
    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->addToCurrentLevel()V

    .line 626
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModElite;->ccefLanded(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    .line 627
    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initChasePlayer()Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 628
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    const/4 v0, 0x4

    new-array v6, v0, [F

    const/4 v0, 0x0

    const/4 v8, 0x0

    aput v8, v6, v0

    const/4 v0, 0x1

    const/4 v8, 0x0

    aput v8, v6, v0

    const/4 v0, 0x2

    const/4 v8, 0x0

    aput v8, v6, v0

    const/4 v8, 0x3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v10, v12

    if-gez v0, :cond_f5

    const/high16 v0, -0x40800000    # -1.0f

    :goto_d1
    aput v0, v6, v8

    invoke-virtual {v5, v4, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 630
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 631
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_ed

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 632
    :cond_ed
    add-int/lit8 v0, v2, 0x1

    goto/16 :goto_35

    .line 621
    :cond_f1
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_5f

    .line 628
    :cond_f5
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_d1

    .line 634
    :cond_f8
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->ccefLandingDone()V

    .line 635
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    if-eqz v0, :cond_262

    .line 636
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    const/4 v3, 0x0

    sget v4, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v0, v0, v3

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    sget v3, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    new-instance v4, Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v4, v5, v6}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-static {v0, v3, v4, v7}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->spawnCcef(Ljava/lang/String;ILfr/testudo/spacecorsair/engine/Vector2;F)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 637
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v3, :cond_262

    .line 638
    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 639
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    .line 640
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    const-string v3, "CCEF Titan"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->specificName:Ljava/lang/String;

    .line 641
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->specificName:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPoliceTitan;->rename(Ljava/lang/String;)V

    .line 642
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_157

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v3, v3, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    mul-float/2addr v3, v4

    iput v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    const/high16 v3, 0x42c80000    # 100.0f

    sget v4, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    mul-float/2addr v3, v4

    iput v3, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeInPourc:F

    .line 643
    :cond_157
    add-int/lit8 v2, v2, 0x1

    move v6, v2

    .line 646
    :goto_15a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 647
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_169

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    if-eqz v0, :cond_25a

    .line 648
    :cond_169
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_1bf

    .line 649
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "landing gave up on "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    if-eqz v0, :cond_1bc

    const-string v0, " + titan"

    :goto_18e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 650
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 651
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 652
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    .line 653
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    .line 654
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c6

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-nez v0, :cond_1c6

    const-string v0, "landing failed"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->end(Ljava/lang/String;Z)V

    .line 667
    :goto_1bb
    return-void

    .line 649
    :cond_1bc
    const-string v0, ""

    goto :goto_18e

    .line 655
    :cond_1bf
    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const-wide/16 v2, 0x1f4

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    .line 657
    :cond_1c6
    :goto_1c6
    if-lez v6, :cond_1cb

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    .line 658
    :cond_1cb
    if-lez v6, :cond_1db

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v2, 0x45160000    # 2400.0f

    const/high16 v3, 0x3e800000    # 0.25f

    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModFx;->arrival(Lfr/testudo/spacecorsair/engine/Vector2;FFFF)V

    .line 659
    :cond_1db
    if-lez v6, :cond_21e

    if-eqz v1, :cond_21e

    .line 660
    const-string v0, "warp_in"

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f333333    # 0.7f

    const-wide/16 v4, 0x5dc

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 661
    const-string v0, "flagship_horn"

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f333333    # 0.7f

    const-wide/16 v4, 0xbb8

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 662
    const-string v0, "CCEF"

    const-string v1, "Local lockdown. Criminal marked for elimination"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3f666666    # 0.9f

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v5, 0xfa0

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callout(Ljava/lang/String;Ljava/lang/String;FFFI)V

    .line 663
    const-string v0, "CCEF, Central Criminal Elimination Force: we have landed. This sector is under local lockdown until the criminal is eliminated. Warping out will take longer."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 664
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V

    .line 666
    :cond_21e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "landed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (left "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    if-eqz v0, :cond_25f

    const-string v0, " + titan"

    :goto_243
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") scale "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto/16 :goto_1bb

    .line 656
    :cond_25a
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    goto/16 :goto_1c6

    .line 666
    :cond_25f
    const-string v0, ""

    goto :goto_243

    :cond_262
    move v6, v2

    goto/16 :goto_15a
.end method

.method private static landSweep(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V
    .registers 19

    .prologue
    .line 346
    move-object/from16 v0, p1

    iget-object v4, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 347
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModPolice;->factionIndex(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    .line 348
    iget v2, v4, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModPolice;->level(I)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    .line 349
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->scale(I)F

    move-result v5

    .line 350
    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v3, 0x0

    const/high16 v6, -0x3b1f0000    # -1800.0f

    invoke-direct {v2, v3, v6}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    invoke-virtual {v2, v6, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v6

    .line 351
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModCcef;->squad(I[D)[I

    move-result-object v7

    array-length v8, v7

    const/4 v2, 0x0

    move v3, v2

    :goto_47
    if-ge v3, v8, :cond_a5

    aget v2, v7, v3

    .line 352
    sget v9, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    sget v10, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    const/4 v11, 0x1

    invoke-static {v9, v2, v10, v11}, Lfr/testudo/spacecorsair/mod/ModPolice;->build(IIIZ)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v9

    .line 353
    if-nez v9, :cond_5a

    .line 351
    :goto_56
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_47

    .line 354
    :cond_5a
    invoke-static {v9, v2, v5}, Lfr/testudo/spacecorsair/mod/ModCcef;->dress(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;IF)V

    .line 355
    iget-object v2, v9, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v6}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide v12, 0x408c200000000000L    # 900.0

    mul-double/2addr v10, v12

    const-wide v12, 0x407c200000000000L    # 450.0

    sub-double/2addr v10, v12

    double-to-float v10, v10

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    const-wide v14, 0x408c200000000000L    # 900.0

    mul-double/2addr v12, v14

    const-wide v14, 0x407c200000000000L    # 450.0

    sub-double/2addr v12, v14

    double-to-float v11, v12

    invoke-virtual {v2, v10, v11}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 356
    invoke-virtual {v9}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->updateSapCoords()V

    .line 357
    invoke-virtual {v9}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->addToCurrentLevel()V

    .line 358
    invoke-static {v9}, Lfr/testudo/spacecorsair/mod/ModElite;->ccefLanded(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    .line 359
    iget-object v2, v9, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->nearestCriminal(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v2

    .line 360
    if-eqz v2, :cond_a2

    :goto_99
    invoke-virtual {v9, v2}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    .line 361
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_56

    :cond_a2
    move-object/from16 v2, p2

    .line 360
    goto :goto_99

    .line 363
    :cond_a5
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModElite;->ccefLandingDone()V

    .line 364
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b9

    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    const-string v2, "sweep: no hull could be built"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 373
    :goto_b8
    return-void

    .line 365
    :cond_b9
    const/4 v2, 0x2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    .line 366
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepClock:J

    .line 367
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepIdle:J

    .line 368
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 369
    const/high16 v2, 0x45160000    # 2400.0f

    const/high16 v3, 0x3e800000    # 0.25f

    const v5, 0x3f666666    # 0.9f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v2, v3, v5, v7}, Lfr/testudo/spacecorsair/mod/ModFx;->arrival(Lfr/testudo/spacecorsair/engine/Vector2;FFFF)V

    .line 370
    const-string v2, "warp_in"

    const/high16 v3, 0x3f800000    # 1.0f

    const v5, 0x3f333333    # 0.7f

    const-wide/16 v6, 0x5dc

    invoke-static {v2, v3, v5, v6, v7}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 371
    const-string v2, "CCEF, Central Criminal Elimination Force: sweep in progress. Criminal ships in this zone will be eliminated. Do not interfere."

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 372
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sweep landed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_b8
.end method

.method static lightSize(Lfr/testudo/spacecorsair/business/Element;)F
    .registers 3

    .prologue
    .line 1093
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const v1, 0x3f333333    # 0.7f

    div-float/2addr v0, v1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method static lights(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 14

    .prologue
    const v7, 0x3f666666    # 0.9f

    const/high16 v6, 0x3e800000    # 0.25f

    const v11, 0x3df5c28f    # 0.12f

    const/4 v5, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 1081
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x578

    rem-long/2addr v0, v2

    .line 1082
    const-wide/16 v2, 0x2bc

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x8c

    cmp-long v0, v0, v2

    if-gez v0, :cond_80

    move v9, v8

    .line 1083
    :goto_1c
    const/high16 v0, 0x42200000    # 40.0f

    const v1, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1084
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    neg-float v2, p1

    mul-float/2addr v2, v11

    neg-float v4, p1

    const v10, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v4, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1085
    const-string v0, "fx_core"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v10, 0x1

    move v4, v3

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1086
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    mul-float v2, p1, v11

    neg-float v4, p1

    const v10, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v10

    sget-object v10, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0, v1, v2, v4, v10}, Lfr/testudo/spacecorsair/mod/ModFx;->local(Lfr/testudo/spacecorsair/engine/Vector2;FFFLfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1087
    const-string v0, "fx_core"

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->lb:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/4 v10, 0x1

    move v4, v3

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1088
    const-string v0, "fx_glow"

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, p1

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v4, p1

    const v10, 0x3d75c28f    # 0.06f

    mul-float/2addr v9, v10

    add-float/2addr v9, v11

    const/4 v10, 0x1

    invoke-static/range {v0 .. v10}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 1089
    return-void

    .line 1082
    :cond_80
    const v9, 0x3e4ccccd    # 0.2f

    goto :goto_1c
.end method

.method static livery(Ljava/lang/String;FLfr/testudo/spacecorsair/display/Drawable;)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 7

    .prologue
    .line 1045
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ccef_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v1

    .line 1046
    if-eqz v1, :cond_26

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModArt$Art;

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v2, p1, p1}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lfr/testudo/spacecorsair/mod/ModArt$Art;-><init>(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/display/Texture;Z)V
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_24} :catch_25

    .line 1050
    :goto_24
    return-object v0

    .line 1047
    :catch_25
    move-exception v0

    .line 1050
    :cond_26
    if-nez p2, :cond_2a

    const/4 v0, 0x0

    goto :goto_24

    :cond_2a
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;

    invoke-direct {v0, p2}, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;-><init>(Lfr/testudo/spacecorsair/display/Drawable;)V

    goto :goto_24
.end method

.method private static lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V
    .registers 7

    .prologue
    .line 833
    if-nez p1, :cond_39

    .line 834
    :try_start_2
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->portals:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfr/testudo/spacecorsair/business/world/Portal;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lfr/testudo/spacecorsair/business/world/Portal;->jump_countdown_time:I

    goto :goto_c

    .line 848
    :catch_31
    move-exception v0

    .line 851
    :cond_32
    :goto_32
    return-void

    .line 835
    :cond_33
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->portals:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    goto :goto_32

    .line 838
    :cond_39
    if-eqz p0, :cond_32

    .line 839
    iget-object v2, p0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 840
    const/4 v0, 0x0

    move v1, v0

    :goto_3f
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_32

    .line 841
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 842
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/world/Portal;

    if-nez v3, :cond_53

    .line 840
    :cond_4f
    :goto_4f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3f

    .line 843
    :cond_53
    check-cast v0, Lfr/testudo/spacecorsair/business/world/Portal;

    .line 844
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->portals:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f

    .line 845
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->portals:Ljava/util/WeakHashMap;

    iget v4, v0, Lfr/testudo/spacecorsair/business/world/Portal;->jump_countdown_time:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    iget v3, v0, Lfr/testudo/spacecorsair/business/world/Portal;->jump_countdown_time:I

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModCcef;->warpTime(IZ)I

    move-result v3

    iput v3, v0, Lfr/testudo/spacecorsair/business/world/Portal;->jump_countdown_time:I
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_71} :catch_31

    goto :goto_4f
.end method

.method static lockdown()Z
    .registers 2

    .prologue
    .line 215
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    if-eqz v0, :cond_10

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_e

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static log(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ccef "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->log(Ljava/lang/String;)V

    .line 1241
    return-void
.end method

.method private static nearestCriminal(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;
    .registers 9

    .prologue
    const/4 v4, 0x0

    .line 274
    :try_start_1
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 276
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 277
    const/4 v0, 0x0

    move v5, v0

    move-object v3, v4

    :goto_f
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_37

    .line 278
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 279
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->criminal(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_27

    move-object v0, v3

    .line 277
    :goto_22
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move-object v3, v0

    goto :goto_f

    .line 280
    :cond_27
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, p0}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 281
    cmpg-float v7, v2, v1

    if-gez v7, :cond_38

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_33} :catch_35

    move v1, v2

    goto :goto_22

    .line 284
    :catch_35
    move-exception v0

    move-object v3, v4

    .line 285
    :cond_37
    return-object v3

    :cond_38
    move-object v0, v3

    goto :goto_22
.end method

.method private static onLevel(Lfr/testudo/spacecorsair/game/levels/LevelId;)V
    .registers 11

    .prologue
    const/4 v9, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v8, 0x0

    .line 576
    invoke-static {v9, v3}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V

    .line 577
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_13

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_42

    :cond_13
    move v2, v4

    .line 578
    :goto_14
    if-eqz v2, :cond_68

    .line 579
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1c
    :goto_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget v6, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_1c

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->classOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v6

    iget v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_44

    iget v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    iget v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->maxLife:F

    div-float v0, v7, v0

    :goto_3e
    invoke-static {v6, v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->queue(IF)V

    goto :goto_1c

    :cond_42
    move v2, v3

    .line 577
    goto :goto_14

    :cond_44
    move v0, v1

    .line 579
    goto :goto_3e

    .line 580
    :cond_46
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_68

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_68

    sput-boolean v4, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_66

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v1, v1, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    div-float v1, v0, v1

    :cond_66
    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    .line 582
    :cond_68
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 583
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 584
    sput-object v9, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 585
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearSweep(Z)V

    .line 586
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 587
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    .line 588
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v0, :cond_8b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->restore()V

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v0, :cond_8a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->rollSweep(Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 591
    :cond_8a
    :goto_8a
    return-void

    .line 589
    :cond_8b
    if-eqz v2, :cond_9b

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->follows(I)Z

    move-result v0

    if-nez v0, :cond_9b

    const-string v0, "trail lost"

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModCcef;->end(Ljava/lang/String;Z)V

    goto :goto_8a

    .line 590
    :cond_9b
    if-eqz v2, :cond_8a

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    sput v4, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hunt follows into "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_8a
.end method

.method static pay(Lfr/testudo/spacecorsair/mod/ModJournal;[Ljava/lang/String;Z)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 701
    const-class v1, Lfr/testudo/spacecorsair/mod/ModQol;

    monitor-enter v1

    .line 702
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModJournal;->grant(Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result v2

    .line 703
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->award(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    .line 704
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    if-nez v0, :cond_19

    const-wide/16 v4, 0x0

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModCcef;->retryAt:J
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_3a

    .line 705
    :cond_19
    if-eqz v2, :cond_20

    .line 706
    :try_start_1b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->loadInbox(Landroid/content/SharedPreferences;)V
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_20} :catch_22
    .catchall {:try_start_1b .. :try_end_20} :catchall_3a

    .line 708
    :cond_20
    :goto_20
    :try_start_20
    monitor-exit v1

    return v2

    .line 706
    :catch_22
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "receipt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_20

    .line 709
    :catchall_3a
    move-exception v0

    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_20 .. :try_end_3c} :catchall_3a

    throw v0
.end method

.method static playerDied()V
    .registers 2

    .prologue
    .line 222
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->diedSinceTitan:Z

    .line 223
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_d

    const-string v0, "player destroyed"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->end(Ljava/lang/String;Z)V

    .line 224
    :cond_d
    return-void
.end method

.method public static playerHit(FZZ)F
    .registers 7

    .prologue
    .line 150
    if-nez p1, :cond_3

    .line 152
    :goto_2
    return p0

    .line 151
    :cond_3
    const-string v0, "ccef.player_dmg"

    const v1, 0x3f933333    # 1.15f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    mul-float/2addr v0, p0

    .line 152
    if-eqz p2, :cond_18

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->dmgTaken()F

    move-result v1

    mul-float/2addr v0, v1

    :cond_18
    move p0, v0

    goto :goto_2
.end method

.method private static prey(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;
    .registers 9

    .prologue
    const/4 v4, 0x0

    .line 949
    if-nez p0, :cond_5

    move-object v3, v4

    .line 963
    :cond_4
    :goto_4
    return-object v3

    .line 951
    :cond_5
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v6, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 953
    const v1, 0x44bb8000    # 1500.0f

    .line 954
    const/4 v0, 0x0

    move v5, v0

    move-object v3, v4

    :goto_13
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_4

    .line 955
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 956
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_65

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_65

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v7, 0x0

    cmpg-float v2, v2, v7

    if-lez v2, :cond_65

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_65

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_65

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_65

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_4c

    move-object v0, v3

    .line 954
    :goto_47
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move-object v3, v0

    goto :goto_13

    .line 957
    :cond_4c
    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;

    if-eqz v2, :cond_52

    move-object v0, v3

    goto :goto_47

    .line 958
    :cond_52
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->distance(Lfr/testudo/spacecorsair/engine/Vector2;)F

    move-result v2

    .line 959
    cmpg-float v7, v2, v1

    if-gez v7, :cond_65

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_60} :catch_62

    move v1, v2

    goto :goto_47

    .line 962
    :catch_62
    move-exception v0

    move-object v3, v4

    .line 963
    goto :goto_4

    :cond_65
    move-object v0, v3

    goto :goto_47
.end method

.method private static provoke()V
    .registers 15

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    const/4 v14, 0x0

    const/4 v2, 0x0

    .line 399
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v5, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 400
    if-eqz v5, :cond_f

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_10

    .line 436
    :cond_f
    :goto_f
    return-void

    .line 401
    :cond_10
    const-string v0, "sweep provoked: hunt"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 402
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPolice;->guestHeatLeads()Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->guestPrime:Z

    .line 403
    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 404
    const-wide/16 v6, 0x0

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 405
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    .line 406
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    .line 407
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    .line 408
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 409
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 410
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    .line 411
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    .line 412
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    .line 413
    const-wide/16 v6, 0x4e20

    sput-wide v6, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    .line 414
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_49
    :goto_49
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 415
    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v3, :cond_49

    iget v3, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    cmpg-float v3, v3, v14

    if-lez v3, :cond_49

    .line 416
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCcef;->st:Ljava/util/WeakHashMap;

    const/4 v3, 0x4

    new-array v8, v3, [F

    const/4 v3, 0x0

    const/4 v9, 0x0

    aput v9, v8, v3

    const/4 v3, 0x1

    const/4 v9, 0x0

    aput v9, v8, v3

    const/4 v3, 0x2

    const/4 v9, 0x0

    aput v9, v8, v3

    const/4 v9, 0x3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    cmpg-double v3, v10, v12

    if-gez v3, :cond_8d

    const/high16 v3, -0x40800000    # -1.0f

    :goto_82
    aput v3, v8, v9

    invoke-virtual {v7, v0, v8}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initChasePlayer()Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    goto :goto_49

    .line 433
    :catch_8b
    move-exception v0

    goto :goto_f

    :cond_8d
    move v3, v4

    .line 417
    goto :goto_82

    .line 420
    :cond_8f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 421
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    .line 422
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f0

    move v0, v1

    :goto_a0
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    .line 423
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    .line 424
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModPolice;->ccefStandDown(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 425
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearPolice()V

    .line 426
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModCcef;->arrival(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 427
    const-string v0, "Incoming transmission from the Human Intergalactic Council: for the crimes you have committed, you are sentenced to termination. The sentence will be carried out without delay."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 428
    const-string v0, "CCEF, Central Criminal Elimination Force: we have landed. This sector is under local lockdown until the criminal is eliminated. Warping out will take longer."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 429
    const-string v0, "CCEF"

    const-string v1, "Local lockdown. Criminal marked for elimination"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x3e800000    # 0.25f

    const v3, 0x3f666666    # 0.9f

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v5, 0xfa0

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTitanAI;->callout(Ljava/lang/String;Ljava/lang/String;FFFI)V

    .line 430
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/SoundManager;->playDanger()V

    .line 431
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V

    .line 432
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V
    :try_end_ee
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_ee} :catch_8b

    goto/16 :goto_f

    :cond_f0
    move v0, v2

    .line 422
    goto :goto_a0
.end method

.method private static queue(IF)V
    .registers 5

    .prologue
    .line 512
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 513
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    const v1, 0x3d4ccccd    # 0.05f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 514
    return-void
.end method

.method private static queueFresh()V
    .registers 6

    .prologue
    const/4 v0, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 503
    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    .line 504
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 505
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 506
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->squad(I[D)[I

    move-result-object v1

    array-length v2, v1

    :goto_19
    if-ge v0, v2, :cond_32

    aget v3, v1, v0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->toLandLife:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 507
    :cond_32
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    .line 508
    sput v5, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    .line 509
    return-void
.end method

.method public static radar(Lfr/testudo/spacecorsair/engine/RenderQueue;Lfr/testudo/spacecorsair/engine/Vector2;ZFFLfr/testudo/spacecorsair/business/Element;)Z
    .registers 15

    .prologue
    const v8, 0x3f4ccccd    # 0.8f

    .line 1098
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockdown()Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x0

    .line 1109
    :goto_a
    return v0

    .line 1100
    :cond_b
    :try_start_b
    invoke-static {p5}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1101
    const v0, 0x4019999a    # 2.4f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x4061800000000000L    # 140.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v1, v8

    add-float/2addr v0, v1

    .line 1102
    const/high16 v3, 0x3e800000    # 0.25f

    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, p4, v0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v7}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToPointWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZFFFFF)V

    .line 1103
    const v3, 0x3d4ccccd    # 0.05f

    const v4, 0x3dcccccd    # 0.1f

    const v5, 0x3df5c28f    # 0.12f

    const/high16 v6, 0x3f800000    # 1.0f

    const v0, 0x3fb33333    # 1.4f

    mul-float v7, p4, v0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v7}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToPointWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZFFFFF)V

    .line 1104
    const/high16 v3, 0x3e800000    # 0.25f

    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v7, p4, v8

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v7}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToPointWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZFFFFF)V
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_5e} :catch_60

    .line 1109
    :cond_5e
    :goto_5e
    const/4 v0, 0x1

    goto :goto_a

    .line 1106
    :catch_60
    move-exception v0

    goto :goto_5e
.end method

.method static regularTitanKilled()V
    .registers 4

    .prologue
    .line 460
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_5

    .line 474
    :goto_4
    return-void

    .line 462
    :cond_5
    :try_start_5
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 463
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->setOrigin(Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 464
    const/4 v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 465
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 466
    const/4 v1, 0x0

    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    .line 467
    const/4 v1, 0x0

    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    .line 468
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    .line 469
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V

    .line 470
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "trigger: titan killed in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_39} :catch_3a

    goto :goto_4

    .line 471
    :catch_3a
    move-exception v0

    goto :goto_4
.end method

.method private static restore()V
    .registers 5

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x5

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 1174
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->restored:Z

    if-eqz v2, :cond_9

    .line 1194
    :cond_8
    :goto_8
    return-void

    .line 1175
    :cond_9
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModCcef;->restored:Z

    .line 1177
    :try_start_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1178
    if-nez v2, :cond_67

    .line 1179
    :goto_11
    if-eqz v0, :cond_8

    .line 1180
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1181
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    .line 1182
    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    .line 1183
    const/4 v2, 0x2

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 1184
    const-string v2, "1"

    const/4 v3, 0x3

    aget-object v3, v0, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    .line 1185
    const/4 v2, 0x4

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    .line 1186
    array-length v2, v0

    if-le v2, v4, :cond_6f

    const/4 v2, 0x5

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_52
    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    .line 1187
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->queueFresh()V

    .line 1188
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->guestPrime:Z

    .line 1189
    const/4 v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 1190
    const-string v0, "restored pending hunt"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_62} :catch_63

    goto :goto_8

    .line 1191
    :catch_63
    move-exception v0

    .line 1192
    sput v1, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    goto :goto_8

    .line 1178
    :cond_67
    :try_start_67
    const-string v0, "ccef_pending"

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_67 .. :try_end_6d} :catch_63

    move-result-object v0

    goto :goto_11

    :cond_6f
    move v0, v1

    .line 1186
    goto :goto_52
.end method

.method private static rollSweep(Lfr/testudo/spacecorsair/game/levels/LevelId;)V
    .registers 5

    .prologue
    .line 291
    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearSweep(Z)V

    .line 293
    if-eqz p0, :cond_1b

    :try_start_6
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1b

    iget v0, p0, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->safe(Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSector;->lawless(Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepZone(IZZ)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 300
    :cond_1b
    :goto_1b
    return-void

    .line 294
    :cond_1c
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3fb99999a0000000L    # 0.10000000149011612

    cmpl-double v0, v0, v2

    if-gez v0, :cond_1b

    .line 295
    const-wide/16 v0, 0x3a98

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->armSweep(J)V

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sweep armed in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_44} :catch_45

    goto :goto_1b

    .line 297
    :catch_45
    move-exception v0

    goto :goto_1b
.end method

.method private static save()V
    .registers 6

    .prologue
    .line 1162
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1163
    if-nez v0, :cond_7

    .line 1169
    :goto_6
    return-void

    .line 1164
    :cond_7
    sget v1, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v1, :cond_1b

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ccef_pending"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6

    .line 1166
    :catch_19
    move-exception v0

    goto :goto_6

    .line 1165
    :cond_1b
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ccef_pending"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    if-eqz v0, :cond_77

    const/4 v0, 0x1

    :goto_4f
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_76} :catch_19

    goto :goto_6

    :cond_77
    const/4 v0, 0x0

    goto :goto_4f
.end method

.method public static scale(I)F
    .registers 4

    .prologue
    .line 84
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3d4ccccd    # 0.05f

    const/4 v2, 0x0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private static scanShots(Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 8

    .prologue
    .line 904
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 905
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->shotScan:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x64

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 917
    :cond_e
    return-void

    .line 906
    :cond_f
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shotScan:J

    .line 907
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 909
    iget-object v2, p0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    .line 910
    const/4 v0, 0x0

    move v1, v0

    :goto_1a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v3, 0x30

    if-ge v0, v3, :cond_e

    .line 911
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 912
    instance-of v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v3, :cond_38

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v3, :cond_3c

    .line 910
    :cond_38
    :goto_38
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1a

    .line 913
    :cond_3c
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    .line 914
    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v3, :cond_38

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v3, v3, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v3, :cond_50

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 915
    :cond_50
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->shots:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38
.end method

.method public static screenFar(FF)F
    .registers 3

    .prologue
    .line 121
    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, p1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method public static secondarySlot(I)Z
    .registers 3

    .prologue
    .line 157
    rem-int/lit8 v0, p0, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method private static setOrigin(Lfr/testudo/spacecorsair/game/levels/LevelId;)V
    .registers 2

    .prologue
    .line 496
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->factionIndex(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->fi:I

    .line 497
    if-nez p0, :cond_19

    const/4 v0, 0x1

    :goto_9
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->level(I)I

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->lv:I

    .line 498
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPolice;->guestHeatLeads()Z

    move-result v0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->guestPrime:Z

    .line 499
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->queueFresh()V

    .line 500
    return-void

    .line 497
    :cond_19
    iget v0, p0, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    goto :goto_9
.end method

.method private static settle(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 713
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 714
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModCcef;->retryAt:J

    cmp-long v1, v2, v4

    if-gez v1, :cond_c

    .line 736
    :cond_b
    :goto_b
    return-void

    .line 715
    :cond_c
    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->retryAt:J

    .line 717
    :try_start_11
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModJournal;->current()Lfr/testudo/spacecorsair/mod/ModJournal;

    move-result-object v1

    .line 718
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModJournal;->victory(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 719
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/String;

    .line 720
    :goto_22
    array-length v3, v2

    if-ge v0, v3, :cond_30

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v3, v3, v0

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 721
    :cond_30
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    .line 722
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    .line 723
    invoke-static {v1, v2, v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->pay(Lfr/testudo/spacecorsair/mod/ModJournal;[Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_63

    .line 724
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    if-nez v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_b

    const-string v0, "invalid reward"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->end(Ljava/lang/String;Z)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_4a} :catch_4b

    goto :goto_b

    .line 733
    :catch_4b
    move-exception v0

    .line 734
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reward: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_b

    .line 727
    :cond_63
    :try_start_63
    const-string v1, "squad destroyed"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->end(Ljava/lang/String;Z)V

    .line 728
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    if-nez v1, :cond_73

    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->achieve()V

    .line 729
    :cond_73
    const-string v1, ","

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 730
    const-string v2, "ai"

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->receipt(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModNotify;->push(Ljava/lang/String;Ljava/lang/String;)V

    .line 731
    invoke-static {v1, p0}, Lfr/testudo/spacecorsair/mod/ModQol;->showCredits(ILfr/testudo/spacecorsair/business/Element;)V

    .line 732
    invoke-static {v1}, Lfr/testudo/spacecorsair/game/achievements/AchievementEventListener;->onPlayerEarnMoney(I)V
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_8f} :catch_4b

    goto/16 :goto_b
.end method

.method public static shieldRate(F)F
    .registers 2

    .prologue
    .line 823
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->guestChase()Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->levelShield()F

    move-result v0

    mul-float/2addr v0, p0

    :goto_11
    return v0

    :cond_12
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_11
.end method

.method public static side(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)I
    .registers 5

    .prologue
    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 891
    sget v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-ne v2, v0, :cond_22

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isSweeper(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    if-eqz p1, :cond_22

    .line 892
    iget-boolean v2, p1, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_18

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_1a

    :cond_18
    const/4 v0, 0x1

    .line 896
    :cond_19
    :goto_19
    return v0

    .line 893
    :cond_1a
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCcef;->criminal(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_19

    move v0, v1

    goto :goto_19

    .line 895
    :cond_22
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->chase()Z

    move-result v2

    if-eqz v2, :cond_36

    if-eqz p0, :cond_36

    if-eqz p1, :cond_36

    instance-of v2, p1, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_36

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    :cond_36
    move v0, v1

    goto :goto_19

    .line 896
    :cond_38
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCcef;->isCcef(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4a

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_4a

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    :cond_4a
    move v0, v1

    goto :goto_19
.end method

.method private static snapshot()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 230
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v0

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_2a

    const/4 v0, 0x1

    :goto_13
    add-int/2addr v0, v2

    new-array v2, v0, [Ljava/lang/Object;

    move v0, v1

    .line 231
    :goto_17
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_2c

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_2a
    move v0, v1

    .line 230
    goto :goto_13

    .line 232
    :cond_2c
    :goto_2c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_46

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    .line 233
    :cond_46
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_51

    array-length v0, v2

    add-int/lit8 v0, v0, -0x1

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    aput-object v1, v2, v0

    .line 234
    :cond_51
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->members:[Ljava/lang/Object;

    .line 235
    return-void
.end method

.method static speed()F
    .registers 4

    .prologue
    .line 105
    const-string v0, "ccef.speed"

    const v1, 0x3faccccd    # 1.35f

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    return v0
.end method

.method public static squad(I[D)[I
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 94
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->extras(I)I

    move-result v3

    .line 95
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    array-length v1, v1

    add-int/2addr v1, v3

    new-array v4, v1, [I

    .line 96
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    array-length v2, v2

    invoke-static {v1, v0, v4, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v2, v0

    .line 97
    :goto_14
    if-ge v2, v3, :cond_3f

    .line 98
    if-eqz p1, :cond_3a

    array-length v0, p1

    if-ge v2, v0, :cond_3a

    aget-wide v0, p1, v2

    .line 99
    :goto_1d
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    array-length v5, v5

    add-int/2addr v5, v2

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    sget-object v7, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    array-length v7, v7

    add-int/lit8 v7, v7, -0x1

    sget-object v8, Lfr/testudo/spacecorsair/mod/ModCcef;->SQUAD:[I

    array-length v8, v8

    int-to-double v8, v8

    mul-double/2addr v0, v8

    double-to-int v0, v0

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    aget v0, v6, v0

    aput v0, v4, v5

    .line 97
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_14

    .line 98
    :cond_3a
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    goto :goto_1d

    .line 101
    :cond_3f
    return-object v4
.end method

.method private static start(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    .line 594
    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 595
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    .line 596
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->warpInMs()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    .line 597
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->ccefStandDown(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 598
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearPolice()V

    .line 599
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->at:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->arrival(Lfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 600
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2c

    .line 601
    const-string v0, "Incoming transmission from the Human Intergalactic Council: for the crimes you have committed, you are sentenced to termination. The sentence will be carried out without delay."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 603
    :cond_2c
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/SoundManager;->playDanger()V

    .line 604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "countdown "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, clock "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 605
    return-void
.end method

.method static steer(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/engine/Vector2;JF)V
    .registers 13

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 1011
    iget v0, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    .line 1012
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1013
    div-float v2, p4, v2

    const v3, 0x3c449ba6    # 0.012f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1014
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v3, v4

    const/high16 v4, 0x435c0000    # 220.0f

    div-float/2addr v3, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 1015
    iget-object v4, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    mul-float/2addr v0, v2

    iget-object v5, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v0, v5

    mul-float/2addr v0, v3

    mul-float/2addr v1, v2

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v3

    invoke-virtual {v4, v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 1016
    return-void
.end method

.method public static survived(J)Z
    .registers 6

    .prologue
    .line 111
    const-string v0, "ccef.survive_s"

    const/high16 v1, 0x42f00000    # 120.0f

    const/high16 v2, 0x41f00000    # 30.0f

    const/high16 v3, 0x44610000    # 900.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_16

    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method private static sweepTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/Level;J)V
    .registers 14

    .prologue
    const-wide/16 v4, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x1

    .line 310
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-nez v0, :cond_a

    .line 343
    :cond_9
    :goto_9
    return-void

    .line 311
    :cond_a
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-ne v0, v1, :cond_40

    .line 312
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_9

    .line 313
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepLeft:J

    sub-long/2addr v0, p2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepLeft:J

    .line 314
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepLeft:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_9

    .line 315
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->nearestCriminal(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v0

    .line 316
    if-nez v0, :cond_3c

    .line 317
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepTries:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepTries:I

    const/16 v1, 0xc

    if-lt v0, v1, :cond_37

    sput v6, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    const-string v0, "sweep: no criminals here"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_9

    .line 318
    :cond_37
    const-wide/16 v0, 0x1388

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepLeft:J

    goto :goto_9

    .line 321
    :cond_3c
    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->landSweep(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    goto :goto_9

    .line 324
    :cond_40
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepClock:J

    add-long/2addr v2, p2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepClock:J

    .line 326
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    move v2, v6

    :goto_4f
    if-ltz v3, :cond_a0

    .line 327
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 328
    iget-boolean v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-nez v7, :cond_63

    iget v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    cmpg-float v7, v7, v9

    if-gtz v7, :cond_70

    :cond_63
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    move v0, v2

    .line 326
    :goto_6c
    add-int/lit8 v3, v3, -0x1

    move v2, v0

    goto :goto_4f

    .line 329
    :cond_70
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->immune(Lfr/testudo/spacecorsair/business/Element;)V

    .line 330
    iget-object v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 331
    if-eqz v7, :cond_91

    iget-boolean v8, v7, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v8, :cond_91

    iget v8, v7, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v8, v8, v9

    if-lez v8, :cond_91

    iget-boolean v8, v7, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v8, :cond_91

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v8

    if-nez v8, :cond_91

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModCcef;->criminal(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v7

    if-nez v7, :cond_9e

    .line 332
    :cond_91
    iget-object v7, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModCcef;->nearestCriminal(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v7

    .line 333
    if-eqz v7, :cond_fa

    invoke-virtual {v0, v7}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    move v0, v1

    goto :goto_6c

    :cond_9e
    move v0, v1

    .line 334
    goto :goto_6c

    .line 336
    :cond_a0
    if-eqz v2, :cond_b7

    move-wide v2, v4

    :goto_a3
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepIdle:J

    .line 337
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bb

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearSweep(Z)V

    const-string v0, "sweep: squad lost"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 336
    :cond_b7
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepIdle:J

    add-long/2addr v2, p2

    goto :goto_a3

    .line 338
    :cond_bb
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepIdle:J

    const-wide/16 v4, 0x2710

    cmp-long v0, v2, v4

    if-gez v0, :cond_cc

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepClock:J

    const-wide/32 v4, 0x2bf20

    cmp-long v0, v2, v4

    if-ltz v0, :cond_9

    .line 339
    :cond_cc
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sweep done after "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepClock:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 340
    :try_start_ea
    const-string v0, "CCEF: sweep complete. This zone has been cleared of criminals."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V
    :try_end_f3
    .catch Ljava/lang/Throwable; {:try_start_ea .. :try_end_f3} :catch_f8

    .line 341
    :goto_f3
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearSweep(Z)V

    goto/16 :goto_9

    .line 340
    :catch_f8
    move-exception v0

    goto :goto_f3

    :cond_fa
    move v0, v2

    goto/16 :goto_6c
.end method

.method public static sweepZone(IZZ)Z
    .registers 4

    .prologue
    .line 252
    const/16 v0, 0x14

    if-lt p0, v0, :cond_a

    if-nez p1, :cond_a

    if-nez p2, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 10

    .prologue
    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 1201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1202
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModCcef;->testAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3e8

    cmp-long v1, v4, v6

    if-gez v1, :cond_12

    .line 1237
    :cond_11
    :goto_11
    return-void

    .line 1203
    :cond_12
    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->testAt:J

    .line 1204
    const-string v1, "corsair_ccef"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    .line 1205
    if-eqz v1, :cond_44

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->testOn:Z

    if-nez v2, :cond_44

    sget v2, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v2, :cond_44

    .line 1207
    :try_start_24
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->setOrigin(Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 1208
    const/4 v2, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 1209
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 1210
    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    .line 1211
    const/4 v2, 0x0

    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    .line 1212
    const/4 v2, 0x0

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    .line 1213
    const-string v2, "test trigger"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_44} :catch_b6

    .line 1218
    :cond_44
    :goto_44
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->testOn:Z

    .line 1219
    const-string v1, "corsair_ccef_sweep"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    .line 1220
    if-eqz v1, :cond_64

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->testSweep:Z

    if-nez v2, :cond_64

    sget v2, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v2, :cond_64

    sget v2, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-nez v2, :cond_64

    const-wide/16 v2, 0xbb8

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModCcef;->armSweep(J)V

    const-string v2, "test sweep"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 1221
    :cond_64
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->testSweep:Z

    .line 1224
    :try_start_66
    const-string v1, "corsair_ccef_god"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7b

    const/4 v1, 0x1

    iput-boolean v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->invincible:Z

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v1, v1, v8

    if-gez v1, :cond_7b

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 1225
    :cond_7b
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    if-eqz v1, :cond_11

    const-string v1, "corsair_ccef_kill"

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1226
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->members:[Ljava/lang/Object;

    move v1, v0

    .line 1227
    :goto_8a
    array-length v0, v2

    if-ge v1, v0, :cond_11

    .line 1228
    aget-object v0, v2, v1

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 1229
    if-eqz v0, :cond_9e

    iget-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_9e

    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_a2

    .line 1227
    :cond_9e
    :goto_9e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_8a

    .line 1230
    :cond_a2
    const/4 v3, 0x0

    iput-boolean v3, v0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    .line 1231
    iget v3, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v3, v4

    const v4, 0x49742400    # 1000000.0f

    add-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {v0, v3, p0, v4}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    :try_end_b2
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_b2} :catch_b3

    goto :goto_9e

    .line 1234
    :catch_b3
    move-exception v0

    goto/16 :goto_11

    .line 1214
    :catch_b6
    move-exception v2

    goto :goto_44
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 14

    .prologue
    const-wide/16 v8, 0x0

    const/4 v0, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x2

    const/4 v1, 0x1

    .line 520
    if-nez p0, :cond_9

    .line 572
    :cond_8
    :goto_8
    return-void

    .line 521
    :cond_9
    :try_start_9
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->awardLoaded:Z

    if-nez v2, :cond_1c

    .line 522
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 523
    if-eqz v2, :cond_8

    .line 524
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModJournal;->award(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    .line 525
    const/4 v2, 0x1

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModCcef;->awardLoaded:Z

    .line 527
    :cond_1c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    if-eqz v2, :cond_2a

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_8

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->settle(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto :goto_8

    .line 569
    :catch_28
    move-exception v0

    goto :goto_8

    .line 528
    :cond_2a
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v2, :cond_34

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v2, v2, v7

    if-gtz v2, :cond_38

    :cond_34
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->playerDied()V

    goto :goto_8

    .line 529
    :cond_38
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 530
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCcef;->lastLevel:Ljava/lang/Object;

    if-eq v2, v3, :cond_49

    sput-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->lastLevel:Ljava/lang/Object;

    if-nez v2, :cond_ad

    :goto_46
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->onLevel(Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 531
    :cond_49
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->test(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 532
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v0, :cond_5d

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_5d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->guestChase()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->boost(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 533
    :cond_5d
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-nez v0, :cond_76

    if-eqz v2, :cond_76

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_76

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_76

    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-eq v0, v6, :cond_76

    invoke-static {p0, v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepTick(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/game/levels/Level;J)V

    .line 534
    :cond_76
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_86

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-eqz v0, :cond_86

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->sweepPhase:I

    if-ne v0, v6, :cond_b0

    move v0, v1

    :goto_83
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearSweep(Z)V

    .line 535
    :cond_86
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_8

    if-eqz v2, :cond_8

    .line 536
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_8

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v0, :cond_8

    .line 537
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-ne v0, v1, :cond_b2

    .line 538
    iget-object v0, v2, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->safe(Lfr/testudo/spacecorsair/game/levels/LevelId;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_8

    .line 539
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->start(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto/16 :goto_8

    .line 530
    :cond_ad
    iget-object v0, v2, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    goto :goto_46

    .line 534
    :cond_b0
    const/4 v0, 0x0

    goto :goto_83

    .line 542
    :cond_b2
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    add-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 543
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->boost(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 544
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    if-nez v0, :cond_d1

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModCcef;->survived(J)Z

    move-result v0

    if-eqz v0, :cond_d1

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->achieve()V

    const-string v0, "survived 120 s"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 545
    :cond_d1
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->slowTimer:J

    sub-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->slowTimer:J

    .line 546
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->slowTimer:J

    cmp-long v0, v0, v8

    if-gtz v0, :cond_fc

    const-wide/16 v0, 0x3e8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->slowTimer:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clearPolice()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockdown()Z

    move-result v0

    if-eqz v0, :cond_ed

    const/4 v0, 0x1

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->lockPortals(Lfr/testudo/spacecorsair/game/levels/Level;Z)V

    :cond_ed
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    const-wide/16 v4, 0x5

    rem-long/2addr v0, v4

    cmp-long v0, v0, v8

    if-nez v0, :cond_fc

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V

    .line 547
    :cond_fc
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-ne v0, v6, :cond_112

    .line 548
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    sub-long/2addr v0, p1

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    .line 549
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    cmp-long v0, v0, v8

    if-gtz v0, :cond_10e

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->land(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 550
    :cond_10e
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landed:Z

    if-eqz v0, :cond_8

    .line 552
    :cond_112
    invoke-static {v2, p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->scanShots(Lfr/testudo/spacecorsair/game/levels/Level;Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 553
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_11e
    if-ltz v1, :cond_189

    .line 554
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    .line 555
    iget v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->life:F

    cmpg-float v2, v2, v7

    if-gtz v2, :cond_158

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ship down, kills="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 553
    :goto_154
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_11e

    .line 556
    :cond_158
    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->removed:Z

    if-eqz v2, :cond_173

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->classOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModCcef;->queue(IF)V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    const-string v0, "ship lost without a kill: redeploy"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    goto :goto_154

    .line 557
    :cond_173
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->immune(Lfr/testudo/spacecorsair/business/Element;)V

    .line 558
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->policeState(Lfr/testudo/spacecorsair/business/Element;)[J

    move-result-object v2

    .line 559
    if-eqz v2, :cond_185

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModView;->outside(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-nez v3, :cond_185

    invoke-static {p0, v0, v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModPolice;->missiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;[JJ)V

    .line 560
    :cond_185
    invoke-static {v0, v1, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModCcef;->aim(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;ILfr/testudo/spacecorsair/business/player/PlayerShip;J)V

    goto :goto_154

    .line 562
    :cond_189
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_1b9

    .line 563
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    cmpg-float v0, v0, v7

    if-gtz v0, :cond_1d6

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "titan down, kills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V

    .line 567
    :cond_1b9
    :goto_1b9
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->toLand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c5

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    if-eqz v0, :cond_1f0

    :cond_1c5
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_8

    const/4 v0, 0x2

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    const-wide/16 v0, 0xbb8

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->warpLeft:J

    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->landTries:I

    goto/16 :goto_8

    .line 564
    :cond_1d6
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-eqz v0, :cond_1ea

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->snapshot()V

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanToLand:Z

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titanLife:F

    goto :goto_1b9

    .line 565
    :cond_1ea
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->immune(Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_1b9

    .line 568
    :cond_1f0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->squad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-nez v0, :cond_8

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->win(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    :try_end_1ff
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1ff} :catch_28

    goto/16 :goto_8
.end method

.method static titanEscaped(Lfr/testudo/spacecorsair/game/levels/LevelId;)V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 478
    sget v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    if-eqz v0, :cond_6

    .line 493
    :goto_5
    return-void

    .line 480
    :cond_6
    :try_start_6
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 481
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModCcef;->diedSinceTitan:Z

    if-nez v1, :cond_17

    if-eqz v0, :cond_17

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_21

    :cond_17
    const-string v0, "titan sector left by death: no hunt"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_1c} :catch_1d

    goto :goto_5

    .line 490
    :catch_1d
    move-exception v0

    .line 491
    sput v2, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    goto :goto_5

    .line 482
    :cond_21
    :try_start_21
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->setOrigin(Lfr/testudo/spacecorsair/game/levels/LevelId;)V

    .line 483
    const/4 v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->phase:I

    .line 484
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModCcef;->clock:J

    .line 485
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->kills:I

    .line 486
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModCcef;->hops:I

    .line 487
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->achGiven:Z

    .line 488
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->save()V

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "trigger: titan escaped from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_4d} :catch_1d

    goto :goto_5
.end method

.method static titanLivery(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)Lfr/testudo/spacecorsair/display/Drawable;
    .registers 5

    .prologue
    .line 1057
    if-eqz p1, :cond_8

    if-eqz p0, :cond_8

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->titan:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eq p0, v0, :cond_a

    :cond_8
    move-object v0, p1

    .line 1060
    :cond_9
    :goto_9
    return-object v0

    .line 1058
    :cond_a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->tints:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;

    .line 1059
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    iget-object v2, p1, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eq v1, v2, :cond_9

    :cond_1a
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;

    invoke-direct {v0, p1}, Lfr/testudo/spacecorsair/mod/ModCcef$Tint;-><init>(Lfr/testudo/spacecorsair/display/Drawable;)V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCcef;->tints:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9
.end method

.method static titanWarning()V
    .registers 1

    .prologue
    .line 449
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModCcef;->diedSinceTitan:Z

    .line 451
    :try_start_3
    const-string v0, "Warning: a police titan has been deployed. Destroy it or slip its pursuit and you WILL be hunted down for good."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    .line 452
    const-string v0, "titan warning"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCcef;->log(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_11} :catch_12

    .line 456
    :goto_11
    return-void

    .line 453
    :catch_12
    move-exception v0

    goto :goto_11
.end method

.method static warpInMs()J
    .registers 4

    .prologue
    .line 107
    const-string v0, "ccef.warp_in_s"

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method public static warpTime(IZ)I
    .registers 7

    .prologue
    .line 145
    if-eqz p1, :cond_14

    int-to-float v0, p0

    const-string v1, "ccef.warp_mult"

    const/high16 v2, 0x3fc00000    # 1.5f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModTune;->f(Ljava/lang/String;FFF)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    :cond_14
    return p0
.end method

.method private static win(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    .line 692
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    if-nez v0, :cond_51

    .line 693
    const-string v0, "ccef.reward_credits"

    const v1, 0x989680

    const/4 v2, 0x0

    const v3, 0x5f5e100

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTune;->i(Ljava/lang/String;III)I

    move-result v0

    .line 694
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModCcef;->victory:Ljava/lang/String;

    .line 696
    :cond_51
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->settle(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 697
    return-void
.end method
