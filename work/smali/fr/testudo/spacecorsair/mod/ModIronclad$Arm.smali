.class final Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;
.super Ljava/lang/Object;
.source "ModIronclad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Arm"
.end annotation


# instance fields
.field final aim:[F

.field bands:I

.field checked:J

.field cls:I

.field downs:I

.field droneHits:I

.field final flash:[J

.field frac:F

.field guns:I

.field hu:F

.field hv:F

.field pending:I

.field final player:Z

.field final reload:[J

.field shots:I

.field final tracer:[J

.field final tx:[F

.field final ty:[F


# direct methods
.method constructor <init>(Z)V
    .registers 12

    .prologue
    const-wide/32 v8, -0x186a0

    const/16 v6, 0x8

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->frac:F

    .line 162
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->cls:I

    .line 163
    new-array v0, v6, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    .line 164
    new-array v0, v6, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    new-array v0, v6, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    new-array v0, v6, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tracer:[J

    .line 165
    new-array v0, v6, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tx:[F

    new-array v0, v6, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->ty:[F

    .line 168
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->player:Z

    .line 169
    const/4 v0, 0x0

    :goto_2a
    if-ge v0, v6, :cond_45

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->reload:[J

    const-wide/16 v2, 0x96

    int-to-long v4, v0

    mul-long/2addr v2, v4

    aput-wide v2, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->flash:[J

    aput-wide v8, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->tracer:[J

    aput-wide v8, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Arm;->aim:[F

    const/high16 v2, 0x7fc00000    # Float.NaN

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 170
    :cond_45
    return-void
.end method
