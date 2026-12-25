.class public final Lfr/testudo/spacecorsair/mod/ModPrologue;
.super Ljava/lang/Object;
.source "ModPrologue.java"


# static fields
.field static final BOSS_DIST:F = 2800.0f

.field static final BOSS_FI:I = 0x1

.field static final BOSS_FLOOR:F = 0.12f

.field static final BOSS_LEVEL:I = 0x28

.field static final BRIEF_MS:I = 0x1b58

.field static final BURST:F = 0.05f

.field static final DEATH_HULL:F = 0.1f

.field static final DONE:Ljava/lang/String; = "v46_prologue_done"

.field static final END_MS:I = 0x1c2

.field static final FIGHT_MS:I = 0x1d4c0

.field static final FLASH_MS:I = 0x1194

.field static final HULL:Ljava/lang/String; = "corvette"

.field static final HULL_FLOOR:F = 0.04f

.field static final PLAYER_LEVEL:I = 0x19

.field private static final READY:Ljava/lang/String; = "ready"

.field private static final RESTORING:Ljava/lang/String; = "restoring"

.field static final TEST_FLAG:Ljava/lang/String; = "corsair_prologue"

.field private static final WAITING:Ljava/lang/String; = "v95_prologue_waiting"

.field static final WARN_MS:I = 0x4e20

.field private static volatile accepted:Z

.field public static volatile active:Z

.field private static armed:Z

.field static volatile bayFrames:I

.field private static boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

.field private static bossMax:F

.field private static briefMs:I

.field private static budget:F

.field private static volatile cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

.field private static creptSaid:Z

.field private static endMs:I

.field private static ending:Z

.field private static enteredAt:J

.field private static finished:Z

.field private static flashMs:I

.field private static flashText:Ljava/lang/String;

.field private static floorSaid:Z

.field private static lastStand:Z

.field private static left:I

.field private static volatile pending:Z

.field private static preLevel:I

.field private static preXp:J

.field private static replaying:Z

.field static restoreFailed:Z

.field private static sBossName:Ljava/lang/String;

.field private static sBrief1:Ljava/lang/String;

.field private static sBrief2:Ljava/lang/String;

.field private static sDown:Ljava/lang/String;

.field private static sFloor:Ljava/lang/String;

.field private static sHold:Ljava/lang/String;

.field private static sOut:Ljava/lang/String;

.field private static sRestart:Ljava/lang/String;

.field private static sSalvage1:Ljava/lang/String;

.field private static sSalvage2:Ljava/lang/String;

.field private static sTimer:Ljava/lang/String;

.field private static started:Z

.field private static watch:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 72
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 44
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->watch:I

    return v0
.end method

.method static synthetic access$100()Z
    .registers 1

    .prologue
    .line 44
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    return v0
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 44
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 44
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    return p0
.end method

.method static synthetic access$300()Lfr/testudo/spacecorsair/mod/ModBriefing;
    .registers 1

    .prologue
    .line 44
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

    return-object v0
.end method

.method static synthetic access$302(Lfr/testudo/spacecorsair/mod/ModBriefing;)Lfr/testudo/spacecorsair/mod/ModBriefing;
    .registers 1

    .prologue
    .line 44
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

    return-object p0
.end method

.method private static backup()V
    .registers 4

    .prologue
    .line 463
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/Main;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 464
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->backupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestMode;->store(Landroid/content/Context;Ljava/io/File;)V

    .line 465
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->backupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v2, "ready"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "1"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestMode;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 466
    const-string v0, "prologue"

    const-string v1, "pristine save copied aside"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 470
    :goto_26
    return-void

    .line 467
    :catch_27
    move-exception v0

    .line 468
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "backup failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26
.end method

