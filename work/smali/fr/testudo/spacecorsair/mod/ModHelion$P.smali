.class final Lfr/testudo/spacecorsair/mod/ModHelion$P;
.super Ljava/lang/Object;
.source "ModHelion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModHelion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "P"
.end annotation


# instance fields
.field aAcc:J

.field an:I

.field final ar:[F

.field final ax:[F

.field final ay:[F

.field clock:J

.field combatAt:J

.field flickAt:J

.field fs:F

.field fsHitAt:J

.field fsMax:F

.field kind:I

.field lastBreak:J

.field final left:[J

.field final ph:[I

.field rippleAt:J

.field rippleOut:Z

.field stage:I

.field thrustAt:J

.field ti:I

.field topFor:Ljava/lang/Object;

.field topSeen:F

.field final tt:[J

.field final tx:[F

.field final ty:[F

.field veiled:Z


# direct methods
.method constructor <init>()V
    .registers 7

    .prologue
    const/16 v5, 0x18

    const/4 v4, 0x3

    const/4 v1, 0x1

    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->stage:I

    .line 123
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->lastBreak:J

    .line 125
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->combatAt:J

    .line 126
    new-array v0, v1, [I

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ph:[I

    .line 127
    new-array v0, v1, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->left:[J

    .line 128
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fs:F

    .line 129
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->fsHitAt:J

    .line 132
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->rippleAt:J

    .line 134
    new-array v0, v4, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ax:[F

    new-array v0, v4, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ay:[F

    new-array v0, v4, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ar:[F

    .line 137
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->flickAt:J

    .line 138
    new-array v0, v5, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tx:[F

    new-array v0, v5, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->ty:[F

    .line 139
    new-array v0, v5, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$P;->tt:[J

    return-void
.end method
