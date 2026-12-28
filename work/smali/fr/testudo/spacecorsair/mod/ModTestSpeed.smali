.class final Lfr/testudo/spacecorsair/mod/ModTestSpeed;
.super Ljava/lang/Object;
.source "ModTestSpeed.java"


# static fields
.field static final MAX_STEP_MS:J = 0x64L

.field static speed:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 14
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->speed:F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cmd([Ljava/lang/String;)V
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 18
    array-length v0, p0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_35

    move v0, v1

    .line 19
    :goto_7
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_e

    move v0, v1

    .line 20
    :cond_e
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->speed:F

    .line 21
    const-string v0, "ModTestKit"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "speed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->speed:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    return-void

    .line 18
    :cond_35
    const/4 v0, 0x1

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    goto :goto_7
.end method

.method static scale(J)J
    .registers 6

    .prologue
    .line 26
    sget v0, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->speed:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-lez v0, :cond_14

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_14

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTestKit;->active()Z

    move-result v0

    if-nez v0, :cond_15

    .line 27
    :cond_14
    :goto_14
    return-wide p0

    :cond_15
    const-wide/16 v0, 0x64

    long-to-float v2, p0

    sget v3, Lfr/testudo/spacecorsair/mod/ModTestSpeed;->speed:F

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    goto :goto_14
.end method
