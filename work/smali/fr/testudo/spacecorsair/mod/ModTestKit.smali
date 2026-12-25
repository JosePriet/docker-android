.class public final Lfr/testudo/spacecorsair/mod/ModTestKit;
.super Ljava/lang/Object;
.source "ModTestKit.java"


# static fields
.field static final BUCKETS:I = 0x32

.field static final BUCKET_MS:I = 0x64

.field static final CMD:Ljava/io/File;

.field static final DOOM_GAP_MS:J = 0x9c4L

.field static final FAM:[Ljava/lang/String;

.field static final POLL_MS:J = 0x1f4L

.field static final TAG:Ljava/lang/String; = "ModTestKit"

.field static final WINDOW_MS:J = 0x1388L

.field static final amt:[D

.field static final byFam:[D

.field static clock:J

.field static dealt:D

.field static dir:Ljava/io/File;

.field static doomAt:J

.field static doomPct:F

.field static dummy:Z

.field static fightId:Ljava/lang/String;

.field static hits:I

.field static id:Ljava/lang/String;

.field static label:Ljava/lang/String;

.field static lastId:Ljava/lang/String;

.field static lastPoll:J

.field static lastShow:J

.field static level:Ljava/lang/Object;

.field static maxDoomPct:F

.field static maxHitPct:F

.field static meter:Z

.field static peakDps:D

.field static pilot:Lfr/testudo/spacecorsair/business/player/PlayerShip;

.field static running:Z

.field static shield:D

.field static start:J

.field static started:Z

.field static taken:D

.field static target:Lfr/testudo/spacecorsair/business/Element;

.field static targetDown:Z

.field static final tick:[J

.field static timeoutMs:J

.field static view:Landroid/widget/TextView;

.field static wallStart:J

.field static wouldKill:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v1, 0x32

    const/16 v2, 0xc

    .line 54
    new-array v0, v2, [D

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    .line 58
    new-array v0, v1, [D

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    .line 59
    new-array v0, v1, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    .line 66
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 67
    const-wide/32 v0, 0x2bf20

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    .line 204
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/corsair_testkit"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->CMD:Ljava/io/File;

    .line 205
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastId:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->fightId:Ljava/lang/String;

    .line 322
    new-array v0, v2, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "rail"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "auto"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "arty"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "blast"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "disint"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "arc"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "laser"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "missile"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "flak"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "lance"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "spines"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "other"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active()Z
    .registers 1

    .prologue
    .line 76
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_a

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static add(FI)V
    .registers 8

    .prologue
    const/16 v0, 0xb

    .line 162
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    if-ltz p1, :cond_12

    if-ge p1, v0, :cond_12

    :goto_8
    aget-wide v2, v1, p1

    float-to-double v4, p0

    add-double/2addr v2, v4

    aput-wide v2, v1, p1

    .line 163
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->bucket(F)V

    .line 164
    return-void

    :cond_12
    move p1, v0

    .line 162
    goto :goto_8
.end method

.method static avg()D
    .registers 6

    .prologue
    const-wide/16 v0, 0x0

    .line 320
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->secs()D

    move-result-wide v2

    cmpl-double v4, v2, v0

    if-lez v4, :cond_10

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    add-double/2addr v0, v4

    div-double/2addr v0, v2

    :cond_10
    return-wide v0
.end method

.method private static begin()V
    .registers 2

    .prologue
    .line 155
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    if-eqz v0, :cond_5

    .line 159
    :goto_4
    return-void

    .line 156
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    .line 157
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 158
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    goto :goto_4
.end method

.method private static bucket(F)V
    .registers 9

    .prologue
    .line 167
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->begin()V

    .line 168
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    .line 169
    const-wide/16 v2, 0x32

    rem-long v2, v0, v2

    long-to-int v2, v2

    .line 170
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aget-wide v4, v3, v2

    cmp-long v3, v4, v0

    if-eqz v3, :cond_1f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aput-wide v0, v3, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    const-wide/16 v4, 0x0

    aput-wide v4, v0, v2

    .line 171
    :cond_1f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    aget-wide v4, v0, v2

    float-to-double v6, p0

    add-double/2addr v4, v6

    aput-wide v4, v0, v2

    .line 172
    return-void
.end method

.method static clearTarget()V
    .registers 2

    .prologue
    .line 278
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->escorts()V

    .line 280
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    if-ne v0, v1, :cond_1c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/Element;->remove()V

    .line 281
    :cond_1c
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 282
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 283
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 284
    return-void
.end method

.method static damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v5, 0x0

    .line 80
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v2

    if-eqz v2, :cond_27

    if-eqz p0, :cond_27

    cmpg-float v2, p1, v5

    if-lez v2, :cond_27

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_27

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    if-nez v2, :cond_27

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v2, v2, v5

    if-lez v2, :cond_27

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v2, :cond_27

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->other(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 100
    :cond_27
    :goto_27
    return-void

    .line 82
    :cond_28
    :try_start_28
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v2, :cond_ab

    move v3, v0

    .line 83
    :goto_2d
    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_ad

    move v2, v0

    .line 84
    :goto_34
    if-eqz v3, :cond_af

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_af

    .line 85
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 86
    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v4, 0x3f7fbe77    # 0.999f

    mul-float/2addr v1, v4

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_bc

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    move v1, v0

    .line 90
    :goto_51
    if-eqz p2, :cond_84

    iget-boolean v0, p2, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_84

    .line 91
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 92
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_77

    invoke-static {p3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->doom(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z

    move-result v0

    if-nez v0, :cond_77

    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v1

    iget v5, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    .line 93
    :cond_77
    if-nez p3, :cond_b7

    const/16 v0, 0xb

    :goto_7b
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->add(FI)V

    .line 94
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    float-to-double v0, v1

    add-double/2addr v0, v4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 96
    :cond_84
    if-eqz v3, :cond_27

    if-eqz v2, :cond_27

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-nez v0, :cond_27

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_8f} :catch_90

    goto :goto_27

    .line 97
    :catch_90
    move-exception v0

    .line 98
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "damage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_27

    :cond_ab
    move v3, v1

    .line 82
    goto :goto_2d

    :cond_ad
    move v2, v1

    .line 83
    goto :goto_34

    .line 88
    :cond_af
    :try_start_af
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    move v1, v0

    goto :goto_51

    .line 93
    :cond_b7
    invoke-static {p3, p2}, Lfr/testudo/spacecorsair/mod/ModScars;->family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_af .. :try_end_ba} :catch_90

    move-result v0

    goto :goto_7b

    :cond_bc
    move v1, v0

    goto :goto_51
.end method

.method private static doom(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z
    .registers 2

    .prologue
    .line 152
    if-eqz p0, :cond_c

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTitan;->doomShot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-eq p0, v0, :cond_a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTitan;->guestShot:Lfr/testudo/spacecorsair/business/projectiles/LaserBeam;

    if-ne p0, v0, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static dps()D
    .registers 10

    .prologue
    .line 312
    const-wide/16 v0, 0x0

    .line 313
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v4, 0x64

    div-long v4, v2, v4

    .line 314
    const/4 v2, 0x0

    :goto_9
    const/16 v3, 0x32

    if-ge v2, v3, :cond_2b

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aget-wide v6, v3, v2

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-ltz v3, :cond_28

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aget-wide v6, v3, v2

    sub-long v6, v4, v6

    const-wide/16 v8, 0x32

    cmp-long v3, v6, v8

    if-gez v3, :cond_28

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    aget-wide v6, v3, v2

    add-double/2addr v0, v6

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 315
    :cond_2b
    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    const-wide v2, 0x40b3880000000000L    # 5000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private static escorts()V
    .registers 1

    .prologue
    .line 274
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    instance-of v0, v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    if-eqz v0, :cond_d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    check-cast v0, Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModAegisDrones;->drop(Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;)V

    .line 275
    :cond_d
    return-void
.end method

.method static fi(Ljava/lang/String;)I
    .registers 4

    .prologue
    .line 242
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_20

    .line 243
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v1, v1, v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_1c
    return v0

    .line 242
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 244
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no faction "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static finish(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 299
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 300
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->report(Ljava/lang/String;)V

    .line 301
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->escorts()V

    .line 302
    const-string v0, "win"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 303
    :goto_14
    return-void

    .line 302
    :cond_15
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto :goto_14
.end method

.method private static varargs fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 337
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static follow(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 191
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_52

    .line 192
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z

    if-nez v0, :cond_11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_17

    :cond_11
    const-string v0, "win"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    .line 200
    :cond_16
    :goto_16
    return-void

    .line 193
    :cond_17
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->pilot:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_21

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_27

    :cond_21
    const-string v0, "loss"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 194
    :cond_27
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_3b

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    if-ne v0, v1, :cond_3b

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_41

    :cond_3b
    const-string v0, "aborted"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 195
    :cond_41
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long/2addr v0, v2

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    const-string v0, "timeout"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 198
    :cond_52
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_66

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_66

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    if-eq v0, v1, :cond_6a

    :cond_66
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto :goto_16

    .line 199
    :cond_6a
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v1, v1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_16

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v1, v1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    iput v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    goto :goto_16
.end method

.method static guard(Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 5

    .prologue
    .line 104
    if-eqz p0, :cond_10

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v0, :cond_10

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-nez v0, :cond_11

    .line 107
    :cond_10
    :goto_10
    return-void

    .line 106
    :cond_11
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sub-float/2addr v0, p1

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_10

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v1, 0x3f8020c5    # 1.001f

    mul-float/2addr v0, v1

    add-float/2addr v0, p1

    iput v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    goto :goto_10
.end method

.method static json(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const/4 v12, 0x3

    const/4 v2, 0x0

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v3, 0x0

    .line 340
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    if-eqz v0, :cond_124

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    sub-long/2addr v0, v4

    long-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v4

    .line 341
    :goto_17
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "{\"result\":"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"label\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModTestKit;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 342
    const-string v5, ",\"seconds\":%.2f,\"wallSeconds\":%.2f,\"speed\":%.2f"

    new-array v6, v12, [Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->secs()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    aput-object v7, v6, v10

    const-wide/16 v8, 0x0

    cmpl-double v7, v0, v8

    if-lez v7, :cond_128

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->secs()D

    move-result-wide v8

    div-double v0, v8, v0

    :goto_56
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v6, v11

    invoke-static {v5, v6}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    const-string v0, ",\"hull\":%.0f,\"shield\":%.0f,\"taken\":%.0f"

    new-array v1, v12, [Ljava/lang/Object;

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v3

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v10

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v11

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    const-string v0, ",\"avgDps\":%.1f,\"peakDps\":%.1f,\"hits\":%d,\"maxHitPct\":%.3f"

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->avg()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v3

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v10

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v11

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v1, v12

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    const-string v0, ",\"maxDoomPct\":%.3f,\"oneShots\":%d"

    new-array v1, v11, [Ljava/lang/Object;

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v1, v3

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v10

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    const-string v1, ",\"targetPct\":%.2f"

    new-array v5, v10, [Ljava/lang/Object;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_df

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_12c

    :cond_df
    move v0, v2

    :goto_e0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v3

    invoke-static {v1, v5}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    const-string v0, ",\"byFamily\":{"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v3

    .line 348
    :goto_f3
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    array-length v1, v1

    if-ge v0, v1, :cond_140

    if-lez v0, :cond_13d

    const-string v1, ","

    :goto_fc
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":%.0f"

    new-array v5, v10, [Ljava/lang/Object;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    aget-wide v6, v6, v0

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-static {v2, v5}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_f3

    .line 340
    :cond_124
    const-wide/16 v0, 0x0

    goto/16 :goto_17

    .line 342
    :cond_128
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_56

    .line 346
    :cond_12c
    const/high16 v0, 0x42c80000    # 100.0f

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v6, v6, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v0, v2

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v0, v2

    goto :goto_e0

    .line 348
    :cond_13d
    const-string v1, ""

    goto :goto_fc

    .line 349
    :cond_140
    const-string v0, "},\"playerLevel\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->playerLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static other(Lfr/testudo/spacecorsair/business/Element;)Z
    .registers 2

    .prologue
    .line 138
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_a

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eq p0, v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static ownShield(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;F)V
    .registers 4

    .prologue
    .line 133
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_11

    instance-of v0, p0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    if-eqz v0, :cond_11

    move-object v0, p0

    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    if-nez v0, :cond_12

    .line 135
    :cond_11
    :goto_11
    return-void

    :cond_12
    move-object v0, p0

    .line 134
    check-cast v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/ennemis/FrelonShip;->shield:Lfr/testudo/spacecorsair/business/player/Shield;

    iget v0, v0, Lfr/testudo/spacecorsair/business/player/Shield;->currentValue:F

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p0, p1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;F)V

    goto :goto_11
.end method

.method static playerDied()V
    .registers 1

    .prologue
    .line 147
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-nez v0, :cond_b

    .line 150
    :cond_a
    :goto_a
    return-void

    .line 148
    :cond_b
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 149
    const-string v0, "loss"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->report(Ljava/lang/String;)V

    goto :goto_a
.end method

.method static poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 208
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->CMD:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_a

    .line 220
    :cond_9
    :goto_9
    return-void

    .line 209
    :cond_a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 211
    :try_start_f
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->CMD:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_1b} :catch_38

    .line 212
    :cond_1b
    :goto_1b
    :try_start_1b
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_32
    .catchall {:try_start_1b .. :try_end_32} :catchall_33

    goto :goto_1b

    :catchall_33
    move-exception v0

    :try_start_34
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    throw v0

    .line 213
    :catch_38
    move-exception v0

    goto :goto_9

    .line 212
    :cond_3a
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_3d} :catch_38

    .line 216
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 217
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastId:Ljava/lang/String;

    .line 218
    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "claimed "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    const/4 v0, 0x1

    move v1, v0

    :goto_77
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_9

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_77
.end method

.method static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/16 v4, 0x22

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x27

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[\\x00-\\x1f]"

    const-string v3, " "

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static report(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 306
    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "result "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->fightId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->json(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    return-void
.end method

.method static reset()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    .line 287
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    .line 288
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 289
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    .line 290
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 291
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    .line 292
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 293
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 294
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    const-wide/16 v2, -0x1

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    .line 295
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 296
    return-void
.end method

.method static run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 223
    const-string v2, "\\s+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 224
    aget-object v3, v2, v0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 225
    const-string v4, "ModTestKit"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cmd "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :try_start_28
    const-string v4, "reset"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 238
    :cond_33
    :goto_33
    return-void

    .line 228
    :cond_34
    const-string v4, "meter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_99

    array-length v3, v2

    const/4 v4, 0x2

    if-lt v3, v4, :cond_4b

    const/4 v3, 0x1

    aget-object v2, v2, v3

    const-string v3, "off"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    :cond_4b
    move v0, v1

    :cond_4c
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    if-nez v0, :cond_33

    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->show(Ljava/lang/String;)V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_56} :catch_57

    goto :goto_33

    .line 235
    :catch_57
    move-exception v0

    .line 236
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " {\"result\":\"error\",\"cmd\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"error\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    .line 229
    :cond_99
    :try_start_99
    const-string v0, "timeout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    const-wide/16 v0, 0x1

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    goto :goto_33

    .line 230
    :cond_b4
    const-string v0, "dump"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    const-string v1, "ModTestKit"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dump "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_ec

    const-string v0, "running"

    :goto_db
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->json(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_33

    :cond_ec
    const-string v0, "dump"

    goto :goto_db

    .line 231
    :cond_ef
    const-string v0, "speed"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fc

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->cmd([Ljava/lang/String;)V

    goto/16 :goto_33

    .line 232
    :cond_fc
    const-string v0, "clear"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_109

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto/16 :goto_33

    .line 233
    :cond_109
    const-string v0, "boss"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_119

    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_124

    :cond_119
    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z[Ljava/lang/String;)V

    goto/16 :goto_33

    .line 234
    :cond_124
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unknown command"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12c
    .catch Ljava/lang/Throwable; {:try_start_99 .. :try_end_12c} :catch_57
.end method

.method static secs()D
    .registers 4

    .prologue
    .line 318
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    if-eqz v0, :cond_11

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    :goto_10
    return-wide v0

    :cond_11
    const-wide/16 v0, 0x0

    goto :goto_10
.end method

.method static shield(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;F)V
    .registers 7

    .prologue
    .line 124
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-lez v0, :cond_19

    if-eqz p0, :cond_19

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_19

    if-eqz p1, :cond_19

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->other(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 129
    :cond_19
    :goto_19
    return-void

    .line 125
    :cond_1a
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->creditKiller(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 126
    if-eqz v0, :cond_19

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_19

    .line 127
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    float-to-double v2, p2

    add-double/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    .line 128
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->bucket(F)V

    goto :goto_19
.end method

.method static show(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 358
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 359
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModTestKit$1;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 391
    :goto_c
    return-void

    .line 388
    :catch_d
    move-exception v0

    .line 389
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "show "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c
.end method

.method static slice(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;F)V
    .registers 8

    .prologue
    const/4 v4, 0x0

    .line 111
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_19

    if-eqz p0, :cond_19

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    cmpg-float v0, p2, v4

    if-lez v0, :cond_19

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->other(Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 120
    :cond_19
    :goto_19
    return-void

    .line 112
    :cond_1a
    iget v0, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_46

    .line 113
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x9c4

    cmp-long v0, v0, v2

    if-lez v0, :cond_2d

    sput v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    .line 114
    :cond_2d
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomAt:J

    .line 115
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v1, p2

    iget v2, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    .line 116
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    .line 118
    :cond_46
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    float-to-double v2, p2

    add-double/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 119
    const/16 v0, 0x9

    invoke-static {p2, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->add(FI)V

    goto :goto_19
.end method

.method static spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z[Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 249
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not in co-op"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 250
    :cond_e
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_23

    if-eqz p0, :cond_23

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->isDocked:Z

    if-nez v0, :cond_23

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2b

    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "player not in space"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_2b
    aget-object v0, p2, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestRange;->cls(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_7e

    const/4 v0, 0x2

    .line 252
    :goto_34
    aget-object v3, p2, v0

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fi(Ljava/lang/String;)I

    move-result v5

    const/16 v3, 0x28

    add-int/lit8 v6, v0, 0x1

    aget-object v6, p2, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 253
    array-length v3, p2

    add-int/lit8 v7, v0, 0x2

    if-le v3, v7, :cond_80

    add-int/lit8 v0, v0, 0x2

    aget-object v0, p2, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    .line 254
    :goto_59
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    .line 255
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 256
    new-instance v3, Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v0, v7

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v3, v0, v7}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    .line 257
    if-ltz v4, :cond_83

    invoke-static {v4, v5, v6, v3, p1}, Lfr/testudo/spacecorsair/mod/ModTestRange;->spawn(IIILfr/testudo/spacecorsair/engine/Vector2;Z)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    move-object v3, v0

    .line 258
    :goto_74
    if-nez v3, :cond_89

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "spawn failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7e
    move v0, v1

    .line 251
    goto :goto_34

    .line 253
    :cond_80
    const/high16 v0, 0x44af0000    # 1400.0f

    goto :goto_59

    .line 257
    :cond_83
    invoke-static {v5, v6, v3}, Lfr/testudo/spacecorsair/mod/ModCapitals;->spawnBoss(IILfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    move-result-object v0

    move-object v3, v0

    goto :goto_74

    .line 259
    :cond_89
    sput-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 260
    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    .line 261
    if-nez p1, :cond_11b

    move v0, v1

    :goto_90
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 262
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z

    .line 263
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModTestKit;->pilot:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 264
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    .line 265
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->id:Ljava/lang/String;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->fightId:Ljava/lang/String;

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, p2, v2

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ltz v4, :cond_11e

    aget-object v0, p2, v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_c3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v2, v2, v5

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " L"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 267
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    .line 268
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_f0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->begin()V

    .line 269
    :cond_f0
    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "spawned "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hull "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    return-void

    :cond_11b
    move v0, v2

    .line 261
    goto/16 :goto_90

    .line 266
    :cond_11e
    const-string v0, "flagship"

    goto :goto_c3
.end method

.method static taken(F)V
    .registers 5

    .prologue
    .line 142
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->begin()V

    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    float-to-double v2, p0

    add-double/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    .line 143
    :cond_14
    return-void
.end method

.method static text()Ljava/lang/String;
    .registers 12

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x0

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v1, 0x0

    .line 325
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 327
    :cond_1d
    const-string v0, "DPS %.0f  avg %.0f  peak %.0f\n"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dps()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->avg()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v10

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v11

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    const-string v0, "hull %.0f  shield %.0f  taken %.0f\n"

    new-array v3, v7, [Ljava/lang/Object;

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v1

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v10

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v11

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 329
    const-string v0, "%.1fs  hits %d  max hit %.2f%%"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->secs()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v1

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v11

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    cmpl-float v0, v0, v6

    if-lez v0, :cond_ad

    const-string v0, "\ndoomsday %.2f%%  best %.2f%%"

    new-array v3, v11, [Ljava/lang/Object;

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v1

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    :cond_ad
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    if-lez v0, :cond_c4

    const-string v0, "\none-shot x%d"

    new-array v3, v10, [Ljava/lang/Object;

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    :cond_c4
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_f1

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v6

    if-lez v0, :cond_f1

    const-string v0, "\ntarget %.1f%%"

    new-array v3, v10, [Ljava/lang/Object;

    const/high16 v4, 0x42c80000    # 100.0f

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v5, v5, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v4, v5

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v5, v5, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f1
    move v0, v1

    .line 333
    :goto_f2
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    array-length v3, v3

    if-ge v0, v3, :cond_125

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    aget-wide v4, v3, v0

    const-wide/16 v6, 0x0

    cmpl-double v3, v4, v6

    if-lez v3, :cond_122

    const-string v3, "\n %s %.0f%%"

    new-array v4, v11, [Ljava/lang/Object;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    aget-object v5, v5, v0

    aput-object v5, v4, v1

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    aget-wide v8, v5, v0

    mul-double/2addr v6, v8

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v10

    invoke-static {v3, v4}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_122
    add-int/lit8 v0, v0, 0x1

    goto :goto_f2

    .line 334
    :cond_125
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    const-wide/16 v6, 0x1f4

    .line 176
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-nez v0, :cond_7

    .line 188
    :cond_6
    :goto_6
    return-void

    .line 178
    :cond_7
    :try_start_7
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    .line 179
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    .line 180
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v6

    if-ltz v2, :cond_23

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 181
    :cond_23
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dps()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    .line 182
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_36

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->follow(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 183
    :cond_36
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModTestRange;->tick(Lfr/testudo/spacecorsair/business/Element;J)V

    .line 184
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    if-eqz v2, :cond_6

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastShow:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v6

    if-ltz v2, :cond_6

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastShow:J

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->text()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->show(Ljava/lang/String;)V
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_50} :catch_51

    goto :goto_6

    .line 185
    :catch_51
    move-exception v0

    .line 186
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tick "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6
.end method

.method static wall()J
    .registers 4

    .prologue
    .line 74
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method
