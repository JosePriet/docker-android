.class final Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;
.super Ljava/lang/Object;
.source "ModWreckData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModWreckData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Piece"
.end annotation


# instance fields
.field final atlas:[F

.field final canvas:[F

.field final mask:[J


# direct methods
.method constructor <init>([F[F[J)V
    .registers 4

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->canvas:[F

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->atlas:[F

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->mask:[J

    return-void
.end method


# virtual methods
.method solid(FF)Z
    .registers 9

    .prologue
    const/16 v5, 0xf

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v4, 0x0

    const/4 v0, 0x0

    .line 14
    mul-float v1, p1, v2

    float-to-int v1, v1

    mul-float/2addr v2, p2

    float-to-int v2, v2

    .line 15
    cmpl-float v3, p1, v4

    if-ltz v3, :cond_13

    cmpl-float v3, p2, v4

    if-gez v3, :cond_14

    .line 18
    :cond_13
    :goto_13
    return v0

    .line 16
    :cond_14
    if-gt v1, v5, :cond_13

    if-gt v2, v5, :cond_13

    .line 17
    mul-int/lit8 v2, v2, 0x10

    add-int/2addr v1, v2

    .line 18
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;->mask:[J

    div-int/lit8 v3, v1, 0x40

    rsub-int/lit8 v3, v3, 0x3

    aget-wide v2, v2, v3

    rem-int/lit8 v1, v1, 0x40

    ushr-long/2addr v2, v1

    const-wide/16 v4, 0x1

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-eqz v1, :cond_13

    const/4 v0, 0x1

    goto :goto_13
.end method
