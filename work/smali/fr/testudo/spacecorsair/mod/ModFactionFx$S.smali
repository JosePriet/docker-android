.class final Lfr/testudo/spacecorsair/mod/ModFactionFx$S;
.super Ljava/lang/Object;
.source "ModFactionFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModFactionFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "S"
.end annotation


# instance fields
.field drainAt:J

.field dx:F

.field dy:F

.field fac:I

.field facAt:J

.field facetA:I

.field facetAt:J

.field facetB:I

.field firedAt:J

.field healAt:J

.field hitAt:J

.field hx:F

.field hy:F

.field life:F

.field nextEmber:J

.field nextFacet:J

.field nextPull:J

.field pullAt:J

.field seen:Z

.field shield:F

.field shiftAt:J

.field shifted:Z

.field spallAt:J

.field sweepAt:J

.field thrust:F

.field unveilAt:J

.field veiled:Z


# direct methods
.method constructor <init>()V
    .registers 5

    .prologue
    const/high16 v1, -0x40800000    # -1.0f

    const-wide/32 v2, -0x1869f

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->fac:I

    .line 58
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->hitAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->firedAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->healAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shiftAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->unveilAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->drainAt:J

    .line 59
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->sweepAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->spallAt:J

    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->pullAt:J

    .line 62
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->life:F

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->shield:F

    .line 65
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModFactionFx$S;->facetAt:J

    return-void
.end method
