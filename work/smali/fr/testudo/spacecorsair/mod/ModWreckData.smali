.class final Lfr/testudo/spacecorsair/mod/ModWreckData;
.super Ljava/lang/Object;
.source "ModWreckData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;,
        Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;
    }
.end annotation


# static fields
.field static final HULLS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .prologue
    const/4 v13, 0x3

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v9, 0x4

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    .line 40
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "albatros"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_100

    .line 42
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_10c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c03fe7ffe7ffe7ffe7ffe7ffe7ffe3ffc1ff80ff00ff007e007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_118

    .line 43
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_124

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800ff81ffc1ffc1ffe1ffe3ffe3ffe3ffe7ffc7fe07fc07e007c0070000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_130

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_13c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c007f727ffc7ff83ff83ffc1ff80fe00fe00ff00fe007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_148

    .line 46
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_154

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "04200ff01ff81ff81ff83ffc3ffc3ffc7ffe7ffe7ffe7ffe73fe21fe00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_160

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_16c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000077b67ffe3ffc0ff83fe83ff83ff81ff81ff01ff00ff00ff00d2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_178

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_184

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff81ff87ff27ff27ff647fe47fe7ffe7ffe7ffe7ffe7ffe7ffc3ffc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_190

    .line 50
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_19c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff01ff83ff83ff83ffc3ffc3ffc3ffc4ffc4ffc7ffe7ffe7ffe7c060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 40
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    return-void

    .line 40
    :array_100
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3dd4024b    # 0.10352f
        0x3f287fcc    # 0.6582f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 42
    :array_10c
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3f207fcc
    .end array-data

    :array_118
    .array-data 4
        0x3ebf7f8d
        0x3f26002a    # 0.64844f
        0x3f24ffeb    # 0.64453f
        0x3f69c044    # 0.91309f
    .end array-data

    .line 43
    :array_124
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f173ffb
        0x3e878034
    .end array-data

    :array_130
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3dd4024b    # 0.10352f
        0x3f29800a
        0x3f01c044    # 0.50684f
    .end array-data

    .line 45
    :array_13c
    .array-data 4
        0x0
        0x0
        0x3eaa8049
        0x3f4e7ff6
    .end array-data

    :array_148
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f07bfc6
        0x3f2a4010
        0x3f6a4010
    .end array-data

    .line 46
    :array_154
    .array-data 4
        0x3eab7fe1
        0x0
        0x3f29ffd6    # 0.66406f
        0x3f44ffeb    # 0.76953f
    .end array-data

    :array_160
    .array-data 4
        0x3ec00000    # 0.375f
        0x3db1fddf    # 0.08691f
        0x3f1f3ffb
        0x3ea7ff58    # 0.32812f
    .end array-data

    .line 48
    :array_16c
    .array-data 4
        0x3ea97f63    # 0.33105f
        0x0
        0x3f13ffac    # 0.57812f
        0x3ef6ffc1    # 0.48242f
    .end array-data

    :array_178
    .array-data 4
        0x3eaaff6d    # 0.33398f
        0x3eb9003f    # 0.36133f
        0x3f29c044    # 0.66309f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 49
    :array_184
    .array-data 4
        0x0
        0x0
        0x3ea87fcc    # 0.3291f
        0x3f3cffeb    # 0.73828f
    .end array-data

    :array_190
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3f43c01a
        0x3f207fcc
        0x3f6d7fb7
    .end array-data

    .line 50
    :array_19c
    .array-data 4
        0x3f14801f
        0x0
        0x3f587fcc    # 0.8457f
        0x3ea6ffc1    # 0.32617f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs f([F)[F
    .registers 1

    .prologue
    .line 30
    return-object p0
.end method

.method private static m(Ljava/lang/String;)[J
    .registers 9

    .prologue
    const/16 v7, 0x10

    const/4 v6, 0x4

    .line 33
    new-array v1, v6, [J

    .line 34
    const/4 v0, 0x0

    :goto_6
    if-ge v0, v6, :cond_2f

    .line 35
    mul-int/lit8 v2, v0, 0x10

    mul-int/lit8 v3, v0, 0x10

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v2

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    mul-int/lit8 v4, v0, 0x10

    add-int/lit8 v4, v4, 0x8

    mul-int/lit8 v5, v0, 0x10

    add-int/lit8 v5, v5, 0x10

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    or-long/2addr v2, v4

    aput-wide v2, v1, v0

    .line 34
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 36
    :cond_2f
    return-object v1
.end method
