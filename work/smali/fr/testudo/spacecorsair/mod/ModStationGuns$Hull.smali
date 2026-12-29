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


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    return-void
.end method


# virtual methods
.method hit(F)V
    .registers 4

    .prologue
    .line 131
    const v0, 0x3dcccccd    # 0.1f

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    sub-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    .line 132
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    const v1, 0x3dcd013b    # 0.1001f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_18

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    .line 133
    :cond_18
    return-void
.end method

.method repair(J)V
    .registers 8

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 136
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    long-to-float v1, p1

    const v2, 0x48927c00    # 300000.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    .line 137
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->left:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_19

    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModStationGuns$Hull;->disabled:Z

    .line 138
    :cond_19
    return-void
.end method
