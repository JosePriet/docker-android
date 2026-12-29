.class final Lfr/testudo/spacecorsair/mod/ModDoom;
.super Ljava/lang/Object;
.source "ModDoom.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModDoom$Shot;
    }
.end annotation


# static fields
.field static final FOE:I = 0x1

.field static final NONE:I = 0x0

.field static final SPARED:I = 0x2

.field static final SPARED_SHARE:F = 0.15f

.field static final STATION:I = 0x3

.field static final guest:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

.field private static level:Lfr/testudo/spacecorsair/game/levels/LevelId;

.field static final mine:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 79
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->mine:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->guest:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/util/Map;)V
    .registers 1

    .prologue
    .line 29
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDoom;->forgetRemoved(Ljava/util/Map;)V

    return-void
.end method

.method private static forgetRemoved(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 97
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 102
    :cond_6
    return-void

    .line 98
    :cond_7
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 99
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/Element;

    .line 100
    if-eqz v0, :cond_21

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-eqz v0, :cond_f

    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_f
.end method

.method static hostile(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 118
    iget-object v3, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->chasseTarget:Lfr/testudo/spacecorsair/business/Element;

    .line 119
    if-eqz v3, :cond_29

    iget-boolean v0, v3, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_10

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModLan;->isProxy(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_10
    move v0, v1

    .line 120
    :goto_11
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->cap(Ljava/lang/Object;)Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;

    move-result-object v4

    .line 121
    if-eqz v4, :cond_2b

    iget-boolean v5, v4, Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;->police:Z

    if-nez v5, :cond_27

    if-nez v0, :cond_27

    if-nez v3, :cond_28

    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {p0, v4}, Lfr/testudo/spacecorsair/mod/ModLive;->titanHostile(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;Lfr/testudo/spacecorsair/mod/ModCapitals$Cap;)Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_27
    move v2, v1

    .line 122
    :cond_28
    :goto_28
    return v2

    :cond_29
    move v0, v2

    .line 119
    goto :goto_11

    .line 122
    :cond_2b
    if-eqz v0, :cond_35

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;->curState:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    sget-object v3, Lfr/testudo/spacecorsair/business/world/civil/CivilState;->ESCAPE:Lfr/testudo/spacecorsair/business/world/civil/CivilState;

    if-eq v0, v3, :cond_35

    :goto_33
    move v2, v1

    goto :goto_28

    :cond_35
    move v1, v2

    goto :goto_33
.end method

.method static kind(Lfr/testudo/spacecorsair/business/Element;)I
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x2

    const/4 v2, 0x0

    .line 105
    if-eqz p0, :cond_13

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v3, :cond_13

    iget-boolean v3, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v3, :cond_13

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/Mod;->isDrone(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v3

    if-eqz v3, :cond_15

    :cond_13
    move v0, v2

    .line 112
    :cond_14
    :goto_14
    return v0

    .line 106
    :cond_15
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCcef;->isSweeper(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    .line 107
    instance-of v3, p0, Lfr/testudo/spacecorsair/business/ennemis/Ennemis;

    if-eqz v3, :cond_2b

    instance-of v2, p0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;

    if-eqz v2, :cond_29

    check-cast p0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/ennemis/TaupeShip;->isHiddenMode:Z

    if-nez v2, :cond_14

    :cond_29
    move v0, v1

    goto :goto_14

    .line 108
    :cond_2b
    instance-of v3, p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    if-eqz v3, :cond_3b

    check-cast p0, Lfr/testudo/spacecorsair/business/world/civil/CivilShip;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModDoom;->hostile(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)Z

    move-result v2

    if-eqz v2, :cond_39

    :goto_37
    move v0, v1

    goto :goto_14

    :cond_39
    move v1, v0

    goto :goto_37

    .line 109
    :cond_3b
    instance-of v1, p0, Lfr/testudo/spacecorsair/business/world/station/DestroyablePirateStation;

    if-eqz v1, :cond_4c

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    if-nez v1, :cond_4a

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    const/4 v3, 0x0

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_14

    :cond_4a
    move v0, v2

    goto :goto_14

    .line 111
    :cond_4c
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/world/station/Station;

    if-eqz v0, :cond_59

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModStationGuns;->playerWanted()Z

    move-result v0

    if-eqz v0, :cond_57

    const/4 v2, 0x3

    :cond_57
    move v0, v2

    goto :goto_14

    :cond_59
    move v0, v2

    .line 112
    goto :goto_14
.end method

.method static tick()V
    .registers 2

    .prologue
    .line 85
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    .line 86
    if-nez v0, :cond_2c

    const/4 v0, 0x0

    .line 87
    :goto_9
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModDoom;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    if-eq v0, v1, :cond_1d

    .line 88
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->level:Lfr/testudo/spacecorsair/game/levels/LevelId;

    .line 89
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->mine:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 90
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->guest:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 92
    :cond_1d
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->mine:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDoom;->forgetRemoved(Ljava/util/Map;)V

    .line 93
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModDoom;->guest:Lfr/testudo/spacecorsair/mod/ModDoom$Shot;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModDoom$Shot;->first:Ljava/util/Map;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDoom;->forgetRemoved(Ljava/util/Map;)V

    .line 94
    return-void

    .line 86
    :cond_2c
    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    goto :goto_9
.end method
