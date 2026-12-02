.class final Lfr/testudo/spacecorsair/mod/ModElite$S;
.super Ljava/lang/Object;
.source "ModElite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModElite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "S"
.end annotation


# instance fields
.field artDone:Z

.field final ccef:Z

.field dashLeft:J

.field dashReady:J

.field dvx:F

.field dvy:F

.field forceS5:Z

.field final lock:[J

.field tetherReady:J

.field ti:I

.field tn:I

.field final tr:[F

.field trailAcc:J

.field final tx:[F

.field final ty:[F


# direct methods
.method constructor <init>(Z)V
    .registers 4

    .prologue
    const/4 v1, 0x6

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_1c

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModElite$S;->lock:[J

    .line 102
    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tx:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ty:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModElite$S;->tr:[F

    .line 106
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModElite$S;->ccef:Z

    return-void

    .line 99
    nop

    :array_1c
    .array-data 8
        -0x1
        -0x1
    .end array-data
.end method
