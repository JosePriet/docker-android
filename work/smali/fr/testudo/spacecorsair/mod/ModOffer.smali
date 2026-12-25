.class final Lfr/testudo/spacecorsair/mod/ModOffer;
.super Ljava/lang/Object;
.source "ModOffer.java"


# instance fields
.field final bag:Lfr/testudo/spacecorsair/business/player/Inventory;

.field final charge:I

.field final period:J

.field final qty:I

.field final shop:Lfr/testudo/spacecorsair/business/world/station/Station;

.field final type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

.field final unit:I

.field private used:Z

.field final weekly:Z


# direct methods
.method private constructor <init>(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ZJ)V
    .registers 8

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->shop:Lfr/testudo/spacecorsair/business/world/station/Station;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-wide p4, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->period:J

    iput-boolean p3, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    .line 29
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 30
    invoke-virtual {p2}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getObjectPrice()Lfr/testudo/spacecorsair/business/economy/Price;

    move-result-object v0

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/economy/Price;->getBuyPrice()I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    .line 31
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    invoke-static {v0, p3}, Lfr/testudo/spacecorsair/mod/ModMarket;->quantity(IZ)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->qty:I

    .line 32
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    invoke-static {v0, p3}, Lfr/testudo/spacecorsair/mod/ModMarket;->due(IZ)I

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->charge:I

    .line 33
    return-void
.end method

