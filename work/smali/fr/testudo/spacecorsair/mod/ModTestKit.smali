.class public final Lfr/testudo/spacecorsair/mod/ModTestKit;
.super Ljava/lang/Object;
.source "ModTestKit.java"


# static fields
.field static final BUCKETS:I = 0x32

.field static final BUCKET_MS:I = 0x64

.field static final DOOM_GAP_MS:J = 0x9c4L

.field static final FAM:[Ljava/lang/String;

.field static final POLL_MS:J = 0x1f4L

.field static final TAG:Ljava/lang/String; = "ModTestKit"

.field static final WINDOW_MS:J = 0x1388L

.field static final amt:[D

.field static final byFam:[D

.field static clock:J

.field static dealt:D

.field static died:Z

.field static dir:Ljava/io/File;

.field static doomAt:J

.field static doomPct:F

.field static dummy:Z

.field static hits:I

.field static label:Ljava/lang/String;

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

    .line 52
    new-array v0, v2, [D

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    .line 56
    new-array v0, v1, [D

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    .line 57
    new-array v0, v1, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    .line 64
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 65
    const-wide/32 v0, 0x2bf20

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    .line 306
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
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active()Z
    .registers 1

    .prologue
    .line 74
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

    .line 146
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    if-ltz p1, :cond_12

    if-ge p1, v0, :cond_12

    :goto_8
    aget-wide v2, v1, p1

    float-to-double v4, p0

    add-double/2addr v2, v4

    aput-wide v2, v1, p1

    .line 147
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->bucket(F)V

    .line 148
    return-void

    :cond_12
    move p1, v0

    .line 146
    goto :goto_8
.end method

.method static atomic(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 342
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 343
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_61

    .line 344
    :try_start_21
    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_5c

    :try_start_31
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 345
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_5b

    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rename failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    :cond_5b
    :goto_5b
    return-void

    .line 344
    :catchall_5c
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_61} :catch_61

    .line 346
    :catch_61
    move-exception v0

    .line 347
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "write "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5b
.end method

.method static avg()D
    .registers 6

    .prologue
    const-wide/16 v0, 0x0

    .line 304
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
    .line 139
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    if-eqz v0, :cond_5

    .line 143
    :goto_4
    return-void

    .line 140
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    .line 141
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 142
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    goto :goto_4
.end method

.method private static bucket(F)V
    .registers 9

    .prologue
    .line 151
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->begin()V

    .line 152
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    .line 153
    const-wide/16 v2, 0x32

    rem-long v2, v0, v2

    long-to-int v2, v2

    .line 154
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aget-wide v4, v3, v2

    cmp-long v3, v4, v0

    if-eqz v3, :cond_1f

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    aput-wide v0, v3, v2

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    const-wide/16 v4, 0x0

    aput-wide v4, v0, v2

    .line 155
    :cond_1f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    aget-wide v4, v0, v2

    float-to-double v6, p0

    add-double/2addr v4, v6

    aput-wide v4, v0, v2

    .line 156
    return-void
.end method

.method static clearTarget()V
    .registers 1

    .prologue
    .line 267
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_f

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/Element;->remove()V

    .line 268
    :cond_f
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 269
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 270
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 271
    return-void
.end method

.method static ctx()Landroid/content/Context;
    .registers 1

    .prologue
    .line 200
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/Main;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v5, 0x0

    .line 78
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v2

    if-eqz v2, :cond_21

    if-eqz p0, :cond_21

    cmpg-float v2, p1, v5

    if-lez v2, :cond_21

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v2, :cond_21

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->invincible:Z

    if-nez v2, :cond_21

    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v2, v2, v5

    if-lez v2, :cond_21

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v2, :cond_22

    .line 98
    :cond_21
    :goto_21
    return-void

    .line 80
    :cond_22
    :try_start_22
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v2, :cond_a5

    move v3, v0

    .line 81
    :goto_27
    iget v2, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_a7

    move v2, v0

    .line 82
    :goto_2e
    if-eqz v3, :cond_a9

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_a9

    .line 83
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 84
    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v4, 0x3f7fbe77    # 0.999f

    mul-float/2addr v1, v4

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_b6

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    move v1, v0

    .line 88
    :goto_4b
    if-eqz p2, :cond_7e

    iget-boolean v0, p2, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_7e

    .line 89
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 90
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_71

    invoke-static {p3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->doom(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z

    move-result v0

    if-nez v0, :cond_71

    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v1

    iget v5, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    .line 91
    :cond_71
    if-nez p3, :cond_b1

    const/16 v0, 0xb

    :goto_75
    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->add(FI)V

    .line 92
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    float-to-double v0, v1

    add-double/2addr v0, v4

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 94
    :cond_7e
    if-eqz v3, :cond_21

    if-eqz v2, :cond_21

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-nez v0, :cond_21

    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_89} :catch_8a

    goto :goto_21

    .line 95
    :catch_8a
    move-exception v0

    .line 96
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

    goto/16 :goto_21

    :cond_a5
    move v3, v1

    .line 80
    goto :goto_27

    :cond_a7
    move v2, v1

    .line 81
    goto :goto_2e

    .line 86
    :cond_a9
    :try_start_a9
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    move v1, v0

    goto :goto_4b

    .line 91
    :cond_b1
    invoke-static {p3, p2}, Lfr/testudo/spacecorsair/mod/ModScars;->family(Lfr/testudo/spacecorsair/business/projectiles/Projectile;Lfr/testudo/spacecorsair/business/Element;)I
    :try_end_b4
    .catch Ljava/lang/Throwable; {:try_start_a9 .. :try_end_b4} :catch_8a

    move-result v0

    goto :goto_75

    :cond_b6
    move v1, v0

    goto :goto_4b
.end method

.method static dir()Ljava/io/File;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 190
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir:Ljava/io/File;

    if-eqz v1, :cond_8

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir:Ljava/io/File;

    .line 197
    :goto_7
    return-object v0

    .line 192
    :cond_8
    :try_start_8
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->ctx()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_10} :catch_62

    move-result-object v0

    .line 193
    :goto_11
    if-nez v0, :cond_1b

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->ctx()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 194
    :cond_1b
    new-instance v1, Ljava/io/File;

    const-string v2, "testkit"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot create "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_46
    const-string v0, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dir "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    sput-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir:Ljava/io/File;

    move-object v0, v1

    goto :goto_7

    .line 192
    :catch_62
    move-exception v1

    goto :goto_11
.end method

.method private static doom(Lfr/testudo/spacecorsair/business/projectiles/Projectile;)Z
    .registers 2

    .prologue
    .line 136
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
    .line 296
    const-wide/16 v0, 0x0

    .line 297
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v4, 0x64

    div-long v4, v2, v4

    .line 298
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

    .line 299
    :cond_2b
    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    const-wide v2, 0x40b3880000000000L    # 5000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method static fi(Ljava/lang/String;)I
    .registers 4

    .prologue
    .line 237
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_20

    .line 238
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

    .line 237
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 239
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
    .registers 5

    .prologue
    .line 286
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 287
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->json(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 288
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "result "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    const-string v1, "result.json"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->atomic(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    const-string v0, "win"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 291
    :goto_2f
    return-void

    .line 290
    :cond_30
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto :goto_2f
.end method

.method private static varargs fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 321
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static follow(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 175
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_56

    .line 176
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z

    if-nez v0, :cond_11

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_17

    :cond_11
    const-string v0, "win"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    .line 184
    :cond_16
    :goto_16
    return-void

    .line 177
    :cond_17
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->died:Z

    if-nez v0, :cond_25

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->pilot:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    if-ne p0, v0, :cond_25

    iget v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2b

    :cond_25
    const-string v0, "loss"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 178
    :cond_2b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_3f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    if-ne v0, v1, :cond_3f

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_45

    :cond_3f
    const-string v0, "aborted"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 179
    :cond_45
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long/2addr v0, v2

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    const-string v0, "timeout"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;)V

    goto :goto_16

    .line 182
    :cond_56
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->removed:Z

    if-nez v0, :cond_66

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    if-eq v0, v1, :cond_6d

    :cond_66
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    goto :goto_16

    .line 183
    :cond_6d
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
    .line 102
    if-eqz p0, :cond_10

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-ne p0, v0, :cond_10

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_10

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-nez v0, :cond_11

    .line 104
    :cond_10
    :goto_10
    return-void

    .line 103
    :cond_11
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->life:F

    sub-float/2addr v0, p1

    iget v1, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_10

    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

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

    .line 324
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    if-eqz v0, :cond_124

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    sub-long/2addr v0, v4

    long-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v4

    .line 325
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

    .line 326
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

    .line 327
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

    .line 328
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

    .line 329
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

    .line 330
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

    .line 331
    const-string v0, ",\"byFamily\":{"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v3

    .line 332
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

    .line 324
    :cond_124
    const-wide/16 v0, 0x0

    goto/16 :goto_17

    .line 326
    :cond_128
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_56

    .line 330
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

    .line 332
    :cond_13d
    const-string v1, ""

    goto :goto_fc

    .line 333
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

.method static playerDied()V
    .registers 1

    .prologue
    .line 134
    const/4 v0, 0x1

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->died:Z

    return-void
.end method

.method static poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 7

    .prologue
    .line 203
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v1

    const-string v2, "cmd"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v2

    const-string v3, "cmd.run"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 214
    :cond_22
    return-void

    .line 205
    :cond_23
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 207
    :try_start_28
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_32} :catch_4f

    .line 208
    :cond_32
    :goto_32
    :try_start_32
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7f

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_32

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_49
    .catchall {:try_start_32 .. :try_end_49} :catchall_4a

    goto :goto_32

    :catchall_4a
    move-exception v0

    :try_start_4b
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    throw v0
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_4f} :catch_4f

    .line 209
    :catch_4f
    move-exception v0

    .line 210
    const-string v3, "ModTestKit"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cmd read "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :goto_68
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 213
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    goto :goto_6f

    .line 208
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_82} :catch_4f

    goto :goto_68
.end method

.method static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/16 v4, 0x22

    .line 337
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

.method static reset()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    .line 274
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->started:Z

    .line 275
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 276
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wallStart:J

    .line 277
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 278
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    .line 279
    const/4 v0, 0x0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->wouldKill:I

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 280
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[D

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 281
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->tick:[J

    const-wide/16 v2, -0x1

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    .line 282
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->amt:[D

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 283
    return-void
.end method

.method static run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 217
    const-string v2, "\\s+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 218
    aget-object v3, v2, v0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 219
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

    .line 221
    :try_start_28
    const-string v4, "reset"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 233
    :cond_33
    :goto_33
    return-void

    .line 222
    :cond_34
    const-string v4, "meter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_af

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

    .line 229
    :catch_57
    move-exception v0

    .line 230
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    const-string v1, "result.json"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"result\":\"error\",\"cmd\":"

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

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->atomic(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    .line 223
    :cond_af
    :try_start_af
    const-string v0, "timeout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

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

    goto/16 :goto_33

    .line 224
    :cond_cb
    const-string v0, "dump"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7

    const-string v1, "dump.json"

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_e4

    const-string v0, "running"

    :goto_db
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->json(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->atomic(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_33

    :cond_e4
    const-string v0, "dump"

    goto :goto_db

    .line 225
    :cond_e7
    const-string v0, "speed"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f4

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->cmd([Ljava/lang/String;)V

    goto/16 :goto_33

    .line 226
    :cond_f4
    const-string v0, "clear"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_101

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto/16 :goto_33

    .line 227
    :cond_101
    const-string v0, "boss"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11c

    :cond_111
    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p0, v0, v2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z[Ljava/lang/String;)V

    goto/16 :goto_33

    .line 228
    :cond_11c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unknown command"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_124
    .catch Ljava/lang/Throwable; {:try_start_af .. :try_end_124} :catch_57
.end method

.method static secs()D
    .registers 4

    .prologue
    .line 302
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
    .line 121
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-lez v0, :cond_13

    if-eqz p0, :cond_13

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-nez v0, :cond_13

    if-nez p1, :cond_14

    .line 126
    :cond_13
    :goto_13
    return-void

    .line 122
    :cond_14
    iget-object v0, p1, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/Mod;->creditKiller(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    .line 123
    if-eqz v0, :cond_13

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_13

    .line 124
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    float-to-double v2, p2

    add-double/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->shield:D

    .line 125
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->bucket(F)V

    goto :goto_13
.end method

.method static show(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 353
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 354
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModTestKit$1;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 386
    :goto_c
    return-void

    .line 383
    :catch_d
    move-exception v0

    .line 384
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

    .line 108
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-eqz v0, :cond_13

    if-eqz p0, :cond_13

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_13

    if-eqz p1, :cond_13

    cmpg-float v0, p2, v4

    if-gtz v0, :cond_14

    .line 117
    :cond_13
    :goto_13
    return-void

    .line 109
    :cond_14
    iget v0, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_40

    .line 110
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x9c4

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    sput v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    .line 111
    :cond_27
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomAt:J

    .line 112
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v1, p2

    iget v2, p1, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    .line 113
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->doomPct:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxDoomPct:F

    .line 115
    :cond_40
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    float-to-double v2, p2

    add-double/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:D

    .line 116
    const/16 v0, 0x9

    invoke-static {p2, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->add(FI)V

    goto :goto_13
.end method

.method static spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;Z[Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 244
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not in co-op"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 245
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

    .line 246
    :cond_2b
    aget-object v0, p2, v1

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestRange;->cls(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_7e

    const/4 v0, 0x2

    .line 247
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

    .line 248
    array-length v3, p2

    add-int/lit8 v7, v0, 0x2

    if-le v3, v7, :cond_80

    add-int/lit8 v0, v0, 0x2

    aget-object v0, p2, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    .line 249
    :goto_59
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    .line 250
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 251
    new-instance v3, Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v0, v7

    iget-object v7, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v7, v7, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v3, v0, v7}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    .line 252
    if-ltz v4, :cond_83

    invoke-static {v4, v5, v6, v3, p1}, Lfr/testudo/spacecorsair/mod/ModTestRange;->spawn(IIILfr/testudo/spacecorsair/engine/Vector2;Z)Lfr/testudo/spacecorsair/business/Element;

    move-result-object v0

    move-object v3, v0

    .line 253
    :goto_74
    if-nez v3, :cond_89

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "spawn failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7e
    move v0, v1

    .line 246
    goto :goto_34

    .line 248
    :cond_80
    const/high16 v0, 0x44af0000    # 1400.0f

    goto :goto_59

    .line 252
    :cond_83
    invoke-static {v5, v6, v3}, Lfr/testudo/spacecorsair/mod/ModCapitals;->spawnBoss(IILfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    move-result-object v0

    move-object v3, v0

    goto :goto_74

    .line 254
    :cond_89
    sput-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 255
    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    .line 256
    if-nez p1, :cond_119

    move v0, v1

    :goto_90
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 257
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->targetDown:Z

    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->died:Z

    .line 258
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModTestKit;->pilot:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    .line 259
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->level:Ljava/lang/Object;

    .line 260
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

    if-ltz v4, :cond_11c

    aget-object v0, p2, v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_c1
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

    .line 261
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    .line 262
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_ee

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->begin()V

    .line 263
    :cond_ee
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

    .line 264
    return-void

    :cond_119
    move v0, v2

    .line 256
    goto/16 :goto_90

    .line 260
    :cond_11c
    const-string v0, "flagship"

    goto :goto_c1
.end method

.method static taken(F)V
    .registers 5

    .prologue
    .line 130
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

    .line 131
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

    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 310
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1d

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 311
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

    .line 312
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

    .line 313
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

    .line 314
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

    .line 315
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

    .line 316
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

    .line 317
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

    .line 318
    :cond_125
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 12

    .prologue
    const-wide/16 v6, 0x1f4

    .line 160
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-nez v0, :cond_7

    .line 172
    :cond_6
    :goto_6
    return-void

    .line 162
    :cond_7
    :try_start_7
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->clock:J

    .line 163
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->wall()J

    move-result-wide v0

    .line 164
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v6

    if-ltz v2, :cond_23

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 165
    :cond_23
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dps()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:D

    .line 166
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_36

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->follow(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 167
    :cond_36
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    invoke-static {v2, p1, p2}, Lfr/testudo/spacecorsair/mod/ModTestRange;->tick(Lfr/testudo/spacecorsair/business/Element;J)V

    .line 168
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

    .line 169
    :catch_51
    move-exception v0

    .line 170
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
    .line 72
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method
