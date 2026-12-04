.class final Lfr/testudo/spacecorsair/mod/ModResolute$St;
.super Ljava/lang/Object;
.source "ModResolute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModResolute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "St"
.end annotation


# instance fields
.field D:F

.field clock:J

.field dealt:F

.field final flare:[J

.field forceS5:Z

.field final hitters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/business/Element;",
            "[F>;"
        }
    .end annotation
.end field

.field left:J

.field logShots:I

.field logSoaked:F

.field mult:F

.field final muzzle:[J

.field phase:I

.field final police:Z

.field final reload:[J

.field shots:I

.field soaked:F

.field final wh:[F

.field wi:I

.field final ws:[F

.field final wt:[J


# direct methods
.method constructor <init>(Z)V
    .registers 8

    .prologue
    const-wide/32 v4, -0x186a0

    const/4 v0, 0x0

    const/16 v3, 0x60

    const/4 v2, 0x6

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    .line 79
    new-array v1, v3, [J

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    .line 80
    new-array v1, v3, [F

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wh:[F

    new-array v1, v3, [F

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->ws:[F

    .line 82
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    .line 83
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    .line 84
    new-array v1, v2, [J

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->reload:[J

    new-array v1, v2, [J

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->flare:[J

    new-array v1, v2, [J

    iput-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->muzzle:[J

    .line 85
    const/high16 v1, 0x43c80000    # 400.0f

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->D:F

    .line 88
    iput-boolean p1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->police:Z

    :goto_35
    if-ge v0, v2, :cond_42

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->flare:[J

    aput-wide v4, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->muzzle:[J

    aput-wide v4, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_42
    return-void
.end method


# virtual methods
.method reset()V
    .registers 7

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 91
    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->phase:I

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->left:J

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->soaked:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->mult:F

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->dealt:F

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->hitters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 92
    :goto_15
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    array-length v1, v1

    if-ge v0, v1, :cond_29

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wt:[J

    aput-wide v4, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->wh:[F

    aput v2, v1, v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModResolute$St;->ws:[F

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 93
    :cond_29
    return-void
.end method
