.class public Lfr/testudo/spacecorsair/mod/ModLoot;
.super Ljava/lang/Object;
.source "ModLoot.java"


# static fields
.field private static final ALIEN:[I

.field private static final CLASS_CHANCE:[F

.field private static final CLASS_Q:[F

.field private static final FACTION_FAMILIES:[[I

.field private static final FILL_KEY:[Ljava/lang/String;

.field static final M_EXC:I = 0x1

.field static final M_LEG:I

.field private static final SPARTAN:[I

.field private static final SPOT_KEY:[Ljava/lang/String;

.field private static byRarity:[Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;",
            ">;"
        }
    .end annotation
.end field

.field static final meterFill:[F

.field static final meterSpot:[F

.field static metersLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v3, 0x2

    .line 26
    new-array v0, v5, [I

    fill-array-data v0, :array_78

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    .line 27
    new-array v0, v3, [I

    fill-array-data v0, :array_84

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    .line 135
    const/4 v0, 0x7

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_8c

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_94

    aput-object v1, v0, v6

    new-array v1, v4, [I

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [I

    fill-array-data v2, :array_9c

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_a4

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_ac

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_b4

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->FACTION_FAMILIES:[[I

    .line 162
    new-array v0, v5, [F

    fill-array-data v0, :array_bc

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_Q:[F

    .line 163
    new-array v0, v5, [F

    fill-array-data v0, :array_c8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_CHANCE:[F

    .line 199
    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    new-array v0, v3, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    .line 201
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "pity_leg_fill"

    aput-object v1, v0, v4

    const-string v1, "pity_exc_fill"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->FILL_KEY:[Ljava/lang/String;

    .line 202
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "pity_leg_spot"

    aput-object v1, v0, v4

    const-string v1, "pity_exc_spot"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPOT_KEY:[Ljava/lang/String;

    return-void

    .line 26
    nop

    :array_78
    .array-data 4
        0x0
        0x1
        0x2
        0x5
    .end array-data

    .line 27
    :array_84
    .array-data 4
        0x3
        0x4
    .end array-data

    .line 135
    :array_8c
    .array-data 4
        0x0
        0x3
    .end array-data

    :array_94
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_9c
    .array-data 4
        0x4
        0x0
    .end array-data

    :array_a4
    .array-data 4
        0x2
        0x1
    .end array-data

    :array_ac
    .array-data 4
        0x3
        0x4
    .end array-data

    :array_b4
    .array-data 4
        0x5
        0x0
    .end array-data

    .line 162
    :array_bc
    .array-data 4
        0x0
        0x40400000    # 3.0f
        0x40e00000    # 7.0f
        0x41400000    # 12.0f
    .end array-data

    .line 163
    :array_c8
    .array-data 4
        0x3d23d70a    # 0.04f
        0x3da3d70a    # 0.08f
        0x3e6147ae    # 0.22f
        0x3f19999a    # 0.6f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bossBonus(I)V
    .registers 7

    .prologue
    const/4 v0, 0x1

    .line 389
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->bossCores(I)V

    .line 391
    :try_start_4
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    .line 392
    if-ne p0, v0, :cond_62

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    :goto_c
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    const-string v1, "BOSS DROP: "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x3f51eb85    # 0.82f

    const v3, 0x3ee66666    # 0.45f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLoot;->toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V

    .line 393
    const/4 v0, 0x1

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 394
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->sectorMod()F

    move-result v0

    float-to-double v4, v0

    div-double/2addr v2, v4

    .line 395
    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    cmpg-double v0, v2, v4

    if-gez v0, :cond_65

    .line 396
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->secretItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 397
    if-nez v0, :cond_4f

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    add-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 398
    :cond_4f
    if-eqz v0, :cond_61

    const-string v1, "SECRET LOOT: "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLoot;->toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V

    .line 407
    :cond_61
    :goto_61
    return-void

    .line 392
    :cond_62
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    goto :goto_c

    .line 399
    :cond_65
    const-wide v4, 0x3fd6666666666666L    # 0.35

    cmpg-double v0, v2, v4

    if-gez v0, :cond_61

    .line 400
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 401
    if-eqz v0, :cond_61

    const-string v1, "RARE DROP: "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x3f51eb85    # 0.82f

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLoot;->toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_89} :catch_8a

    goto :goto_61

    .line 403
    :catch_8a
    move-exception v0

    .line 404
    const-string v1, "ModLoot.bossBonus"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_61
.end method

.method private static clamp(FFF)F
    .registers 4

    .prologue
    .line 294
    cmpg-float v0, p0, p1

    if-gez v0, :cond_5

    :goto_4
    return p1

    :cond_5
    cmpl-float v0, p0, p2

    if-lez v0, :cond_b

    move p1, p2

    goto :goto_4

    :cond_b
    move p1, p0

    goto :goto_4
.end method

.method private static drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V
    .registers 5

    .prologue
    const v2, 0x3f666666    # 0.9f

    .line 59
    if-nez p1, :cond_6

    .line 66
    :goto_5
    return-void

    .line 61
    :cond_6
    :try_start_6
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-static {}, Lfr/testudo/spacecorsair/business/factory/GamePools;->newLoot()Lfr/testudo/spacecorsair/business/loot/LootElement;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Lfr/testudo/spacecorsair/business/loot/LootElement;->init(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/LootElement;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_19} :catch_1a

    goto :goto_5

    .line 62
    :catch_1a
    move-exception v0

    .line 63
    const-string v1, "ModLoot.drop"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 64
    const-string v0, "LOOT: "

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2, v2, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V

    goto :goto_5
.end method

.method static drops(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V
    .registers 9

    .prologue
    const-wide/16 v2, 0x0

    .line 308
    if-eqz p0, :cond_10

    :try_start_4
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 347
    :cond_10
    :goto_10
    return-void

    .line 311
    :cond_11
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    .line 312
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienBlatte;

    if-eqz v0, :cond_f1

    .line 313
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_ea

    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    :goto_1d
    move-wide v6, v0

    .line 320
    :goto_1e
    cmpl-double v0, v6, v2

    if-lez v0, :cond_35

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    cmpg-double v0, v0, v6

    if-gez v0, :cond_35

    .line 321
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v0

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 324
    :cond_35
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    .line 325
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_11f

    const/high16 v0, 0x3f800000    # 1.0f

    .line 326
    :goto_3f
    iget v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    const/4 v4, 0x0

    invoke-static {v2, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLoot;->odds(IIZI)[F

    move-result-object v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->meters(F[F)[Z

    move-result-object v2

    .line 327
    const/4 v3, 0x0

    aget-boolean v3, v2, v3

    if-eqz v3, :cond_56

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-static {p0, v3}, Lfr/testudo/spacecorsair/mod/ModLoot;->payout(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/loot/LootRarety;)V

    .line 328
    :cond_56
    const/4 v3, 0x1

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_60

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-static {p0, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->payout(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/loot/LootRarety;)V

    .line 329
    :cond_60
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    float-to-double v4, v0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_b8

    .line 330
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLoot;->roll(IIZI)Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v1

    .line 331
    const/4 v0, 0x0

    .line 332
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v2

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v3

    if-lt v2, v3, :cond_90

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fd3333333333333L    # 0.3

    cmpg-double v2, v2, v4

    if-gez v2, :cond_90

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->factionItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 333
    :cond_90
    if-nez v0, :cond_9d

    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 334
    :cond_9d
    if-nez v0, :cond_a5

    const/16 v0, 0x3e7

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 335
    :cond_a5
    if-nez v0, :cond_b5

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v1, :cond_b5

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 336
    :cond_b5
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 338
    :cond_b8
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_13d

    const-wide v0, 0x3fa999999999999aL    # 0.05

    :goto_c5
    cmpg-double v0, v2, v0

    if-gez v0, :cond_10

    .line 340
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 341
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->typeName(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_e0} :catch_e2

    goto/16 :goto_10

    .line 343
    :catch_e2
    move-exception v0

    .line 344
    const-string v1, "ModLoot.drops"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_10

    .line 313
    :cond_ea
    const-wide v0, 0x3fb47ae147ae147bL    # 0.08

    goto/16 :goto_1d

    .line 314
    :cond_f1
    :try_start_f1
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;

    if-nez v0, :cond_f9

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienRat;

    if-eqz v0, :cond_107

    .line 315
    :cond_f9
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_105

    const-wide v0, 0x3fa47ae147ae147bL    # 0.04

    :goto_102
    move-wide v6, v0

    goto/16 :goto_1e

    :cond_105
    move-wide v0, v2

    goto :goto_102

    .line 316
    :cond_107
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Albatros;

    if-eqz v0, :cond_143

    .line 317
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_119

    const-wide v6, 0x3fc999999999999aL    # 0.2

    .line 318
    :goto_114
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    move-object v4, v0

    goto/16 :goto_1e

    .line 317
    :cond_119
    const-wide v6, 0x3faeb851eb851eb8L    # 0.06

    goto :goto_114

    .line 325
    :cond_11f
    const v0, 0x3f666666    # 0.9f

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_CHANCE:[F

    aget v2, v2, v1

    iget v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    int-to-float v3, v3

    const v4, 0x3b03126f    # 0.002f

    mul-float/2addr v3, v4

    add-int/lit8 v4, v1, 0x1

    int-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->lootMult()F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F
    :try_end_13a
    .catch Ljava/lang/Exception; {:try_start_f1 .. :try_end_13a} :catch_e2

    move-result v0

    goto/16 :goto_3f

    .line 338
    :cond_13d
    const-wide v0, 0x3f889374bc6a7efaL    # 0.012

    goto :goto_c5

    :cond_143
    move-wide v6, v2

    goto/16 :goto_1e
.end method

.method static factionItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 148
    :try_start_1
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMap;->owner(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v1

    .line 149
    if-ltz v1, :cond_14

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->FACTION_FAMILIES:[[I

    array-length v2, v2

    if-lt v1, v2, :cond_15

    .line 158
    :cond_14
    :goto_14
    return-object v0

    .line 150
    :cond_15
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v2

    .line 151
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v3, v3, v1

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 152
    const-string v4, "kretari"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    goto :goto_14

    .line 153
    :cond_2e
    const-string v4, "spartan"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide v6, 0x3fd3333333333333L    # 0.3

    cmpg-double v3, v4, v6

    if-gez v3, :cond_4a

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    goto :goto_14

    .line 154
    :cond_4a
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModLoot;->FACTION_FAMILIES:[[I

    aget-object v1, v3, v1

    .line 155
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    array-length v3, v1

    int-to-double v6, v3

    mul-double/2addr v4, v6

    double-to-int v3, v4

    aget v1, v1, v3

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModWeapons;->typeName(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_5f} :catch_61

    move-result-object v0

    goto :goto_14

    .line 156
    :catch_61
    move-exception v1

    .line 157
    const-string v2, "ModLoot.factionItem"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14
.end method

.method private static family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 6

    .prologue
    .line 45
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    array-length v2, p0

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    aget v0, p0, v0

    .line 46
    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModLoot;->typeName(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    return-object v0
.end method

.method static fromWreck(Lfr/testudo/spacecorsair/mod/ModWreck;)V
    .registers 11

    .prologue
    const/4 v1, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 352
    :try_start_5
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    if-eqz v4, :cond_17

    .line 353
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    const/4 v5, 0x0

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_11

    .line 372
    :cond_10
    :goto_10
    return-void

    .line 354
    :cond_11
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    aput-boolean v6, v4, v5

    .line 356
    :cond_17
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v4, :cond_20

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModSector;->looted(Ljava/lang/String;)V

    .line 357
    :cond_20
    const/4 v5, 0x1

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    if-lez v4, :cond_c5

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    :goto_27
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 358
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v4, :cond_cf

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    const-string v6, "field:"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_cf

    move v4, v0

    .line 359
    :goto_3a
    if-eqz v4, :cond_40

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModEvents;->fieldStripped:Z

    if-nez v6, :cond_10

    .line 360
    :cond_40
    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcBoss:Z

    if-nez v6, :cond_46

    if-eqz v4, :cond_d2

    .line 361
    :cond_46
    :goto_46
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    float-to-double v8, v3

    cmpl-double v3, v6, v8

    if-gez v3, :cond_10

    .line 362
    iget-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v3, :cond_fa

    move v3, v0

    :goto_54
    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcBoss:Z

    if-eqz v6, :cond_fd

    :goto_58
    add-int/2addr v1, v3

    .line 363
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    if-eqz v2, :cond_100

    :goto_5d
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcElite:Z

    invoke-static {v5, v0, v2, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->roll(IIZI)Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v2

    .line 364
    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v0

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v1

    if-lt v0, v1, :cond_110

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v0, :cond_109

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    :goto_79
    cmpg-double v0, v6, v0

    if-gez v0, :cond_110

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->factionItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 365
    :goto_81
    if-eqz v0, :cond_113

    :goto_83
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 366
    if-eqz v4, :cond_93

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEvents;->salvageDouble:Z

    if-eqz v0, :cond_93

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 367
    :cond_93
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    if-nez v0, :cond_10

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3fbeb851eb851eb8L    # 0.12

    cmpg-double v0, v0, v2

    if-gez v0, :cond_10

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->typeName(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V
    :try_end_bb
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_bb} :catch_bd

    goto/16 :goto_10

    .line 368
    :catch_bd
    move-exception v0

    .line 369
    const-string v1, "ModLoot.fromWreck"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_10

    .line 357
    :cond_c5
    :try_start_c5
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    goto/16 :goto_27

    :cond_cf
    move v4, v2

    .line 358
    goto/16 :goto_3a

    .line 360
    :cond_d2
    const/high16 v6, 0x3f800000    # 1.0f

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    if-eqz v3, :cond_e6

    const v3, 0x3e19999a    # 0.15f

    :goto_db
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->lootMult()F

    move-result v7

    mul-float/2addr v3, v7

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto/16 :goto_46

    :cond_e6
    iget-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v3, :cond_ee

    const v3, 0x3f19999a    # 0.6f

    goto :goto_db

    :cond_ee
    iget-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcElite:Z

    if-eqz v3, :cond_f6

    const v3, 0x3f333333    # 0.7f

    goto :goto_db

    :cond_f6
    const v3, 0x3eb33333    # 0.35f

    goto :goto_db

    :cond_fa
    move v3, v2

    .line 362
    goto/16 :goto_54

    :cond_fd
    move v1, v2

    goto/16 :goto_58

    .line 363
    :cond_100
    const/4 v0, 0x2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcClass:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto/16 :goto_5d

    .line 364
    :cond_109
    const-wide v0, 0x3fd3333333333333L    # 0.3

    goto/16 :goto_79

    :cond_110
    const/4 v0, 0x0

    goto/16 :goto_81

    .line 365
    :cond_113
    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    :try_end_116
    .catch Ljava/lang/Throwable; {:try_start_c5 .. :try_end_116} :catch_bd

    move-result-object v0

    goto/16 :goto_83
.end method

.method private static index()V
    .registers 6

    .prologue
    const/4 v4, 0x5

    const/4 v0, 0x0

    .line 73
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->byRarity:[Ljava/util/ArrayList;

    if-eqz v1, :cond_7

    .line 90
    :goto_6
    return-void

    .line 74
    :cond_7
    new-array v2, v4, [Ljava/util/ArrayList;

    move v1, v0

    .line 75
    :goto_a
    if-ge v1, v4, :cond_16

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 76
    :cond_16
    invoke-static {}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->values()[Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v3

    array-length v4, v3

    move v1, v0

    :goto_1c
    if-ge v1, v4, :cond_6d

    aget-object v0, v3, v1

    .line 78
    :try_start_20
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isEquipable()Z

    move-result v5

    if-eqz v5, :cond_32

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isConsommable()Z

    move-result v5

    if-nez v5, :cond_32

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isMap()Z

    move-result v5

    if-eqz v5, :cond_36

    .line 76
    :cond_32
    :goto_32
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1c

    .line 79
    :cond_36
    sget-object v5, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_SHIPS:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_32

    sget-object v5, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_INAPP:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_32

    .line 80
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v5

    .line 81
    if-eqz v5, :cond_32

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getRarety()Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v5

    if-eqz v5, :cond_32

    .line 82
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModRep;->secretIndex(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v5

    if-gez v5, :cond_32

    .line 83
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getRarety()Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v5

    invoke-virtual {v5}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v5

    aget-object v5, v2, v5

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_65} :catch_66

    goto :goto_32

    .line 84
    :catch_66
    move-exception v0

    .line 85
    const-string v5, "ModLoot.index"

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_32

    .line 89
    :cond_6d
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->byRarity:[Ljava/util/ArrayList;

    goto :goto_6
.end method

.method static legendaryAbove(I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 7

    .prologue
    .line 281
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->index()V

    .line 282
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->byRarity:[Ljava/util/ArrayList;

    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v1

    aget-object v2, v0, v1

    .line 283
    const v0, 0x7fffffff

    .line 284
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :goto_15
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 285
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v0

    iget v0, v0, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    .line 286
    add-int/lit8 v4, p0, 0x2

    if-le v0, v4, :cond_6a

    if-ge v0, v1, :cond_6a

    :goto_2d
    move v1, v0

    .line 287
    goto :goto_15

    .line 288
    :cond_2f
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 289
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_38
    :goto_38
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v4

    iget v4, v4, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    if-ne v4, v1, :cond_38

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    .line 290
    :cond_50
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_58

    const/4 v0, 0x0

    :goto_57
    return-object v0

    :cond_58
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    int-to-double v4, v2

    mul-double/2addr v0, v4

    double-to-int v0, v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    goto :goto_57

    :cond_6a
    move v0, v1

    goto :goto_2d
.end method

.method private static loadMeters()V
    .registers 11

    .prologue
    const/4 v10, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v1, -0x40800000    # -1.0f

    .line 205
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLoot;->metersLoaded:Z

    if-eqz v0, :cond_c

    .line 224
    :goto_b
    return-void

    .line 206
    :cond_c
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModLoot;->metersLoaded:Z

    .line 207
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v6

    .line 208
    const/4 v0, 0x0

    move v5, v0

    :goto_15
    const/4 v0, 0x2

    if-ge v5, v0, :cond_60

    .line 211
    if-eqz v6, :cond_68

    :try_start_1a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->FILL_KEY:[Ljava/lang/String;

    aget-object v0, v0, v5

    const/high16 v2, -0x40800000    # -1.0f

    invoke-interface {v6, v0, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_23} :catch_57

    move-result v2

    :try_start_24
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPOT_KEY:[Ljava/lang/String;

    aget-object v0, v0, v5

    const/high16 v7, -0x40800000    # -1.0f

    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_2d} :catch_64

    move-result v0

    .line 215
    :goto_2e
    cmpl-float v7, v2, v10

    if-ltz v7, :cond_3e

    cmpg-float v7, v2, v3

    if-gez v7, :cond_3e

    cmpl-float v7, v0, v10

    if-lez v7, :cond_3e

    cmpg-float v7, v0, v3

    if-lez v7, :cond_4b

    .line 217
    :cond_3e
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    double-to-float v0, v8

    mul-float/2addr v0, v4

    add-float/2addr v0, v4

    .line 218
    cmpg-float v2, v0, v4

    if-gtz v2, :cond_66

    move v0, v3

    move v2, v4

    .line 220
    :cond_4b
    :goto_4b
    sget-object v7, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    aput v2, v7, v5

    .line 221
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    aput v0, v2, v5

    .line 208
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_15

    .line 212
    :catch_57
    move-exception v0

    move v2, v1

    .line 213
    :goto_59
    const-string v7, "ModLoot.loadMeters"

    invoke-static {v7, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_2e

    .line 223
    :cond_60
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->saveMeters()V

    goto :goto_b

    .line 212
    :catch_64
    move-exception v0

    goto :goto_59

    :cond_66
    move v2, v4

    goto :goto_4b

    :cond_68
    move v0, v1

    move v2, v1

    goto :goto_2e
.end method

.method static meterStep(ID)Z
    .registers 12

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    .line 239
    const-wide/16 v6, 0x0

    cmpl-double v0, p1, v6

    if-gtz v0, :cond_c

    .line 254
    :goto_b
    return v1

    .line 240
    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    aget v3, v0, p0

    .line 241
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, p2, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    double-to-float v0, v6

    add-float/2addr v0, v3

    .line 242
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    aget v5, v5, p0

    cmpg-float v3, v3, v5

    if-gez v3, :cond_29

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    aget v3, v3, p0

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_29

    move v1, v2

    .line 243
    :cond_29
    cmpl-float v3, v0, v8

    if-ltz v3, :cond_52

    .line 244
    sub-float v3, v0, v8

    .line 245
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v0, v6

    .line 246
    const/4 v5, 0x0

    cmpg-float v5, v0, v5

    if-gtz v5, :cond_3a

    move v0, v4

    .line 247
    :cond_3a
    cmpg-float v5, v0, v3

    if-gtz v5, :cond_49

    .line 248
    if-eqz v1, :cond_57

    sub-float v0, v8, v3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    double-to-float v2, v6

    mul-float/2addr v0, v2

    add-float/2addr v0, v3

    .line 251
    :cond_49
    :goto_49
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v2, p0

    move v0, v3

    .line 253
    :cond_52
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    aput v0, v2, p0

    goto :goto_b

    :cond_57
    move v1, v2

    .line 249
    goto :goto_49
.end method

.method static meters(F[F)[Z
    .registers 9

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    .line 259
    new-array v0, v5, [Z

    .line 260
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v1, :cond_a

    .line 265
    :cond_9
    :goto_9
    return-object v0

    .line 261
    :cond_a
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->loadMeters()V

    .line 262
    aget v1, p1, v5

    mul-float/2addr v1, p0

    float-to-double v2, v1

    invoke-static {v6, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLoot;->meterStep(ID)Z

    move-result v1

    aput-boolean v1, v0, v6

    .line 263
    aget v1, p1, v4

    mul-float/2addr v1, p0

    float-to-double v2, v1

    invoke-static {v4, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLoot;->meterStep(ID)Z

    move-result v1

    aput-boolean v1, v0, v4

    .line 264
    aget v1, p1, v4

    aget v2, p1, v5

    add-float/2addr v1, v2

    mul-float/2addr v1, p0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->saveMeters()V

    goto :goto_9
.end method

.method static odds(IIZI)[F
    .registers 12

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 167
    invoke-static {v7, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 168
    int-to-float v1, p0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_Q:[F

    aget v2, v2, v4

    add-float/2addr v1, v2

    mul-int/lit8 v2, p3, 0x4

    int-to-float v2, v2

    add-float v3, v1, v2

    .line 169
    const v1, 0x3ca3d70a    # 0.02f

    const v2, 0x3c449ba6    # 0.012f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v1, v0, v2}, Lfr/testudo/spacecorsair/mod/ModLoot;->clamp(FFF)F

    move-result v2

    .line 170
    const/high16 v1, 0x41000000    # 8.0f

    sub-float v1, v3, v1

    const v5, 0x3c03126f    # 0.008f

    mul-float/2addr v1, v5

    const/high16 v5, 0x3e800000    # 0.25f

    invoke-static {v1, v0, v5}, Lfr/testudo/spacecorsair/mod/ModLoot;->clamp(FFF)F

    move-result v1

    .line 171
    const/high16 v5, 0x41900000    # 18.0f

    sub-float/2addr v3, v5

    const v5, 0x3b83126f    # 0.004f

    mul-float/2addr v3, v5

    const v5, 0x3da3d70a    # 0.08f

    invoke-static {v3, v0, v5}, Lfr/testudo/spacecorsair/mod/ModLoot;->clamp(FFF)F

    move-result v3

    .line 172
    if-nez v4, :cond_76

    if-nez p2, :cond_76

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v3

    .line 173
    :goto_4d
    if-eqz p2, :cond_64

    const v3, 0x3f0ccccd    # 0.55f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3e99999a    # 0.3f

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v3, 0x3d75c28f    # 0.06f

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 174
    :cond_64
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->sectorMod()F

    move-result v3

    .line 175
    new-array v4, v7, [F

    mul-float/2addr v2, v3

    aput v2, v4, v6

    const/4 v2, 0x1

    mul-float/2addr v1, v3

    aput v1, v4, v2

    const/4 v1, 0x2

    mul-float/2addr v0, v3

    aput v0, v4, v1

    return-object v4

    :cond_76
    move v0, v3

    goto :goto_4d
.end method

.method public static onEnemyKilled(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V
    .registers 2

    .prologue
    .line 299
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 303
    :goto_6
    return-void

    .line 300
    :cond_7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModRep;->enemyKilled(Lfr/testudo/spacecorsair/business/Element;)V

    .line 301
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->killed(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    .line 302
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drops(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    goto :goto_6
.end method

.method private static payout(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/loot/LootRarety;)V
    .registers 8

    .prologue
    .line 270
    const/4 v0, 0x0

    .line 271
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    if-ne p1, v1, :cond_16

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fd3333333333333L    # 0.3

    cmpg-double v1, v2, v4

    if-gez v1, :cond_16

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->factionItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 272
    :cond_16
    iget v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 273
    if-nez v0, :cond_23

    invoke-static {p1, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 274
    :cond_23
    sget-object v2, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    if-ne p1, v2, :cond_35

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getRarety()Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    if-eq v2, v3, :cond_35

    :cond_31
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->legendaryAbove(I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 275
    :cond_35
    if-nez v0, :cond_3d

    const/16 v0, 0x3e7

    invoke-static {p1, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 276
    :cond_3d
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 277
    return-void
.end method

.method static pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 13

    .prologue
    const/16 v10, 0x18

    const/4 v2, 0x0

    .line 94
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->index()V

    .line 95
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v0

    move v3, v0

    :goto_b
    if-ltz v3, :cond_64

    .line 96
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->byRarity:[Ljava/util/ArrayList;

    aget-object v4, v0, v3

    .line 97
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 95
    :cond_17
    add-int/lit8 v0, v3, -0x1

    move v3, v0

    goto :goto_b

    :cond_1b
    move v1, v2

    .line 98
    :goto_1c
    if-ge v1, v10, :cond_42

    .line 99
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-double v8, v0

    mul-double/2addr v6, v8

    double-to-int v0, v6

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 100
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v5

    iget v5, v5, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    .line 101
    add-int/lit8 v6, p1, 0x2

    if-gt v5, v6, :cond_3e

    add-int/lit8 v6, p1, -0x6

    if-lt v5, v6, :cond_3e

    .line 108
    :cond_3d
    :goto_3d
    return-object v0

    .line 98
    :cond_3e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1c

    :cond_42
    move v1, v2

    .line 103
    :goto_43
    if-ge v1, v10, :cond_17

    .line 104
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-double v8, v0

    mul-double/2addr v6, v8

    double-to-int v0, v6

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 105
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v5

    iget v5, v5, Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;->level:I

    add-int/lit8 v6, p1, 0x2

    if-le v5, v6, :cond_3d

    .line 103
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_43

    .line 108
    :cond_64
    const/4 v0, 0x0

    goto :goto_3d
.end method

.method static roll(IIZI)Lfr/testudo/spacecorsair/business/loot/LootRarety;
    .registers 12

    .prologue
    .line 180
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModLoot;->odds(IIZI)[F

    move-result-object v0

    .line 181
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v0, v0, v3

    .line 182
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    .line 183
    float-to-double v6, v0

    cmpg-double v3, v4, v6

    if-gez v3, :cond_19

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 186
    :goto_18
    return-object v0

    .line 184
    :cond_19
    add-float v3, v0, v2

    float-to-double v6, v3

    cmpg-double v3, v4, v6

    if-gez v3, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_18

    .line 185
    :cond_23
    add-float/2addr v0, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    cmpg-double v0, v4, v0

    if-ltz v0, :cond_2c

    if-eqz p2, :cond_2f

    :cond_2c
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_18

    .line 186
    :cond_2f
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_3c

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->FINE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_18

    :cond_3c
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->BASIC:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_18
.end method

.method private static saveMeters()V
    .registers 4

    .prologue
    .line 228
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 229
    if-nez v0, :cond_7

    .line 235
    :goto_6
    return-void

    .line 230
    :cond_7
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->FILL_KEY:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->SPOT_KEY:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->FILL_KEY:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterFill:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    .line 231
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModLoot;->SPOT_KEY:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModLoot;->meterSpot:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_46} :catch_47

    goto :goto_6

    .line 232
    :catch_47
    move-exception v0

    .line 233
    const-string v1, "ModLoot.saveMeters"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method static secretItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 6

    .prologue
    .line 376
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 377
    invoke-static {}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->values()[Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, v4, :cond_32

    aget-object v0, v3, v1

    .line 379
    :try_start_10
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModRep;->secretIndex(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v5

    if-ltz v5, :cond_27

    sget-object v5, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_SHIPS:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_27

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v5

    if-eqz v5, :cond_27

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_27} :catch_2b

    .line 377
    :cond_27
    :goto_27
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c

    .line 380
    :catch_2b
    move-exception v0

    .line 381
    const-string v5, "ModLoot.secretItem"

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_27

    .line 384
    :cond_32
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a

    const/4 v0, 0x0

    :goto_39
    return-object v0

    :cond_3a
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-double v4, v3

    mul-double/2addr v0, v4

    double-to-int v0, v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    goto :goto_39
.end method

.method static sectorMod()F
    .registers 3

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 115
    :try_start_2
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMap;->owner(Lfr/testudo/spacecorsair/game/levels/LevelId;)I

    move-result v1

    .line 116
    if-gez v1, :cond_14

    const v0, 0x3f99999a    # 1.2f

    .line 127
    :cond_13
    :goto_13
    return v0

    .line 117
    :cond_14
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v1, v2, v1

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 118
    const-string v2, "reaver"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const v0, 0x3fa66666    # 1.3f

    goto :goto_13

    .line 119
    :cond_26
    const-string v2, "kretari"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    const v0, 0x3fb33333    # 1.4f

    goto :goto_13

    .line 120
    :cond_32
    const-string v2, "varn"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    const/high16 v0, 0x3fa00000    # 1.25f

    goto :goto_13

    .line 121
    :cond_3d
    const-string v2, "helion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    const v0, 0x3f933333    # 1.15f

    goto :goto_13

    .line 122
    :cond_49
    const-string v2, "ironclad"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    const v0, 0x3f8ccccd    # 1.1f

    goto :goto_13

    .line 123
    :cond_55
    const-string v2, "warden"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5a} :catch_61

    move-result v1

    if-eqz v1, :cond_13

    const v0, 0x3f666666    # 0.9f

    goto :goto_13

    .line 125
    :catch_61
    move-exception v1

    .line 126
    const-string v2, "ModLoot.sectorMod"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method private static tierForPilot()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 31
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    move v0, v1

    move v2, v1

    .line 33
    :goto_b
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_LEVELS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1b

    .line 34
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_REQ:[I

    aget v1, v1, v0

    if-gt v1, v3, :cond_1c

    move v1, v0

    .line 33
    :goto_17
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_b

    .line 36
    :cond_1b
    return v2

    :cond_1c
    move v1, v2

    goto :goto_17
.end method

.method private static toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V
    .registers 8

    .prologue
    .line 50
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->of(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 51
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->soundManager:Lfr/testudo/spacecorsair/engine/SoundManager;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/SoundManager;->playLoot()V

    .line 52
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_36

    .line 53
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getLocalizedLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2, p3, p4}, Lfr/testudo/spacecorsair/mod/Mod;->floatText(Lfr/testudo/spacecorsair/business/Element;Ljava/lang/String;FFF)V

    .line 55
    :cond_36
    return-void
.end method

.method private static typeName(II)Ljava/lang/String;
    .registers 4

    .prologue
    .line 40
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSpecs;->FAMILY_NAMES:[Ljava/lang/String;

    aget-object v0, v0, p0

    .line 41
    if-nez p1, :cond_7

    :goto_6
    return-object v0

    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModSpecs;->TIER_LEVELS:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6
.end method
