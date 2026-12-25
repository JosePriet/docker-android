.class public Lfr/testudo/spacecorsair/mod/ModStockSpawn;
.super Ljava/lang/Object;
.source "ModStockSpawn.java"


# static fields
.field static volatile band:Lfr/testudo/spacecorsair/game/levels/LevelId;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static L(I)I
    .registers 5

    .prologue
    .line 38
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModV34;->lvl(I)I

    move-result v0

    .line 39
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->band:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 40
    if-eqz v1, :cond_12

    iget v2, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    iget v3, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMin:I

    if-lt v2, v3, :cond_12

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v2, :cond_13

    .line 41
    :cond_12
    :goto_12
    return v0

    :cond_13
    iget v2, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMin:I

    iget v1, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelMax:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_12
.end method

.method static building(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 32
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModQol;->levelByName(Ljava/lang/String;)Lfr/testudo/spacecorsair/game/levels/LevelId;

    move-result-object v0

    .line 33
    if-eqz v0, :cond_12

    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->GALACTIC_ARENA:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-eq v0, v1, :cond_12

    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->FFA_THE_PLAYER_PAY:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-eq v0, v1, :cond_12

    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->TUTORIAL:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-ne v0, v1, :cond_13

    :cond_12
    const/4 v0, 0x0

    :cond_13
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->band:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 34
    return-void
.end method

.method public static mission(Lfr/testudo/spacecorsair/business/mission/Mission;)V
    .registers 6

    .prologue
    .line 46
    if-nez p0, :cond_3

    .line 52
    :cond_2
    :goto_2
    return-void

    .line 48
    :cond_3
    :try_start_3
    iget v0, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->level:I

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV34;->lvl(I)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->level:I

    .line 49
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->reward:Lfr/testudo/spacecorsair/business/mission/MissionReward;

    if-eqz v0, :cond_2

    .line 50
    iget-object v0, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->reward:Lfr/testudo/spacecorsair/business/mission/MissionReward;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->missionId:Ljava/lang/String;

    iget v2, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->level:I

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->repeatable:Z

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/mission/Mission;->reward:Lfr/testudo/spacecorsair/business/mission/MissionReward;

    iget v4, v4, Lfr/testudo/spacecorsair/business/mission/MissionReward;->xpReward:I

    invoke-static {v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->storyXp(Ljava/lang/String;IZI)I

    move-result v1

    iput v1, v0, Lfr/testudo/spacecorsair/business/mission/MissionReward;->xpReward:I
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_21} :catch_22

    goto :goto_2

    .line 51
    :catch_22
    move-exception v0

    goto :goto_2
.end method

.method public static newAlbatros(I)Lfr/testudo/spacecorsair/business/ennemis/Albatros;
    .registers 2

    .prologue
    .line 74
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newAlbatros(I)Lfr/testudo/spacecorsair/business/ennemis/Albatros;

    move-result-object v0

    return-object v0
.end method

.method public static newAlbatros(II)Lfr/testudo/spacecorsair/business/ennemis/Albatros;
    .registers 4

    .prologue
    .line 75
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newAlbatros(II)Lfr/testudo/spacecorsair/business/ennemis/Albatros;

    move-result-object v0

    return-object v0
.end method

.method public static newAlienBlatte(II)Lfr/testudo/spacecorsair/business/ennemis/AlienBlatte;
    .registers 4

    .prologue
    .line 76
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newAlienBlatte(II)Lfr/testudo/spacecorsair/business/ennemis/AlienBlatte;

    move-result-object v0

    return-object v0
.end method

.method public static newAlienTourelle(I)Lfr/testudo/spacecorsair/business/ennemis/AlienTourelle;
    .registers 2

    .prologue
    .line 77
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newAlienTourelle(I)Lfr/testudo/spacecorsair/business/ennemis/AlienTourelle;

    move-result-object v0

    return-object v0
.end method

.method public static newBasicEnnemisShip(I)Lfr/testudo/spacecorsair/business/ennemis/BasicEnnemyShip;
    .registers 2

    .prologue
    .line 78
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newBasicEnnemisShip(I)Lfr/testudo/spacecorsair/business/ennemis/BasicEnnemyShip;

    move-result-object v0

    return-object v0
.end method

.method public static newBasicEnnemisShip(II)Lfr/testudo/spacecorsair/business/ennemis/BasicEnnemyShip;
    .registers 4

    .prologue
    .line 79
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newBasicEnnemisShip(II)Lfr/testudo/spacecorsair/business/ennemis/BasicEnnemyShip;

    move-result-object v0

    return-object v0
.end method

.method public static newDefensor(I)Lfr/testudo/spacecorsair/business/ennemis/DefensorShip;
    .registers 2

    .prologue
    .line 80
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newDefensor(I)Lfr/testudo/spacecorsair/business/ennemis/DefensorShip;

    move-result-object v0

    return-object v0
.end method

.method public static newDefensor(II)Lfr/testudo/spacecorsair/business/ennemis/DefensorShip;
    .registers 4

    .prologue
    .line 81
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newDefensor(II)Lfr/testudo/spacecorsair/business/ennemis/DefensorShip;

    move-result-object v0

    return-object v0
.end method

.method public static newEnnemis(Lfr/testudo/spacecorsair/business/ennemis/EnnemisType;II)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;
    .registers 5

    .prologue
    .line 82
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {p0, v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newEnnemis(Lfr/testudo/spacecorsair/business/ennemis/EnnemisType;II)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v0

    return-object v0
.end method

.method public static newFixedTourelle(I)Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;
    .registers 2

    .prologue
    .line 83
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newFixedTourelle(I)Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;

    move-result-object v0

    return-object v0
.end method

.method public static newFixedTourelle(II)Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;
    .registers 4

    .prologue
    .line 84
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newFixedTourelle(II)Lfr/testudo/spacecorsair/business/ennemis/FixedTourelle;

    move-result-object v0

    return-object v0
.end method

.method public static newFrelon(I)Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;
    .registers 2

    .prologue
    .line 85
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newFrelon(I)Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    move-result-object v0

    return-object v0
.end method

.method public static newFrelon(II)Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;
    .registers 4

    .prologue
    .line 86
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newFrelon(II)Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    move-result-object v0

    return-object v0
.end method

.method public static newRocketTourelle(II)Lfr/testudo/spacecorsair/business/ennemis/RocketTourelle;
    .registers 4

    .prologue
    .line 87
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newRocketTourelle(II)Lfr/testudo/spacecorsair/business/ennemis/RocketTourelle;

    move-result-object v0

    return-object v0
.end method

.method public static newTaupe(II)Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;
    .registers 4

    .prologue
    .line 88
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newTaupe(II)Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;

    move-result-object v0

    return-object v0
.end method

.method public static newUfo(II)Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;
    .registers 4

    .prologue
    .line 89
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v0

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->L(I)I

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/business/ennemis/EnnemisFactory;->newUfo(II)Lfr/testudo/spacecorsair/business/ennemis/UfoAlienShip;

    move-result-object v0

    return-object v0
.end method

.method static storyXp(Ljava/lang/String;IZI)I
    .registers 8

    .prologue
    const/4 v1, 0x1

    .line 58
    if-nez p2, :cond_d

    if-lez p3, :cond_d

    if-eqz p0, :cond_d

    if-lt p1, v1, :cond_d

    const/16 v0, 0x28

    if-le p1, v0, :cond_e

    .line 70
    :cond_d
    :goto_d
    return p3

    .line 59
    :cond_e
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_7a

    :cond_16
    :goto_16
    packed-switch v0, :pswitch_data_9c

    goto :goto_d

    .line 68
    :pswitch_1a
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV34;->XP_V57:[J

    aget-wide v0, v0, p1

    const-wide/16 v2, 0x9

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x4

    div-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    goto :goto_d

    .line 59
    :sswitch_2a
    const-string v1, "VENTOHIGH_RESCUE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x0

    goto :goto_16

    :sswitch_34
    const-string v2, "VENTOHIGH_GOTO_SPARTAN"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    move v0, v1

    goto :goto_16

    :sswitch_3e
    const-string v1, "SPARTAN_DISCOVER_ARENA"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x2

    goto :goto_16

    :sswitch_48
    const-string v1, "SPARTAN_DELIVERY_TRANSFORMER"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x3

    goto :goto_16

    :sswitch_52
    const-string v1, "SPARTAN_DESTROY_GUARDIAN"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x4

    goto :goto_16

    :sswitch_5c
    const-string v1, "SPARTAN_DESTROY_WAVE_FRELON"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x5

    goto :goto_16

    :sswitch_66
    const-string v1, "SPARTAN_BOUNTY_ALIVE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x6

    goto :goto_16

    :sswitch_70
    const-string v1, "SPARTAN_DESTROY_SENTRIES"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x7

    goto :goto_16

    :sswitch_data_7a
    .sparse-switch
        -0x7ce134e6 -> :sswitch_34
        -0x7b94d3aa -> :sswitch_2a
        -0x72a7aca3 -> :sswitch_3e
        -0x6711fb32 -> :sswitch_70
        -0x61b2489b -> :sswitch_66
        -0xd8dee5e -> :sswitch_52
        0x542471e7 -> :sswitch_5c
        0x76d4247a -> :sswitch_48
    .end sparse-switch

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
    .end packed-switch
.end method
