.class final Lfr/testudo/spacecorsair/mod/ModPerf;
.super Ljava/lang/Object;
.source "ModPerf.java"


# static fields
.field static final MAX_MS:I = 0x3e8

.field static final REPORT_MS:J = 0x493e0L

.field static final SLOW_MS:I = 0x21

.field static final STALL_MS:I = 0x64

.field static final SWITCH_NAME:[Ljava/lang/String;

.field static final SWITCH_PREF:Ljava/lang/String; = "perf_switches"

.field private static dropBase:J

.field private static flightMs:J

.field private static frames:I

.field private static gaps:I

.field private static glAt:J

.field private static glErrors:I

.field private static final hist:[I

.field private static lastSample:J

.field private static maxDt:I

.field private static on:Z

.field private static onCheckAt:J

.field private static peakHeap:J

.field private static peakNative:J

.field private static slow:I

.field private static softBase:J

.field private static stalls:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 24
    const/16 v0, 0x3e9

    new-array v0, v0, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    .line 43
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "OFF"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "RADAR"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "INDEX"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "BOTH"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->SWITCH_NAME:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applySwitches()V
    .registers 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 48
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_3f

    .line 49
    :try_start_6
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "perf_switches"

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_10} :catch_36

    move-result v0

    and-int/lit8 v0, v0, 0x3

    .line 51
    :goto_13
    const-string v3, "corsair_perf_radar"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    or-int/lit8 v0, v0, 0x1

    .line 52
    :cond_1d
    const-string v3, "corsair_perf_index"

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3d

    or-int/lit8 v0, v0, 0x2

    move v3, v0

    .line 53
    :goto_28
    and-int/lit8 v0, v3, 0x1

    if-eqz v0, :cond_39

    move v0, v2

    :goto_2d
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_RADAR_BUFFER:Z

    .line 54
    and-int/lit8 v0, v3, 0x2

    if-eqz v0, :cond_3b

    :goto_33
    sput-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_FRAME_INDEX:Z

    .line 55
    return-void

    .line 49
    :catch_36
    move-exception v0

    move v0, v1

    goto :goto_13

    :cond_39
    move v0, v1

    .line 53
    goto :goto_2d

    :cond_3b
    move v2, v1

    .line 54
    goto :goto_33

    :cond_3d
    move v3, v0

    goto :goto_28

    :cond_3f
    move v0, v1

    goto :goto_13
.end method

.method static coop()Ljava/lang/String;
    .registers 2

    .prologue
    .line 136
    :try_start_0
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_7

    const-string v0, "no"

    :goto_6
    return-object v0

    :cond_7
    sget v0, Lfr/testudo/spacecorsair/mod/ModLan;->role:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    const-string v0, "host"

    goto :goto_6

    :cond_f
    const-string v0, "guest"
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_6

    :catch_12
    move-exception v0

    const-string v0, "?"

    goto :goto_6
.end method

.method static cycleSwitches()Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 61
    :try_start_1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "perf_switches"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x3

    .line 62
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "perf_switches"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_21} :catch_2d

    .line 64
    :goto_21
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->applySwitches()V

    .line 65
    const-wide/16 v2, 0x0

    sput-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->onCheckAt:J

    .line 66
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPerf;->SWITCH_NAME:[Ljava/lang/String;

    aget-object v0, v1, v0

    return-object v0

    .line 63
    :catch_2d
    move-exception v1

    goto :goto_21
.end method

.method static frame(JZ)V
    .registers 9

    .prologue
    const-wide/16 v4, 0x3e8

    .line 75
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->on()Z

    move-result v0

    if-eqz v0, :cond_e

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_f

    .line 96
    :cond_e
    :goto_e
    return-void

    .line 76
    :cond_f
    cmp-long v0, p0, v4

    if-lez v0, :cond_48

    .line 77
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->gaps:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->gaps:I

    .line 78
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    if-lez v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "before gap "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lfr/testudo/spacecorsair/mod/ModPerf;->gaps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-long v2, p0, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPerf;->report(Ljava/lang/String;)V

    goto :goto_e

    .line 81
    :cond_48
    if-nez p2, :cond_e

    .line 82
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    long-to-int v1, p0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 83
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    .line 84
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    add-long/2addr v0, p0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    .line 85
    const-wide/16 v0, 0x21

    cmp-long v0, p0, v0

    if-lez v0, :cond_6a

    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    .line 86
    :cond_6a
    const-wide/16 v0, 0x64

    cmp-long v0, p0, v0

    if-lez v0, :cond_76

    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    .line 87
    :cond_76
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    int-to-long v0, v0

    cmp-long v0, p0, v0

    if-lez v0, :cond_80

    long-to-int v0, p0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    .line 88
    :cond_80
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 89
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->lastSample:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v4

    if-ltz v2, :cond_b0

    .line 90
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->lastSample:J

    .line 91
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 92
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v0

    sub-long v0, v4, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    .line 93
    :try_start_a4
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J

    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_a4 .. :try_end_b0} :catch_c0

    .line 95
    :cond_b0
    :goto_b0
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_e

    const-string v0, "5 min"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPerf;->report(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 93
    :catch_c0
    move-exception v0

    goto :goto_b0
.end method

.method static gl(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 7

    .prologue
    .line 101
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    if-eqz v0, :cond_6

    if-nez p0, :cond_7

    .line 113
    :cond_6
    :goto_6
    return-void

    .line 102
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 103
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 104
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->glAt:J

    .line 106
    const/4 v0, 0x0

    :goto_18
    const/16 v1, 0x8

    if-ge v0, v1, :cond_6

    :try_start_1c
    invoke-static {}, Landroid/opengl/GLES10;->glGetError()I

    move-result v1

    if-eqz v1, :cond_6

    .line 107
    sget v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    .line 108
    sget v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    const/4 v3, 0x5

    if-gt v2, v3, :cond_49

    const-string v2, "ModPerf"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GL error 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_49} :catch_4c

    .line 106
    :cond_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 110
    :catch_4c
    move-exception v0

    goto :goto_6
.end method

.method static line(Ljava/lang/String;[IIIIIJJJIIIILjava/lang/String;)Ljava/lang/String;
    .registers 29

    .prologue
    .line 128
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "PERF %s: %.1f min, %d frames, p50 %d / p90 %d / p99 %d / max %d ms, over 33 ms %.1f%%, stalls %d, heap %d MB, native %d MB, GL errors %d, FX drops %d+%d, CCEF clears %d, quality %s, radar buffer %s, frame index %s, co-op %s"

    const/16 v2, 0x13

    new-array v6, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v6, v2

    const/4 v2, 0x1

    move-wide/from16 v0, p6

    long-to-double v8, v0

    const-wide v10, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v8, v10

    .line 130
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v2, 0x3

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    invoke-static {p1, p2, v8, v9}, Lfr/testudo/spacecorsair/mod/ModPerf;->pct([IID)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v2, 0x4

    const-wide v8, 0x3feccccccccccccdL    # 0.9

    invoke-static {p1, p2, v8, v9}, Lfr/testudo/spacecorsair/mod/ModPerf;->pct([IID)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v2, 0x5

    const-wide v8, 0x3fefae147ae147aeL    # 0.99

    invoke-static {p1, p2, v8, v9}, Lfr/testudo/spacecorsair/mod/ModPerf;->pct([IID)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v2, 0x6

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/4 v7, 0x7

    if-nez p2, :cond_c6

    const-wide/16 v2, 0x0

    :goto_5b
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v6, v7

    const/16 v2, 0x8

    .line 131
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0x9

    const/16 v3, 0x14

    shr-long v8, p8, v3

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xa

    const/16 v3, 0x14

    shr-long v8, p10, v3

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xb

    invoke-static/range {p12 .. p12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xc

    invoke-static/range {p13 .. p13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xd

    invoke-static/range {p14 .. p14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xe

    invoke-static/range {p15 .. p15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v2

    const/16 v2, 0xf

    aput-object p16, v6, v2

    const/16 v3, 0x10

    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_RADAR_BUFFER:Z

    if-eqz v2, :cond_cd

    const-string v2, "on"

    :goto_ad
    aput-object v2, v6, v3

    const/16 v3, 0x11

    .line 132
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModFx;->PERF_FRAME_INDEX:Z

    if-eqz v2, :cond_d0

    const-string v2, "on"

    :goto_b7
    aput-object v2, v6, v3

    const/16 v2, 0x12

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->coop()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v6, v2

    .line 128
    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 130
    :cond_c6
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    int-to-double v8, p3

    mul-double/2addr v2, v8

    int-to-double v8, p2

    div-double/2addr v2, v8

    goto :goto_5b

    .line 131
    :cond_cd
    const-string v2, "off"

    goto :goto_ad

    .line 132
    :cond_d0
    const-string v2, "off"

    goto :goto_b7
.end method

.method static on()Z
    .registers 6

    .prologue
    .line 30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 31
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->onCheckAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_2d

    .line 32
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->onCheckAt:J

    .line 33
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    .line 34
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-nez v0, :cond_1e

    const-string v0, "corsair_perf"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->testFlag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    .line 35
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->applySwitches()V

    .line 36
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    if-eqz v0, :cond_2d

    if-nez v1, :cond_2d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->reset()V

    .line 38
    :cond_2d
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    return v0

    .line 34
    :cond_30
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method static pct([IID)I
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 117
    if-gtz p1, :cond_4

    .line 123
    :cond_3
    :goto_3
    return v0

    .line 118
    :cond_4
    const-wide/16 v2, 0x1

    int-to-double v4, p1

    mul-double/2addr v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-long v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    const-wide/16 v2, 0x0

    .line 119
    :goto_13
    array-length v1, p0

    if-ge v0, v1, :cond_21

    .line 120
    aget v1, p0, v0

    int-to-long v6, v1

    add-long/2addr v2, v6

    .line 121
    cmp-long v1, v2, v4

    if-gez v1, :cond_3

    .line 119
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 123
    :cond_21
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method private static report(Ljava/lang/String;)V
    .registers 18

    .prologue
    .line 141
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-nez v0, :cond_47

    const-string v16, "Low"

    .line 142
    :goto_8
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    sget v2, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    sget v3, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    sget v4, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    sget v5, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    sget-wide v6, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    sget-wide v8, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    sget-wide v10, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J

    sget v12, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    sget-wide v14, Lfr/testudo/spacecorsair/mod/ModPerf;->dropBase:J

    long-to-int v13, v14

    sub-int v13, v0, v13

    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    sget-wide v14, Lfr/testudo/spacecorsair/mod/ModPerf;->softBase:J

    long-to-int v14, v14

    sub-int v14, v0, v14

    .line 143
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v15

    move-object/from16 v0, p0

    .line 142
    invoke-static/range {v0 .. v16}, Lfr/testudo/spacecorsair/mod/ModPerf;->line(Ljava/lang/String;[IIIIIJJJIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 144
    const-string v1, "ModPerf"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const-string v1, "perf"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v1, :cond_43

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->note(Ljava/lang/String;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_43} :catch_54

    .line 150
    :cond_43
    :goto_43
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->reset()V

    .line 151
    return-void

    .line 141
    :cond_47
    :try_start_47
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_51

    const-string v16, "High"

    goto :goto_8

    :cond_51
    const-string v16, "Medium"
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_53} :catch_54

    goto :goto_8

    .line 147
    :catch_54
    move-exception v0

    goto :goto_43
.end method

.method private static reset()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 154
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 155
    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    .line 156
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    .line 157
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    int-to-long v0, v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->dropBase:J

    .line 158
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    int-to-long v0, v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->softBase:J

    .line 159
    return-void
.end method

.method static switchLabel()Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v4, 0x0

    .line 70
    :try_start_1
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->SWITCH_NAME:[Ljava/lang/String;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "perf_switches"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    aget-object v0, v0, v1
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_12} :catch_13

    :goto_12
    return-object v0

    :catch_13
    move-exception v0

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->SWITCH_NAME:[Ljava/lang/String;

    aget-object v0, v0, v4

    goto :goto_12
.end method
