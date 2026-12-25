.class public final Lfr/testudo/spacecorsair/mod/ModTestKit;
.super Ljava/lang/Object;
.source "ModTestKit.java"


# static fields
.field static final FAM:[Ljava/lang/String;

.field static final FAMS:I = 0x6

.field static final POLL_MS:J = 0x1f4L

.field static final RING:I = 0x200

.field static final TAG:Ljava/lang/String; = "ModTestKit"

.field static final WINDOW_MS:J = 0x1388L

.field static final byFam:[F

.field static dealt:F

.field static dummy:Z

.field static hits:I

.field static label:Ljava/lang/String;

.field static lastPoll:J

.field static lastShow:J

.field static maxHitPct:F

.field static meter:Z

.field static peakDps:F

.field static final ra:[F

.field static rh:I

.field static final rt:[J

.field static running:Z

.field static start:J

.field static taken:F

.field static target:Lfr/testudo/spacecorsair/business/Element;

.field static timeoutMs:J

.field static view:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v1, 0x200

    const/4 v2, 0x7

    .line 47
    new-array v0, v2, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    .line 51
    new-array v0, v1, [J

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->rt:[J

    .line 52
    new-array v0, v1, [F

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->ra:[F

    .line 58
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 59
    const-wide/32 v0, 0x2bf20

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    .line 206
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

    const-string v2, "other"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static atomic(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 245
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 246
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_5d

    .line 247
    :try_start_21
    const-string v3, "UTF-8"

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_58

    :try_start_31
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 248
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_57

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

    .line 252
    :cond_57
    :goto_57
    return-void

    .line 247
    :catchall_58
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_5d
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_5d} :catch_5d

    .line 249
    :catch_5d
    move-exception v0

    .line 250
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

    goto :goto_57
.end method

.method static clearTarget()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 177
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_e

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    const/4 v1, 0x0

    iput v1, v0, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 178
    :cond_e
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 179
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 180
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    .line 181
    return-void
.end method

.method static ctx()Landroid/content/Context;
    .registers 1

    .prologue
    .line 122
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/Main;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static dir()Ljava/io/File;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 115
    :try_start_1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->ctx()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_9} :catch_1f

    move-result-object v0

    .line 116
    :goto_a
    if-nez v0, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->ctx()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 117
    :cond_14
    new-instance v1, Ljava/io/File;

    const-string v2, "testkit"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 119
    return-object v1

    .line 115
    :catch_1f
    move-exception v1

    goto :goto_a
.end method

.method static dps(J)F
    .registers 8

    .prologue
    .line 201
    const/4 v0, 0x0

    .line 202
    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x200

    if-ge v1, v2, :cond_24

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->rt:[J

    aget-wide v2, v2, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->rt:[J

    aget-wide v2, v2, v1

    sub-long v2, p0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gtz v2, :cond_21

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->ra:[F

    aget v2, v2, v1

    add-float/2addr v0, v2

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 203
    :cond_24
    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    return v0
.end method

.method static fi(Ljava/lang/String;)I
    .registers 4

    .prologue
    .line 158
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 159
    :cond_4
    return v0

    .line 158
    :catch_5
    move-exception v0

    .line 159
    const/4 v0, 0x0

    :goto_7
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    array-length v1, v1

    if-ge v0, v1, :cond_1b

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v1, v1, v0

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 160
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "faction "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static finish(Ljava/lang/String;J)V
    .registers 4

    .prologue
    .line 193
    const/4 v0, 0x0

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 194
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->write(Ljava/lang/String;J)V

    .line 195
    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 196
    return-void
.end method

.method static json(Ljava/lang/String;J)Ljava/lang/String;
    .registers 10

    .prologue
    const/16 v6, 0x22

    const/4 v1, 0x0

    .line 221
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_af

    move v0, v1

    .line 222
    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    const-string v3, "\"result\":\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\",\"label\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 224
    const-string v3, ",\"seconds\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"dealt\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"taken\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 225
    const-string v3, ",\"avgDps\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    cmpl-float v4, v0, v1

    if-lez v4, :cond_5a

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    div-float/2addr v1, v0

    :cond_5a
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"peakDps\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 226
    const-string v0, ",\"hits\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"maxHitPct\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 227
    const-string v0, ",\"byFamily\":{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    const/4 v0, 0x0

    move v1, v0

    :goto_87
    const/4 v0, 0x6

    if-gt v1, v0, :cond_bc

    if-lez v1, :cond_b9

    const-string v0, ","

    :goto_8e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    aget v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_87

    .line 221
    :cond_af
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long v2, p1, v2

    long-to-float v0, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    goto/16 :goto_c

    .line 228
    :cond_b9
    const-string v0, ""

    goto :goto_8e

    .line 229
    :cond_bc
    const-string v0, "},\"playerLevel\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV34;->playerLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    const/16 v0, 0x7d

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static onHit(Lfr/testudo/spacecorsair/business/Element;FFLfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 13

    .prologue
    const/4 v1, 0x6

    const/4 v8, 0x0

    .line 68
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_c

    if-eqz p0, :cond_c

    cmpg-float v0, p2, v8

    if-gtz v0, :cond_d

    .line 86
    :cond_c
    :goto_c
    return-void

    .line 70
    :cond_d
    :try_start_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 71
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_1b

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 72
    :cond_1b
    if-nez p3, :cond_42

    const/4 v0, 0x0

    .line 73
    :goto_1e
    iget-boolean v4, p0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v4, :cond_45

    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:F

    add-float/2addr v0, p2

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:F
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_27} :catch_28

    goto :goto_c

    .line 83
    :catch_28
    move-exception v0

    .line 84
    const-string v1, "ModTestKit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c

    .line 72
    :cond_42
    :try_start_42
    iget-object v0, p3, Lfr/testudo/spacecorsair/business/projectiles/Projectile;->sender:Lfr/testudo/spacecorsair/business/Element;

    goto :goto_1e

    .line 74
    :cond_45
    if-eqz v0, :cond_c

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/business/Element;->isPlayer:Z

    if-eqz v0, :cond_c

    .line 75
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    add-float/2addr v0, p2

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    .line 76
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 77
    invoke-static {p3}, Lfr/testudo/spacecorsair/mod/ModWeapons;->familyOf(Ljava/lang/Object;)I

    move-result v0

    .line 78
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    if-ltz v0, :cond_8f

    if-ge v0, v1, :cond_8f

    :goto_60
    aget v1, v4, v0

    add-float/2addr v1, p2

    aput v1, v4, v0

    .line 79
    iget v0, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_79

    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v1, p2

    iget v4, p0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    .line 80
    :cond_79
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->rt:[J

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->rh:I

    aput-wide v2, v0, v1

    .line 81
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->ra:[F

    sget v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->rh:I

    aput p2, v0, v1

    .line 82
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->rh:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit16 v0, v0, 0x200

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->rh:I
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_8d} :catch_28

    goto/16 :goto_c

    :cond_8f
    move v0, v1

    .line 78
    goto :goto_60
.end method

.method static poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V
    .registers 7

    .prologue
    .line 125
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dir()Ljava/io/File;

    move-result-object v0

    const-string v2, "cmd"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_12

    .line 136
    :cond_11
    return-void

    .line 127
    :cond_12
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 129
    :try_start_17
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_21} :catch_3e

    .line 130
    :cond_21
    :goto_21
    :try_start_21
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_21

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_38
    .catchall {:try_start_21 .. :try_end_38} :catchall_39

    goto :goto_21

    :catchall_39
    move-exception v0

    :try_start_3a
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    throw v0
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3e} :catch_3e

    .line 131
    :catch_3e
    move-exception v0

    .line 132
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

    .line 134
    :goto_57
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 135
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V

    goto :goto_5e

    .line 130
    :cond_6e
    :try_start_6e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_6e .. :try_end_71} :catch_3e

    goto :goto_57
.end method

.method static reset()V
    .registers 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 184
    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 185
    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:F

    sput v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    .line 186
    sput v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    .line 187
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 188
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->rt:[J

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([JJ)V

    .line 189
    sput v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->rh:I

    .line 190
    return-void
.end method

.method static run(Lfr/testudo/spacecorsair/business/player/PlayerShip;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 139
    const-string v2, "\\s+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 140
    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 141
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

    .line 143
    :try_start_28
    const-string v4, "reset"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 154
    :cond_33
    :goto_33
    return-void

    .line 144
    :cond_34
    const-string v4, "meter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7d

    array-length v3, v2

    if-lt v3, v7, :cond_4a

    const/4 v3, 0x1

    aget-object v2, v2, v3

    const-string v3, "off"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    :cond_4a
    move v0, v1

    :cond_4b
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    if-nez v0, :cond_33

    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->show(Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_55} :catch_56

    goto :goto_33

    .line 150
    :catch_56
    move-exception v0

    .line 151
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

    .line 152
    invoke-static {p1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->writeError(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_33

    .line 145
    :cond_7d
    :try_start_7d
    const-string v0, "timeout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    const/4 v0, 0x1

    aget-object v0, v2, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    goto :goto_33

    .line 146
    :cond_92
    const-string v0, "dump"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v0, :cond_a8

    const-string v0, "running"

    :goto_a0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModTestKit;->write(Ljava/lang/String;J)V

    goto :goto_33

    :cond_a8
    const-string v0, "dump"

    goto :goto_a0

    .line 147
    :cond_ab
    const-string v0, "boss"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bb

    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e1

    :cond_bb
    const-string v0, "dummy"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v0, 0x1

    aget-object v0, v2, v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->fi(Ljava/lang/String;)I

    move-result v3

    const/4 v0, 0x2

    aget-object v0, v2, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    array-length v0, v2

    if-le v0, v8, :cond_de

    const/4 v0, 0x3

    aget-object v0, v2, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    :goto_d9
    invoke-static {p0, v1, v3, v4, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;ZIIF)V

    goto/16 :goto_33

    :cond_de
    const/high16 v0, 0x44af0000    # 1400.0f

    goto :goto_d9

    .line 148
    :cond_e1
    const-string v0, "clear"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    goto/16 :goto_33

    .line 149
    :cond_ee
    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown cmd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_106
    .catch Ljava/lang/Throwable; {:try_start_7d .. :try_end_106} :catch_56

    goto/16 :goto_33
.end method

.method static show(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 256
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 257
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModTestKit$1;

    invoke-direct {v1, p0, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_d

    .line 289
    :goto_c
    return-void

    .line 286
    :catch_d
    move-exception v0

    .line 287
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

.method static spawn(Lfr/testudo/spacecorsair/business/player/PlayerShip;ZIIF)V
    .registers 9

    .prologue
    const/4 v1, 0x1

    .line 164
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->clearTarget()V

    .line 165
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->reset()V

    .line 166
    new-instance v0, Lfr/testudo/spacecorsair/engine/Vector2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v2, v2, Lfr/testudo/spacecorsair/engine/Vector2;->x:F

    add-float/2addr v2, p4

    iget-object v3, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->position:Lfr/testudo/spacecorsair/engine/Vector2;

    iget v3, v3, Lfr/testudo/spacecorsair/engine/Vector2;->y:F

    invoke-direct {v0, v2, v3}, Lfr/testudo/spacecorsair/engine/Vector2;-><init>(FF)V

    .line 167
    const/16 v2, 0x28

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {p2, v2, v0}, Lfr/testudo/spacecorsair/mod/ModCapitals;->spawnBoss(IILfr/testudo/spacecorsair/engine/Vector2;)Lfr/testudo/spacecorsair/business/world/civil/GuardianCivilShip;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    .line 168
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-nez v0, :cond_31

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "spawn failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 169
    :cond_31
    sput-boolean p1, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    .line 170
    if-nez p1, :cond_68

    move v0, v1

    :goto_36
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    .line 171
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_6a

    const-string v0, "dummy "

    :goto_41
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModCapitals;->FACTIONS:[Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;

    aget-object v2, v2, p2

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModCapitals$Faction;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " L"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    .line 172
    sput-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    .line 173
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    .line 174
    return-void

    .line 170
    :cond_68
    const/4 v0, 0x0

    goto :goto_36

    .line 171
    :cond_6a
    const-string v0, "boss "

    goto :goto_41
.end method

.method static text(J)Ljava/lang/String;
    .registers 14

    .prologue
    const/high16 v11, 0x42c80000    # 100.0f

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 209
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_ee

    move v0, v1

    .line 210
    :goto_f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_27

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->label:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 212
    :cond_27
    const-string v5, "DPS %.0f  avg %.0f  peak %.0f\n"

    const/4 v2, 0x3

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dps(J)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v6, v3

    cmpl-float v2, v0, v1

    if-lez v2, :cond_f8

    sget v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    div-float/2addr v2, v0

    :goto_3d
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v6, v9

    sget v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v6, v10

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    const-string v2, "dealt %.0f  taken %.0f  %.1fs\n"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    sget v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v3

    sget v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->taken:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v10

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    const-string v0, "hits %d  max hit %.2f%%"

    new-array v2, v10, [Ljava/lang/Object;

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->hits:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v3

    sget v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->maxHitPct:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v2, v9

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v0, :cond_ba

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v0, v0, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_ba

    const-string v0, "\ntarget %.1f%%"

    new-array v2, v9, [Ljava/lang/Object;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v5, v5, Lfr/testudo/spacecorsair/business/Element;->life:F

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v5, v11

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v6, v6, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_ba
    move v0, v3

    .line 216
    :goto_bb
    const/4 v2, 0x6

    if-gt v0, v2, :cond_fb

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    aget v2, v2, v0

    cmpl-float v2, v2, v1

    if-lez v2, :cond_eb

    const-string v2, "\n %s %.0f%%"

    new-array v5, v10, [Ljava/lang/Object;

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->FAM:[Ljava/lang/String;

    aget-object v6, v6, v0

    aput-object v6, v5, v3

    sget-object v6, Lfr/testudo/spacecorsair/mod/ModTestKit;->byFam:[F

    aget v6, v6, v0

    mul-float/2addr v6, v11

    const/high16 v7, 0x3f800000    # 1.0f

    sget v8, Lfr/testudo/spacecorsair/mod/ModTestKit;->dealt:F

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_eb
    add-int/lit8 v0, v0, 0x1

    goto :goto_bb

    .line 209
    :cond_ee
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long v4, p0, v4

    long-to-float v0, v4

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    goto/16 :goto_f

    :cond_f8
    move v2, v1

    .line 212
    goto/16 :goto_3d

    .line 217
    :cond_fb
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static tick(Lfr/testudo/spacecorsair/business/player/PlayerShip;J)V
    .registers 11

    .prologue
    const-wide/16 v6, 0x1f4

    const/4 v5, 0x0

    .line 90
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-nez v0, :cond_8

    .line 108
    :cond_7
    :goto_7
    return-void

    .line 92
    :cond_8
    :try_start_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 93
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v6

    if-ltz v2, :cond_19

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastPoll:J

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->poll(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

    .line 94
    :cond_19
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->dps(J)F

    move-result v2

    .line 95
    sget v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_25

    sput v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->peakDps:F

    .line 96
    :cond_25
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    if-eqz v2, :cond_5e

    .line 97
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->dummy:Z

    if-eqz v2, :cond_4d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_4d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v3, v3, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4d

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v3, v3, Lfr/testudo/spacecorsair/business/Element;->maxLife:F

    iput v3, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    .line 98
    :cond_4d
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->running:Z

    if-eqz v2, :cond_5e

    .line 99
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->target:Lfr/testudo/spacecorsair/business/Element;

    iget v2, v2, Lfr/testudo/spacecorsair/business/Element;->life:F

    cmpg-float v2, v2, v5

    if-gtz v2, :cond_8f

    const-string v2, "win"

    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;J)V

    .line 104
    :cond_5e
    :goto_5e
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->meter:Z

    if-eqz v2, :cond_7

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastShow:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v6

    if-ltz v2, :cond_7

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModTestKit;->lastShow:J

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->text(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->show(Ljava/lang/String;)V
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_73} :catch_74

    goto :goto_7

    .line 105
    :catch_74
    move-exception v0

    .line 106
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

    goto/16 :goto_7

    .line 100
    :cond_8f
    if-eqz p0, :cond_9d

    :try_start_91
    iget v2, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->life:F

    cmpg-float v2, v2, v5

    if-gtz v2, :cond_9d

    const-string v2, "loss"

    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;J)V

    goto :goto_5e

    .line 101
    :cond_9d
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModTestKit;->start:J

    sub-long v2, v0, v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModTestKit;->timeoutMs:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_5e

    const-string v2, "timeout"

    invoke-static {v2, v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->finish(Ljava/lang/String;J)V
    :try_end_ac
    .catch Ljava/lang/Throwable; {:try_start_91 .. :try_end_ac} :catch_74

    goto :goto_5e
.end method

.method static write(Ljava/lang/String;J)V
    .registers 8

    .prologue
    .line 234
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModTestKit;->json(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 235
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

    .line 236
    const-string v1, "result.json"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModTestKit;->atomic(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    return-void
.end method

.method static writeError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 7

    .prologue
    .line 240
    const-string v0, "result.json"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"result\":\"error\",\"cmd\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    const-string v3, "\'"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\",\"error\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\""

    const-string v4, "\'"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModTestKit;->atomic(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    return-void
.end method