.method static synthetic access$000(Lfr/testudo/spacecorsair/mod/ModOffer;Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModOffer;->buy(Landroid/app/Activity;)V

    return-void
.end method

.method private buy(Landroid/app/Activity;)V
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v6, 0x0

    .line 159
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->used:Z

    if-eqz v0, :cond_7

    .line 182
    :goto_6
    return-void

    .line 160
    :cond_7
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->used:Z

    .line 161
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModOffer;->visible(Landroid/app/Activity;)Lfr/testudo/spacecorsair/mod/ModOffer;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_3b

    iget-wide v2, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->period:J

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->period:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_3b

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->shop:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->shop:Lfr/testudo/spacecorsair/business/world/station/Station;

    if-ne v1, v2, :cond_3b

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    if-ne v1, v2, :cond_3b

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    if-ne v1, v2, :cond_3b

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-ne v1, v2, :cond_3b

    iget v1, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    if-ne v1, v2, :cond_3b

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModOffer;->charge:I

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->charge:I

    if-eq v0, v1, :cond_3f

    .line 163
    :cond_3b
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModOffer;->expired(Landroid/app/Activity;)V

    goto :goto_6

    .line 164
    :cond_3f
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->qty:I

    invoke-direct {v1, v0, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    .line 165
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->shop:Lfr/testudo/spacecorsair/business/world/station/Station;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->charge:I

    iget-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    invoke-static {v0, v2, v1, v3, v4}, Lfr/testudo/spacecorsair/mod/ModOffer;->settle(Lfr/testudo/spacecorsair/business/player/Inventory;Lfr/testudo/spacecorsair/business/player/Inventory;Lfr/testudo/spacecorsair/business/loot/SpaceObject;IZ)Z

    move-result v0

    if-nez v0, :cond_68

    .line 166
    const-string v0, "Check your balance and cargo space."

    const-string v1, "Revisa el saldo y el espacio en la bodega."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_6

    .line 170
    :cond_68
    :try_start_68
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->currentMission:Lfr/testudo/spacecorsair/business/mission/Mission;

    if-eqz v0, :cond_77

    .line 171
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->currentMission:Lfr/testudo/spacecorsair/business/mission/Mission;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/mission/Mission;->missionEngine:Lfr/testudo/spacecorsair/business/mission/MissionListener;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/mission/MissionListener;->onPlayerBuyItem(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V
    :try_end_77
    .catch Ljava/lang/RuntimeException; {:try_start_68 .. :try_end_77} :catch_a3

    .line 173
    :cond_77
    :goto_77
    :try_start_77
    invoke-static {v1}, Lfr/testudo/spacecorsair/game/achievements/AchievementEventListener;->onPlayerBuyStuff(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_77 .. :try_end_7a} :catch_aa

    .line 176
    :goto_7a
    :try_start_7a
    const-class v0, Lfr/testudo/spacecorsair/activity/StationActivity;

    const-string v1, "updateListviews"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 177
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 178
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_8f} :catch_b1

    .line 180
    :goto_8f
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModUi;->refreshBar(Landroid/app/Activity;)V

    .line 181
    const-string v0, "Purchase complete"

    const-string v1, "Compra realizada"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_6

    .line 172
    :catch_a3
    move-exception v0

    const-string v2, "market.mission"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_77

    .line 174
    :catch_aa
    move-exception v0

    const-string v1, "market.achievement"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7a

    .line 179
    :catch_b1
    move-exception v0

    const-string v1, "market.refresh"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8f
.end method

.method private static expired(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 107
    const-string v0, "Offer changed. Check the market again."

    const-string v1, "La oferta cambi\u00f3. Vuelve a consultar el mercado."

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 108
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModUi;->refreshBar(Landroid/app/Activity;)V

    .line 109
    return-void
.end method

.method private static field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModQol;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 37
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 38
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static quote(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ZJ)Lfr/testudo/spacecorsair/mod/ModOffer;
    .registers 14

    .prologue
    .line 82
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getObjectPrice()Lfr/testudo/spacecorsair/business/economy/Price;

    move-result-object v0

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/economy/Price;->getBuyPrice()I

    move-result v6

    .line 83
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isInappMoney()Z

    move-result v2

    iget-object v0, p0, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v7

    move v3, p2

    move-wide v4, p3

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModMarket;->matches(Ljava/lang/String;ZZJII)Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, 0x0

    .line 84
    :goto_1f
    return-object v0

    :cond_20
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModOffer;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModOffer;-><init>(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ZJ)V

    goto :goto_1f
.end method

.method static settle(Lfr/testudo/spacecorsair/business/player/Inventory;Lfr/testudo/spacecorsair/business/player/Inventory;Lfr/testudo/spacecorsair/business/loot/SpaceObject;IZ)Z
    .registers 17

    .prologue
    .line 114
    invoke-virtual {p2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->getSpaceObjectType()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v6

    .line 115
    invoke-virtual {p2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;->getQuantity()I

    move-result v2

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v7

    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v8

    .line 116
    if-eqz p4, :cond_32

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v0

    move-wide v4, v0

    .line 117
    :goto_17
    if-eq p0, p1, :cond_30

    if-lez v2, :cond_30

    if-lt v7, v2, :cond_30

    if-lez p3, :cond_30

    int-to-long v0, p3

    cmp-long v0, v4, v0

    if-ltz v0, :cond_30

    const v0, 0x7fffffff

    sub-int/2addr v0, v2

    if-gt v8, v0, :cond_30

    .line 118
    invoke-virtual {p1, p2}, Lfr/testudo/spacecorsair/business/player/Inventory;->canFit(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)Z

    move-result v0

    if-nez v0, :cond_38

    :cond_30
    const/4 v0, 0x0

    .line 130
    :cond_31
    :goto_31
    return v0

    .line 116
    :cond_32
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    move-wide v4, v0

    goto :goto_17

    .line 121
    :cond_38
    :try_start_38
    new-instance v0, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v0, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 122
    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_43} :catch_1c2
    .catchall {:try_start_38 .. :try_end_43} :catchall_263

    move-result v0

    sub-int v1, v7, v2

    if-eq v0, v1, :cond_bf

    const/4 v0, 0x0

    .line 135
    :try_start_49
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    add-int v3, v8, v2

    if-ne v1, v3, :cond_59

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v1, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p1, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 136
    :cond_59
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_70

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    sub-int v3, v7, v2

    if-ne v1, v3, :cond_70

    .line 137
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v2, v3}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;IZ)V

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 138
    :cond_70
    if-eqz p4, :cond_aa

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_76
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v1, v2, v10

    if-nez v1, :cond_82

    .line 139
    if-eqz p4, :cond_af

    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCreditInApp(I)V
    :try_end_82
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_82} :catch_b3

    .line 146
    :cond_82
    :goto_82
    :try_start_82
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_98

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v7, :cond_98

    .line 147
    if-eqz p4, :cond_ba

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_94
    cmp-long v1, v2, v4

    if-eqz v1, :cond_31

    .line 148
    :cond_98
    const-string v1, "market.rollback.incomplete"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_a2
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_a2} :catch_a3

    goto :goto_31

    .line 149
    :catch_a3
    move-exception v1

    .line 150
    const-string v2, "market.rollback.unreadable"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_31

    .line 138
    :cond_aa
    :try_start_aa
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto :goto_76

    .line 140
    :cond_af
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V
    :try_end_b2
    .catch Ljava/lang/RuntimeException; {:try_start_aa .. :try_end_b2} :catch_b3

    goto :goto_82

    .line 142
    :catch_b3
    move-exception v1

    const-string v2, "market.rollback"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_82

    .line 147
    :cond_ba
    :try_start_ba
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_bd
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_bd} :catch_a3

    move-result-wide v2

    goto :goto_94

    .line 123
    :cond_bf
    :try_start_bf
    invoke-virtual {p1, p2}, Lfr/testudo/spacecorsair/business/player/Inventory;->addObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)Z

    move-result v0

    if-eqz v0, :cond_cd

    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I
    :try_end_c8
    .catch Ljava/lang/RuntimeException; {:try_start_bf .. :try_end_c8} :catch_1c2
    .catchall {:try_start_bf .. :try_end_c8} :catchall_263

    move-result v0

    add-int v1, v8, v2

    if-eq v0, v1, :cond_146

    :cond_cd
    const/4 v0, 0x0

    .line 135
    :try_start_ce
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    add-int v3, v8, v2

    if-ne v1, v3, :cond_de

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v1, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p1, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 136
    :cond_de
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_f5

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    sub-int v3, v7, v2

    if-ne v1, v3, :cond_f5

    .line 137
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v2, v3}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;IZ)V

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 138
    :cond_f5
    if-eqz p4, :cond_131

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_fb
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v1, v2, v10

    if-nez v1, :cond_107

    .line 139
    if-eqz p4, :cond_136

    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCreditInApp(I)V
    :try_end_107
    .catch Ljava/lang/RuntimeException; {:try_start_ce .. :try_end_107} :catch_13a

    .line 146
    :cond_107
    :goto_107
    :try_start_107
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_11d

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v7, :cond_11d

    .line 147
    if-eqz p4, :cond_141

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_119
    cmp-long v1, v2, v4

    if-eqz v1, :cond_31

    .line 148
    :cond_11d
    const-string v1, "market.rollback.incomplete"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_127
    .catch Ljava/lang/RuntimeException; {:try_start_107 .. :try_end_127} :catch_129

    goto/16 :goto_31

    .line 149
    :catch_129
    move-exception v1

    .line 150
    const-string v2, "market.rollback.unreadable"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_31

    .line 138
    :cond_131
    :try_start_131
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto :goto_fb

    .line 140
    :cond_136
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V
    :try_end_139
    .catch Ljava/lang/RuntimeException; {:try_start_131 .. :try_end_139} :catch_13a

    goto :goto_107

    .line 142
    :catch_13a
    move-exception v1

    const-string v2, "market.rollback"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_107

    .line 147
    :cond_141
    :try_start_141
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_144
    .catch Ljava/lang/RuntimeException; {:try_start_141 .. :try_end_144} :catch_129

    move-result-wide v2

    goto :goto_119

    .line 124
    :cond_146
    if-eqz p4, :cond_1be

    :try_start_148
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeCreditInApp(I)V

    .line 126
    :goto_14b
    if-eqz p4, :cond_22c

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J
    :try_end_150
    .catch Ljava/lang/RuntimeException; {:try_start_148 .. :try_end_150} :catch_1c2
    .catchall {:try_start_148 .. :try_end_150} :catchall_263

    move-result-wide v0

    :goto_151
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v0, v0, v10

    if-nez v0, :cond_232

    const/4 v0, 0x1

    .line 132
    :goto_159
    if-nez v0, :cond_31

    .line 135
    :try_start_15b
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    add-int v3, v8, v2

    if-ne v1, v3, :cond_16b

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v1, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p1, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 136
    :cond_16b
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_182

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    sub-int v3, v7, v2

    if-ne v1, v3, :cond_182

    .line 137
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v2, v3}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;IZ)V

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 138
    :cond_182
    if-eqz p4, :cond_235

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_188
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v1, v2, v10

    if-nez v1, :cond_194

    .line 139
    if-eqz p4, :cond_23b

    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCreditInApp(I)V
    :try_end_194
    .catch Ljava/lang/RuntimeException; {:try_start_15b .. :try_end_194} :catch_240

    .line 146
    :cond_194
    :goto_194
    :try_start_194
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_1aa

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v7, :cond_1aa

    .line 147
    if-eqz p4, :cond_248

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_1a6
    cmp-long v1, v2, v4

    if-eqz v1, :cond_31

    .line 148
    :cond_1aa
    const-string v1, "market.rollback.incomplete"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1b4
    .catch Ljava/lang/RuntimeException; {:try_start_194 .. :try_end_1b4} :catch_1b6

    goto/16 :goto_31

    .line 149
    :catch_1b6
    move-exception v1

    .line 150
    const-string v2, "market.rollback.unreadable"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_31

    .line 125
    :cond_1be
    :try_start_1be
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeCredit(I)V
    :try_end_1c1
    .catch Ljava/lang/RuntimeException; {:try_start_1be .. :try_end_1c1} :catch_1c2
    .catchall {:try_start_1be .. :try_end_1c1} :catchall_263

    goto :goto_14b

    .line 128
    :catch_1c2
    move-exception v0

    .line 129
    :try_start_1c3
    const-string v1, "market.settle"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1c8
    .catchall {:try_start_1c3 .. :try_end_1c8} :catchall_263

    .line 130
    const/4 v0, 0x0

    .line 135
    :try_start_1c9
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    add-int v3, v8, v2

    if-ne v1, v3, :cond_1d9

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v1, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p1, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 136
    :cond_1d9
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_1f0

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    sub-int v3, v7, v2

    if-ne v1, v3, :cond_1f0

    .line 137
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v2, v3}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;IZ)V

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 138
    :cond_1f0
    if-eqz p4, :cond_24e

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_1f6
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v1, v2, v10

    if-nez v1, :cond_202

    .line 139
    if-eqz p4, :cond_253

    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCreditInApp(I)V
    :try_end_202
    .catch Ljava/lang/RuntimeException; {:try_start_1c9 .. :try_end_202} :catch_257

    .line 146
    :cond_202
    :goto_202
    :try_start_202
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_218

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v7, :cond_218

    .line 147
    if-eqz p4, :cond_25e

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_214
    cmp-long v1, v2, v4

    if-eqz v1, :cond_31

    .line 148
    :cond_218
    const-string v1, "market.rollback.incomplete"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_222
    .catch Ljava/lang/RuntimeException; {:try_start_202 .. :try_end_222} :catch_224

    goto/16 :goto_31

    .line 149
    :catch_224
    move-exception v1

    .line 150
    const-string v2, "market.rollback.unreadable"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_31

    .line 126
    :cond_22c
    :try_start_22c
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_22f
    .catch Ljava/lang/RuntimeException; {:try_start_22c .. :try_end_22f} :catch_1c2
    .catchall {:try_start_22c .. :try_end_22f} :catchall_263

    move-result-wide v0

    goto/16 :goto_151

    :cond_232
    const/4 v0, 0x0

    goto/16 :goto_159

    .line 138
    :cond_235
    :try_start_235
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto/16 :goto_188

    .line 140
    :cond_23b
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V
    :try_end_23e
    .catch Ljava/lang/RuntimeException; {:try_start_235 .. :try_end_23e} :catch_240

    goto/16 :goto_194

    .line 142
    :catch_240
    move-exception v1

    const-string v2, "market.rollback"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_194

    .line 147
    :cond_248
    :try_start_248
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_24b
    .catch Ljava/lang/RuntimeException; {:try_start_248 .. :try_end_24b} :catch_1b6

    move-result-wide v2

    goto/16 :goto_1a6

    .line 138
    :cond_24e
    :try_start_24e
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto :goto_1f6

    .line 140
    :cond_253
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V
    :try_end_256
    .catch Ljava/lang/RuntimeException; {:try_start_24e .. :try_end_256} :catch_257

    goto :goto_202

    .line 142
    :catch_257
    move-exception v1

    const-string v2, "market.rollback"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_202

    .line 147
    :cond_25e
    :try_start_25e
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_261
    .catch Ljava/lang/RuntimeException; {:try_start_25e .. :try_end_261} :catch_224

    move-result-wide v2

    goto :goto_214

    .line 132
    :catchall_263
    move-exception v0

    .line 135
    :try_start_264
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    add-int v3, v8, v2

    if-ne v1, v3, :cond_274

    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    invoke-direct {v1, v6, v2}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V

    invoke-virtual {p1, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->removeObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 136
    :cond_274
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_28b

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    sub-int v3, v7, v2

    if-ne v1, v3, :cond_28b

    .line 137
    new-instance v1, Lfr/testudo/spacecorsair/business/loot/SpaceObject;

    const/4 v3, 0x0

    invoke-direct {v1, v6, v2, v3}, Lfr/testudo/spacecorsair/business/loot/SpaceObject;-><init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;IZ)V

    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->forceAddObject(Lfr/testudo/spacecorsair/business/loot/SpaceObject;)V

    .line 138
    :cond_28b
    if-eqz p4, :cond_2be

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_291
    int-to-long v10, p3

    sub-long v10, v4, v10

    cmp-long v1, v2, v10

    if-nez v1, :cond_29d

    .line 139
    if-eqz p4, :cond_2c3

    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCreditInApp(I)V
    :try_end_29d
    .catch Ljava/lang/RuntimeException; {:try_start_264 .. :try_end_29d} :catch_2c7

    .line 146
    :cond_29d
    :goto_29d
    :try_start_29d
    invoke-virtual {p1, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v8, :cond_2b3

    invoke-virtual {p0, v6}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v1

    if-ne v1, v7, :cond_2b3

    .line 147
    if-eqz p4, :cond_2ce

    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    :goto_2af
    cmp-long v1, v2, v4

    if-eqz v1, :cond_2bd

    .line 148
    :cond_2b3
    const-string v1, "market.rollback.incomplete"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2bd
    .catch Ljava/lang/RuntimeException; {:try_start_29d .. :try_end_2bd} :catch_2d3

    .line 153
    :cond_2bd
    :goto_2bd
    throw v0

    .line 138
    :cond_2be
    :try_start_2be
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto :goto_291

    .line 140
    :cond_2c3
    invoke-virtual {p1, p3}, Lfr/testudo/spacecorsair/business/player/Inventory;->addCredit(I)V
    :try_end_2c6
    .catch Ljava/lang/RuntimeException; {:try_start_2be .. :try_end_2c6} :catch_2c7

    goto :goto_29d

    .line 142
    :catch_2c7
    move-exception v1

    const-string v2, "market.rollback"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_29d

    .line 147
    :cond_2ce
    :try_start_2ce
    invoke-virtual {p1}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J
    :try_end_2d1
    .catch Ljava/lang/RuntimeException; {:try_start_2ce .. :try_end_2d1} :catch_2d3

    move-result-wide v2

    goto :goto_2af

    .line 149
    :catch_2d3
    move-exception v1

    .line 150
    const-string v2, "market.rollback.unreadable"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2bd
.end method

.method static show(Landroid/app/Activity;)V
    .registers 10

    .prologue
    .line 90
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModOffer;->visible(Landroid/app/Activity;)Lfr/testudo/spacecorsair/mod/ModOffer;

    move-result-object v5

    .line 91
    if-nez v5, :cond_a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModOffer;->expired(Landroid/app/Activity;)V

    .line 104
    :goto_9
    return-void

    .line 92
    :cond_a
    iget-boolean v0, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-eqz v0, :cond_d3

    const-string v0, "Alien credits"

    const-string v1, "Cr\u00e9ditos alien\u00edgenas"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    :goto_16
    iget-boolean v1, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-eqz v1, :cond_e3

    const-string v1, " alien credits"

    const-string v2, " cr\u00e9ditos alien\u00edgenas"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 95
    :goto_22
    iget-boolean v2, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-eqz v2, :cond_e7

    iget-object v2, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v2

    .line 96
    :goto_2c
    iget-boolean v4, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-eqz v4, :cond_ef

    iget-object v4, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getLocalizedLabel()Ljava/lang/String;

    move-result-object v4

    .line 97
    :goto_36
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lfr/testudo/spacecorsair/mod/ModOffer;->badge()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "  \u00b7  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->qty:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00d7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->qty:I

    iget v7, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->unit:I

    mul-int/2addr v6, v7

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "  \u2192  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->charge:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "Balance  "

    const-string v7, "Saldo  "

    .line 99
    invoke-static {v6, v7}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const-string v2, "Cancelar"

    .line 100
    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Buy"

    const-string v2, "Comprar"

    .line 101
    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModOffer$1;

    invoke-direct {v2, v5, p0}, Lfr/testudo/spacecorsair/mod/ModOffer$1;-><init>(Lfr/testudo/spacecorsair/mod/ModOffer;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_9

    .line 93
    :cond_d3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMarket;->FACTIONS:[Ljava/lang/String;

    iget-wide v2, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->period:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModMarket;->faction(J)I

    move-result v1

    aget-object v0, v0, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV34;->factionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_16

    .line 94
    :cond_e3
    const-string v1, " cr"

    goto/16 :goto_22

    .line 95
    :cond_e7
    iget-object v2, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->bag:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v2

    goto/16 :goto_2c

    .line 96
    :cond_ef
    iget-object v4, v5, Lfr/testudo/spacecorsair/mod/ModOffer;->type:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModWeapons;->label(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_36
.end method

.method static visible(Landroid/app/Activity;)Lfr/testudo/spacecorsair/mod/ModOffer;
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 42
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_11

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_11

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v0, :cond_12

    .line 57
    :cond_11
    :goto_11
    return-object v1

    .line 44
    :cond_12
    :try_start_12
    const-string v0, "lstStore"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModOffer;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v5

    .line 45
    if-nez v5, :cond_2e

    const-string v0, "lstBuyables"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModOffer;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 46
    :cond_2e
    if-eqz v5, :cond_67

    invoke-static {}, Lfr/testudo/spacecorsair/game/StaticStation;->getInappStation()Lfr/testudo/spacecorsair/business/world/station/Station;

    move-result-object v0

    move-object v4, v0

    .line 47
    :goto_35
    if-eqz v4, :cond_11

    iget-object v0, v4, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    if-eqz v0, :cond_11

    .line 48
    if-nez v5, :cond_4b

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "isInappStation"

    invoke-static {p0, v5}, Lfr/testudo/spacecorsair/mod/ModOffer;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    :cond_4b
    move v0, v3

    .line 49
    :goto_4c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3, v0}, Lfr/testudo/spacecorsair/mod/ModMarket;->period(JZ)J

    move-result-wide v2

    .line 50
    if-eqz v0, :cond_79

    .line 51
    invoke-static {}, Lfr/testudo/spacecorsair/game/StaticStation;->getInappStation()Lfr/testudo/spacecorsair/business/world/station/Station;

    move-result-object v0

    if-ne v4, v0, :cond_11

    .line 52
    iget-object v0, v4, Lfr/testudo/spacecorsair/business/world/station/Station;->inventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModOffer;->weeklyPick(Lfr/testudo/spacecorsair/business/player/Inventory;J)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 53
    if-nez v0, :cond_73

    move-object v0, v1

    :goto_65
    move-object v1, v0

    goto :goto_11

    .line 46
    :cond_67
    const-string v0, "currentStation"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModOffer;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/world/station/Station;

    move-object v4, v0

    goto :goto_35

    :cond_71
    move v0, v2

    .line 48
    goto :goto_4c

    .line 53
    :cond_73
    const/4 v5, 0x1

    invoke-static {v4, v0, v5, v2, v3}, Lfr/testudo/spacecorsair/mod/ModOffer;->quote(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ZJ)Lfr/testudo/spacecorsair/mod/ModOffer;

    move-result-object v0

    goto :goto_65

    .line 55
    :cond_79
    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModWeapons;->factionShop(Lfr/testudo/spacecorsair/business/world/station/Station;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 56
    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModMarket;->sku(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v4, v0, v5, v2, v3}, Lfr/testudo/spacecorsair/mod/ModOffer;->quote(Lfr/testudo/spacecorsair/business/world/station/Station;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ZJ)Lfr/testudo/spacecorsair/mod/ModOffer;
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_8b} :catch_8d

    move-result-object v1

    goto :goto_11

    .line 57
    :catch_8d
    move-exception v0

    goto :goto_11
.end method

.method static weeklyPick(Lfr/testudo/spacecorsair/business/player/Inventory;J)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;
    .registers 16

    .prologue
    const/4 v9, 0x0

    const/4 v2, 0x1

    .line 62
    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10}, Ljava/util/TreeMap;-><init>()V

    .line 63
    const v0, 0x7fffffff

    .line 64
    sget-object v1, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->ALL_INAPP:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v8, v0

    :cond_11
    :goto_11
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 65
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isInappMoney()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isEquipable()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->isConsommable()Z

    move-result v1

    if-nez v1, :cond_11

    .line 66
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getGearSpec()Lfr/testudo/spacecorsair/business/loot/stuff/GearSpec;

    move-result-object v1

    instance-of v1, v1, Lfr/testudo/spacecorsair/business/loot/stuff/playerShip/PlayerShipSpec;

    if-nez v1, :cond_11

    .line 68
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->getObjectPrice()Lfr/testudo/spacecorsair/business/economy/Price;

    move-result-object v1

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/economy/Price;->getBuyPrice()I

    move-result v6

    .line 69
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getQuantityOf(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v7

    move v3, v2

    move-wide v4, p1

    invoke-static/range {v1 .. v7}, Lfr/testudo/spacecorsair/mod/ModMarket;->matches(Ljava/lang/String;ZZJII)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 70
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModMarket;->distance(I)I

    move-result v1

    .line 71
    if-gt v1, v8, :cond_11

    .line 72
    if-ge v1, v8, :cond_96

    invoke-virtual {v10}, Ljava/util/TreeMap;->clear()V

    .line 73
    :goto_60
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v8, v1

    .line 74
    goto :goto_11

    .line 75
    :cond_69
    invoke-virtual {v10}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_71

    move-object v0, v9

    .line 78
    :cond_70
    :goto_70
    return-object v0

    .line 76
    :cond_71
    invoke-virtual {v10}, Ljava/util/TreeMap;->size()I

    move-result v0

    int-to-long v0, v0

    rem-long v0, p1, v0

    long-to-int v0, v0

    .line 77
    invoke-virtual {v10}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :goto_82
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    add-int/lit8 v2, v1, -0x1

    if-eqz v1, :cond_70

    move v1, v2

    goto :goto_82

    :cond_94
    move-object v0, v9

    .line 78
    goto :goto_70

    :cond_96
    move v1, v8

    goto :goto_60
.end method


# virtual methods
.method badge()Ljava/lang/String;
    .registers 3

    .prologue
    .line 87
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer;->weekly:Z

    if-eqz v0, :cond_d

    const-string v0, "Weekly \u22125%"

    const-string v1, "Semanal \u22125%"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_c
    return-object v0

    :cond_d
    const-string v0, "Daily \u221210%"

    const-string v1, "Diaria \u221210%"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c
.end method
