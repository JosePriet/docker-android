.class final Lfr/testudo/spacecorsair/mod/ModPerf;
.super Ljava/lang/Object;
.source "ModPerf.java"


# static fields
.field static final MAX_MS:I = 0x3e8

.field static final REPORT_MS:J = 0x493e0L

.field static final SLOW_MS:I = 0x21

.field static final STALL_MS:I = 0x64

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
    .registers 1

    .prologue
    .line 24
    const/16 v0, 0x3e9

    new-array v0, v0, [I

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static frame(JZ)V
    .registers 9

    .prologue
    const-wide/16 v4, 0x3e8

    .line 42
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->on()Z

    move-result v0

    if-eqz v0, :cond_e

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_f

    .line 63
    :cond_e
    :goto_e
    return-void

    .line 43
    :cond_f
    cmp-long v0, p0, v4

    if-lez v0, :cond_48

    .line 44
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->gaps:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->gaps:I

    .line 45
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

    .line 48
    :cond_48
    if-nez p2, :cond_e

    .line 49
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    long-to-int v1, p0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 50
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    .line 51
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    add-long/2addr v0, p0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    .line 52
    const-wide/16 v0, 0x21

    cmp-long v0, p0, v0

    if-lez v0, :cond_6a

    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    .line 53
    :cond_6a
    const-wide/16 v0, 0x64

    cmp-long v0, p0, v0

    if-lez v0, :cond_76

    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    .line 54
    :cond_76
    sget v0, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    int-to-long v0, v0

    cmp-long v0, p0, v0

    if-lez v0, :cond_80

    long-to-int v0, p0

    sput v0, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    .line 55
    :cond_80
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 56
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->lastSample:J

    sub-long v2, v0, v2

    cmp-long v2, v2, v4

    if-ltz v2, :cond_b0

    .line 57
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->lastSample:J

    .line 58
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 59
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v0

    sub-long v0, v4, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    .line 60
    :try_start_a4
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J

    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_a4 .. :try_end_b0} :catch_c0

    .line 62
    :cond_b0
    :goto_b0
    sget-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_e

    const-string v0, "5 min"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPerf;->report(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 60
    :catch_c0
    move-exception v0

    goto :goto_b0
.end method

.method static gl(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 7

    .prologue
    .line 68
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    if-eqz v0, :cond_6

    if-nez p0, :cond_7

    .line 80
    :cond_6
    :goto_6
    return-void

    .line 69
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 70
    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_6

    .line 71
    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->glAt:J

    .line 73
    const/4 v0, 0x0

    :goto_18
    const/16 v1, 0x8

    if-ge v0, v1, :cond_6

    :try_start_1c
    invoke-static {}, Landroid/opengl/GLES10;->glGetError()I

    move-result v1

    if-eqz v1, :cond_6

    .line 74
    sget v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    .line 75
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

    .line 73
    :cond_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 77
    :catch_4c
    move-exception v0

    goto :goto_6
.end method

.method static line(Ljava/lang/String;[IIIIIJJJIIIILjava/lang/String;)Ljava/lang/String;
    .registers 29

    .prologue
    .line 95
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "PERF %s: %.1f min, %d frames, p50 %d / p90 %d / p99 %d / max %d ms, over 33 ms %.1f%%, stalls %d, heap %d MB, native %d MB, GL errors %d, FX drops %d+%d, CCEF clears %d, quality %s"

    const/16 v2, 0x10

    new-array v6, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v6, v2

    const/4 v2, 0x1

    move-wide/from16 v0, p6

    long-to-double v8, v0

    const-wide v10, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v8, v10

    .line 97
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

    if-nez p2, :cond_aa

    const-wide/16 v2, 0x0

    :goto_5b
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v6, v7

    const/16 v2, 0x8

    .line 98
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

    .line 95
    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 97
    :cond_aa
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    int-to-double v8, p3

    mul-double/2addr v2, v8

    int-to-double v8, p2

    div-double/2addr v2, v8

    goto :goto_5b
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

    if-lez v2, :cond_2a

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

    if-eqz v0, :cond_2d

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    .line 35
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    if-eqz v0, :cond_2a

    if-nez v1, :cond_2a

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->reset()V

    .line 37
    :cond_2a
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPerf;->on:Z

    return v0

    .line 34
    :cond_2d
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method static pct([IID)I
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 84
    if-gtz p1, :cond_4

    .line 90
    :cond_3
    :goto_3
    return v0

    .line 85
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

    .line 86
    :goto_13
    array-length v1, p0

    if-ge v0, v1, :cond_21

    .line 87
    aget v1, p0, v0

    int-to-long v6, v1

    add-long/2addr v2, v6

    .line 88
    cmp-long v1, v2, v4

    if-gez v1, :cond_3

    .line 86
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 90
    :cond_21
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method private static report(Ljava/lang/String;)V
    .registers 18

    .prologue
    .line 103
    :try_start_0
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModVfx;->quality()I

    move-result v0

    if-nez v0, :cond_47

    const-string v16, "Low"

    .line 104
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

    .line 105
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCcef;->clears()I

    move-result v15

    move-object/from16 v0, p0

    .line 104
    invoke-static/range {v0 .. v16}, Lfr/testudo/spacecorsair/mod/ModPerf;->line(Ljava/lang/String;[IIIIIJJJIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 106
    const-string v1, "ModPerf"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    const-string v1, "perf"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v1, :cond_43

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModQol;->note(Ljava/lang/String;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_43} :catch_54

    .line 112
    :cond_43
    :goto_43
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPerf;->reset()V

    .line 113
    return-void

    .line 103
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

    .line 109
    :catch_54
    move-exception v0

    goto :goto_43
.end method

.method private static reset()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 116
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModPerf;->hist:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 117
    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->glErrors:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->maxDt:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->slow:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->stalls:I

    sput v1, Lfr/testudo/spacecorsair/mod/ModPerf;->frames:I

    .line 118
    const-wide/16 v0, 0x0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakNative:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->peakHeap:J

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->flightMs:J

    .line 119
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->capDrops:I

    int-to-long v0, v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->dropBase:J

    .line 120
    sget v0, Lfr/testudo/spacecorsair/mod/ModFx;->softDrops:I

    int-to-long v0, v0

    sput-wide v0, Lfr/testudo/spacecorsair/mod/ModPerf;->softBase:J

    .line 121
    return-void
.end method
