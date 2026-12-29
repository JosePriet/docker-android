.class final Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;
.super Ljava/lang/Object;
.source "ModStationGuns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModStationGuns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hull"
.end annotation


# instance fields
.field bar:Lfr/testudo/spacecorsair/display/hud/InfoBarEnnemis;

.field disabled:Z

.field left:F

.field wait:J


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    return-void
.end method


# virtual methods
.method hit(F)V
    .registers 4

    .prologue
    .line 163
    const v0, 0x3dcccccd    # 0.1f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    sub-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    .line 164
    const-wide/32 v0, 0x2bf20

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->wait:J

    .line 165
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    const v1, 0x3dcd013b    # 0.1001f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1d

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    .line 166
    :cond_1d
    return-void
.end method

.method repair(J)V
    .registers 8

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    .line 169
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->wait:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 170
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->wait:J

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->wait:J

    .line 171
    sub-long v0, p1, v0

    .line 172
    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    long-to-float v0, v0

    const v1, 0x48927c00    # 300000.0f

    div-float/2addr v0, v1

    add-float/2addr v0, v2

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    .line 173
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_26

    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    .line 174
    :cond_26
    return-void
.end method
