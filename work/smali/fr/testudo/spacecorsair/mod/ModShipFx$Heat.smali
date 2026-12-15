.class final Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;
.super Ljava/lang/Object;
.source "ModShipFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModShipFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Heat"
.end annotation


# instance fields
.field final at:[J

.field used:I

.field final value:[F

.field final x:[F

.field final y:[F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x4

    .line 372
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 373
    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->x:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->y:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->value:[F

    .line 374
    new-array v0, v1, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    return-void
.end method


# virtual methods
.method record(FFJ)V
    .registers 16

    .prologue
    const/4 v1, 0x0

    .line 382
    const/4 v4, -0x1

    .line 383
    const/high16 v2, 0x44610000    # 900.0f

    move v0, v1

    move v3, v1

    .line 384
    :goto_6
    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->used:I

    if-ge v0, v1, :cond_2d

    .line 385
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->x:[F

    aget v1, v1, v0

    sub-float/2addr v1, p1

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->y:[F

    aget v5, v5, v0

    sub-float/2addr v5, p2

    mul-float/2addr v1, v1

    mul-float/2addr v5, v5

    add-float/2addr v1, v5

    .line 386
    cmpg-float v5, v1, v2

    if-gez v5, :cond_60

    move v4, v0

    .line 387
    :goto_1c
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    aget-wide v6, v2, v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    aget-wide v8, v2, v3

    cmp-long v2, v6, v8

    if-gez v2, :cond_29

    move v3, v0

    .line 384
    :cond_29
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_6

    .line 389
    :cond_2d
    if-ltz v4, :cond_52

    move v3, v4

    .line 390
    :cond_30
    :goto_30
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->value:[F

    if-ltz v4, :cond_5e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->value:[F

    aget v0, v0, v3

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    aget-wide v4, v2, v3

    sub-long v4, p3, v4

    long-to-float v2, v4

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModShipFx;->heatAfter(FF)F

    move-result v0

    :goto_43
    aput v0, v1, v3

    .line 391
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->x:[F

    aput p1, v0, v3

    .line 392
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->y:[F

    aput p2, v0, v3

    .line 393
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    aput-wide p3, v0, v3

    .line 394
    return-void

    .line 389
    :cond_52
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->used:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_30

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->used:I

    add-int/lit8 v0, v3, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->used:I

    goto :goto_30

    .line 390
    :cond_5e
    const/4 v0, 0x0

    goto :goto_43

    :cond_60
    move v1, v2

    goto :goto_1c
.end method

.method visible(IJ)F
    .registers 10

    .prologue
    .line 378
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->value:[F

    aget v0, v0, p1

    const-wide/16 v2, 0x0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Heat;->at:[J

    aget-wide v4, v1, p1

    sub-long v4, p2, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    neg-long v2, v2

    long-to-float v1, v2

    const/high16 v2, 0x44960000    # 1200.0f

    div-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v0, v1

    return v0
.end method
