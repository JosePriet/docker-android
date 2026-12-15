.class public Lfr/testudo/spacecorsair/mod/ModLoot;
.super Ljava/lang/Object;
.source "ModLoot.java"


# static fields
.field private static final ALIEN:[I

.field private static final CLASS_CHANCE:[F

.field private static final CLASS_Q:[F

.field private static final FACTION_FAMILIES:[[I

.field private static final SPARTAN:[I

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


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x4

    const/4 v3, 0x2

    .line 26
    new-array v0, v4, [I

    fill-array-data v0, :array_58

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    .line 27
    new-array v0, v3, [I

    fill-array-data v0, :array_64

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    .line 135
    const/4 v0, 0x7

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_6c

    aput-object v1, v0, v5

    const/4 v1, 0x1

    new-array v2, v3, [I

    fill-array-data v2, :array_74

    aput-object v2, v0, v1

    new-array v1, v5, [I

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [I

    fill-array-data v2, :array_7c

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_84

    aput-object v1, v0, v4

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_8c

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_94

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->FACTION_FAMILIES:[[I

    .line 162
    new-array v0, v4, [F

    fill-array-data v0, :array_9c

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_Q:[F

    .line 163
    new-array v0, v4, [F

    fill-array-data v0, :array_a8

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->CLASS_CHANCE:[F

    return-void

    .line 26
    nop

    :array_58
    .array-data 4
        0x0
        0x1
        0x2
        0x5
    .end array-data

    .line 27
    :array_64
    .array-data 4
        0x3
        0x4
    .end array-data

    .line 135
    :array_6c
    .array-data 4
        0x0
        0x3
    .end array-data

    :array_74
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_7c
    .array-data 4
        0x4
        0x0
    .end array-data

    :array_84
    .array-data 4
        0x2
        0x1
    .end array-data

    :array_8c
    .array-data 4
        0x3
        0x4
    .end array-data

    :array_94
    .array-data 4
        0x5
        0x0
    .end array-data

    .line 162
    :array_9c
    .array-data 4
        0x0
        0x40400000    # 3.0f
        0x40e00000    # 7.0f
        0x41400000    # 12.0f
    .end array-data

    .line 163
    :array_a8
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

    .line 276
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV35;->bossCores(I)V

    .line 278
    :try_start_4
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    .line 279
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

    .line 280
    const/4 v0, 0x1

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 281
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->sectorMod()F

    move-result v0

    float-to-double v4, v0

    div-double/2addr v2, v4

    .line 282
    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    cmpg-double v0, v2, v4

    if-gez v0, :cond_65

    .line 283
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->secretItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 284
    if-nez v0, :cond_4f

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    add-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 285
    :cond_4f
    if-eqz v0, :cond_61

    const-string v1, "SECRET LOOT: "

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-static {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLoot;->toHold(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Ljava/lang/String;FFF)V

    .line 294
    :cond_61
    :goto_61
    return-void

    .line 279
    :cond_62
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    goto :goto_c

    .line 286
    :cond_65
    const-wide v4, 0x3fd6666666666666L    # 0.35

    cmpg-double v0, v2, v4

    if-gez v0, :cond_61

    .line 287
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 288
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

    .line 290
    :catch_8a
    move-exception v0

    .line 291
    const-string v1, "ModLoot.bossBonus"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_61
.end method

.method private static clamp(FFF)F
    .registers 4

    .prologue
    .line 184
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

    .line 198
    if-eqz p0, :cond_10

    :try_start_4
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModBoss;->isBoss(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 234
    :cond_10
    :goto_10
    return-void

    .line 201
    :cond_11
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    .line 202
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienBlatte;

    if-eqz v0, :cond_d0

    .line 203
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_c9

    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    :goto_1d
    move-wide v6, v0

    .line 210
    :goto_1e
    cmpl-double v0, v6, v2

    if-lez v0, :cond_35

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    cmpg-double v0, v0, v6

    if-gez v0, :cond_35

    .line 211
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v0

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 214
    :cond_35
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModWreck;->sizeClass(Lfr/testudo/spacecorsair/business/Element;)I

    move-result v1

    .line 215
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_fe

    const/high16 v0, 0x3f800000    # 1.0f

    .line 216
    :goto_3f
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    float-to-double v4, v0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_97

    .line 217
    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLoot;->roll(IIZI)Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v1

    .line 218
    const/4 v0, 0x0

    .line 219
    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v2

    sget-object v3, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/loot/LootRarety;->getRaretySort()I

    move-result v3

    if-lt v2, v3, :cond_6f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x3fd3333333333333L    # 0.3

    cmpg-double v2, v2, v4

    if-gez v2, :cond_6f

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->factionItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 220
    :cond_6f
    if-nez v0, :cond_7c

    iget v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->level:I

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 221
    :cond_7c
    if-nez v0, :cond_84

    const/16 v0, 0x3e7

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 222
    :cond_84
    if-nez v0, :cond_94

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v1, :cond_94

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->ALIEN:[I

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->family([II)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 223
    :cond_94
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 225
    :cond_97
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_11c

    const-wide v0, 0x3fa999999999999aL    # 0.05

    :goto_a4
    cmpg-double v0, v2, v0

    if-gez v0, :cond_10

    .line 227
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 228
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLoot;->tierForPilot()I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModWeapons;->typeName(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_bf} :catch_c1

    goto/16 :goto_10

    .line 230
    :catch_c1
    move-exception v0

    .line 231
    const-string v1, "ModLoot.drops"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_10

    .line 203
    :cond_c9
    const-wide v0, 0x3fb47ae147ae147bL    # 0.08

    goto/16 :goto_1d

    .line 204
    :cond_d0
    :try_start_d0
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;

    if-nez v0, :cond_d8

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/AlienRat;

    if-eqz v0, :cond_e6

    .line 205
    :cond_d8
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_e4

    const-wide v0, 0x3fa47ae147ae147bL    # 0.04

    :goto_e1
    move-wide v6, v0

    goto/16 :goto_1e

    :cond_e4
    move-wide v0, v2

    goto :goto_e1

    .line 206
    :cond_e6
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Albatros;

    if-eqz v0, :cond_122

    .line 207
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->elite:Z

    if-eqz v0, :cond_f8

    const-wide v6, 0x3fc999999999999aL    # 0.2

    .line 208
    :goto_f3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModLoot;->SPARTAN:[I

    move-object v4, v0

    goto/16 :goto_1e

    .line 207
    :cond_f8
    const-wide v6, 0x3faeb851eb851eb8L    # 0.06

    goto :goto_f3

    .line 215
    :cond_fe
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
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_119} :catch_c1

    move-result v0

    goto/16 :goto_3f

    .line 225
    :cond_11c
    const-wide v0, 0x3f889374bc6a7efaL    # 0.012

    goto :goto_a4

    :cond_122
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

    .line 239
    :try_start_5
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    if-eqz v4, :cond_17

    .line 240
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    const/4 v5, 0x0

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_11

    .line 259
    :cond_10
    :goto_10
    return-void

    .line 241
    :cond_11
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->group:[Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    aput-boolean v6, v4, v5

    .line 243
    :cond_17
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v4, :cond_20

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModSector;->looted(Ljava/lang/String;)V

    .line 244
    :cond_20
    const/4 v5, 0x1

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    if-lez v4, :cond_c5

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcLevel:I

    :goto_27
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 245
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    if-eqz v4, :cond_cf

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->lootKey:Ljava/lang/String;

    const-string v6, "field:"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_cf

    move v4, v0

    .line 246
    :goto_3a
    if-eqz v4, :cond_40

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModEvents;->fieldStripped:Z

    if-nez v6, :cond_10

    .line 247
    :cond_40
    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcBoss:Z

    if-nez v6, :cond_46

    if-eqz v4, :cond_d2

    .line 248
    :cond_46
    :goto_46
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    float-to-double v8, v3

    cmpl-double v3, v6, v8

    if-gez v3, :cond_10

    .line 249
    iget-boolean v3, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->derelict:Z

    if-eqz v3, :cond_fa

    move v3, v0

    :goto_54
    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcBoss:Z

    if-eqz v6, :cond_fd

    :goto_58
    add-int/2addr v1, v3

    .line 250
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->husk:Z

    if-eqz v2, :cond_100

    :goto_5d
    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcElite:Z

    invoke-static {v5, v0, v2, v1}, Lfr/testudo/spacecorsair/mod/ModLoot;->roll(IIZI)Lfr/testudo/spacecorsair/business/loot/LootRarety;

    move-result-object v2

    .line 251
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

    .line 252
    :goto_81
    if-eqz v0, :cond_113

    :goto_83
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 253
    if-eqz v4, :cond_93

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEvents;->salvageDouble:Z

    if-eqz v0, :cond_93

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModLoot;->pick(Lfr/testudo/spacecorsair/business/loot/LootRarety;I)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drop(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 254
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

    .line 255
    :catch_bd
    move-exception v0

    .line 256
    const-string v1, "ModLoot.fromWreck"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_10

    .line 244
    :cond_c5
    :try_start_c5
    sget-object v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v4, v4, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v4, v4, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget v4, v4, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    goto/16 :goto_27

    :cond_cf
    move v4, v2

    .line 245
    goto/16 :goto_3a

    .line 247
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

    .line 249
    goto/16 :goto_54

    :cond_fd
    move v1, v2

    goto/16 :goto_58

    .line 250
    :cond_100
    const/4 v0, 0x2

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModWreck;->srcClass:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto/16 :goto_5d

    .line 251
    :cond_109
    const-wide v0, 0x3fd3333333333333L    # 0.3

    goto/16 :goto_79

    :cond_110
    const/4 v0, 0x0

    goto/16 :goto_81

    .line 252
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

.method public static onEnemyKilled(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V
    .registers 2

    .prologue
    .line 189
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->isDrone(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 193
    :goto_6
    return-void

    .line 190
    :cond_7
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModRep;->enemyKilled(Lfr/testudo/spacecorsair/business/Element;)V

    .line 191
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->killed(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    .line 192
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLoot;->drops(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)V

    goto :goto_6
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
    const/4 v0, 0x0

    .line 167
    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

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
    if-nez v4, :cond_9d

    if-nez p2, :cond_9d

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
    mul-float/2addr v2, v3

    mul-float/2addr v1, v3

    mul-float/2addr v0, v3

    .line 176
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    .line 177
    float-to-double v6, v0

    cmpg-double v3, v4, v6

    if-gez v3, :cond_77

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->LEGENDARY:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    .line 180
    :goto_76
    return-object v0

    .line 178
    :cond_77
    add-float v3, v0, v1

    float-to-double v6, v3

    cmpg-double v3, v4, v6

    if-gez v3, :cond_81

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->EXCEPTIONAL:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_76

    .line 179
    :cond_81
    add-float/2addr v0, v1

    add-float/2addr v0, v2

    float-to-double v0, v0

    cmpg-double v0, v4, v0

    if-ltz v0, :cond_8a

    if-eqz p2, :cond_8d

    :cond_8a
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->RARE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_76

    .line 180
    :cond_8d
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_9a

    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->FINE:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_76

    :cond_9a
    sget-object v0, Lfr/testudo/spacecorsair/business/loot/LootRarety;->BASIC:Lfr/testudo/spacecorsair/business/loot/LootRarety;

    goto :goto_76

    :cond_9d
    move v0, v3

    goto :goto_4d
.end method

.method static secretItem()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 6

    .prologue
    .line 263
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 264
    invoke-static {}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->values()[Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, v4, :cond_32

    aget-object v0, v3, v1

    .line 266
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

    .line 264
    :cond_27
    :goto_27
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c

    .line 267
    :catch_2b
    move-exception v0

    .line 268
    const-string v5, "ModLoot.secretItem"

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_27

    .line 271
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
