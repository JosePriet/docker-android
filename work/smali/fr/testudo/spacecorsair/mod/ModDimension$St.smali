.class final Lfr/testudo/spacecorsair/mod/ModDimension$St;
.super Ljava/lang/Object;
.source "ModDimension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModDimension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "St"
.end annotation


# instance fields
.field brood:Z

.field drops:I

.field energy:F

.field hits:I

.field hitsLog:I

.field last:J

.field lastHit:J

.field left:J

.field lostAcc:F

.field lostLog:F

.field maskName:Ljava/lang/String;

.field maskSrc:Lfr/testudo/spacecorsair/display/Texture;

.field npc:Z

.field on:Z

.field perm:Z

.field shiftName:Ljava/lang/String;

.field shiftSrc:Lfr/testudo/spacecorsair/display/Texture;

.field shifts:I

.field snare:Z

.field snareSet:F

.field takenCut:F

.field ti:I

.field tn:I

.field final tr:[F

.field trailAcc:J

.field final tx:[F

.field final ty:[F

.field vis:F


# direct methods
.method constructor <init>()V
    .registers 5

    .prologue
    const-wide/high16 v2, -0x2000000000000000L    # -2.6815615859885194E154

    const/4 v1, 0x5

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->last:J

    .line 99
    iput-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->lastHit:J

    .line 104
    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tx:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->ty:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDimension$St;->tr:[F

    return-void
.end method
