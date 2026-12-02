.class final Lfr/testudo/spacecorsair/mod/ModKretari$St;
.super Ljava/lang/Object;
.source "ModKretari.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModKretari;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "St"
.end annotation


# instance fields
.field clock:J

.field fireHits:I

.field healAcc:F

.field nextBloom:J

.field otherHits:I

.field final px:[F

.field final py:[F

.field final until:[J


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/16 v1, 0x8

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-array v0, v1, [J

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->until:[J

    .line 42
    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->px:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModKretari$St;->py:[F

    return-void
.end method
