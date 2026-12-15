.class final Lfr/testudo/spacecorsair/mod/ModParts$S;
.super Ljava/lang/Object;
.source "ModParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "S"
.end annotation


# instance fields
.field ang:F

.field ema:F

.field firedAt:J

.field last:J

.field launchAt:J

.field open:[F

.field shield:F

.field shieldUpAt:J

.field spin:F

.field sway:F

.field top:F

.field turn:F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const-wide/32 v0, -0x1869f

    .line 480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 481
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModParts$S;->firedAt:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModParts$S;->launchAt:J

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shieldUpAt:J

    .line 482
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModParts$S;->spin:F

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModParts$S;->shield:F

    return-void
.end method
