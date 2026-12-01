.class final Lfr/testudo/spacecorsair/mod/ModScars$State;
.super Ljava/lang/Object;
.source "ModScars.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModScars;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field final born:[J

.field final cell:[B

.field killFam:I

.field lastHp:F

.field n:I

.field next:I

.field nextArc:J

.field final pend:[F

.field final rot:[F

.field final share:[F

.field final size:[F

.field final u:[F

.field final v:[F


# direct methods
.method constructor <init>()V
    .registers 4

    .prologue
    const/16 v2, 0xb

    const/16 v1, 0x10

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-array v0, v2, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->share:[F

    .line 63
    new-array v0, v2, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->pend:[F

    .line 64
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->killFam:I

    .line 66
    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->u:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->v:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->size:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->rot:[F

    .line 67
    new-array v0, v1, [B

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->cell:[B

    .line 68
    new-array v0, v1, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->born:[J

    .line 69
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModScars$State;->lastHp:F

    return-void
.end method
