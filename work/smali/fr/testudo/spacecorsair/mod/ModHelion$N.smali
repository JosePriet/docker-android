.class final Lfr/testudo/spacecorsair/mod/ModHelion$N;
.super Ljava/lang/Object;
.source "ModHelion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModHelion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "N"
.end annotation


# instance fields
.field big:Z

.field clock:J

.field combatAt:J

.field lastFire:J

.field final left:[J

.field final ph:[I

.field rippleAt:J

.field rippleOut:Z

.field seenAt:J

.field stage:I

.field veiled:Z

.field wasVeiled:Z


# direct methods
.method constructor <init>()V
    .registers 5

    .prologue
    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    const/4 v1, 0x1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->stage:I

    .line 193
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->lastFire:J

    .line 194
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->combatAt:J

    .line 196
    new-array v0, v1, [I

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->ph:[I

    .line 197
    new-array v0, v1, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->left:[J

    .line 198
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModHelion$N;->rippleAt:J

    return-void
.end method
