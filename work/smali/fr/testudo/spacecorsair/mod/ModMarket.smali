.class final Lfr/testudo/spacecorsair/mod/ModMarket;
.super Ljava/lang/Object;
.source "ModMarket.java"


# static fields
.field static final DAILY:Z = true

.field static final FACTIONS:[Ljava/lang/String;

.field static final GOODS:[Ljava/lang/String;

.field static final TIERS:[Ljava/lang/String;

.field static final WEEKLY:Z = true


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 7
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "spartan"

    aput-object v1, v0, v3

    const-string v1, "reaver"

    aput-object v1, v0, v4

    const-string v1, "kretari"

    aput-object v1, v0, v5

    const-string v1, "ironclad"

    aput-object v1, v0, v6

    const-string v1, "helion"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "varn"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "warden"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMarket;->FACTIONS:[Ljava/lang/String;

    .line 8
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "modRailgun"

    aput-object v1, v0, v3

    const-string v1, "modFlak"

    aput-object v1, v0, v4

    const-string v1, "modBioSpine"

    aput-object v1, v0, v5

    const-string v1, "modArtillery"

    aput-object v1, v0, v6

    const-string v1, "modLance"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "modDisintegrator"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "modArcProjector"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMarket;->GOODS:[Ljava/lang/String;

    .line 9
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v3

    const-string v1, "L5"

    aput-object v1, v0, v4

    const-string v1, "L10"

    aput-object v1, v0, v5

    const-string v1, "L15"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModMarket;->TIERS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static distance(I)I
    .registers 3

    .prologue
    .line 31
    const/4 v0, 0x4

    if-ge p0, v0, :cond_6

    rsub-int/lit8 v0, p0, 0x4

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    add-int/lit8 v1, p0, -0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5
.end method

.method static due(IZ)I
    .registers 8

    .prologue
    .line 33
    int-to-long v0, p0

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMarket;->quantity(IZ)I

    move-result v2

    int-to-long v2, v2

    mul-long/2addr v2, v0

    .line 34
    if-eqz p1, :cond_13

    const/4 v0, 0x5

    :goto_a
    int-to-long v0, v0

    mul-long/2addr v0, v2

    const-wide/16 v4, 0x64

    div-long/2addr v0, v4

    sub-long v0, v2, v0

    long-to-int v0, v0

    return v0

    :cond_13
    const/16 v0, 0xa

    goto :goto_a
.end method

.method static faction(J)I
    .registers 4

    .prologue
    .line 16
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModMarket;->GOODS:[Ljava/lang/String;

    array-length v0, v0

    int-to-long v0, v0

    rem-long v0, p0, v0

    long-to-int v0, v0

    return v0
.end method

.method static matches(Ljava/lang/String;ZZJII)Z
    .registers 14

    .prologue
    .line 38
    invoke-static {p5, p2}, Lfr/testudo/spacecorsair/mod/ModMarket;->quantity(IZ)I

    move-result v0

    .line 39
    if-ne p2, p1, :cond_2a

    if-lez v0, :cond_2a

    if-lt p6, v0, :cond_2a

    if-nez p2, :cond_16

    invoke-static {p3, p4}, Lfr/testudo/spacecorsair/mod/ModMarket;->sku(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 40
    :cond_16
    invoke-static {p5, p2}, Lfr/testudo/spacecorsair/mod/ModMarket;->due(IZ)I

    move-result v1

    if-lez v1, :cond_2a

    invoke-static {p5, p2}, Lfr/testudo/spacecorsair/mod/ModMarket;->due(IZ)I

    move-result v1

    int-to-long v2, v1

    int-to-long v0, v0

    int-to-long v4, p5

    mul-long/2addr v0, v4

    cmp-long v0, v2, v0

    if-gez v0, :cond_2a

    const/4 v0, 0x1

    .line 39
    :goto_29
    return v0

    .line 40
    :cond_2a
    const/4 v0, 0x0

    goto :goto_29
.end method

.method static period(JZ)J
    .registers 7

    .prologue
    .line 13
    const-wide/32 v0, 0x5265c00

    div-long v0, p0, v0

    .line 14
    if-eqz p2, :cond_d

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    const-wide/16 v2, 0x7

    div-long/2addr v0, v2

    :cond_d
    return-wide v0
.end method

.method static quantity(IZ)I
    .registers 7

    .prologue
    const/16 v4, 0x14

    const/4 v1, 0x0

    .line 21
    if-gtz p0, :cond_6

    .line 28
    :goto_5
    return v1

    .line 22
    :cond_6
    if-nez p1, :cond_a

    const/4 v1, 0x1

    goto :goto_5

    :cond_a
    move v0, p0

    move v3, v4

    .line 26
    :goto_c
    if-eqz v0, :cond_13

    rem-int v2, v3, v0

    move v3, v0

    move v0, v2

    goto :goto_c

    .line 27
    :cond_13
    div-int v0, v4, v3

    .line 28
    const v2, 0x7fffffff

    div-int/2addr v2, v0

    if-gt p0, v2, :cond_1d

    :goto_1b
    move v1, v0

    goto :goto_5

    :cond_1d
    move v0, v1

    goto :goto_1b
.end method

.method static sku(J)Ljava/lang/String;
    .registers 8

    .prologue
    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMarket;->GOODS:[Ljava/lang/String;

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModMarket;->faction(J)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModMarket;->TIERS:[Ljava/lang/String;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModMarket;->GOODS:[Ljava/lang/String;

    array-length v2, v2

    int-to-long v2, v2

    div-long v2, p0, v2

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMarket;->GOODS:[Ljava/lang/String;

    array-length v4, v4

    int-to-long v4, v4

    rem-long v4, p0, v4

    add-long/2addr v2, v4

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModMarket;->TIERS:[Ljava/lang/String;

    array-length v4, v4

    int-to-long v4, v4

    rem-long/2addr v2, v4

    long-to-int v2, v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
