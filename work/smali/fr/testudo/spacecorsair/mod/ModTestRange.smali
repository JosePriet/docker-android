.class final Lfr/testudo/spacecorsair/mod/ModTestRange;
.super Ljava/lang/Object;
.source "ModTestRange.java"


# static fields
.field static final CLASSES:[Ljava/lang/String;

.field private static final anchor:Lfr/testudo/spacecorsair/engine/Vector2;

.field private static current:Lfr/testudo/spacecorsair/business/Element;

.field private static held:Lfr/testudo/spacecorsair/game/levels/LevelId;

.field private static passiveOn:Z

.field private static policeOn:Z

.field private static spin:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 30
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "frigate"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "destroyer"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "cruiser"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "battlecruiser"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "battleship"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "capital"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "titan"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    .line 34
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blank(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 169
    const/4 v0, 0x0

    move v2, v0

    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2a

    .line 170
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 171
    instance-of v0, v1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    if-eqz v0, :cond_19

    move-object v0, v1

    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    if-eq v0, v3, :cond_1d

    .line 169
    :cond_19
    :goto_19
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    :cond_1d
    move-object v0, v1

    .line 172
    check-cast v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    const/4 v3, 0x0

    iput v3, v0, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->damage:F

    .line 173
    check-cast v1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->lifeTimeInMilli:J

    goto :goto_19

    .line 175
    :cond_2a
    return-void
.end method

.method private static classOf(Lfr/testudo/spacecorsair/mod/ModFleet$Type;)I
    .registers 3

    .prologue
    .line 119
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Type;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModFleet;->classOf(Ljava/lang/String;)I

    move-result v0

    .line 120
    if-ltz v0, :cond_9

    .line 122
    :goto_8
    return v0

    .line 121
    :cond_9
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModFleet$Type;->size:I

    int-to-float v0, v0

    .line 122
    const/high16 v1, 0x42c80000    # 100.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_14

    const/4 v0, 0x0

    goto :goto_8

    :cond_14
    const/high16 v1, 0x43480000    # 200.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1c

    const/4 v0, 0x1

    goto :goto_8

    :cond_1c
    const/high16 v1, 0x43a00000    # 320.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_24

    const/4 v0, 0x2

    goto :goto_8

    .line 123
    :cond_24
    const/high16 v1, 0x43d20000    # 420.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_2c

    const/4 v0, 0x3

    goto :goto_8

    :cond_2c
    const/high16 v1, 0x44160000    # 600.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_34

    const/4 v0, 0x4

    goto :goto_8

    :cond_34
    const/4 v0, 0x5

    goto :goto_8
.end method

.method static cls(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 39
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 40
    :goto_10
    return v0

    .line 39
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 40
    :cond_14
    const/4 v0, -0x1

    goto :goto_10
.end method

.method private static holdPolice()V
    .registers 1

    .prologue
    .line 193
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPolice;->here:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-nez v0, :cond_5

    .line 196
    :goto_4
    return-void

    .line 194
    :cond_5
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPolice;->here:Lfr/testudo/spacecorsair/game/levels/LevelId;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->held:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 195
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPolice;->here:Lfr/testudo/spacecorsair/game/levels/LevelId;

    goto :goto_4
.end method

.method static release()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 179
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    .line 180
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->policeOn:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->passiveOn:Z

    .line 181
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->held:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-nez v0, :cond_d

    .line 185
    :goto_c
    return-void

    .line 182
    :cond_d
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 183
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPolice;->here:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-nez v1, :cond_23

    if-eqz v0, :cond_23

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->held:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-ne v0, v1, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->held:Lfr/testudo/spacecorsair/game/levels/LevelId;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPolice;->here:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 184
    :cond_23
    sput-object v2, Lfr/testudo/spacecorsair/mod/ModTestRange;->held:Lfr/testudo/spacecorsair/game/levels/LevelId;

    goto :goto_c
.end method

.method private static shield(Lfr/testudo/spacecorsair/business/Element;)[F
    .registers 5

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 71
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModV34;->bigShield:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;

    .line 72
    if-eqz v0, :cond_14

    new-array v1, v3, [F

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModV34$Sh;->cap:F

    aput v0, v1, v2

    move-object v0, v1

    .line 77
    :goto_13
    return-object v0

    .line 73
    :cond_14
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    if-eqz v0, :cond_25

    .line 74
    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    iget-object v1, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    .line 75
    if-eqz v1, :cond_25

    new-array v0, v3, [F

    iget v1, v1, Lfr/testudo/spacecorsair/business/player/Shield;->capacity:F

    aput v1, v0, v2

    goto :goto_13

    .line 77
    :cond_25
    new-array v0, v3, [F

    const/4 v1, 0x0

    aput v1, v0, v2

    goto :goto_13
.end method

.method private static ship(IIILfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/business/Element;
    .registers 10

    .prologue
    .line 83
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v0, v0, p1

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 85
    const-string v0, "reaver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "kretari"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    :cond_16
    const-string v0, "kretari"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0, p0, p2}, Lfr/testudo/spacecorsair/mod/ModTestRange;->traffic(ZII)Lfr/testudo/spacecorsair/mod/ModFleet$Type;

    move-result-object v0

    .line 86
    :goto_20
    if-eqz v0, :cond_51

    invoke-static {v0, p2}, Lfr/testudo/spacecorsair/mod/ModFleet;->build(Lfr/testudo/spacecorsair/mod/ModFleet$Type;I)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v0

    .line 92
    :goto_26
    if-nez v0, :cond_7d

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "art not loaded for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    aget-object v2, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_4f
    const/4 v0, 0x0

    goto :goto_20

    .line 89
    :cond_51
    invoke-static {p1, p0}, Lfr/testudo/spacecorsair/mod/ModPoliceData;->sourceClass(II)I

    move-result v0

    if-eq v0, p0, :cond_78

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " has no "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    aget-object v2, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    :cond_78
    invoke-static {p1, p0, p2}, Lfr/testudo/spacecorsair/mod/ModPolice;->build(III)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    move-result-object v0

    goto :goto_26

    .line 93
    :cond_7d
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->enemyClass(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;)I

    move-result v2

    .line 94
    if-eq v2, p0, :cond_ae

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " built as class "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_ae
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 96
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->updateSapCoords()V

    .line 97
    if-eqz p4, :cond_bf

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->setIaDisabled()V

    .line 102
    :goto_bb
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->addToCurrentLevel()V

    .line 103
    return-object v0

    .line 99
    :cond_bf
    const v1, 0x460ca000    # 9000.0f

    iput v1, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->desengagementDistance:F

    .line 100
    invoke-virtual {v0, p5}, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V

    goto :goto_bb
.end method

.method static spawn(IIILfr/testudo/spacecorsair/engine/Vector2;Z)Lfr/testudo/spacecorsair/business/Element;
    .registers 11

    .prologue
    .line 48
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "test profile only"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_c
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    if-nez v0, :cond_14

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_1c

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not in co-op"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_1c
    if-ltz p0, :cond_23

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    array-length v0, v0

    if-lt p0, v0, :cond_3c

    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "class "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_3c
    if-ltz p1, :cond_43

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v0, v0

    if-lt p1, v0, :cond_5c

    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "faction "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_5c
    if-nez p3, :cond_66

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "no position"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 53
    :cond_66
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v5, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 54
    if-eqz v5, :cond_7c

    iget-boolean v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_7c

    iget-boolean v0, v5, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_7c

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-eqz v0, :cond_84

    :cond_7c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not in space"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 55
    :cond_84
    const/4 v0, 0x1

    const/16 v1, 0x28

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 56
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestRange;->release()V

    .line 57
    const/4 v0, 0x6

    if-ne p0, v0, :cond_131

    invoke-static {p1, v2, p3, p4}, Lfr/testudo/spacecorsair/mod/ModTestRange;->titan(IILfr/testudo/spacecorsair/engine/Vector2;Z)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 58
    :goto_99
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    .line 59
    sput-boolean p4, Lfr/testudo/spacecorsair/mod/ModTestRange;->passiveOn:Z

    .line 60
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v1, p3}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 61
    iget v1, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->spin:F

    .line 62
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->isPolice(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->policeOn:Z

    .line 63
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->policeOn:Z

    if-eqz v1, :cond_b3

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestRange;->holdPolice()V

    .line 64
    :cond_b3
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestRange;->shield(Lfr/testudo/spacecorsair/business/Element;)[F

    move-result-object v1

    .line 65
    const-string v3, "ModTestKit"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "target "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v5, v5, p1

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestRange;->CLASSES:[Ljava/lang/String;

    aget-object v5, v5, p0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lfr/testudo/spacecorsair/business/Element;->specificName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\" L"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " hull="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    .line 66
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " shield="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x0

    aget v1, v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " police="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestRange;->policeOn:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " passive="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return-object v0

    :cond_131
    move v0, p0

    move v1, p1

    move-object v3, p3

    move v4, p4

    .line 57
    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModTestRange;->ship(IIILfr/testudo/spacecorsair/engine/Vector2;ZLfr/testudo/spacecorsair/business/player/PlayerShip;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    goto/16 :goto_99
.end method

.method static tick(Lfr/testudo/spacecorsair/business/Element;J)V
    .registers 8

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 145
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    if-nez v0, :cond_7

    .line 166
    :cond_6
    :goto_6
    return-void

    .line 146
    :cond_7
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v0, :cond_1d

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_21

    :cond_1d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestRange;->release()V

    goto :goto_6

    .line 147
    :cond_21
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->playerShip:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 148
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->policeOn:Z

    if-eqz v0, :cond_45

    .line 149
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestRange;->holdPolice()V

    .line 150
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPolice;->policeState(Lfr/testudo/spacecorsair/business/Element;)[J

    move-result-object v2

    .line 151
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->passiveOn:Z

    if-nez v0, :cond_45

    if-eqz v2, :cond_45

    if-eqz v1, :cond_45

    iget-boolean v0, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_45

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    invoke-static {v1, v0, v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModPolice;->missiles(Lfr/testudo/spacecorsair/business/player/PlayerShip;Lfr/testudo/spacecorsair/business/ennemis/Ennemis;[JJ)V

    .line 153
    :cond_45
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->passiveOn:Z

    if-eqz v0, :cond_6

    .line 154
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->anchor:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/engine/Vector2;->setSameAs(Lfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 155
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/Element;->speed:Lfr/testudo/spacecorsair/engine/Vector2;

    invoke-virtual {v0, v3, v3}, Lfr/testudo/spacecorsair/engine/Vector2;->set(FF)Lfr/testudo/spacecorsair/engine/Vector2;

    .line 156
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestRange;->spin:F

    iput v1, v0, Lfr/testudo/spacecorsair/business/Element;->spin:F

    .line 157
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    iput v3, v0, Lfr/testudo/spacecorsair/business/Element;->spinSpeed:F

    .line 158
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/Element;->updateSapCoords()V

    .line 159
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v0, :cond_87

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    iput-object v4, v0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;->attackTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 162
    :cond_74
    :goto_74
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 163
    if-eqz v0, :cond_6

    .line 164
    iget-object v1, v0, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModTestRange;->blank(Ljava/util/List;)V

    .line 165
    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->elements:Ljava/util/List;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestRange;->blank(Ljava/util/List;)V

    goto :goto_6

    .line 160
    :cond_87
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_74

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestRange;->current:Lfr/testudo/spacecorsair/business/Element;

    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iput-object v4, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    goto :goto_74
.end method

.method private static titan(IILfr/testudo/spacecorsair/engine/Vector2;Z)Lfr/testudo/spacecorsair/business/Element;
    .registers 8

    .prologue
    .line 127
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v0, v0, p0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    .line 129
    if-eqz p3, :cond_28

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModRep;->rank(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_28

    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "passive titan needs neutral standing with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 130
    :cond_28
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModCapitals;->spawnBoss(IILfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    move-result-object v0

    .line 131
    if-nez v0, :cond_36

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "titan spawn failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 132
    :cond_36
    if-eqz p3, :cond_47

    .line 133
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->setIaDisabled()V

    .line 134
    const/4 v1, 0x0

    iput-object v1, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 135
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v1

    .line 136
    if-eqz v1, :cond_47

    const/4 v2, 0x0

    iput-boolean v2, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->boss:Z

    .line 138
    :cond_47
    return-object v0
.end method

.method private static traffic(ZII)Lfr/testudo/spacecorsair/mod/ModFleet$Type;
    .registers 10

    .prologue
    const/4 v4, 0x0

    .line 108
    .line 109
    sget-object v5, Lfr/testudo/spacecorsair/mod/ModFleet;->TYPES:[Lfr/testudo/spacecorsair/mod/ModFleet$Type;

    array-length v6, v5

    const/4 v1, 0x0

    move v3, v1

    move-object v0, v4

    move-object v2, v4

    :goto_8
    if-ge v3, v6, :cond_27

    aget-object v1, v5, v3

    .line 110
    iget-boolean v4, v1, Lfr/testudo/spacecorsair/mod/ModFleet$Type;->kretari:Z

    if-ne v4, p0, :cond_16

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModTestRange;->classOf(Lfr/testudo/spacecorsair/mod/ModFleet$Type;)I

    move-result v4

    if-eq v4, p1, :cond_1a

    .line 109
    :cond_16
    :goto_16
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_8

    .line 111
    :cond_1a
    if-nez v2, :cond_1d

    move-object v2, v1

    .line 112
    :cond_1d
    iget v4, v1, Lfr/testudo/spacecorsair/mod/ModFleet$Type;->minLevel:I

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModV34;->lvl(I)I

    move-result v4

    if-gt v4, p2, :cond_16

    move-object v0, v1

    goto :goto_16

    .line 114
    :cond_27
    if-eqz v0, :cond_2a

    :goto_29
    return-object v0

    :cond_2a
    move-object v0, v2

    goto :goto_29
.end method