.method private static backupDir(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .prologue
    .line 457
    new-instance v0, Ljava/io/File;

    const-string v1, "corsair_profiles"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    const-string v2, "prologue_backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static begetEnd(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V
    .registers 8

    .prologue
    .line 431
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    .line 432
    const/16 v0, 0x1c2

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    .line 433
    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModPrologue;->lastStand:Z

    .line 435
    if-eqz p1, :cond_1e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sOut:Ljava/lang/String;

    :goto_d
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->flash(Ljava/lang/String;)V

    .line 436
    const-string v0, "warp_in"

    const v1, 0x3f666666    # 0.9f

    const v2, 0x3f19999a    # 0.6f

    const-wide/16 v4, 0x1f4

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 437
    return-void

    .line 435
    :cond_1e
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sDown:Ljava/lang/String;

    goto :goto_d
.end method

.method public static blockSave()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 197
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->restoreFailed:Z

    if-eqz v1, :cond_6

    .line 200
    :goto_5
    return v0

    .line 198
    :cond_6
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v1, :cond_c

    const/4 v0, 0x0

    goto :goto_5

    .line 199
    :cond_c
    const-string v1, "prologue"

    const-string v2, "save blocked"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5
.end method

.method private static build()Lfr/testudo/spacecorsair/game/levels/Level;
    .registers 6

    .prologue
    const/16 v5, 0x28

    .line 376
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 377
    invoke-static {v0}, Lfr/testudo/spacecorsair/game/levels/builders/ArenaLevelBuilder;->addAsteroids(Ljava/util/List;)V

    .line 378
    invoke-static {}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->instance()Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-result-object v1

    .line 379
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    const/4 v1, 0x1

    new-instance v2, Lfr/testudo/spacecorsair/engine/Vector2;

    const/high16 v3, 0x452f0000    # 2800.0f

    const/high16 v4, 0x448c0000    # 1120.0f

    invoke-direct {v2, v3, v4}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    invoke-static {v1, v5, v2}, Lfr/testudo/spacecorsair/mod/ModCapitals;->spawnBoss(IILfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    move-result-object v1

    sput-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 381
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v1, :cond_43

    .line 382
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v1, v1, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    .line 383
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    :try_start_30
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/Level;->toAdd:Ljava/util/List;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_30 .. :try_end_3d} :catch_78

    .line 386
    :goto_3d
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBossName:Ljava/lang/String;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->specificName:Ljava/lang/String;

    .line 388
    :cond_43
    new-instance v1, Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v2, Lfr/testudo/spacecorsair/game/levels/LevelId;->FFA_THE_PLAYER_PAY:Lfr/testudo/spacecorsair/game/levels/LevelId;

    sget-object v3, Lfr/testudo/spacecorsair/game/levels/LevelAnimator;->NOP:Lfr/testudo/spacecorsair/game/levels/LevelAnimator;

    invoke-direct {v1, v2, v0, v3}, Lfr/testudo/spacecorsair/game/levels/Level;-><init>(Lfr/testudo/spacecorsair/game/levels/LevelId;Ljava/util/List;Lfr/testudo/spacecorsair/game/levels/LevelAnimator;)V

    .line 389
    const v2, 0x7f06002d

    iput v2, v1, Lfr/testudo/spacecorsair/game/levels/Level;->musicResourceId:I

    .line 390
    invoke-static {}, Lfr/testudo/spacecorsair/display/Background$BackImage;->random()Lfr/testudo/spacecorsair/display/Background$BackImage;

    move-result-object v2

    iput-object v2, v1, Lfr/testudo/spacecorsair/game/levels/Level;->backGroundImage:Lfr/testudo/spacecorsair/display/Background$BackImage;

    .line 391
    iput v5, v1, Lfr/testudo/spacecorsair/game/levels/Level;->recommandedMinLevel:I

    .line 392
    iput v5, v1, Lfr/testudo/spacecorsair/game/levels/Level;->recommandedMaxLevel:I

    .line 393
    const-string v2, "prologue"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "level built, elements "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    return-object v1

    .line 385
    :catch_78
    move-exception v1

    goto :goto_3d
.end method

.method private static center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V
    .registers 20

    .prologue
    .line 580
    if-eqz p1, :cond_9

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p8, v1

    if-gtz v1, :cond_a

    .line 587
    :cond_9
    :goto_9
    return-void

    .line 581
    :cond_a
    invoke-static {p4}, Lfr/testudo/spacecorsair/mod/ModPrologue;->font(Lfr/testudo/spacecorsair/textengine/TextSize;)Lfr/testudo/spacecorsair/textengine/GLText;

    move-result-object v1

    .line 582
    if-eqz v1, :cond_9

    .line 583
    invoke-virtual {v1, p1}, Lfr/testudo/spacecorsair/textengine/GLText;->getLength(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int v3, p2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    move/from16 v0, p8

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v9, 0x1

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object v10, p4

    invoke-static/range {v1 .. v10}, Lfr/testudo/spacecorsair/engine/GameRenderer;->drawText(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IIFFFFZLfr/testudo/spacecorsair/textengine/TextSize;)V

    .line 584
    const v1, 0x8074

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 585
    const/16 v1, 0xbe2

    invoke-interface {p0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 586
    const/16 v1, 0x302

    const/16 v2, 0x303

    invoke-interface {p0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto :goto_9
.end method

.method public static damage(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 257
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken(F)V

    .line 258
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v1, :cond_d

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModLan;->duelFloor(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F

    move-result v0

    .line 265
    :cond_c
    :goto_c
    return v0

    .line 259
    :cond_d
    if-eqz p0, :cond_13

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_15

    :cond_13
    move v0, p1

    goto :goto_c

    .line 260
    :cond_15
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    if-nez v1, :cond_c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->holding()Z

    move-result v1

    if-nez v1, :cond_c

    .line 262
    :try_start_1f
    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 263
    cmpg-float v2, v1, v0

    if-lez v2, :cond_c

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_2f} :catch_31

    move-result v0

    goto :goto_c

    .line 264
    :catch_31
    move-exception v0

    move v0, p1

    .line 265
    goto :goto_c
.end method

.method static dismissed(Lfr/testudo/spacecorsair/mod/ModBriefing;)V
    .registers 2

    .prologue
    .line 137
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

    if-ne v0, p0, :cond_7

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

    .line 138
    :cond_7
    return-void
.end method

.method private static done()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 217
    const-string v2, "corsair_noprologue"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 219
    :cond_a
    :goto_a
    return v0

    .line 218
    :cond_b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 219
    if-eqz v2, :cond_21

    const-string v3, "v46_prologue_done"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "corsair_prologue"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_21
    move v0, v1

    goto :goto_a
.end method

.method public static draw(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 13

    .prologue
    .line 539
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_8

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->finished:Z

    if-eqz v0, :cond_9

    .line 577
    :cond_8
    :goto_8
    return-void

    .line 540
    :cond_9
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    if-ltz v0, :cond_18

    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_18

    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    .line 542
    :cond_18
    :try_start_18
    sget v2, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthX:I

    sget v9, Lfr/testudo/spacecorsair/engine/GameRenderer;->screenMidWidthY:I

    .line 543
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    if-eqz v0, :cond_7f

    .line 544
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    rsub-int v0, v0, 0x1c2

    .line 545
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    add-int/lit16 v0, v0, -0x7d0

    int-to-float v0, v0

    const/high16 v4, 0x44960000    # 1200.0f

    div-float/2addr v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 546
    const/4 v0, 0x0

    cmpl-float v0, v8, v0

    if-lez v0, :cond_8

    .line 547
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->lastStand:Z

    if-eqz v0, :cond_7c

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sSalvage1:Ljava/lang/String;

    :goto_40
    add-int/lit8 v3, v9, 0x3c

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->MEDIUM:Lfr/testudo/spacecorsair/textengine/TextSize;

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3ecccccd    # 0.4f

    const v7, 0x3eb33333    # 0.35f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 548
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sSalvage2:Ljava/lang/String;

    add-int/lit8 v3, v9, -0xa

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMALPLUS:Lfr/testudo/spacecorsair/textengine/TextSize;

    const v5, 0x3f4ccccd    # 0.8f

    const v6, 0x3f6147ae    # 0.88f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 549
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sRestart:Ljava/lang/String;

    add-int/lit8 v3, v9, -0x5a

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMAL:Lfr/testudo/spacecorsair/textengine/TextSize;

    const v5, 0x3f333333    # 0.7f

    const v6, 0x3f4ccccd    # 0.8f

    const v7, 0x3f733333    # 0.95f

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr v8, v0

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    goto :goto_8

    .line 574
    :catch_7a
    move-exception v0

    goto :goto_8

    .line 547
    :cond_7c
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sDown:Ljava/lang/String;

    goto :goto_40

    .line 553
    :cond_7f
    const/4 v0, 0x0

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/lit16 v1, v0, 0x3e8

    .line 554
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    const/16 v3, 0x4e20

    if-gt v0, v3, :cond_1db

    const/4 v0, 0x1

    move v7, v0

    .line 555
    :goto_90
    if-eqz v7, :cond_1df

    const v0, 0x3f19999a    # 0.6f

    const v3, 0x3ecccccd    # 0.4f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v10, 0x406b800000000000L    # 220.0

    div-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float v8, v0, v3

    .line 556
    :goto_af
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->sTimer:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit8 v3, v1, 0x3c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    rem-int/lit8 v0, v1, 0x3c

    const/16 v4, 0xa

    if-ge v0, v4, :cond_1e3

    const-string v0, "0"

    :goto_d4
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 557
    mul-int/lit8 v0, v9, 0x2

    add-int/lit8 v3, v0, -0x46

    if-eqz v7, :cond_1e7

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->MEDIUM:Lfr/testudo/spacecorsair/textengine/TextSize;

    .line 558
    :goto_ea
    if-eqz v7, :cond_1eb

    const/high16 v5, 0x3f800000    # 1.0f

    :goto_ee
    if-eqz v7, :cond_1f0

    const v6, 0x3eb33333    # 0.35f

    :goto_f3
    if-eqz v7, :cond_1f5

    const v7, 0x3e99999a    # 0.3f

    :goto_f8
    move-object v0, p0

    .line 557
    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 559
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 560
    if-eqz v0, :cond_184

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v1, :cond_184

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_184

    .line 561
    const/4 v1, 0x0

    const/high16 v3, 0x42c80000    # 100.0f

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    mul-float/2addr v0, v3

    sget v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 562
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBossName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "   "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    mul-int/lit8 v0, v9, 0x2

    add-int/lit16 v3, v0, -0x82

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMAL:Lfr/testudo/spacecorsair/textengine/TextSize;

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const v7, 0x3ecccccd    # 0.4f

    const v8, 0x3f733333    # 0.95f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 563
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->floorSaid:Z

    if-eqz v0, :cond_184

    .line 564
    const v0, 0x3f333333    # 0.7f

    const v1, 0x3e99999a    # 0.3f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v6, 0x407a400000000000L    # 420.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v1, v3

    add-float v8, v0, v1

    .line 565
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sHold:Ljava/lang/String;

    mul-int/lit8 v0, v9, 0x2

    add-int/lit16 v3, v0, -0xb4

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMAL:Lfr/testudo/spacecorsair/textengine/TextSize;

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f51eb85    # 0.82f

    const v7, 0x3ee66666    # 0.45f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 568
    :cond_184
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    if-lez v0, :cond_1b8

    .line 569
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    int-to-float v1, v1

    const/high16 v3, 0x44610000    # 900.0f

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 570
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBrief1:Ljava/lang/String;

    add-int/lit8 v3, v9, 0x28

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMALPLUS:Lfr/testudo/spacecorsair/textengine/TextSize;

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f59999a    # 0.85f

    const v7, 0x3ecccccd    # 0.4f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 571
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBrief2:Ljava/lang/String;

    add-int/lit8 v3, v9, -0x14

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMAL:Lfr/testudo/spacecorsair/textengine/TextSize;

    const v5, 0x3f59999a    # 0.85f

    const v6, 0x3f6b851f    # 0.92f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    .line 573
    :cond_1b8
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    if-lez v0, :cond_8

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashText:Ljava/lang/String;

    const/16 v3, 0x96

    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMALPLUS:Lfr/testudo/spacecorsair/textengine/TextSize;

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3ee66666    # 0.45f

    const/high16 v0, 0x3f800000    # 1.0f

    sget v8, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    int-to-float v8, v8

    const/high16 v9, 0x442f0000    # 700.0f

    div-float/2addr v8, v9

    invoke-static {v0, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lfr/testudo/spacecorsair/mod/ModPrologue;->center(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;IILfr/testudo/spacecorsair/textengine/TextSize;FFFF)V

    goto/16 :goto_8

    .line 554
    :cond_1db
    const/4 v0, 0x0

    move v7, v0

    goto/16 :goto_90

    .line 555
    :cond_1df
    const/high16 v8, 0x3f800000    # 1.0f

    goto/16 :goto_af

    .line 556
    :cond_1e3
    const-string v0, ""

    goto/16 :goto_d4

    .line 557
    :cond_1e7
    sget-object v4, Lfr/testudo/spacecorsair/textengine/TextSize;->NORMALPLUS:Lfr/testudo/spacecorsair/textengine/TextSize;
    :try_end_1e9
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1e9} :catch_7a

    goto/16 :goto_ea

    .line 558
    :cond_1eb
    const v5, 0x3f59999a    # 0.85f

    goto/16 :goto_ee

    :cond_1f0
    const v6, 0x3f733333    # 0.95f

    goto/16 :goto_f3

    :cond_1f5
    const/high16 v7, 0x3f800000    # 1.0f

    goto/16 :goto_f8
.end method

.method private static endBeat(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 16

    .prologue
    .line 441
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    .line 442
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    rsub-int v0, v0, 0x1c2

    .line 443
    const/16 v1, 0xa28

    if-ge v0, v1, :cond_80

    div-int/lit16 v1, v0, 0x140

    long-to-int v2, p1

    sub-int v2, v0, v2

    div-int/lit16 v2, v2, 0x140

    if-eq v1, v2, :cond_80

    .line 444
    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float v0, v0

    const v2, 0x45228000    # 2600.0f

    div-float/2addr v0, v2

    sub-float v5, v1, v0

    .line 445
    const-string v0, "fx_explosion_big_sheet"

    const/4 v1, 0x4

    const/16 v2, 0x10

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x4066800000000000L    # 180.0

    mul-double/2addr v6, v8

    const-wide v8, 0x4056800000000000L    # 90.0

    sub-double/2addr v6, v8

    double-to-float v4, v6

    add-float/2addr v3, v4

    iget-object v4, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v4, v4, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    .line 446
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide v8, 0x4066800000000000L    # 180.0

    mul-double/2addr v6, v8

    const-wide v8, 0x4056800000000000L    # 90.0

    sub-double/2addr v6, v8

    double-to-float v6, v6

    add-float/2addr v4, v6

    const/high16 v6, 0x43a00000    # 320.0f

    const/high16 v7, 0x44020000    # 520.0f

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v5, v8, v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v6

    const-wide/16 v6, 0x2bc

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x3e800000    # 0.25f

    const/4 v11, 0x1

    .line 445
    invoke-static/range {v0 .. v11}, Lfr/testudo/spacecorsair/mod/ModLive;->fx(Ljava/lang/String;IIFFFJFFFZ)V

    .line 447
    const-string v0, "explosion_big"

    const v1, 0x3f666666    # 0.9f

    const v2, 0x3f666666    # 0.9f

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const-wide/16 v4, 0x78

    invoke-static {v0, v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 449
    :cond_80
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->endMs:I

    if-lez v0, :cond_85

    .line 453
    :goto_84
    return-void

    .line 450
    :cond_85
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->finished:Z

    .line 451
    const-string v0, "prologue"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "end played after "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModPrologue;->enteredAt:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms, restarting"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->restart()V

    goto :goto_84
.end method

.method private static enter(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const/4 v0, 0x0

    .line 312
    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModPrologue;->started:Z

    .line 314
    :try_start_4
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 315
    if-eqz v1, :cond_1e

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "v95_prologue_waiting"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "v46_prologue_done"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 316
    :cond_1e
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->storageManager:Lfr/testudo/spacecorsair/storage/StorageManager;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/storage/StorageManager;->save()V

    .line 317
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->backup()V

    .line 318
    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    .line 319
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    .line 320
    const v1, 0x3d4ccccd    # 0.05f

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    .line 321
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->strings()V

    .line 322
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->outfit()V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_39} :catch_ad

    .line 326
    :try_start_39
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    const/4 v2, 0x0

    iput-object v2, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->currentMission:Lfr/testudo/spacecorsair/business/mission/Mission;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_3e} :catch_d2

    .line 327
    :goto_3e
    :try_start_3e
    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->FFA_THE_PLAYER_PAY:Lfr/testudo/spacecorsair/game/levels/LevelId;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelName:Ljava/lang/String;

    const-string v2, "VECTOR00_GATE"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/game/levels/builders/LevelBuilder;->jumpToLevel(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    const/4 v1, 0x0

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    .line 329
    const v1, 0x1d4c0

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    .line 330
    const/16 v1, 0x1b58

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    .line 331
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->enteredAt:J

    .line 332
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->floorSaid:Z

    .line 333
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->creptSaid:Z

    .line 334
    const/4 v1, 0x0

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->lastStand:Z

    .line 335
    const-string v1, "flagship_horn"

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f666666    # 0.9f

    const-wide/16 v4, 0xbb8

    invoke-static {v1, v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModSound;->play(Ljava/lang/String;FFJ)I

    .line 336
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "entered, hull "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p0, :cond_99

    :goto_7d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " boss "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-nez v0, :cond_a0

    const-string v0, "none"

    :goto_8d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    :goto_98
    return-void

    .line 336
    :cond_99
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_7d

    :cond_a0
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->maxLife:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_ab} :catch_ad

    move-result-object v0

    goto :goto_8d

    .line 337
    :catch_ad
    move-exception v0

    .line 341
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enter failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", restarting on the saved state"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    sput-boolean v6, Lfr/testudo/spacecorsair/mod/ModPrologue;->finished:Z

    .line 343
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->restart()V

    goto :goto_98

    .line 326
    :catch_d2
    move-exception v1

    goto/16 :goto_3e
.end method

.method static entering()Z
    .registers 1

    .prologue
    .line 127
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    if-nez v0, :cond_c

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static expired(JZ)Z
    .registers 5

    .prologue
    .line 141
    if-eqz p2, :cond_b

    const/16 v0, 0x1770

    :goto_4
    int-to-long v0, v0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_e

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/16 v0, 0xbb8

    goto :goto_4

    :cond_e
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static finishRestore(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 500
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->backupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "restoring"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 501
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1e

    new-instance v2, Ljava/io/File;

    const-string v3, "complete"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1f

    .line 507
    :cond_1e
    :goto_1e
    return-void

    .line 502
    :cond_1f
    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestMode;->load(Landroid/content/Context;Ljava/io/File;)V

    .line 503
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 504
    const-string v0, "prologue"

    const-string v1, "interrupted restore completed"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->restoreFailed:Z
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2f} :catch_30

    goto :goto_1e

    .line 506
    :catch_30
    move-exception v0

    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->restoreFailed:Z

    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "restore retry failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e
.end method

.method public static firstStart()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 90
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->done()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 97
    :goto_7
    return-void

    .line 92
    :cond_8
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 93
    if-eqz v0, :cond_1b

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "v95_prologue_waiting"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 94
    :cond_1b
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    .line 95
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->watchBegin()V

    .line 96
    const-string v0, "prologue"

    const-string v1, "pending (first start)"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7
.end method

.method private static flash(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 603
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashText:Ljava/lang/String;

    .line 604
    const/16 v0, 0x1194

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    .line 605
    return-void
.end method

.method private static font(Lfr/testudo/spacecorsair/textengine/TextSize;)Lfr/testudo/spacecorsair/textengine/GLText;
    .registers 3

    .prologue
    .line 590
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue$2;->$SwitchMap$fr$testudo$spacecorsair$textengine$TextSize:[I

    invoke-virtual {p0}, Lfr/testudo/spacecorsair/textengine/TextSize;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1e

    .line 596
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextScore:Lfr/testudo/spacecorsair/textengine/GLText;

    :goto_d
    return-object v0

    .line 591
    :pswitch_e
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLittle:Lfr/testudo/spacecorsair/textengine/GLText;

    goto :goto_d

    .line 592
    :pswitch_11
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextNormal:Lfr/testudo/spacecorsair/textengine/GLText;

    goto :goto_d

    .line 593
    :pswitch_14
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextNormalPlus:Lfr/testudo/spacecorsair/textengine/GLText;

    goto :goto_d

    .line 594
    :pswitch_17
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextMedium:Lfr/testudo/spacecorsair/textengine/GLText;

    goto :goto_d

    .line 595
    :pswitch_1a
    sget-object v0, Lfr/testudo/spacecorsair/engine/GameRenderer;->glTextLarge:Lfr/testudo/spacecorsair/textengine/GLText;

    goto :goto_d

    .line 590
    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_e
        :pswitch_11
        :pswitch_14
        :pswitch_17
        :pswitch_1a
    .end packed-switch
.end method

.method private static holdBoss()V
    .registers 4

    .prologue
    .line 416
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    .line 417
    if-eqz v0, :cond_f

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->removed:Z

    if-nez v1, :cond_f

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_10

    .line 427
    :cond_f
    :goto_f
    return-void

    .line 418
    :cond_10
    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    .line 419
    iget v2, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    cmpl-float v2, v2, v1

    if-gtz v2, :cond_f

    .line 420
    iput v1, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    .line 421
    const/high16 v1, 0x41400000    # 12.0f

    iput v1, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->lifeInPourc:F

    .line 422
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->floorSaid:Z

    if-nez v0, :cond_f

    .line 423
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->floorSaid:Z

    .line 424
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sFloor:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->flash(Ljava/lang/String;)V

    .line 425
    const-string v0, "prologue"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "boss floor reached at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x1d4c0

    sget v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f
.end method

.method private static holdLevel(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 9

    .prologue
    const-wide/16 v6, 0x0

    const/16 v4, 0x19

    .line 401
    :try_start_4
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    .line 402
    if-nez v0, :cond_d

    .line 412
    :cond_c
    :goto_c
    return-void

    .line 403
    :cond_d
    iget-wide v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->curXp:J

    cmp-long v1, v2, v6

    if-eqz v1, :cond_17

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->curXp:J

    .line 404
    :cond_17
    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    if-eq v1, v4, :cond_c

    .line 405
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->creptSaid:Z

    if-nez v1, :cond_4e

    const/4 v1, 0x1

    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->creptSaid:Z

    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "level crept to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", held at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x19

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (logged once)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    :cond_4e
    const/16 v1, 0x19

    iput v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    .line 407
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->init()V
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_55} :catch_56

    goto :goto_c

    .line 409
    :catch_56
    move-exception v0

    goto :goto_c
.end method

.method static holding()Z
    .registers 2

    .prologue
    .line 134
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->visible()Z

    move-result v0

    if-nez v0, :cond_f

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_11

    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_11

    :cond_f
    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static hullHit(Lfr/testudo/spacecorsair/business/Element;F)F
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 244
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_b

    if-eqz p0, :cond_b

    cmpg-float v0, p1, v3

    if-gtz v0, :cond_c

    .line 249
    :cond_b
    :goto_b
    return p1

    .line 245
    :cond_c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-ne p0, v0, :cond_24

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->boss:Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    iget v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;->life:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->bossMax:F

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    goto :goto_b

    .line 246
    :cond_24
    instance-of v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-eqz v0, :cond_b

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpg-float v0, v0, v3

    if-lez v0, :cond_b

    .line 247
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 248
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float v1, p1, v1

    sub-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    goto :goto_b
.end method

.method public static level(Ljava/lang/String;)Lfr/testudo/spacecorsair/game/levels/Level;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 205
    :try_start_1
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStockSpawn;->building(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_38

    .line 206
    :goto_4
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v1, :cond_d

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModLan;->arenaLevel(Ljava/lang/String;)Lfr/testudo/spacecorsair/game/levels/Level;

    move-result-object v0

    .line 212
    :cond_c
    :goto_c
    return-object v0

    .line 207
    :cond_d
    if-eqz p0, :cond_c

    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->FFA_THE_PLAYER_PAY:Lfr/testudo/spacecorsair/game/levels/LevelId;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 209
    :try_start_19
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->build()Lfr/testudo/spacecorsair/game/levels/Level;
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_1c} :catch_1e

    move-result-object v0

    goto :goto_c

    .line 210
    :catch_1e
    move-exception v1

    .line 211
    const-string v2, "prologue"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "build failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 205
    :catch_38
    move-exception v1

    goto :goto_4
.end method

.method static onScreen()Z
    .registers 2

    .prologue
    .line 131
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v0, :cond_b

    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->bayFrames:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method private static outfit()V
    .registers 5

    .prologue
    const/4 v4, 0x0

    .line 349
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    .line 350
    iget v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->preLevel:I

    .line 351
    iget-wide v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->curXp:J

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->preXp:J

    .line 352
    const/16 v1, 0x19

    iput v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    .line 353
    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->curXp:J

    .line 354
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->init()V

    .line 355
    const-string v1, "corvette"

    invoke-static {v1}, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->valueOf(Ljava/lang/String;)Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    .line 356
    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    iget-object v2, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 357
    :cond_2d
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->changeShip(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Z)V

    .line 358
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->cobaltLaserLevel15:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->laser:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 359
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->xenonShieldLevel15:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->shield:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 360
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->omegaMissileModLevel15:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->missile:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 361
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->goodBooster:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->booster:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 362
    iget-object v1, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->playerGear:Lfr/testudo/spacecorsair/business/player/PlayerGear;

    sget-object v2, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;->nopHyperdriveEngine:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerGear;->hyperdriveEngine:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 363
    iput v4, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->remainingTimeChangeShip:I

    .line 364
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLock;->onShipChanged()V

    .line 365
    invoke-static {}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->instance()Lfr/testudo/spacecorsair/business/player/PlayerShip;

    move-result-object v1

    .line 366
    if-eqz v1, :cond_64

    .line 367
    iput-boolean v4, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    .line 368
    iget v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    iput v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 369
    const/high16 v2, 0x42c80000    # 100.0f

    iput v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerShip;->lifeInPourc:F

    .line 371
    :cond_64
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "outfit L"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "corvette"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    return-void
.end method

.method static ownsScreen()Z
    .registers 1

    .prologue
    .line 124
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_12

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    if-eqz v0, :cond_14

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    if-nez v0, :cond_12

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->visible()Z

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

.method public static preFrame()V
    .registers 2

    .prologue
    .line 228
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->armed:Z

    if-eqz v0, :cond_8

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->started:Z

    if-eqz v0, :cond_9

    .line 233
    :cond_8
    :goto_8
    return-void

    .line 229
    :cond_9
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->armed:Z

    .line 230
    const/4 v0, 0x0

    .line 231
    :try_start_d
    invoke-static {}, Lfr/testudo/spacecorsair/business/player/PlayerShip;->instance()Lfr/testudo/spacecorsair/business/player/PlayerShip;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_15

    move-result-object v0

    .line 232
    :goto_11
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->enter(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    goto :goto_8

    .line 231
    :catch_15
    move-exception v1

    goto :goto_11
.end method

.method static refill(FJ)F
    .registers 6

    .prologue
    .line 240
    const v0, 0x3d4ccccd    # 0.05f

    const v1, 0x3c1ba5e3    # 0.0095f

    long-to-float v2, p1

    mul-float/2addr v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    add-float/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method public static replay()V
    .registers 2

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 101
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->replaying:Z

    .line 102
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    .line 103
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->finished:Z

    .line 104
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->started:Z

    .line 105
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    .line 106
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    .line 107
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->watchBegin()V

    .line 108
    const-string v0, "prologue"

    const-string v1, "pending (replay)"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    return-void
.end method

.method private static restart()V
    .registers 4

    .prologue
    .line 512
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    .line 513
    const-string v2, "prologue"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot at restart: level "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_79

    const/4 v0, -0x1

    :goto_16
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " (was "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->preLevel:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    if-eqz v1, :cond_40

    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->preLevel:I

    iput v0, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->preXp:J

    iput-wide v2, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->curXp:J

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->init()V

    .line 515
    :cond_40
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->levelProperties:Lfr/testudo/spacecorsair/game/levels/LevelsGlobalProperties;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/LevelsGlobalProperties;->visitedLevels:Ljava/util/List;

    sget-object v1, Lfr/testudo/spacecorsair/game/levels/LevelId;->FFA_THE_PLAYER_PAY:Lfr/testudo/spacecorsair/game/levels/LevelId;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4b} :catch_7c

    .line 519
    :goto_4b
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->restore()V

    .line 521
    :try_start_4e
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 522
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 523
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 524
    if-eqz v1, :cond_6d

    .line 525
    const v2, 0x10008000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 526
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_6d} :catch_96

    .line 531
    :cond_6d
    :goto_6d
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 532
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 533
    return-void

    .line 513
    :cond_79
    :try_start_79
    iget v0, v1, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->level:I
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_7b} :catch_7c

    goto :goto_16

    .line 516
    :catch_7c
    move-exception v0

    .line 517
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot reset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    .line 528
    :catch_96
    move-exception v0

    .line 529
    const-string v1, "ModPrologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "restart "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6d
.end method

.method private static restore()V
    .registers 5

    .prologue
    .line 477
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/Main;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 478
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModPrologue;->backupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 479
    new-instance v2, Ljava/io/File;

    const-string v3, "complete"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_21

    const-string v0, "prologue"

    const-string v1, "no backup to restore"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    :goto_20
    return-void

    .line 481
    :cond_21
    new-instance v2, Ljava/io/File;

    const-string v3, "restoring"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 483
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_40

    new-instance v3, Ljava/io/File;

    const-string v4, "ready"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_40

    const-string v3, "1"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModTestMode;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 484
    :cond_40
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestMode;->load(Landroid/content/Context;Ljava/io/File;)V

    .line 485
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 486
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    if-eqz v0, :cond_52

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->replaying:Z

    if-eqz v0, :cond_74

    const/4 v0, 0x3

    :goto_4f
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModEntry;->markRecovery(Landroid/content/Context;I)V

    .line 487
    :cond_52
    const-string v0, "prologue"

    const-string v1, "pristine save restored"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_59} :catch_5a

    goto :goto_20

    .line 488
    :catch_5a
    move-exception v0

    .line 489
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "restore failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_20

    .line 486
    :cond_74
    :try_start_74
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->lastStand:Z
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_74 .. :try_end_76} :catch_5a

    if-eqz v0, :cond_7a

    const/4 v0, 0x2

    goto :goto_4f

    :cond_7a
    const/4 v0, 0x1

    goto :goto_4f
.end method

.method static resumePending(Landroid/content/Context;)V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 112
    const-string v0, "modqol"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 113
    const-string v1, "v95_prologue_waiting"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v1, "v46_prologue_done"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_25

    const-string v0, "corsair_noprologue"

    .line 114
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 115
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    .line 116
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->watchBegin()V

    .line 118
    :cond_25
    return-void
.end method

.method private static strings()V
    .registers 1

    .prologue
    .line 608
    const-string v0, "BOUNTY: BLOODFORGE - 2,000,000 cr"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBrief1:Ljava/lang/String;

    .line 609
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_5b

    const-string v0, "Sal de la trayectoria roja antes de la embestida."

    :goto_10
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBrief2:Ljava/lang/String;

    .line 610
    const-string v0, "REAVER REINFORCEMENTS IN"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sTimer:Ljava/lang/String;

    .line 611
    const-string v0, "Crimson Reavers flagship: Bloodforge"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sBossName:Ljava/lang/String;

    .line 612
    const-string v0, "Its armour is holding. Nothing you carry can cut through that hull."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sFloor:Ljava/lang/String;

    .line 613
    const-string v0, "ARMOUR LOCKED - SURVIVE UNTIL THE CLOCK RUNS OUT"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sHold:Ljava/lang/String;

    .line 614
    const-string v0, "Reaver wing on approach. The Bloodforge turns its ram on you."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sOut:Ljava/lang/String;

    .line 615
    const-string v0, "HULL BREACH - THE CORSAIR IS LOST"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sDown:Ljava/lang/String;

    .line 616
    const-string v0, "THE CORSAIR IS LOST"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sSalvage1:Ljava/lang/String;

    .line 617
    const-string v0, "Genesis salvage recovered your pod. Licence revoked, savings seized, one loaner hull."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sSalvage2:Ljava/lang/String;

    .line 618
    const-string v0, "Reporting to the Genesis tutorial sector..."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->sRestart:Ljava/lang/String;

    .line 619
    return-void

    .line 609
    :cond_5b
    const-string v0, "Move out of the red lane before the ram."

    goto :goto_10
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 8

    .prologue
    const/4 v0, 0x0

    const v4, 0x3d23d70a    # 0.04f

    const/4 v1, 0x1

    .line 271
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->finished:Z

    if-eqz v2, :cond_a

    .line 308
    :cond_9
    :goto_9
    return-void

    .line 272
    :cond_a
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    if-eqz v2, :cond_31

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->started:Z

    if-nez v2, :cond_31

    .line 273
    if-eqz p0, :cond_9

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_9

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    if-eqz v0, :cond_9

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/game/Game;->started:Z

    if-eqz v0, :cond_9

    .line 274
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    if-nez v0, :cond_9

    .line 275
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    if-eqz v0, :cond_9

    .line 276
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->armed:Z

    goto :goto_9

    .line 279
    :cond_31
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-eqz v2, :cond_9

    if-eqz p0, :cond_9

    .line 281
    :try_start_37
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/game/Game;->mapMode:Z

    if-nez v2, :cond_43

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-eqz v2, :cond_44

    :cond_43
    move v0, v1

    .line 282
    :cond_44
    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    if-lez v1, :cond_4f

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    int-to-long v2, v1

    sub-long/2addr v2, p1

    long-to-int v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->briefMs:I

    .line 283
    :cond_4f
    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    if-lez v1, :cond_5a

    sget v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    int-to-long v2, v1

    sub-long/2addr v2, p1

    long-to-int v1, v2

    sput v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->flashMs:I

    .line 284
    :cond_5a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->holdLevel(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 285
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->holdBoss()V

    .line 286
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->ending:Z

    if-eqz v1, :cond_82

    .line 287
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModPrologue;->endBeat(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_67} :catch_68

    goto :goto_9

    .line 305
    :catch_68
    move-exception v0

    .line 306
    const-string v1, "prologue"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tick "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    .line 290
    :cond_82
    if-nez v0, :cond_93

    .line 291
    :try_start_84
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    long-to-int v0, v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    .line 292
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    invoke-static {v0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModPrologue;->refill(FJ)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->budget:F

    .line 294
    :cond_93
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_a5

    .line 295
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    mul-float/2addr v0, v4

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    .line 296
    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->lifeInPourc:F

    .line 298
    :cond_a5
    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    iget v1, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_db

    .line 299
    const-string v0, "prologue"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hull gone at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x1d4c0

    sget v3, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->begetEnd(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V

    goto/16 :goto_9

    .line 301
    :cond_db
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->left:I

    if-gtz v0, :cond_9

    .line 302
    const-string v0, "prologue"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clock out, hull "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    mul-float/2addr v2, v3

    iget v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->maxLife:F

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->begetEnd(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z)V
    :try_end_10d
    .catch Ljava/lang/Throwable; {:try_start_84 .. :try_end_10d} :catch_68

    goto/16 :goto_9
.end method

.method static visible()Z
    .registers 1

    .prologue
    .line 122
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method static waiting()Z
    .registers 1

    .prologue
    .line 120
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    return v0
.end method

.method static watchBegin()V
    .registers 3

    .prologue
    .line 147
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z

    if-eqz v0, :cond_8

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    if-eqz v0, :cond_9

    .line 193
    :cond_8
    :goto_8
    return-void

    .line 148
    :cond_9
    sget v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->watch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->watch:I

    .line 150
    :try_start_f
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 151
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    invoke-direct {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModPrologue$1;-><init>(ILandroid/os/Handler;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_20} :catch_21

    goto :goto_8

    .line 192
    :catch_21
    move-exception v0

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z

    goto :goto_8
.end method
