.class public final Lfr/testudo/spacecorsair/mod/ModWreck;
.super Lfr/testudo/spacecorsair/business/Element;
.source "ModWreck.java"


# static fields
.field private static final BANDS2:[[F

.field private static final BANDS3:[[F

.field static final BLAST_PUSH:F = 0.05f

.field static final HIT_MAX:F = 0.1f

.field static final HIT_STOP:J = 0x7d0L

.field static final HIT_TAU:F = 666.6667f

.field static final MAX:I = 0x24

.field static final MAX_DRIFT:F = 0.4f

.field private static final a:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static final b:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static beamCalls:I

.field private static beamLogs:I

.field static final live:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModWreck;",
            ">;"
        }
    .end annotation
.end field

.field private static final sp:[F


# instance fields
.field art:Ljava/lang/String;

.field private baseVx:F

.field private baseVy:F

.field blastVx:F

.field blastVy:F

.field born:J

.field private final burnA:[F

.field private final burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field coolMs:F

.field cutBottom:Z

.field cutTop:Z

.field derelict:Z

.field derelictSite:I

.field fadeMs:J

.field group:[Z

.field h:F

.field private final hit:[F

.field private hitAge:J

.field husk:Z

.field private lastVx:F

.field private lastVy:F

.field lifeMs:J

.field lootKey:Ljava/lang/String;

.field marks:[F

.field private nextVent:J

.field private final phys:Lfr/testudo/spacecorsair/engine/Vector2;

.field piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

.field pieceIdx:I

.field poi:Z

.field preDrawn:Z

.field restTest:J

.field private scorch:[F

.field private scorchSize:F

.field private final spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

.field srcBoss:Z

.field srcClass:I

.field srcElite:Z

.field srcLevel:I

.field tex:Lfr/testudo/spacecorsair/display/Texture;

.field tint:F

.field u0:F

.field u1:F

.field v0:F

.field v1:F

.field private final vis:Lfr/testudo/spacecorsair/engine/Vector2;

.field visualOnly:Z

.field w:F


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x2

    .line 261
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 344
    new-array v0, v2, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    .line 377
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    .line 481
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_4a

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_52

    aput-object v1, v0, v4

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->BANDS2:[[F

    .line 482
    const/4 v0, 0x3

    new-array v0, v0, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_5a

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_62

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_6a

    aput-object v1, v0, v2

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->BANDS3:[[F

    return-void

    .line 481
    nop

    :array_4a
    .array-data 4
        0x0
        0x3f0f5c29    # 0.56f
    .end array-data

    :array_52
    .array-data 4
        0x3ee147ae    # 0.44f
        0x3f800000    # 1.0f
    .end array-data

    .line 482
    :array_5a
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
    .end array-data

    :array_62
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
    .end array-data

    :array_6a
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>()V
    .registers 7

    .prologue
    const/4 v2, 0x2

    const/4 v1, -0x1

    .line 63
    invoke-direct {p0}, Lfr/testudo/spacecorsair/business/Element;-><init>()V

    .line 40
    const v0, 0x3f1eb852    # 0.62f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    .line 41
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelictSite:I

    .line 46
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->pieceIdx:I

    .line 51
    const v0, 0x469c4000    # 20000.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->coolMs:F

    .line 55
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->phys:Lfr/testudo/spacecorsair/engine/Vector2;

    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->vis:Lfr/testudo/spacecorsair/engine/Vector2;

    .line 56
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 57
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    .line 58
    new-array v0, v2, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnA:[F

    .line 167
    new-array v0, v2, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hasSpeedDeperdition:Z

    .line 65
    const v0, 0x3f803127    # 1.0015f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speedDeperditionfactor:F

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->drawOnRadar:Z

    .line 67
    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->mass:F

    .line 68
    const-string v0, "Wreck"

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->objectName:Ljava/lang/String;

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->born:J

    .line 70
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->born:J

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x4097700000000000L    # 1500.0

    mul-double/2addr v2, v4

    double-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->nextVent:J

    .line 71
    return-void
.end method

.method static add(Lfr/testudo/spacecorsair/mod/ModWreck;)V
    .registers 8

    .prologue
    const/16 v6, 0x24

    const/4 v2, 0x0

    .line 810
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVx:F

    .line 811
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVy:F

    .line 812
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-eqz v0, :cond_23

    .line 813
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toAddDrawOnly:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 827
    :goto_22
    return-void

    .line 816
    :cond_23
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v2

    .line 817
    :goto_29
    const/4 v0, 0x2

    if-ge v3, v0, :cond_77

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v6, :cond_77

    move v1, v2

    .line 819
    :goto_35
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_73

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v6, :cond_73

    .line 820
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModWreck;

    .line 821
    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->poi:Z

    if-nez v4, :cond_69

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerOnly()Z

    move-result v4

    if-nez v4, :cond_69

    if-eq v0, p0, :cond_69

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    if-eqz v4, :cond_63

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    if-eq v4, v5, :cond_69

    :cond_63
    if-nez v3, :cond_6d

    iget-boolean v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    if-nez v4, :cond_6d

    .line 819
    :cond_69
    :goto_69
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_35

    .line 822
    :cond_6d
    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->vanish()V

    .line 823
    add-int/lit8 v1, v1, -0x1

    goto :goto_69

    .line 817
    :cond_73
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_29

    .line 826
    :cond_77
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22
.end method

.method static atlas(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 611
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 612
    if-eqz v0, :cond_11

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->hasAtlas(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    :goto_10
    return-object v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public static beamTarget(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/Element;
    .registers 16

    .prologue
    const/high16 v12, 0x40000000    # 2.0f

    .line 198
    sget v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamCalls:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_47

    sget v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamCalls:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamCalls:I

    const-string v2, "beamwreck"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "beam hook "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez p0, :cond_54

    const-string v1, "null"

    :goto_1e
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " -> "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez p1, :cond_5d

    const-string v1, "null"

    :goto_2c
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " live pieces="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    :cond_47
    if-eqz p0, :cond_53

    if-eqz p1, :cond_53

    iget-boolean v1, p1, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v1, :cond_53

    instance-of v1, p1, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-eqz v1, :cond_66

    .line 213
    :cond_53
    :goto_53
    return-object p1

    .line 198
    :cond_54
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    goto :goto_1e

    :cond_5d
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    goto :goto_2c

    .line 203
    :cond_66
    :try_start_66
    iget-object v1, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 204
    const/4 v3, 0x0

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    move v11, v3

    move v9, v12

    move-object v10, p1

    :goto_78
    if-ge v11, v13, :cond_b9

    .line 205
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModWreck;

    move-object v8, v0

    .line 206
    iget-boolean v3, v8, Lfr/testudo/spacecorsair/mod/ModWreck;->removed:Z

    if-nez v3, :cond_b6

    iget-boolean v3, v8, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-eqz v3, :cond_94

    move v3, v9

    move-object v8, v10

    .line 204
    :cond_8e
    :goto_8e
    add-int/lit8 v4, v11, 0x1

    move v11, v4

    move v9, v3

    move-object v10, v8

    goto :goto_78

    .line 207
    :cond_94
    iget-object v3, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v5, v8, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v6, v8, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v7, v8, Lfr/testudo/spacecorsair/mod/ModWreck;->phys:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v7, v12

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModWreck;->segHit(FFFFFFF)F

    move-result v3

    .line 208
    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_b6

    cmpg-float v4, v3, v9

    if-ltz v4, :cond_8e

    :cond_b6
    move v3, v9

    move-object v8, v10

    goto :goto_8e

    .line 210
    :cond_b9
    if-eq v10, p1, :cond_e6

    sget v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamLogs:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_e6

    sget v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamLogs:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModWreck;->beamLogs:I

    const-string v1, "beamwreck"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " beam stopped on a wreck piece"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e6
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_e6} :catch_e9

    :cond_e6
    move-object p1, v10

    .line 211
    goto/16 :goto_53

    .line 212
    :catch_e9
    move-exception v1

    goto/16 :goto_53
.end method

.method public static blastPush(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/engine/Vector2;)V
    .registers 4

    .prologue
    .line 185
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 186
    instance-of v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-eqz v0, :cond_19

    .line 187
    check-cast p0, Lfr/testudo/spacecorsair/mod/ModWreck;

    .line 188
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVx:F

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVx:F

    .line 189
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVy:F

    iget v1, p1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    add-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVy:F

    .line 191
    :cond_19
    return-void
.end method

.method static brake([FJJ)V
    .registers 12

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 176
    aget v1, p0, v4

    aget v2, p0, v4

    mul-float/2addr v1, v2

    aget v2, p0, v5

    aget v3, p0, v5

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 177
    cmpl-float v2, v1, v0

    if-nez v2, :cond_19

    .line 181
    :goto_18
    return-void

    .line 178
    :cond_19
    const-wide/16 v2, 0x7d0

    cmp-long v2, p3, v2

    if-ltz v2, :cond_2d

    .line 179
    :goto_1f
    aget v2, p0, v4

    div-float v3, v0, v1

    mul-float/2addr v2, v3

    aput v2, p0, v4

    .line 180
    aget v2, p0, v5

    div-float/2addr v0, v1

    mul-float/2addr v0, v2

    aput v0, p0, v5

    goto :goto_18

    .line 178
    :cond_2d
    const v0, 0x3dcccccd    # 0.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    neg-long v2, v2

    long-to-float v2, v2

    const v3, 0x4426aaab

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v0, v2

    goto :goto_1f
.end method

.method static breakUp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;IZJI)[Lfr/testudo/spacecorsair/mod/ModWreck;
    .registers 31

    .prologue
    .line 564
    move-object/from16 v0, p1

    iget-object v0, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v18, v0

    .line 566
    if-eqz v18, :cond_14

    move-object/from16 v0, v18

    iget v2, v0, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-gtz v2, :cond_16

    move-object/from16 v0, v18

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    if-nez v2, :cond_16

    :cond_14
    const/4 v2, 0x0

    .line 600
    :goto_15
    return-object v2

    .line 568
    :cond_16
    move-object/from16 v0, p1

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v2, :cond_74

    move-object/from16 v2, p1

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    check-cast p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    move v14, v2

    move v15, v3

    .line 571
    :goto_2a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_83

    const/4 v2, 0x7

    move/from16 v0, p6

    if-eq v0, v2, :cond_3a

    const/4 v2, 0x2

    move/from16 v0, p6

    if-ne v0, v2, :cond_83

    :cond_3a
    const/4 v2, 0x1

    move/from16 v17, v2

    .line 572
    :goto_3d
    const/4 v2, 0x3

    move/from16 v0, p2

    if-lt v0, v2, :cond_87

    const/4 v2, 0x3

    move v3, v2

    :goto_44
    if-eqz v17, :cond_8a

    const/4 v2, 0x1

    :goto_47
    add-int v19, v3, v2

    .line 573
    add-int/lit8 v2, v19, 0x1

    new-array v0, v2, [F

    move-object/from16 v20, v0

    .line 574
    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v20, v19

    .line 575
    const/4 v2, 0x1

    :goto_54
    move/from16 v0, v19

    if-ge v2, v0, :cond_8c

    int-to-float v3, v2

    const v4, 0x3df5c28f    # 0.12f

    sub-float/2addr v3, v4

    move/from16 v0, v19

    int-to-float v4, v0

    div-float/2addr v3, v4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v5

    move/from16 v0, v19

    int-to-float v5, v0

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v20, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    .line 569
    :cond_74
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move v14, v2

    move v15, v3

    goto :goto_2a

    .line 571
    :cond_83
    const/4 v2, 0x0

    move/from16 v17, v2

    goto :goto_3d

    .line 572
    :cond_87
    const/4 v2, 0x2

    move v3, v2

    goto :goto_44

    :cond_8a
    const/4 v2, 0x0

    goto :goto_47

    .line 576
    :cond_8c
    move/from16 v0, v19

    new-array v0, v0, [Lfr/testudo/spacecorsair/mod/ModWreck;

    move-object/from16 v16, v0

    .line 577
    const/4 v2, 0x1

    new-array v0, v2, [Z

    move-object/from16 v21, v0

    .line 578
    invoke-static {v15, v14}, Ljava/lang/Math;->max(FF)F

    move-result v22

    .line 579
    const-string v2, "fx_explosion_big_sheet"

    const/16 v3, 0x8

    const/16 v4, 0x40

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3faccccd    # 1.35f

    mul-float v7, v7, v22

    const-wide/16 v8, 0x514

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 580
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v17, :cond_14d

    const/16 v2, 0xe

    :goto_cb
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debrisN(I)I

    move-result v2

    move/from16 v0, v22

    invoke-static {v3, v4, v0, v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V

    .line 581
    const/4 v2, 0x0

    move v3, v2

    :goto_d6
    move/from16 v0, v19

    if-ge v3, v0, :cond_159

    .line 582
    new-instance v4, Lfr/testudo/spacecorsair/mod/ModWreck;

    invoke-direct {v4}, Lfr/testudo/spacecorsair/mod/ModWreck;-><init>()V

    .line 583
    move-object/from16 v0, v21

    iput-object v0, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    .line 584
    move-object/from16 v0, v18

    iput-object v0, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->tex:Lfr/testudo/spacecorsair/display/Texture;

    .line 585
    const/4 v2, 0x0

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    .line 586
    aget v2, v20, v3

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    add-int/lit8 v2, v3, 0x1

    aget v2, v20, v2

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    .line 587
    if-lez v3, :cond_151

    const/4 v2, 0x1

    :goto_fb
    iput-boolean v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    .line 588
    add-int/lit8 v2, v19, -0x1

    if-ge v3, v2, :cond_153

    const/4 v2, 0x1

    :goto_102
    iput-boolean v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    .line 589
    iput v15, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    .line 590
    iget v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    iget v5, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    sub-float/2addr v2, v5

    mul-float/2addr v2, v14

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    .line 591
    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->burnA:[F

    const/4 v6, 0x0

    iget-boolean v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-eqz v2, :cond_155

    const v2, 0x3f666666    # 0.9f

    :goto_118
    aput v2, v5, v6

    .line 592
    iget-object v5, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->burnA:[F

    const/4 v6, 0x1

    iget-boolean v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-eqz v2, :cond_157

    const v2, 0x3f666666    # 0.9f

    :goto_124
    aput v2, v5, v6

    .line 593
    move-object/from16 v0, p0

    move/from16 v1, v22

    invoke-static {v4, v0, v14, v1}, Lfr/testudo/spacecorsair/mod/ModWreck;->place(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 594
    move/from16 v0, p3

    iput-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    .line 595
    move-wide/from16 v0, p4

    iput-wide v0, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs:J

    .line 596
    const/4 v2, 0x3

    move/from16 v0, p6

    if-eq v0, v2, :cond_13f

    const/4 v2, 0x4

    move/from16 v0, p6

    if-ne v0, v2, :cond_144

    :cond_13f
    const v2, 0x471c4000    # 40000.0f

    iput v2, v4, Lfr/testudo/spacecorsair/mod/ModWreck;->coolMs:F

    .line 597
    :cond_144
    aput-object v4, v16, v3

    .line 598
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->add(Lfr/testudo/spacecorsair/mod/ModWreck;)V

    .line 581
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_d6

    .line 580
    :cond_14d
    const/16 v2, 0x8

    goto/16 :goto_cb

    .line 587
    :cond_151
    const/4 v2, 0x0

    goto :goto_fb

    .line 588
    :cond_153
    const/4 v2, 0x0

    goto :goto_102

    .line 591
    :cond_155
    const/4 v2, 0x0

    goto :goto_118

    .line 592
    :cond_157
    const/4 v2, 0x0

    goto :goto_124

    :cond_159
    move-object/from16 v2, v16

    .line 600
    goto/16 :goto_15
.end method

.method private static breakUpArt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;)[Lfr/testudo/spacecorsair/mod/ModWreck;
    .registers 21

    .prologue
    .line 489
    if-eqz p2, :cond_38

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_38

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_b"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-nez v2, :cond_3a

    :cond_38
    const/4 v2, 0x0

    .line 517
    :goto_39
    return-object v2

    .line 490
    :cond_3a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-eqz v2, :cond_11c

    const/4 v2, 0x3

    move v14, v2

    .line 492
    :goto_57
    move-object/from16 v0, p1

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v2, :cond_120

    move-object/from16 v2, p1

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    check-cast p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    move v15, v2

    move/from16 v16, v3

    .line 495
    :goto_6c
    move/from16 v0, v16

    invoke-static {v0, v15}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 496
    const-string v2, "fx_explosion_big_sheet"

    const/16 v3, 0x8

    const/16 v4, 0x40

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3faccccd    # 1.35f

    mul-float v7, v7, v17

    const-wide/16 v8, 0x514

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 497
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/16 v4, 0x8

    move/from16 v0, v17

    invoke-static {v2, v3, v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V

    .line 498
    const/4 v2, 0x1

    new-array v6, v2, [Z

    .line 499
    const/4 v2, 0x3

    if-ne v14, v2, :cond_13a

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->BANDS3:[[F

    .line 500
    :goto_ad
    new-array v4, v14, [Lfr/testudo/spacecorsair/mod/ModWreck;

    .line 501
    const/4 v3, 0x0

    move v5, v3

    :goto_b1
    if-ge v5, v14, :cond_142

    .line 502
    new-instance v7, Lfr/testudo/spacecorsair/mod/ModWreck;

    invoke-direct {v7}, Lfr/testudo/spacecorsair/mod/ModWreck;-><init>()V

    .line 503
    iput-object v6, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    .line 504
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p2

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "_"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v8, v5, 0x61

    int-to-char v8, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->art:Ljava/lang/String;

    .line 505
    const/4 v3, 0x1

    iput-boolean v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->preDrawn:Z

    .line 506
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    .line 507
    const/4 v3, 0x0

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    .line 508
    aget-object v3, v2, v5

    const/4 v8, 0x0

    aget v3, v3, v8

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    aget-object v3, v2, v5

    const/4 v8, 0x1

    aget v3, v3, v8

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    .line 509
    if-lez v5, :cond_13e

    const/4 v3, 0x1

    :goto_f7
    iput-boolean v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    .line 510
    add-int/lit8 v3, v14, -0x1

    if-ge v5, v3, :cond_140

    const/4 v3, 0x1

    :goto_fe
    iput-boolean v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    .line 511
    move/from16 v0, v16

    iput v0, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    .line 512
    iget v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    iget v8, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    sub-float/2addr v3, v8

    mul-float/2addr v3, v15

    iput v3, v7, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    .line 513
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-static {v7, v0, v15, v1}, Lfr/testudo/spacecorsair/mod/ModWreck;->place(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 514
    aput-object v7, v4, v5

    .line 515
    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreck;->add(Lfr/testudo/spacecorsair/mod/ModWreck;)V

    .line 501
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_b1

    .line 490
    :cond_11c
    const/4 v2, 0x2

    move v14, v2

    goto/16 :goto_57

    .line 493
    :cond_120
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v2, :cond_137

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move v15, v2

    move/from16 v16, v3

    goto/16 :goto_6c

    .line 494
    :cond_137
    const/4 v2, 0x0

    goto/16 :goto_39

    .line 499
    :cond_13a
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->BANDS2:[[F

    goto/16 :goto_ad

    .line 509
    :cond_13e
    const/4 v3, 0x0

    goto :goto_f7

    .line 510
    :cond_140
    const/4 v3, 0x0

    goto :goto_fe

    :cond_142
    move-object v2, v4

    .line 517
    goto/16 :goto_39
.end method

.method static breakUpVariant(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;IZJ)[Lfr/testudo/spacecorsair/mod/ModWreck;
    .registers 30

    .prologue
    .line 637
    invoke-static/range {p2 .. p2}, Lfr/testudo/spacecorsair/mod/ModWreck;->wreckArt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 638
    if-nez v19, :cond_14

    const/4 v2, 0x0

    move-object/from16 v18, v2

    .line 639
    :goto_9
    if-eqz v18, :cond_12

    move-object/from16 v0, v18

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    array-length v2, v2

    if-nez v2, :cond_21

    :cond_12
    const/4 v2, 0x0

    .line 690
    :goto_13
    return-object v2

    .line 638
    :cond_14
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    move-object/from16 v18, v2

    goto :goto_9

    .line 641
    :cond_21
    move-object/from16 v0, p1

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v2, :cond_54

    move-object/from16 v2, p1

    check-cast v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    check-cast p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p1

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    move v14, v2

    move v15, v3

    .line 644
    :goto_35
    move-object/from16 v0, v18

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    array-length v4, v2

    .line 645
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-nez v2, :cond_6b

    move-object/from16 v0, v19

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->lowVariant(Ljava/lang/String;I)I

    move-result v2

    move v3, v2

    .line 646
    :goto_47
    move-object/from16 v0, v18

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    aget-object v20, v2, v3

    .line 647
    move-object/from16 v0, v20

    array-length v2, v0

    if-nez v2, :cond_73

    const/4 v2, 0x0

    goto :goto_13

    .line 642
    :cond_54
    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v2, :cond_69

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p1

    iget-object v2, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move v14, v2

    move v15, v3

    goto :goto_35

    .line 643
    :cond_69
    const/4 v2, 0x0

    goto :goto_13

    .line 645
    :cond_6b
    move/from16 v0, p3

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModScars;->variantFor(II)I

    move-result v2

    move v3, v2

    goto :goto_47

    .line 648
    :cond_73
    move-object/from16 v0, v19

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModWreck;->variantTex(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v21

    .line 649
    if-eqz v21, :cond_81

    invoke-static/range {v21 .. v21}, Lfr/testudo/spacecorsair/mod/ModArt;->lazyTex(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v2

    if-nez v2, :cond_83

    :cond_81
    const/4 v2, 0x0

    goto :goto_13

    .line 650
    :cond_83
    invoke-static/range {v21 .. v21}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    .line 651
    invoke-static {v15, v14}, Ljava/lang/Math;->max(FF)F

    move-result v22

    .line 652
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_1bf

    move-object/from16 v2, p0

    check-cast v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerClass(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v2

    move/from16 v16, v2

    .line 653
    :goto_9a
    move-object/from16 v0, v20

    array-length v2, v0

    const/4 v5, 0x3

    if-lt v2, v5, :cond_1c7

    add-int/lit8 v2, v4, -0x1

    if-ne v3, v2, :cond_1c7

    const/4 v2, 0x1

    move/from16 v17, v2

    .line 654
    :goto_a7
    const-string v2, "fx_explosion_big_sheet"

    const/16 v3, 0x8

    const/16 v4, 0x40

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v7, 0x3faccccd    # 1.35f

    mul-float v7, v7, v22

    const-wide/16 v8, 0x514

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 655
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v17, :cond_1cc

    const/16 v2, 0xe

    :goto_d7
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debrisN(I)I

    move-result v2

    move/from16 v0, v22

    invoke-static {v3, v4, v0, v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V

    .line 656
    const/4 v2, 0x1

    new-array v4, v2, [Z

    .line 657
    move-object/from16 v0, v20

    array-length v2, v0

    new-array v0, v2, [Lfr/testudo/spacecorsair/mod/ModWreck;

    move-object/from16 v17, v0

    .line 658
    const/4 v2, 0x0

    :goto_eb
    move-object/from16 v0, v20

    array-length v3, v0

    if-ge v2, v3, :cond_1e2

    .line 659
    aget-object v5, v20, v2

    .line 660
    new-instance v6, Lfr/testudo/spacecorsair/mod/ModWreck;

    invoke-direct {v6}, Lfr/testudo/spacecorsair/mod/ModWreck;-><init>()V

    .line 661
    iput-object v4, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    .line 662
    move-object/from16 v0, v21

    iput-object v0, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->art:Ljava/lang/String;

    .line 663
    iput-object v5, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    .line 664
    const/4 v3, 0x1

    iput-boolean v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->preDrawn:Z

    .line 665
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    .line 666
    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->atlas:[F

    const/4 v7, 0x0

    aget v3, v3, v7

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->atlas:[F

    const/4 v7, 0x1

    aget v3, v3, v7

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->atlas:[F

    const/4 v7, 0x2

    aget v3, v3, v7

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->atlas:[F

    const/4 v7, 0x3

    aget v3, v3, v7

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    .line 667
    if-lez v2, :cond_1d9

    const/4 v3, 0x1

    :goto_125
    iput-boolean v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    .line 668
    move-object/from16 v0, v20

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1dc

    const/4 v3, 0x1

    :goto_12f
    iput-boolean v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    .line 669
    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v7, 0x2

    aget v3, v3, v7

    iget-object v7, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    sub-float/2addr v3, v7

    mul-float/2addr v3, v15

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    .line 670
    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v7, 0x3

    aget v3, v3, v7

    iget-object v7, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    sub-float/2addr v3, v7

    mul-float/2addr v3, v14

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    .line 671
    const/4 v3, 0x1

    move/from16 v0, v16

    if-gt v0, v3, :cond_1df

    const/4 v3, 0x1

    :goto_153
    iput-boolean v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    .line 672
    iget-object v3, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v7, 0x0

    aget v3, v3, v7

    iget-object v7, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v8, 0x2

    aget v7, v7, v8

    add-float/2addr v3, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v3, v7

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v3, v7

    mul-float/2addr v3, v15

    iget-object v7, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    const/4 v8, 0x3

    aget v5, v5, v8

    add-float/2addr v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v5, v7

    mul-float/2addr v5, v14

    move-object/from16 v0, p0

    move/from16 v1, v22

    invoke-static {v6, v0, v3, v5, v1}, Lfr/testudo/spacecorsair/mod/ModWreck;->placeAt(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FFF)V

    .line 673
    move-object/from16 v0, v20

    array-length v3, v0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_19f

    iget-object v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v7, v8

    invoke-virtual {v3, v5, v7}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 674
    :cond_19f
    move/from16 v0, p4

    iput-boolean v0, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    .line 675
    move-wide/from16 v0, p5

    iput-wide v0, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs:J

    .line 676
    const/4 v3, 0x3

    move/from16 v0, p3

    if-eq v0, v3, :cond_1b1

    const/4 v3, 0x4

    move/from16 v0, p3

    if-ne v0, v3, :cond_1b6

    :cond_1b1
    const v3, 0x471c4000    # 40000.0f

    iput v3, v6, Lfr/testudo/spacecorsair/mod/ModWreck;->coolMs:F

    .line 677
    :cond_1b6
    aput-object v6, v17, v2

    .line 678
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreck;->add(Lfr/testudo/spacecorsair/mod/ModWreck;)V

    .line 658
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_eb

    .line 652
    :cond_1bf
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_9a

    .line 653
    :cond_1c7
    const/4 v2, 0x0

    move/from16 v17, v2

    goto/16 :goto_a7

    .line 655
    :cond_1cc
    move-object/from16 v0, v20

    array-length v2, v0

    const/4 v5, 0x1

    if-ne v2, v5, :cond_1d5

    const/4 v2, 0x5

    goto/16 :goto_d7

    :cond_1d5
    const/16 v2, 0x8

    goto/16 :goto_d7

    .line 667
    :cond_1d9
    const/4 v3, 0x0

    goto/16 :goto_125

    .line 668
    :cond_1dc
    const/4 v3, 0x0

    goto/16 :goto_12f

    .line 671
    :cond_1df
    const/4 v3, 0x0

    goto/16 :goto_153

    .line 680
    :cond_1e2
    move-object/from16 v0, v18

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->debris:Z

    if-eqz v2, :cond_292

    if-nez p4, :cond_292

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_292

    .line 681
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wreck_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_debris"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->atlas(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 682
    if-nez v3, :cond_215

    move-object/from16 v2, v17

    goto/16 :goto_13

    .line 683
    :cond_215
    const/4 v6, 0x0

    const/16 v2, 0x8

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debrisN(I)I

    move-result v2

    :goto_21c
    if-ge v6, v2, :cond_292

    .line 684
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v18, v4, v8

    .line 685
    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    double-to-float v5, v8

    const/high16 v7, 0x420c0000    # 35.0f

    mul-float/2addr v5, v7

    add-float v13, v4, v5

    .line 686
    const/4 v4, 0x4

    const/4 v5, 0x2

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float v8, v8, v22

    const v9, 0x3e4ccccd    # 0.2f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v9, v10

    mul-float v9, v9, v22

    const v10, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float/2addr v9, v15

    const-wide/32 v10, 0xea60

    move-object/from16 v0, p0

    iget-object v12, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v14, 0x41f00000    # 30.0f

    mul-float/2addr v12, v14

    .line 687
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->cos(D)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v14, v0

    mul-float/2addr v14, v13

    add-float/2addr v12, v14

    move-object/from16 v0, p0

    iget-object v14, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v14, v14, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v16, 0x41f00000    # 30.0f

    mul-float v14, v14, v16

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v16, v0

    mul-float v13, v13, v16

    add-float/2addr v13, v14

    .line 686
    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    .line 683
    add-int/lit8 v6, v6, 0x1

    goto :goto_21c

    :cond_292
    move-object/from16 v2, v17

    .line 690
    goto/16 :goto_13
.end method

.method static carryMarks(Lfr/testudo/spacecorsair/business/Element;[Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 26

    .prologue
    .line 730
    if-eqz p1, :cond_4

    if-nez p2, :cond_5

    .line 779
    :cond_4
    return-void

    .line 731
    :cond_5
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->marks(Lfr/testudo/spacecorsair/business/Element;)[F

    move-result-object v9

    .line 732
    if-eqz v9, :cond_4

    .line 734
    move-object/from16 v0, p2

    instance-of v3, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v3, :cond_4d

    move-object/from16 v3, p2

    check-cast v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v4, v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    check-cast p2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p2

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 737
    :goto_1d
    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 738
    move-object/from16 v0, p1

    array-length v5, v0

    new-array v11, v5, [[F

    .line 739
    move-object/from16 v0, p1

    array-length v5, v0

    new-array v12, v5, [I

    .line 740
    const/4 v5, 0x0

    :goto_2c
    add-int/lit8 v6, v5, 0x4

    array-length v7, v9

    if-ge v6, v7, :cond_1b7

    .line 741
    aget v13, v9, v5

    add-int/lit8 v6, v5, 0x1

    aget v14, v9, v6

    add-int/lit8 v6, v5, 0x2

    aget v15, v9, v6

    .line 742
    const v6, 0x3e99999a    # 0.3f

    mul-float v7, v15, v6

    .line 743
    const/4 v6, 0x0

    :goto_41
    move-object/from16 v0, p1

    array-length v8, v0

    if-ge v6, v8, :cond_167

    .line 744
    aget-object v16, p1, v6

    .line 745
    if-nez v16, :cond_60

    .line 743
    :cond_4a
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    .line 735
    :cond_4d
    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v3, :cond_4

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p2

    iget-object v3, v0, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    goto :goto_1d

    .line 747
    :cond_60
    move-object/from16 v0, v16

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    if-eqz v8, :cond_16b

    .line 748
    move-object/from16 v0, v16

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    iget-object v0, v8, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    move-object/from16 v17, v0

    .line 749
    const/4 v8, 0x2

    aget v8, v17, v8

    const/16 v18, 0x0

    aget v18, v17, v18

    sub-float v8, v8, v18

    const/16 v18, 0x3

    aget v18, v17, v18

    const/16 v19, 0x1

    aget v19, v17, v19

    sub-float v18, v18, v19

    .line 750
    const/16 v19, 0x0

    cmpg-float v19, v8, v19

    if-lez v19, :cond_4a

    const/16 v19, 0x0

    cmpg-float v19, v18, v19

    if-lez v19, :cond_4a

    .line 751
    const/16 v19, 0x0

    aget v19, v17, v19

    sub-float v19, v13, v19

    div-float v19, v19, v8

    const/16 v20, 0x1

    aget v20, v17, v20

    sub-float v20, v14, v20

    div-float v20, v20, v18

    div-float v8, v7, v8

    div-float v18, v7, v18

    .line 752
    move-object/from16 v0, v16

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v21

    if-eqz v21, :cond_4a

    move-object/from16 v0, v16

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    move-object/from16 v21, v0

    sub-float v22, v19, v8

    move-object/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v21

    if-eqz v21, :cond_4a

    move-object/from16 v0, v16

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    move-object/from16 v21, v0

    add-float v8, v8, v19

    move-object/from16 v0, v21

    move/from16 v1, v20

    invoke-virtual {v0, v8, v1}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v8

    if-eqz v8, :cond_4a

    move-object/from16 v0, v16

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    sub-float v21, v20, v18

    .line 753
    move/from16 v0, v19

    move/from16 v1, v21

    invoke-virtual {v8, v0, v1}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v8

    if-eqz v8, :cond_4a

    move-object/from16 v0, v16

    iget-object v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    add-float v16, v20, v18

    move/from16 v0, v19

    move/from16 v1, v16

    invoke-virtual {v8, v0, v1}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v8

    if-eqz v8, :cond_4a

    .line 754
    const/4 v7, 0x0

    aget v7, v17, v7

    const/4 v8, 0x2

    aget v8, v17, v8

    add-float/2addr v7, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    const/high16 v8, 0x3f000000    # 0.5f

    sub-float/2addr v7, v8

    mul-float v8, v7, v4

    .line 755
    const/4 v7, 0x1

    aget v7, v17, v7

    const/16 v16, 0x3

    aget v16, v17, v16

    add-float v7, v7, v16

    const/high16 v16, 0x40000000    # 2.0f

    div-float v7, v7, v16

    const/high16 v16, 0x3f000000    # 0.5f

    sub-float v7, v7, v16

    mul-float/2addr v7, v3

    .line 762
    :goto_11a
    aget-object v16, v11, v6

    if-nez v16, :cond_129

    array-length v0, v9

    move/from16 v16, v0

    move/from16 v0, v16

    new-array v0, v0, [F

    move-object/from16 v16, v0

    aput-object v16, v11, v6

    .line 763
    :cond_129
    aget v16, v12, v6

    mul-int/lit8 v16, v16, 0x5

    .line 764
    aget-object v17, v11, v6

    const/high16 v18, 0x3f000000    # 0.5f

    sub-float v13, v13, v18

    mul-float/2addr v13, v4

    sub-float v8, v13, v8

    aput v8, v17, v16

    .line 765
    aget-object v8, v11, v6

    add-int/lit8 v13, v16, 0x1

    const/high16 v17, 0x3f000000    # 0.5f

    sub-float v14, v14, v17

    mul-float/2addr v14, v3

    sub-float v7, v14, v7

    aput v7, v8, v13

    .line 766
    aget-object v7, v11, v6

    add-int/lit8 v8, v16, 0x2

    mul-float v13, v15, v10

    aput v13, v7, v8

    .line 767
    aget-object v7, v11, v6

    add-int/lit8 v8, v16, 0x3

    add-int/lit8 v13, v5, 0x3

    aget v13, v9, v13

    aput v13, v7, v8

    .line 768
    aget-object v7, v11, v6

    add-int/lit8 v8, v16, 0x4

    add-int/lit8 v13, v5, 0x4

    aget v13, v9, v13

    aput v13, v7, v8

    .line 769
    aget v7, v12, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v12, v6

    .line 740
    :cond_167
    add-int/lit8 v5, v5, 0x5

    goto/16 :goto_2c

    .line 757
    :cond_16b
    move-object/from16 v0, v16

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    cmpg-float v8, v14, v8

    if-ltz v8, :cond_4a

    move-object/from16 v0, v16

    iget v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    cmpl-float v8, v14, v8

    if-gtz v8, :cond_4a

    .line 758
    move-object/from16 v0, v16

    iget-boolean v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-eqz v8, :cond_18d

    sub-float v8, v14, v7

    move-object/from16 v0, v16

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    move/from16 v17, v0

    cmpg-float v8, v8, v17

    if-ltz v8, :cond_4a

    :cond_18d
    move-object/from16 v0, v16

    iget-boolean v8, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-eqz v8, :cond_19f

    add-float v8, v14, v7

    move-object/from16 v0, v16

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move/from16 v17, v0

    cmpl-float v8, v8, v17

    if-gtz v8, :cond_4a

    .line 759
    :cond_19f
    const/4 v8, 0x0

    .line 760
    move-object/from16 v0, v16

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    move-object/from16 v0, v16

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move/from16 v16, v0

    add-float v7, v7, v16

    const/high16 v16, 0x40000000    # 2.0f

    div-float v7, v7, v16

    const/high16 v16, 0x3f000000    # 0.5f

    sub-float v7, v7, v16

    mul-float/2addr v7, v3

    goto/16 :goto_11a

    .line 773
    :cond_1b7
    const/4 v3, 0x0

    :goto_1b8
    move-object/from16 v0, p1

    array-length v4, v0

    if-ge v3, v4, :cond_4

    .line 774
    aget-object v4, p1, v3

    if-eqz v4, :cond_1c5

    aget v4, v12, v3

    if-nez v4, :cond_1c8

    .line 773
    :cond_1c5
    :goto_1c5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b8

    .line 775
    :cond_1c8
    aget v4, v12, v3

    mul-int/lit8 v4, v4, 0x5

    new-array v4, v4, [F

    .line 776
    aget-object v5, v11, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    array-length v8, v4

    invoke-static {v5, v6, v4, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 777
    aget-object v5, p1, v3

    iput-object v4, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    goto :goto_1c5
.end method

.method static damp(FF)F
    .registers 4

    .prologue
    .line 171
    sub-float v0, p0, p1

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method

.method static debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V
    .registers 22

    .prologue
    .line 547
    const/4 v2, 0x0

    :goto_1
    move/from16 v0, p3

    if-ge v2, v0, :cond_74

    .line 548
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double v14, v4, v6

    .line 549
    const v3, 0x3e99999a    # 0.3f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float v13, p2, v3

    .line 550
    const-string v3, "debris_sheet"

    const/4 v4, 0x4

    const/4 v5, 0x4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x4030000000000000L    # 16.0

    mul-double/2addr v6, v8

    double-to-int v6, v6

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget v8, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v9, 0x3dcccccd    # 0.1f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float v9, v9, p2

    const-wide/16 v10, 0x708

    move-object/from16 v0, p1

    iget v12, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v16, 0x42c80000    # 100.0f

    mul-float v12, v12, v16

    .line 551
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v0, v0

    move/from16 v16, v0

    mul-float v16, v16, v13

    add-float v12, v12, v16

    move-object/from16 v0, p1

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v16, v0

    const/high16 v17, 0x42c80000    # 100.0f

    mul-float v16, v16, v17

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v13, v14

    add-float v13, v13, v16

    .line 550
    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->chunk(Ljava/lang/String;IIIFFFJFF)V

    .line 547
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 553
    :cond_74
    return-void
.end method

.method static debrisN(I)I
    .registers 3

    .prologue
    .line 709
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    add-int/lit8 v0, p0, 0x1

    div-int/lit8 p0, v0, 0x2

    :cond_b
    return p0
.end method

.method private edge(Lfr/testudo/spacecorsair/display/Texture;FFFFFLfr/testudo/spacecorsair/display/Texture;)V
    .registers 25

    .prologue
    .line 348
    const v3, 0x3e99999a    # 0.3f

    const v2, 0x3f333333    # 0.7f

    .line 349
    const v4, 0x3f7fbe77    # 0.999f

    const/4 v5, 0x0

    move/from16 v0, p2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    move-object/from16 v0, p7

    invoke-static {v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModArt;->span(Lfr/testudo/spacecorsair/display/Texture;F[F)[F

    move-result-object v4

    if-eqz v4, :cond_28

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    const/4 v3, 0x0

    aget v3, v2, v3

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    const/4 v4, 0x1

    aget v2, v2, v4

    .line 350
    :cond_28
    sub-float v4, v2, v3

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v5, v4

    .line 351
    const/high16 v4, 0x41000000    # 8.0f

    cmpg-float v4, v5, v4

    if-gez v4, :cond_36

    .line 356
    :goto_35
    return-void

    .line 352
    :cond_36
    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v2, v3

    .line 353
    const/high16 v3, 0x41600000    # 14.0f

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    const v7, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, v7

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 354
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    move/from16 v0, p3

    invoke-virtual {v3, v2, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    float-to-double v8, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 355
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v2, 0x3f851eb8    # 1.04f

    mul-float/2addr v5, v2

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float v7, v7, p5

    add-float v9, v2, v7

    const v2, 0x3f19999a    # 0.6f

    const v7, 0x3ecccccd    # 0.4f

    mul-float v7, v7, p5

    add-float v10, v2, v7

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    move-object/from16 v2, p1

    move/from16 v7, p4

    move/from16 v11, p6

    invoke-static/range {v2 .. v16}, Lfr/testudo/spacecorsair/mod/ModFx;->sprTex(Lfr/testudo/spacecorsair/display/Texture;FFFFFFFFFZFFFF)V

    goto :goto_35
.end method

.method static frigateDebris(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 22

    .prologue
    .line 714
    invoke-static/range {p1 .. p1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v14

    .line 715
    const/4 v2, 0x0

    cmpg-float v2, v14, v2

    if-gtz v2, :cond_a

    .line 723
    :cond_9
    return-void

    .line 716
    :cond_a
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x3

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debrisN(I)I

    move-result v15

    .line 717
    const/4 v2, 0x0

    :goto_19
    if-ge v2, v15, :cond_9

    .line 718
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double v16, v4, v6

    .line 719
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float/2addr v4, v5

    add-float v13, v3, v4

    .line 720
    const-string v3, "debris_sheet"

    const/4 v4, 0x4

    const/4 v5, 0x4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v8, 0x4030000000000000L    # 16.0

    mul-double/2addr v6, v8

    double-to-int v6, v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v8, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v8, v8, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v9, 0x3e19999a    # 0.15f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3df5c28f    # 0.12f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float/2addr v9, v14

    const-wide/16 v10, 0x4e20

    move-object/from16 v0, p0

    iget-object v12, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v12, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    const/high16 v18, 0x41f00000    # 30.0f

    mul-float v12, v12, v18

    .line 721
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v18, v0

    mul-float v18, v18, v13

    add-float v12, v12, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move/from16 v18, v0

    const/high16 v19, 0x41f00000    # 30.0f

    mul-float v18, v18, v19

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v0, v0

    move/from16 v16, v0

    mul-float v13, v13, v16

    add-float v13, v13, v18

    .line 720
    invoke-static/range {v3 .. v13}, Lfr/testudo/spacecorsair/mod/ModScars;->debris(Ljava/lang/String;IIIFFFJFF)V

    .line 717
    add-int/lit8 v2, v2, 0x1

    goto :goto_19
.end method

.method static husk(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)Lfr/testudo/spacecorsair/mod/ModWreck;
    .registers 13

    .prologue
    const/4 v0, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 783
    iget-object v6, p1, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 784
    if-eqz v6, :cond_12

    iget v1, v6, Lfr/testudo/spacecorsair/display/Texture;->name:I

    if-gtz v1, :cond_13

    instance-of v1, v6, Lfr/testudo/spacecorsair/mod/ModArt$Lazy;

    if-nez v1, :cond_13

    .line 806
    :cond_12
    :goto_12
    return-object v0

    .line 786
    :cond_13
    instance-of v1, p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    if-eqz v1, :cond_9a

    move-object v0, p1

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    check-cast p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v0, p1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    move v1, v0

    .line 789
    :goto_21
    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreck;

    invoke-direct {v5}, Lfr/testudo/spacecorsair/mod/ModWreck;-><init>()V

    .line 790
    new-array v0, v3, [Z

    aput-boolean v4, v0, v4

    iput-object v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    .line 791
    iput-boolean v3, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    .line 792
    const-string v0, "husk"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "made from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 793
    iput v3, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcClass:I

    .line 794
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_a9

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_a9

    move v0, v3

    :goto_5c
    iput-boolean v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcElite:Z

    .line 795
    iput-object v6, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->tex:Lfr/testudo/spacecorsair/display/Texture;

    .line 796
    iput v9, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    iput v10, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    iput v9, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    iput v10, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    .line 797
    iput v2, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    .line 798
    iput v1, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    .line 799
    const v0, 0x3ecccccd    # 0.4f

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    .line 800
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs(I)J

    move-result-wide v6

    iput-wide v6, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->fadeMs:J

    .line 801
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v5, p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->place(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FF)V

    .line 802
    const/high16 v0, 0x42c80000    # 100.0f

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    .line 803
    iget v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->life:F

    .line 804
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->level:I

    iput v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    .line 805
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModWreck;->add(Lfr/testudo/spacecorsair/mod/ModWreck;)V

    move-object v0, v5

    .line 806
    goto/16 :goto_12

    .line 787
    :cond_9a
    iget-object v1, p1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    if-eqz v1, :cond_12

    iget-object v0, p1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p1, Lfr/testudo/spacecorsair/display/Drawable;->dimensions:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move v1, v0

    goto/16 :goto_21

    :cond_a9
    move v0, v4

    .line 794
    goto :goto_5c
.end method

.method public static lifeMs(I)J
    .registers 3

    .prologue
    .line 382
    const/4 v0, 0x1

    if-gt p0, v0, :cond_7

    const-wide/32 v0, 0x1d4c0

    .line 384
    :goto_6
    return-wide v0

    .line 383
    :cond_7
    const/4 v0, 0x2

    if-ne p0, v0, :cond_e

    const-wide/32 v0, 0x493e0

    goto :goto_6

    .line 384
    :cond_e
    const-wide/16 v0, 0x0

    goto :goto_6
.end method

.method static lowVariant(Ljava/lang/String;I)I
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 618
    if-gt p1, v1, :cond_5

    .line 619
    :cond_4
    :goto_4
    return v0

    :cond_5
    const-string v2, "crimson_throne"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    move v0, v1

    goto :goto_4
.end method

.method static massFor(F)F
    .registers 4

    .prologue
    .line 110
    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v1, p0, p0

    const/high16 v2, 0x44fa0000    # 2000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method public static onDestroyed(Lfr/testudo/spacecorsair/business/Element;Z)V
    .registers 20

    .prologue
    .line 411
    if-eqz p0, :cond_14

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_14

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;

    if-nez v2, :cond_14

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v2, :cond_15

    .line 478
    :cond_14
    :goto_14
    return-void

    .line 412
    :cond_15
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModReaver;->died(Lfr/testudo/spacecorsair/business/Element;)V

    .line 413
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModDimension;->died(Lfr/testudo/spacecorsair/business/Element;)V

    .line 414
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->died(Lfr/testudo/spacecorsair/business/Element;)V

    .line 416
    :try_start_1e
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_14

    .line 417
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_c0

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v2, :cond_c0

    .line 418
    move-object/from16 v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-object v2, v0

    .line 419
    iget-object v3, v2, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-eqz v3, :cond_14

    .line 420
    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v4

    .line 421
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerClass(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I

    move-result v10

    .line 422
    if-nez v4, :cond_54

    const/4 v5, 0x0

    .line 423
    :goto_46
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModLive;->alienArt(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5b

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->spores(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V

    goto :goto_14

    .line 475
    :catch_52
    move-exception v2

    goto :goto_14

    .line 422
    :cond_54
    iget-object v2, v4, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v5

    goto :goto_46

    .line 424
    :cond_5b
    if-eqz v4, :cond_66

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    move-object/from16 v0, p0

    invoke-static {v0, v2, v10}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 425
    :cond_66
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->killFamily(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v6

    .line 426
    const/4 v2, 0x1

    if-lt v10, v2, :cond_92

    if-eqz v4, :cond_92

    const/4 v7, 0x1

    const-wide/16 v8, 0xed8

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModWreck;->breakUpVariant(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;IZJ)[Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    .line 427
    :goto_78
    if-nez v2, :cond_8a

    const/4 v3, 0x2

    if-lt v10, v3, :cond_8a

    if-eqz v4, :cond_8a

    const/4 v11, 0x1

    const-wide/16 v12, 0xed8

    move-object/from16 v8, p0

    move-object v9, v4

    move v14, v6

    invoke-static/range {v8 .. v14}, Lfr/testudo/spacecorsair/mod/ModWreck;->breakUp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;IZJI)[Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    .line 428
    :cond_8a
    if-eqz v2, :cond_94

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->carryMarks(Lfr/testudo/spacecorsair/business/Element;[Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/display/Drawable;)V

    goto :goto_14

    .line 426
    :cond_92
    const/4 v2, 0x0

    goto :goto_78

    .line 429
    :cond_94
    if-eqz v4, :cond_14

    const-string v2, "vfx_explosion_sheet"

    const/16 v3, 0x8

    const/16 v14, 0x40

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v4

    const v7, 0x3fcccccd    # 1.6f

    mul-float/2addr v7, v4

    const-wide/16 v8, 0x384

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    move v4, v14

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_14

    .line 432
    :cond_c0
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-nez v2, :cond_cc

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v2, :cond_105

    :cond_cc
    const/4 v2, 0x1

    .line 433
    :goto_cd
    if-eqz v2, :cond_14

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 434
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/business/Element;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v4

    .line 435
    if-eqz v4, :cond_14

    iget-object v2, v4, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v2, :cond_14

    .line 436
    iget-object v2, v4, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->artOf(Lfr/testudo/spacecorsair/display/Texture;)Ljava/lang/String;

    move-result-object v11

    .line 437
    invoke-static {v11}, Lfr/testudo/spacecorsair/mod/ModLive;->alienArt(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f7

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/AlienRat;

    if-nez v2, :cond_f7

    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;

    if-eqz v2, :cond_107

    .line 439
    :cond_f7
    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->spores(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 440
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_14

    goto/16 :goto_14

    .line 432
    :cond_105
    const/4 v2, 0x0

    goto :goto_cd

    .line 443
    :cond_107
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v10

    .line 444
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v2

    move-object/from16 v0, p0

    invoke-static {v0, v2, v10}, Lfr/testudo/spacecorsair/mod/ModVfx;->death(Lfr/testudo/spacecorsair/business/Element;FI)V

    .line 445
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModScars;->killFamily(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v6

    .line 446
    if-nez v10, :cond_127

    .line 447
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v2

    if-eqz v2, :cond_14

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->frigateDebris(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V

    goto/16 :goto_14

    .line 450
    :cond_127
    move-object/from16 v0, p0

    instance-of v2, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v2, :cond_16b

    move-object/from16 v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-object v2, v0

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v2, :cond_16b

    const/4 v2, 0x1

    move/from16 v16, v2

    .line 451
    :goto_139
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->kindOf(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v2

    if-ltz v2, :cond_16f

    const/4 v2, 0x1

    move v15, v2

    .line 452
    :goto_141
    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v17

    .line 455
    if-nez v17, :cond_172

    move-object v5, v11

    :goto_148
    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v9}, Lfr/testudo/spacecorsair/mod/ModWreck;->breakUpVariant(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;IZJ)[Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    .line 456
    if-nez v2, :cond_194

    const/4 v3, 0x1

    if-ne v10, v3, :cond_194

    .line 457
    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->husk(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    .line 458
    if-eqz v2, :cond_14

    const/4 v3, 0x1

    new-array v3, v3, [Lfr/testudo/spacecorsair/mod/ModWreck;

    const/4 v5, 0x0

    aput-object v2, v3, v5

    move-object/from16 v0, p0

    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->carryMarks(Lfr/testudo/spacecorsair/business/Element;[Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/display/Drawable;)V

    goto/16 :goto_14

    .line 450
    :cond_16b
    const/4 v2, 0x0

    move/from16 v16, v2

    goto :goto_139

    .line 451
    :cond_16f
    const/4 v2, 0x0

    move v15, v2

    goto :goto_141

    .line 455
    :cond_172
    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v2, :cond_192

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cap_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, v17

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_148

    :cond_192
    const/4 v5, 0x0

    goto :goto_148

    .line 461
    :cond_194
    if-nez v2, :cond_1c3

    if-eqz v17, :cond_1e6

    move-object/from16 v0, v17

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    if-eqz v2, :cond_1e6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v17

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-eqz v2, :cond_1e3

    const-string v2, "pol_wreck_cap_"

    :goto_1ab
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, v17

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->f:Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1bd
    move-object/from16 v0, p0

    invoke-static {v0, v4, v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->breakUpArt(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;Ljava/lang/String;)[Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    .line 462
    :cond_1c3
    if-nez v2, :cond_22c

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    move-object/from16 v8, p0

    move-object v9, v4

    move v14, v6

    invoke-static/range {v8 .. v14}, Lfr/testudo/spacecorsair/mod/ModWreck;->breakUp(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;IZJI)[Lfr/testudo/spacecorsair/mod/ModWreck;

    move-result-object v2

    move-object v3, v2

    .line 463
    :goto_1d1
    move-object/from16 v0, p0

    invoke-static {v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModWreck;->carryMarks(Lfr/testudo/spacecorsair/business/Element;[Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/display/Drawable;)V

    .line 464
    if-eqz v3, :cond_14

    .line 465
    array-length v4, v3

    const/4 v2, 0x0

    :goto_1da
    if-ge v2, v4, :cond_213

    aget-object v5, v3, v2

    .line 466
    if-nez v5, :cond_1fe

    .line 465
    :goto_1e0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1da

    .line 461
    :cond_1e3
    const-string v2, "wreck_cap_"

    goto :goto_1ab

    :cond_1e6
    if-nez v11, :cond_1ea

    const/4 v2, 0x0

    goto :goto_1bd

    :cond_1ea
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wreck_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1bd

    .line 467
    :cond_1fe
    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs(I)J

    move-result-wide v6

    iput-wide v6, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->fadeMs:J

    .line 468
    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/business/Element;->level:I

    iput v6, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    .line 469
    iput v10, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcClass:I

    .line 470
    move/from16 v0, v16

    iput-boolean v0, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcElite:Z

    .line 471
    iput-boolean v15, v5, Lfr/testudo/spacecorsair/mod/ModWreck;->srcBoss:Z

    goto :goto_1e0

    .line 473
    :cond_213
    if-nez v17, :cond_21b

    invoke-static/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_14

    :cond_21b
    if-eqz v17, :cond_223

    move-object/from16 v0, v17

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v2, :cond_14

    :cond_223
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/business/Element;->level:I

    invoke-static {v3, v2, v15}, Lfr/testudo/spacecorsair/mod/ModSector;->persist([Lfr/testudo/spacecorsair/mod/ModWreck;IZ)V
    :try_end_22a
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_22a} :catch_52

    goto/16 :goto_14

    :cond_22c
    move-object v3, v2

    goto :goto_1d1
.end method

.method static onLevel()V
    .registers 1

    .prologue
    .line 831
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 832
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModScars;->onLevel()V

    .line 833
    return-void
.end method

.method private static place(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FF)V
    .registers 7

    .prologue
    .line 522
    const/4 v0, 0x0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v1, v2

    mul-float/2addr v1, p2

    invoke-static {p0, p1, v0, v1, p3}, Lfr/testudo/spacecorsair/mod/ModWreck;->placeAt(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FFF)V

    .line 523
    return-void
.end method

.method private static placeAt(Lfr/testudo/spacecorsair/mod/ModWreck;Lfr/testudo/spacecorsair/business/Element;FFF)V
    .registers 14

    .prologue
    const/high16 v8, 0x43c80000    # 400.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const v6, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3e800000    # 0.25f

    const v5, 0x3e99999a    # 0.3f

    .line 527
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, p2, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v1, p1, Lfr/testudo/spacecorsair/business/Element;->spin:F

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 528
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p1, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 529
    iget v0, p1, Lfr/testudo/spacecorsair/business/Element;->spin:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    .line 531
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v4

    invoke-static {v8, p4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float v1, v8, v1

    add-float/2addr v1, v5

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 532
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v1, v2

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 533
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v3, p1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v3, v5

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    div-float/2addr v4, v1

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    iget-object v4, p1, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWreck;->a:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    div-float v1, v5, v1

    mul-float/2addr v0, v1

    add-float/2addr v0, v4

    invoke-virtual {v2, v3, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 534
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 535
    const v1, 0x3e23d70b    # 0.16000001f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_a5

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const v2, 0x3ecccccd    # 0.4f

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    div-float v0, v2, v0

    invoke-virtual {v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->multiply(F)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 536
    :cond_a5
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    double-to-float v0, v0

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spinSpeed:F

    .line 537
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->phys:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v6

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v6

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 538
    invoke-static {p4}, Lfr/testudo/spacecorsair/mod/ModWreck;->massFor(F)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->mass:F

    .line 539
    const/high16 v0, 0x43960000    # 300.0f

    iget v1, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    .line 540
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->life:F

    .line 541
    iget v0, p1, Lfr/testudo/spacecorsair/business/Element;->level:I

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->level:I

    .line 542
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->updateSapCoords()V

    .line 543
    return-void
.end method

.method static playerClass(Lfr/testudo/spacecorsair/business/player/PlayerShip;)I
    .registers 6

    .prologue
    const/4 v2, 0x3

    const/4 v1, 0x2

    const/4 v0, 0x1

    .line 402
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->hullFor(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v3

    .line 403
    if-eqz v3, :cond_15

    iget v3, v3, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    .line 404
    :goto_d
    const/4 v4, 0x6

    if-eq v3, v4, :cond_13

    const/4 v4, 0x5

    if-ne v3, v4, :cond_1c

    :cond_13
    move v0, v2

    .line 406
    :cond_14
    :goto_14
    return v0

    .line 403
    :cond_15
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->shipSpec:Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->originalClass(Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;)I

    move-result v3

    goto :goto_d

    .line 405
    :cond_1c
    if-eq v3, v1, :cond_26

    if-eq v3, v2, :cond_26

    const/4 v2, 0x4

    if-eq v3, v2, :cond_26

    const/4 v2, 0x7

    if-ne v3, v2, :cond_28

    :cond_26
    move v0, v1

    goto :goto_14

    .line 406
    :cond_28
    if-eq v3, v0, :cond_14

    const/4 v0, 0x0

    goto :goto_14
.end method

.method static prefetchVariant(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;I)V
    .registers 7

    .prologue
    .line 695
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModWreck;->wreckArt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 696
    if-nez v2, :cond_10

    const/4 v0, 0x0

    move-object v1, v0

    .line 697
    :goto_8
    if-eqz v1, :cond_f

    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    array-length v0, v0

    if-nez v0, :cond_1a

    .line 705
    :cond_f
    :goto_f
    return-void

    .line 696
    :cond_10
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    move-object v1, v0

    goto :goto_8

    .line 698
    :cond_1a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModScars;->killFamily(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v3

    .line 699
    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 700
    if-nez p2, :cond_36

    iget-object v0, v1, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    array-length v0, v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->lowVariant(Ljava/lang/String;I)I

    move-result v0

    .line 703
    :cond_2c
    :goto_2c
    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->variantTex(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 704
    if-eqz v0, :cond_f

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    goto :goto_f

    .line 701
    :cond_36
    if-eqz v3, :cond_3f

    const/4 v1, 0x6

    if-eq v3, v1, :cond_3f

    const/16 v1, 0x9

    if-ne v3, v1, :cond_41

    :cond_3f
    const/4 v0, 0x0

    goto :goto_2c

    .line 702
    :cond_41
    const/4 v1, 0x7

    if-eq v3, v1, :cond_2c

    const/4 v1, 0x2

    if-eq v3, v1, :cond_2c

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_2c
.end method

.method static segHit(FFFFFFF)F
    .registers 16

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    .line 219
    sub-float v0, p2, p0

    sub-float v3, p3, p1

    sub-float v4, p0, p4

    sub-float v5, p1, p5

    .line 220
    mul-float v6, v0, v0

    mul-float v7, v3, v3

    add-float/2addr v6, v7

    mul-float/2addr v0, v4

    mul-float/2addr v3, v5

    add-float/2addr v0, v3

    mul-float/2addr v0, v8

    mul-float v3, v4, v4

    mul-float v4, v5, v5

    add-float/2addr v3, v4

    mul-float v4, p6, p6

    sub-float/2addr v3, v4

    .line 221
    cmpg-float v4, v3, v2

    if-gtz v4, :cond_24

    move v1, v2

    .line 226
    :cond_23
    :goto_23
    return v1

    .line 222
    :cond_24
    cmpl-float v4, v6, v2

    if-eqz v4, :cond_23

    .line 223
    mul-float v4, v0, v0

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v6

    mul-float/2addr v3, v5

    sub-float v3, v4, v3

    .line 224
    cmpg-float v4, v3, v2

    if-ltz v4, :cond_23

    .line 225
    neg-float v0, v0

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v3, v4

    sub-float/2addr v0, v3

    mul-float v3, v8, v6

    div-float/2addr v0, v3

    .line 226
    cmpl-float v2, v0, v2

    if-ltz v2, :cond_4b

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_4b

    :goto_49
    move v1, v0

    goto :goto_23

    :cond_4b
    move v0, v1

    goto :goto_49
.end method

.method static sizeClass(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 2

    .prologue
    .line 389
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTitan;->isTitanClass(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v0

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x3

    .line 390
    :goto_d
    return v0

    :cond_e
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    :goto_15
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClassOf(F)I

    move-result v0

    goto :goto_d

    :cond_1a
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/Element;->getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    goto :goto_15
.end method

.method public static sizeClassOf(F)I
    .registers 2

    .prologue
    .line 395
    const/high16 v0, 0x428c0000    # 70.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 398
    :goto_7
    return v0

    .line 396
    :cond_8
    const/high16 v0, 0x43110000    # 145.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_7

    .line 397
    :cond_10
    const/high16 v0, 0x43aa0000    # 340.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_18

    const/4 v0, 0x2

    goto :goto_7

    .line 398
    :cond_18
    const/4 v0, 0x3

    goto :goto_7
.end method

.method static spores(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/display/Drawable;)V
    .registers 15

    .prologue
    .line 557
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModLive;->sizeOf(Lfr/testudo/spacecorsair/display/Drawable;)F

    move-result v12

    .line 558
    const-string v0, "fx_spore_sheet"

    const/4 v1, 0x4

    const/16 v2, 0x10

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v12

    const-wide/16 v6, 0x514

    const v8, 0x3f266666    # 0.65f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f0ccccd    # 0.55f

    const/4 v11, 0x1

    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 559
    const-string v0, "fx_ichor_sheet"

    const/4 v1, 0x4

    const/16 v2, 0x10

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v5, v12

    const-wide/16 v6, 0x320

    const v8, 0x3f19999a    # 0.6f

    const v9, 0x3e99999a    # 0.3f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 560
    return-void
.end method

.method private vanish()V
    .registers 2

    .prologue
    .line 254
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 255
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->removed:Z

    if-eqz v0, :cond_a

    .line 259
    :goto_9
    return-void

    .line 256
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->removed:Z

    .line 257
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-eqz v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toDeleteDrawOnly:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 258
    :cond_1d
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toDelete:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9
.end method

.method static variantTex(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wreck_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->atlas(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static wreckArt(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 624
    if-nez p0, :cond_5

    const/4 v0, 0x0

    .line 628
    :cond_4
    :goto_4
    return-object v0

    .line 625
    :cond_5
    const-string v0, "pol_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 626
    :cond_12
    const/4 v0, 0x2

    new-array v3, v0, [C

    fill-array-data v3, :array_3a

    array-length v4, v3

    move v1, v2

    move-object v0, p0

    :goto_1b
    if-ge v1, v4, :cond_2c

    aget-char v5, v3, v1

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_29

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 627
    :cond_2c
    const-string v1, "_stage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 628
    if-lez v1, :cond_4

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 626
    nop

    :array_3a
    .array-data 2
        0x5bs
        0x23s
    .end array-data
.end method


# virtual methods
.method public applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 6

    .prologue
    .line 246
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->playerOnly()Z

    move-result v0

    if-eqz v0, :cond_21

    if-eqz p2, :cond_12

    iget-boolean v0, p2, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_21

    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 247
    :cond_12
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->life:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 248
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_21

    .line 251
    :goto_20
    return-void

    .line 250
    :cond_21
    invoke-super {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/business/Element;->applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V

    goto :goto_20
.end method

.method protected applyRebound(Lfr/testudo/spacecorsair/business/Element;I)F
    .registers 9

    .prologue
    const v5, 0x3dcccccd    # 0.1f

    .line 232
    instance-of v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-nez v0, :cond_c

    invoke-super {p0, p1, p2}, Lfr/testudo/spacecorsair/business/Element;->applyRebound(Lfr/testudo/spacecorsair/business/Element;I)F

    move-result v0

    .line 236
    :goto_b
    return v0

    .line 233
    :cond_c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 234
    invoke-super {p0, p1, p2}, Lfr/testudo/spacecorsair/business/Element;->applyRebound(Lfr/testudo/spacecorsair/business/Element;I)F

    move-result v0

    .line 235
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sub-float/2addr v4, v1

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    sub-float/2addr v4, v2

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    invoke-virtual {v3, v1, v2}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    goto :goto_b
.end method

.method public doPhysic(J)V
    .registers 14

    .prologue
    const/4 v10, 0x1

    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    .line 126
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVx:F

    sub-float v5, v0, v1

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVy:F

    sub-float v6, v0, v1

    .line 127
    cmpl-float v0, v5, v4

    if-nez v0, :cond_1f

    cmpl-float v0, v6, v4

    if-eqz v0, :cond_146

    :cond_1f
    move-wide v0, v2

    :goto_20
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hitAge:J

    .line 129
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVx:F

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->damp(FF)F

    move-result v1

    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVy:F

    invoke-static {v6, v0}, Lfr/testudo/spacecorsair/mod/ModWreck;->damp(FF)F

    move-result v5

    .line 131
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    mul-float/2addr v0, v6

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    iget v7, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    mul-float/2addr v6, v7

    add-float/2addr v0, v6

    .line 132
    cmpl-float v6, v0, v4

    if-lez v6, :cond_14b

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    mul-float/2addr v6, v1

    iget v7, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    div-float v0, v6, v0

    .line 133
    :goto_46
    cmpg-float v6, v0, v4

    if-gez v6, :cond_5d

    .line 134
    const/high16 v6, -0x40800000    # -1.0f

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 135
    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    add-float v7, v8, v0

    mul-float/2addr v6, v7

    iput v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    .line 136
    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    add-float/2addr v0, v8

    mul-float/2addr v0, v6

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    .line 138
    :cond_5d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVx:F

    add-float/2addr v1, v6

    iget v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    sub-float/2addr v1, v6

    aput v1, v0, v9

    .line 139
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVy:F

    add-float/2addr v1, v5

    iget v5, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    sub-float/2addr v1, v5

    aput v1, v0, v10

    .line 140
    iput v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVy:F

    iput v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->blastVx:F

    .line 141
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hitAge:J

    invoke-static {v0, p1, p2, v6, v7}, Lfr/testudo/spacecorsair/mod/ModWreck;->brake([FJJ)V

    .line 142
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->restTest:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_b9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    aget v0, v0, v9

    cmpl-float v0, v0, v4

    if-nez v0, :cond_b9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    aget v0, v0, v10

    cmpl-float v0, v0, v4

    if-nez v0, :cond_b9

    .line 143
    const-string v0, "wreckrest"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "blast motion stopped after "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->restTest:J

    sub-long/2addr v4, v6

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " ms"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->restTest:J

    .line 146
    :cond_b9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    aget v4, v4, v9

    add-float/2addr v1, v4

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hit:[F

    aget v5, v5, v10

    add-float/2addr v4, v5

    invoke-virtual {v0, v1, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 147
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v1, v1, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    .line 148
    const v1, 0x3e23d70b    # 0.16000001f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_100

    .line 149
    const v1, 0x3ecccccd    # 0.4f

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    div-float v0, v1, v0

    .line 150
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->multiply(F)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 151
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    mul-float/2addr v1, v0

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    .line 152
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    mul-float/2addr v0, v1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    .line 154
    :cond_100
    invoke-super {p0, p1, p2}, Lfr/testudo/spacecorsair/business/Element;->doPhysic(J)V

    .line 156
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speedDeperditionfactor:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speedDeperditionfactor:F

    sub-float/2addr v1, v8

    long-to-float v4, p1

    mul-float/2addr v1, v4

    const/high16 v4, 0x43200000    # 160.0f

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    .line 157
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    div-float/2addr v1, v0

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVx:F

    .line 158
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    div-float v0, v1, v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->baseVy:F

    .line 159
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVx:F

    .line 160
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v0, v0, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lastVy:F

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->born:J

    sub-long/2addr v0, v4

    .line 162
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-eqz v4, :cond_136

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs:J

    cmp-long v4, v0, v4

    if-gtz v4, :cond_142

    :cond_136
    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->fadeMs:J

    cmp-long v2, v4, v2

    if-lez v2, :cond_145

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->fadeMs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_145

    .line 163
    :cond_142
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->vanish()V

    .line 165
    :cond_145
    return-void

    .line 127
    :cond_146
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->hitAge:J

    add-long/2addr v0, p1

    goto/16 :goto_20

    :cond_14b
    move v0, v4

    .line 132
    goto/16 :goto_46
.end method

.method public getDimToTestIfVisibleOnScreen()Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 3

    .prologue
    .line 98
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 99
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->vis:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, v0, v0}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 100
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->vis:Lfr/testudo/spacecorsair/engine/Vector2;

    return-object v0
.end method

.method public getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;
    .registers 3

    .prologue
    .line 75
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->tex:Lfr/testudo/spacecorsair/display/Texture;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->tex:Lfr/testudo/spacecorsair/display/Texture;

    .line 76
    :goto_6
    if-nez v0, :cond_11

    const/4 v0, 0x0

    .line 82
    :goto_9
    return-object v0

    .line 75
    :cond_a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v0

    goto :goto_6

    .line 77
    :cond_11
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iput-object v0, v1, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 78
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    .line 79
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 80
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    iput v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 81
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 82
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    goto :goto_9
.end method

.method public getMiniDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;
    .registers 2

    .prologue
    .line 87
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPhysicDimension()Lfr/testudo/spacecorsair/engine/Vector2;
    .registers 2

    .prologue
    .line 92
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->phys:Lfr/testudo/spacecorsair/engine/Vector2;

    return-object v0
.end method

.method public isColidable()Z
    .registers 2

    .prologue
    .line 105
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-nez v0, :cond_c

    invoke-super {p0}, Lfr/testudo/spacecorsair/business/Element;->isColidable()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public onDestroyed(Z)V
    .registers 15

    .prologue
    .line 360
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->removed:Z

    if-eqz v0, :cond_5

    .line 374
    :goto_4
    return-void

    .line 362
    :cond_5
    :try_start_5
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 363
    const-string v0, "fx_explosion_big_sheet"

    const/16 v1, 0x8

    const/16 v2, 0x40

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    const v5, 0x3fa66666    # 1.3f

    mul-float/2addr v5, v12

    const-wide/16 v6, 0x44c

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f400000    # 0.75f

    const v10, 0x3ee66666    # 0.45f

    const/4 v11, 0x1

    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 364
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v2, 0x6

    invoke-static {v0, v1, v12, v2}, Lfr/testudo/spacecorsair/mod/ModWreck;->debris(Lfr/testudo/spacecorsair/engine/Vector2;Lfr/testudo/spacecorsair/engine/Vector2;FI)V

    .line 365
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/SoundManager;->playRandomExplode()V

    .line 366
    if-eqz p1, :cond_40

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLoot;->fromWreck(Lfr/testudo/spacecorsair/mod/ModWreck;)V

    .line 367
    :cond_40
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v0, :cond_47

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModDerelict;->onPieceDestroyed(Lfr/testudo/spacecorsair/mod/ModWreck;Z)V

    .line 368
    :cond_47
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->pieceIdx:I

    if-ltz v0, :cond_56

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v0, :cond_56

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->pieceIdx:I

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSector;->pieceShot(Ljava/lang/String;I)V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_56} :catch_60

    .line 372
    :cond_56
    :goto_56
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreck;->live:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 373
    const/4 v0, 0x0

    invoke-super {p0, v0}, Lfr/testudo/spacecorsair/business/Element;->onDestroyed(Z)V

    goto :goto_4

    .line 369
    :catch_60
    move-exception v0

    goto :goto_56
.end method

.method playerOnly()Z
    .registers 3

    .prologue
    .line 241
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    const-string v1, "keep:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method public registerYourselfToDrawQueue()V
    .registers 25

    .prologue
    .line 265
    invoke-virtual/range {p0 .. p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;

    move-result-object v21

    .line 266
    if-nez v21, :cond_7

    .line 342
    :cond_6
    :goto_6
    return-void

    .line 267
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 268
    const/high16 v8, 0x3f800000    # 1.0f

    .line 269
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->visualOnly:Z

    if-eqz v2, :cond_1cc

    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->lifeMs:J

    .line 270
    :goto_17
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_43

    .line 271
    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->born:J

    sub-long v4, v22, v4

    long-to-float v4, v4

    const-wide/16 v6, 0x1

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-float v2, v2

    div-float v2, v4, v2

    .line 272
    const/high16 v3, 0x3f400000    # 0.75f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1d2

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f400000    # 0.75f

    sub-float/2addr v2, v5

    const/high16 v5, 0x3e800000    # 0.25f

    div-float/2addr v2, v5

    sub-float v2, v4, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :goto_42
    move v8, v2

    .line 274
    :cond_43
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1d6

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->life:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->maxLife:F

    div-float/2addr v2, v3

    move/from16 v20, v2

    .line 275
    :goto_57
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->preDrawn:Z

    if-nez v2, :cond_1dc

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-nez v2, :cond_1dc

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-nez v2, :cond_6f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-eqz v2, :cond_1dc

    :cond_6f
    const/4 v2, 0x1

    move v12, v2

    .line 276
    :goto_71
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->preDrawn:Z

    if-eqz v2, :cond_1e0

    const/high16 v9, 0x3f800000    # 1.0f

    .line 277
    :goto_79
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    const/4 v7, 0x0

    const v10, 0x3f70a3d7    # 0.94f

    mul-float/2addr v10, v9

    const v11, 0x3f666666    # 0.9f

    mul-float/2addr v11, v9

    invoke-virtual/range {v2 .. v11}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;FZFFFF)V

    .line 278
    if-eqz v12, :cond_277

    .line 280
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    iput-object v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    .line 281
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->w:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->h:F

    .line 282
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->u0:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u0:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v0:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->u1:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->u1:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    iput v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->v1:F

    .line 283
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->additive:Z

    .line 284
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->flat:Z

    .line 285
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnA:[F

    iput-object v3, v2, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->edgeA:[F

    .line 286
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v9, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->renderQueue:Lfr/testudo/spacecorsair/engine/RenderQueue;

    move-object/from16 v0, p0

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    const/4 v11, 0x0

    move-object/from16 v0, p0

    iget-object v12, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->burnSpr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    move-object/from16 v0, p0

    iget v13, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    const/4 v14, 0x0

    const v2, 0x3f59999a    # 0.85f

    mul-float v15, v8, v2

    const v16, 0x3d8f5c29    # 0.07f

    const v17, 0x3d4ccccd    # 0.05f

    const v18, 0x3d23d70a    # 0.04f

    invoke-virtual/range {v9 .. v18}, Lfr/testudo/spacecorsair/engine/RenderQueue;->addToWaitingQueue(Lfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/display/Drawable;FZFFFF)V

    .line 287
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    if-nez v2, :cond_211

    .line 288
    const/4 v2, 0x4

    new-array v2, v2, [F

    move-object/from16 v0, p0

    iput-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    .line 289
    const/4 v2, 0x0

    move v6, v2

    :goto_12a
    const/4 v2, 0x2

    if-ge v6, v2, :cond_211

    .line 290
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-eqz v2, :cond_1f5

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-eqz v2, :cond_13b

    if-nez v6, :cond_1f5

    :cond_13b
    const/4 v2, 0x1

    move v5, v2

    .line 291
    :goto_13d
    if-eqz v5, :cond_1f9

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    sub-float/2addr v3, v4

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 292
    :goto_151
    const v4, 0x3ecccccd    # 0.4f

    const v3, 0x3f19999a    # 0.6f

    .line 293
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spr:Lfr/testudo/spacecorsair/mod/ModFx$Sprite;

    iget-object v7, v7, Lfr/testudo/spacecorsair/mod/ModFx$Sprite;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    const v9, 0x3f7fbe77    # 0.999f

    const/4 v10, 0x0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    invoke-static {v7, v2, v9}, Lfr/testudo/spacecorsair/mod/ModArt;->span(Lfr/testudo/spacecorsair/display/Texture;F[F)[F

    move-result-object v2

    if-eqz v2, :cond_4e5

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    const/4 v3, 0x0

    aget v3, v2, v3

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->sp:[F

    const/4 v4, 0x1

    aget v2, v2, v4

    move v4, v3

    .line 294
    :goto_17c
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    mul-int/lit8 v7, v6, 0x2

    sub-float v9, v2, v4

    const v10, 0x3e99999a    # 0.3f

    const v11, 0x3ecccccd    # 0.4f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    mul-float/2addr v9, v10

    add-float/2addr v9, v4

    const/high16 v10, 0x3f000000    # 0.5f

    sub-float/2addr v9, v10

    move-object/from16 v0, p0

    iget v10, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v9, v10

    aput v9, v3, v7

    .line 295
    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    mul-int/lit8 v3, v6, 0x2

    add-int/lit8 v9, v3, 0x1

    if-eqz v5, :cond_20d

    const v3, -0x413d70a4    # -0.38f

    :goto_1aa
    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    mul-float/2addr v3, v5

    aput v3, v7, v9

    .line 296
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorchSize:F

    sub-float/2addr v2, v4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v2, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorchSize:F

    .line 289
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto/16 :goto_12a

    .line 269
    :cond_1cc
    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->fadeMs:J

    goto/16 :goto_17

    .line 272
    :cond_1d2
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_42

    .line 274
    :cond_1d6
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v20, v2

    goto/16 :goto_57

    .line 275
    :cond_1dc
    const/4 v2, 0x0

    move v12, v2

    goto/16 :goto_71

    .line 276
    :cond_1e0
    if-eqz v12, :cond_1ef

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    goto/16 :goto_79

    :cond_1ef
    move-object/from16 v0, p0

    iget v9, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->tint:F

    goto/16 :goto_79

    .line 290
    :cond_1f5
    const/4 v2, 0x0

    move v5, v2

    goto/16 :goto_13d

    .line 291
    :cond_1f9
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    sub-float/2addr v3, v4

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    goto/16 :goto_151

    .line 295
    :cond_20d
    const v3, 0x3ec28f5c    # 0.38f

    goto :goto_1aa

    .line 299
    :cond_211
    const/4 v2, 0x0

    :goto_212
    const/4 v3, 0x2

    if-ge v2, v3, :cond_277

    .line 300
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    mul-int/lit8 v5, v2, 0x2

    aget v4, v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorch:[F

    mul-int/lit8 v6, v2, 0x2

    add-int/lit8 v6, v6, 0x1

    aget v5, v5, v6

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 301
    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->scorchSize:F

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 302
    const-string v9, "fx_scorch"

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v10, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    mul-int/lit8 v4, v2, 0x61

    int-to-float v4, v4

    add-float v14, v3, v4

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v18, v3, v8

    const/16 v19, 0x0

    move v13, v12

    invoke-static/range {v9 .. v19}, Lfr/testudo/spacecorsair/mod/ModFx;->spr(Ljava/lang/String;FFFFFFFFFZ)V

    .line 299
    add-int/lit8 v2, v2, 0x1

    goto :goto_212

    .line 307
    :cond_277
    move-object/from16 v0, p0

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    if-eqz v2, :cond_2db

    .line 308
    const/4 v2, 0x0

    :goto_27e
    add-int/lit8 v3, v2, 0x4

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    array-length v4, v4

    if-ge v3, v4, :cond_2db

    .line 309
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    aget v4, v4, v2

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    add-int/lit8 v6, v2, 0x1

    aget v5, v5, v6

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 310
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    add-int/lit8 v6, v2, 0x2

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    add-int/lit8 v9, v2, 0x3

    aget v7, v7, v9

    add-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->marks:[F

    add-int/lit8 v9, v2, 0x4

    aget v7, v7, v9

    float-to-int v7, v7

    invoke-static/range {v3 .. v8}, Lfr/testudo/spacecorsair/mod/ModScars;->drawMark(FFFFIF)V

    .line 308
    add-int/lit8 v2, v2, 0x5

    goto :goto_27e

    .line 313
    :cond_2db
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v2, :cond_3ca

    const/high16 v7, 0x3e800000    # 0.25f

    .line 314
    :goto_2e3
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->preDrawn:Z

    if-eqz v2, :cond_3e1

    const/4 v3, 0x0

    .line 315
    :goto_2ea
    if-eqz v3, :cond_32e

    .line 316
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-eqz v2, :cond_30c

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v0:F

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    neg-float v2, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v2, v5

    move-object/from16 v0, p0

    iget v6, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    move-object/from16 v0, v21

    iget-object v9, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModWreck;->edge(Lfr/testudo/spacecorsair/display/Texture;FFFFFLfr/testudo/spacecorsair/display/Texture;)V

    .line 317
    :cond_30c
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-eqz v2, :cond_32e

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->v1:F

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v2, v5

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    const/high16 v6, 0x43340000    # 180.0f

    add-float/2addr v6, v2

    move-object/from16 v0, v21

    iget-object v9, v0, Lfr/testudo/spacecorsair/display/Drawable;->myTexture:Lfr/testudo/spacecorsair/display/Texture;

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v9}, Lfr/testudo/spacecorsair/mod/ModWreck;->edge(Lfr/testudo/spacecorsair/display/Texture;FFFFFLfr/testudo/spacecorsair/display/Texture;)V

    .line 320
    :cond_32e
    move-object/from16 v0, p0

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->nextVent:J

    cmp-long v2, v22, v2

    if-lez v2, :cond_46c

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-nez v2, :cond_46c

    .line 321
    const-wide/16 v2, 0x1f4

    add-long v2, v2, v22

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v8, 0x4099000000000000L    # 1600.0

    mul-double/2addr v4, v8

    const v6, 0x3e99999a    # 0.3f

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-double v8, v6

    div-double/2addr v4, v8

    double-to-long v4, v4

    add-long/2addr v2, v4

    move-object/from16 v0, p0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->nextVent:J

    .line 322
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-eqz v2, :cond_3e9

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    neg-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    :goto_364
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v8

    double-to-float v3, v4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v3, v4

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v3

    .line 323
    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    if-eqz v3, :cond_4e2

    .line 324
    const/4 v3, 0x0

    .line 325
    const/4 v6, 0x0

    move v5, v2

    :goto_37e
    const/4 v2, 0x6

    if-ge v6, v2, :cond_3f6

    if-nez v3, :cond_3f6

    .line 326
    const v2, 0x3dcccccd    # 0.1f

    const v8, 0x3f4ccccd    # 0.8f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v8, v2

    .line 327
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutTop:Z

    if-nez v2, :cond_39c

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->cutBottom:Z

    if-nez v2, :cond_3f2

    :cond_39c
    const v2, 0x3ca3d70a    # 0.02f

    :goto_39f
    const/high16 v9, 0x3e800000    # 0.25f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v9, v10

    add-float/2addr v2, v9

    .line 328
    move-object/from16 v0, p0

    iget-object v9, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->piece:Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    invoke-virtual {v9, v8, v2}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->solid(FF)Z

    move-result v9

    if-eqz v9, :cond_4df

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v3, v8, v3

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v2, v4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    mul-float v5, v2, v4

    const/4 v2, 0x1

    move v4, v3

    .line 325
    :goto_3c6
    add-int/lit8 v6, v6, 0x1

    move v3, v2

    goto :goto_37e

    .line 313
    :cond_3ca
    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->born:J

    sub-long v4, v22, v4

    long-to-float v4, v4

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->coolMs:F

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto/16 :goto_2e3

    .line 314
    :cond_3e1
    const-string v2, "wreck_edge"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModArt;->ready(Ljava/lang/String;)Lfr/testudo/spacecorsair/display/Texture;

    move-result-object v3

    goto/16 :goto_2ea

    .line 322
    :cond_3e9
    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    goto/16 :goto_364

    .line 327
    :cond_3f2
    const v2, 0x3f3ae148    # 0.73f

    goto :goto_39f

    .line 330
    :cond_3f6
    if-nez v3, :cond_3fa

    const/high16 v4, 0x7fc00000    # Float.NaN

    .line 332
    :cond_3fa
    :goto_3fa
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_46c

    .line 333
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 334
    const-string v8, "fx_vent_sheet"

    const/4 v9, 0x4

    const/16 v10, 0x10

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v11, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v12, v2, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v2, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    const v3, 0x3e99999a    # 0.3f

    mul-float v13, v2, v3

    const-wide/16 v14, 0x384

    const v16, 0x3f4ccccd    # 0.8f

    const v17, 0x3f59999a    # 0.85f

    const v18, 0x3f666666    # 0.9f

    const/16 v19, 0x1

    invoke-static/range {v8 .. v19}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 335
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    float-to-double v4, v7

    cmpg-double v2, v2, v4

    if-gez v2, :cond_46c

    const-string v2, "fx_sparks_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    const v8, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v8

    const-wide/16 v8, 0x1a4

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x3f4ccccd    # 0.8f

    const v12, 0x3ee66666    # 0.45f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 338
    :cond_46c
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, v20, v2

    if-gez v2, :cond_6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    cmpg-double v2, v2, v4

    if-gez v2, :cond_6

    .line 339
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-float v3, v4

    move-object/from16 v0, p0

    iget v4, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-float v4, v4

    move-object/from16 v0, p0

    iget v5, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->h:F

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->spin:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lfr/testudo/spacecorsair/engine/Vector2;->applyRotatation(D)Lfr/testudo/spacecorsair/engine/Vector2;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->add(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 340
    const-string v2, "fx_smoke_sheet"

    const/4 v3, 0x4

    const/16 v4, 0x10

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v5, v5, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModWreck;->b:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v6, v6, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    move-object/from16 v0, p0

    iget v7, v0, Lfr/testudo/spacecorsair/mod/ModWreck;->w:F

    const v8, 0x3eb33333    # 0.35f

    mul-float/2addr v7, v8

    const-wide/16 v8, 0x5dc

    const v10, 0x3ee66666    # 0.45f

    const v11, 0x3ee66666    # 0.45f

    const v12, 0x3ee66666    # 0.45f

    const/4 v13, 0x1

    invoke-static/range {v2 .. v13}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    goto/16 :goto_6

    :cond_4df
    move v2, v3

    goto/16 :goto_3c6

    :cond_4e2
    move v5, v2

    goto/16 :goto_3fa

    :cond_4e5
    move v2, v3

    goto/16 :goto_17c
.end method
