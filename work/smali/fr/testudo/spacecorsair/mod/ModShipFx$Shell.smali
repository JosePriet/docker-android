.class final Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;
.super Ljava/lang/Object;
.source "ModShipFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModShipFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shell"
.end annotation


# instance fields
.field breakAt:J

.field breakDeg:F

.field frac:F

.field hitAt:J

.field hitDeg:F

.field strength:F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const-wide/high16 v0, -0x2000000000000000L    # -2.6815615859885194E154

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitAt:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakAt:J

    return-void
.end method


# virtual methods
.method breaking(J)Z
    .registers 8

    .prologue
    .line 49
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakAt:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_12

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x352

    cmp-long v0, v0, v2

    if-gez v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method ripple(J)Z
    .registers 8

    .prologue
    .line 48
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitAt:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_12

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x208

    cmp-long v0, v0, v2

    if-gez v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method update(FFJ)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 52
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->frac:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_17

    cmpg-float v0, p1, v1

    if-gtz v0, :cond_17

    .line 53
    iput-wide p3, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakAt:J

    .line 54
    invoke-virtual {p0, p3, p4}, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->ripple(J)Z

    move-result v0

    if-eqz v0, :cond_15

    iget p2, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->hitDeg:F

    :cond_15
    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->breakDeg:F

    .line 56
    :cond_17
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModShipFx$Shell;->frac:F

    .line 57
    return-void
.end method
