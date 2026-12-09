.class final Lfr/testudo/spacecorsair/mod/ModShots$Gun;
.super Ljava/lang/Object;
.source "ModShots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModShots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gun"
.end annotation


# instance fields
.field b:F

.field cat:I

.field g:F

.field gap:J

.field k:F

.field last:J

.field final lx:[F

.field mounts:I

.field r:F

.field s:F


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 831
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    const/16 v0, 0x8

    new-array v0, v0, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModShots$Gun;->lx:[F

    return-void
.end method
