.class final Lfr/testudo/spacecorsair/mod/ModDrones$Slot;
.super Ljava/lang/Object;
.source "ModDrones.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModDrones;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slot"
.end annotation


# instance fields
.field down:Z

.field e:Lfr/testudo/spacecorsair/mod/ModDrones$Drone;

.field hp:F

.field hp0:F

.field hpMax:F

.field final k:I

.field left:J

.field reload:J

.field rot:F

.field since:J

.field state:I

.field tgt:Lfr/testudo/spacecorsair/business/Element;

.field total:J

.field final trail:[F

.field trailN:I

.field tx:F

.field ty:F

.field vx:F

.field vy:F

.field x:F

.field y:F


# direct methods
.method constructor <init>(I)V
    .registers 3

    .prologue
    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const/4 v0, 0x0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->state:I

    .line 165
    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->trail:[F

    .line 167
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModDrones$Slot;->k:I

    return-void
.end method
