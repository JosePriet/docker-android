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

    fill-array-data v6, :array_1b38

    .line 42
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1b44

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c03fe7ffe7ffe7ffe7ffe7ffe7ffe3ffc1ff80ff00ff007e007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1b50

    .line 43
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1b5c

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

    fill-array-data v6, :array_1b68

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1b74

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c007f727ffc7ff83ff83ffc1ff80fe00fe00ff00fe007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1b80

    .line 46
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1b8c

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

    fill-array-data v6, :array_1b98

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1ba4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000077b67ffe3ffc0ff83fe83ff83ff81ff81ff01ff00ff00ff00d2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1bb0

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1bbc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff81ff87ff27ff27ff647fe47fe7ffe7ffe7ffe7ffe7ffe7ffc3ffc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1bc8

    .line 50
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1bd4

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
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "aurora"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1be0

    .line 53
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1bec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "024003e007e00ff25ffe3fec1fc81ff80ff003e003c003c00180018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1bf8

    .line 55
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c04

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e60fe7ffc3ffc3ffc1ff81ff00ff007e007e007c003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c10

    .line 56
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c1c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004003c007e007e00ff07ff877fa63fe27fc37fc1ff80ff80ff00ff007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 51
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bastille"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c28

    .line 59
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c34

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "010001d401fc01fe03ff007e03fe0ffe39fe3df80fe00fe007c007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c40

    .line 60
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c4c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003f807fc1ffc1ffe3fe67ff07fe07fc07fc07ff07fe07f803f0007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c58

    .line 62
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c64

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003d00ff00ff01ffc3ff83ff83ff03ff83fe03ff01fe00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c70

    .line 63
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c7c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c007c007e01fe01fe01fe03fe07fe07fe1ffe1ffc0ff807c003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1c88

    .line 64
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1c94

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000020007007fe0ffe3ffa3ff87ff8fff87f70ff007f007e00780028000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1ca0

    .line 66
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1cac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000180038007e00ff03ff01ffe1ff87ff07ff01ff03ff01fe01fc007800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1cb8

    .line 67
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1cc4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018007f007f807fc07ff87ff87ffc7ffc3ff81fe00ff003c000c000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1cd0

    .line 68
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1cdc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000080038007c037e07ff00fe03fe07fe3ffe0ffe07fe03f801f800e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1ce8

    .line 69
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1cf4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000030007003fc0ffe0ffe1ffe1ffe1ffc1e641860000010004000c0000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 57
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bastion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d00

    .line 72
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d0c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003e7c7ffe5ffe0ff21ff27ff07ffe3ffe3ffc3ffc03f803f007e002c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d18

    .line 74
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d24

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018019e07bf77ff27fe23ff03ff03ffc1ff80ff00ff007e003c000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d30

    .line 75
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d3c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001818381c3e7c7e7efe7efffe73fe63fe61fe707e723e243c040c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 70
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bulldog"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d48

    .line 78
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d54

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "05a01ff87ffe4ffe8ffe7ffe3ffc7ffe7ffc1ff81ff81ff83fe41fe007e00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d60

    .line 80
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d6c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c00fc0dfe3ffe7ffeffff7fff7ffe7ffc1ff81ff00fe007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d78

    .line 81
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d84

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0db01ff83ffc4ffe47f66fe27fc27fc63fec7ffe7ffe7ffe3ffc1ff80f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 76
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bulwark"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1d90

    .line 84
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1d9c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "1d983ffc7ffe71fe73fe7ffe7ffe7ffe7ffe7f9e3f9c1ff80ff007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1da8

    .line 86
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1db4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003e0ffe7ffec7fe4ffe7ffe3ffc3ffc1ff80ff007e007e007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1dc0

    .line 87
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1dcc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01801ff83ffc3ffc3ffc7ffe7ffefff77fe67fe27ff63ffc7f88780070000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1dd8

    .line 89
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1de4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c1c277fe3ffc3ffc3ffc1bf811f801f00ff007e007e003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1df0

    .line 90
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1dfc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000047de7ffe7ff663e243c243c267e77ffeffff7ffe7ffe7f8f7f8f77020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e08

    .line 91
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e14

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08101db81ff83ffc3ffc3ffc3ffc7ffe7ffefffffbfff1fff1fe60fe60660000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 82
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cardinal"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e20

    .line 94
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e2c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01b03ffc4ffe07f83ff83ffc7ffefffe7ffe3ff41fe00ff807e007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e38

    .line 96
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e44

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e70fe7ffc7ffc7ff83ff83ff83ff01ff00fe00fc00380038001000100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e50

    .line 97
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e5c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "05b03ff83ffc7ffe3ff41fe03ffc27fc67fe6ffeffff7ffe7ffe3ffc1fc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e68

    .line 99
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e74

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c011c0e3c0ffe1ffe0ffe0ffc3ff03fe07fc03f803f801f000c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e80

    .line 100
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1e8c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007800fc01ff81ff81fce3f8e7f847ff87ff87ff03ff81fe00fc007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1e98

    .line 101
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1ea4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffe7ffeffffffff67fe63fe03fc07f807f003f003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 92
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cobalt"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1eb0

    .line 104
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1ebc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06200ff00ff831fc23f83ffc7ffe7fff7ffe3fc41fc007f007e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1ec8

    .line 106
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1ed4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06000f801f803fe03fc83ffc7ffe7ffe7ffe33fc13f803e007e007c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1ee0

    .line 107
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1eec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003f007f807fc07fc07ff03ffc1ffc3ffe1ffe01fe00fe00fc003800380000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 102
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "foundry"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1ef8

    .line 110
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f04

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01801ff01ff83ffc7ffafef8fe7efe7f7fff7ffe3ffc1ff807e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f10

    .line 112
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f1c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038fc63fee3ffffffffffffff7fee7fe63ffc1ff807e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f28

    .line 113
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f34

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000db02ffc3ffc7ffe7ffe7ffe7ffe7ffeffffffff7ffe7fde1f8c01000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f40

    .line 115
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f4c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "339c7ffe7ffe7ffe7ffc7ffc23fc20fc31fc3ffc3ffc7ffe7ffc3ff807c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f58

    .line 116
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f64

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003000f803fc073c0c0c380c7f787ff87ff87ffe7ffc7ffc1ffc03fc00f80020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f70

    .line 117
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f7c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0c000f001fc00fe03ff03ffc0ffe0ffe1ffe1ffe1ffe0ffe1ff83f801f000400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 108
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "graywall"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1f88

    .line 120
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1f94

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07a00ff03ffc0ffe1ffe7ffe7ffe7ffe7ffe3ff21ff80ff007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1fa0

    .line 122
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1fac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002e007f1e3ffe3ffc1ff81f880fd007e007e007e007c003c0018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1fb8

    .line 123
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1fc4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff00ff01ff83ffc7ffe7ffeffffffff47fe6ffe7fff0ffe01fe000e0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1fd0

    .line 125
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1fdc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006003fe07ff07ff87ff87ffc7ffe7ff81ff81ff80ff807f801f800f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_1fe8

    .line 126
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_1ff4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018007e01ff07fe1ffe1ffe07fe0ffe1ff81fe03fc07f003f001c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2000

    .line 127
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_200c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "012403fe07fe07fe0ffc1ff81ff83fe07fc07f807f80ff007e007e0074000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 118
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hornet"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2018

    .line 130
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2024

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "024007e01ff80ff81fe43ff67ffe7ffe3ffe33fc11f803e007c003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2030

    .line 132
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_203c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000471c27fe27ffe7ffe3ffc3ffc11f809f007e003c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2048

    .line 133
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2054

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ee00ff01ff03ff83ffc7ffc7ffc7ffc7ffe3ffe7cfe783e583018200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 128
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hydra"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2060

    .line 136
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_206c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03c007e027e473e877ecfb3f730e73ce23fc07e007e003c003c0018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2078

    .line 138
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2084

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "7f007f807e887e1c7fbe7ffe3f1e1f1e3ffc7fd07f803f003e0006001c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2090

    .line 139
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_209c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c007e00ff01ff81ffc3ff07ff87ffc7ff83fe03ff03ff80ff803e000c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_20a8

    .line 141
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_20b4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "1fd83ffe3ffe1f8e3ffc1ffc1ff81ffc03fc71fe3ffc0ff80ff007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_20c0

    .line 142
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_20cc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003800fe01ff03ff83ffc7ffc7ffe3ffe1ffe3fbc3c1c7e301ff00f800200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_20d8

    .line 143
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_20e4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004001f007f80ff81ffc3ffe3ffc7ffc7ffc7ff83fe03ff03ff807f001f000c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 134
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "imperator"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_20f0

    .line 146
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_20fc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e007e03fe03fe0ffe03fc03fc07f807e03fe03f801e0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2108

    .line 147
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2114

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff81ffe1ffc0ffc1ff81ff0ffcc7f0e7f307fb83f001bd002e800c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2120

    .line 149
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_212c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000c000700078007fe07ff83ff83ffe1ffc0dfc01fe0078003000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2138

    .line 150
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2144

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001e003e007e01fe00fc01fe1ffc0ff80ff03fe00fc007800c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2150

    .line 151
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_215c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002ff03ffe7ffe7ffe7ffe3ffe3ffe3ffe3ff87ff07ffe1f7e1c7c00300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2168

    .line 153
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2174

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c017e03ff03ffe3ff81ffc0ff80ff81fe01ff00fe00fe007e001400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2180

    .line 154
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_218c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000006001e01f7e0fff07fe1ffe2ffe0ffe1ffc07fc01f803f800f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2198

    .line 155
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_21a4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000430063c07fc0fff87ff87ff87ff87ff03ffc3ff01f801f80070000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_21b0

    .line 156
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_21bc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000078047f47ff2fff2fffe7ffe7ffe7ff67ff67ffe7ffe7c3c383810000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 144
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "ironside"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_21c8

    .line 159
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_21d4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06b01ff83ffe63ff47fe1ffc1ffc0ff80ff80ff80ff81fc41fc41ff80ff003c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_21e0

    .line 161
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_21ec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000fc03fc1ffc3ffc3ffcfffefffe7ff27fe27fe67ffe7ffe3ff80ff007c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_21f8

    .line 162
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2204

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01801ff81ff83ffc7ffefffff7ffe3ff63fe67fe2ffc3ffc3ffc3ffc0ff80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2210

    .line 164
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_221c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c001e007f61ffffff7fffffffffffffff7ffe3ffc1ff80ff007f003c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2228

    .line 165
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2234

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00200ff047fe03fe5ffefffe7ffe7ffe3fe23fe03fe63ffe3ffe3ffe3f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2240

    .line 166
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_224c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff81ff83ffc3ffc3ffc7ffeffffffffffffffffff9f700e70060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 157
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mantis"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2258

    .line 169
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2264

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006600e7047f64ffefff07ffa7ffe3ffc07f00ff00ff00660066002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2270

    .line 171
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_227c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000718077c67f4fbe2fffe7ff87ffc3ffc01f80bfc0ffc0338031001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2288

    .line 172
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2294

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c001c007c01fe07fe07fe0ffe1ffe3ffe7ff83ff81ff83fe039800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_22a0

    .line 174
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_22ac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038e7ffe7ffc7ffc7ffc1e781e601c400c700c7004600460046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_22b8

    .line 175
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_22c4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000600260024006c5fecffe5fff7f3f7f1e7f1e7e3e7e7e301c000c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_22d0

    .line 176
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_22dc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000080008101818383c383c7c3c7c3e7ffe7ffefffe7ffe7ffe7ce038400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 167
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "monolith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_22e8

    .line 179
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_22f4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006007e03fc1fe87ff87ff03ff01fe00fc00fc00fc00780078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2300

    .line 180
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_230c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e007e03fe3ffefffe7ffe7ffe7ffe7ffc7ff07fc07f00380030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2318

    .line 181
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2324

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001001ff81ff83ffc7ffe7ffe7fffffff7ffefffefff07f807c0060000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2330

    .line 183
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_233c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007ede7ffe7ffe7ffc3ffc1ff81ff81ff80ff00ff007e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2348

    .line 184
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2354

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007f807fe07fa07fa07fe0ffe1ffe7ffe7ffc7ffe7ffc7ffc3fc81fd00300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2360

    .line 185
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_236c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003fe07fe1ffe3ffe7ffc7ffc7ffc7ff87ff07ff03ff01fe01fe00fc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2378

    .line 187
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2384

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000037e1fe47fe467fc3ffc1ff017f00fd00fe007e007c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2390

    .line 188
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_239c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000078fc7ffe7ffe0ffe0ffe5ffe7ffe7ffc3ffe0ffe7ffe3ffe1ff81f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_23a8

    .line 189
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_23b4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fde1e7e3e3e3ffe1ffc1ffc3ffc7ffc7ff83ff03ff83ff03fe00bc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_23c0

    .line 190
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_23cc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000005401ff01ffc3ffc7ffc7ffe7ffeffceffcfffde7ffe7ffe3fb81d100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 177
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mule"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_23d8

    .line 193
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_23e4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0f603ff04ffa0ffe7ff87ffc7ffc7ffc7fc47fe01ff007c00fc007c003800100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_23f0

    .line 195
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_23fc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000073de7fc27f867fce7ffe7ffe7ffe7ffe3ffc07e007e00ff007e003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2408

    .line 196
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2414

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ff87ffc7ffc7ffefffefffe07ff07fe013e001e001e001c00300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 191
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raptor"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2420

    .line 199
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_242c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07e00ff00ff80ff80fe01ffc3ffc7ffe7ffe39fc31fc0ff80ff00db004200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2438

    .line 201
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2444

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003c007f807fe01ff01ff003f803f807f00ff003f001f80078003c00060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2450

    .line 202
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_245c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07e00ff01ff81ff81ff01ff03ffc7ffe7ffe1bfc03f803f003f0013000200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2468

    .line 204
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2474

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000832c47fc67ffe7ffe7ffc3ffc31fc11f80bf00ff00ff00d30042000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2480

    .line 205
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_248c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ffc1ffc3ffe3ffe7ffe7ffe7ffc7ffc7ffc7ffe3ffe3ffc07fc03f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2498

    .line 206
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_24a4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001fc01fe03ff81ff83ffc1ffe1ffe1ffe7ffc7ffc1ffe3ffc7ffc3ff00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 197
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raven"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_24b0

    .line 209
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_24bc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003c007e043e263ce17e80ff007e007e003c0018001800180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_24c8

    .line 211
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_24d4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "24007e007f003f427ffc7ff03fc07f807c807d003e003c001c00180008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_24e0

    .line 212
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_24ec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000600070047c1c3ffe3ffe1ffc03f801f800f8007e001c001c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 207
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sanctum"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_24f8

    .line 215
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2504

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07e00ff01ff83fe47ffe7ffe7ffe63fe63fe7bfe7ffe0ff00ff003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2510

    .line 217
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_251c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000030fc7ffe7ffe7ffe7ffe7ffe7ffe7ffc09f009f007e007c003c001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2528

    .line 218
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2534

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "04200fe00ff00ff00ff01ff83ffc3ffc7fe67fc67fe67ff7f78fe380c4000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2540

    .line 220
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_254c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c001f001fc03fc0ffc0ffc183c403e00fe1ffc1ff87ffc7ff83fc01800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2558

    .line 221
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2564

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008003c00fe03fc03fe01ff01ff03ff87ff07fe03ff03ffc7ffe3ff807f00030"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2570

    .line 222
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_257c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "17607ff87ff67fc23ff83ff01ff03ff01ff01ff007f00ff03ff01fe00fc00200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 213
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_helion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2588

    .line 225
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2594

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03c007e00ff017e823e467f6eff46ff62ff41ff81ff003e003c0018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_25a0

    .line 227
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_25ac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01f803fa07fe1bf830f877fcf7fe77fe37fe0ffe0ffe05f6007400e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_25b8

    .line 228
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_25c4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000600078003f001fc017f00ff803ec01fe01fe009e00fe00fe00fc00f00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_25d0

    .line 230
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_25dc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000001c019c07ee07ee0fce1ffc1ff03fe07fc00e003c001c0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_25e8

    .line 231
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_25f4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000800240078027083d387e7e377c133807bc01f800780078003800080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2600

    .line 232
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_260c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff85ffa7ff263fe63fc3ff81ff81fe007e003e003c0030002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 223
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2618

    .line 235
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2624

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001f003f803fc07fc03fe07fe07fc0ff87ff873f807f01fc01fc005800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2630

    .line 236
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_263c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e007c01f81ff81ffc1ff03fe03fc07fe07fe01fc01fe00e0006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2648

    .line 238
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2654

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003a003e003fc07f807f83ffc3ffc7ffc7ff63ffc3ff81e700c2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2660

    .line 239
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_266c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f001fc07f80ff80ffc0ffc1ffe1ffc07f807f807f03ff001e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2678

    .line 240
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2684

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007e0ffe0ffe1ff01ff03ff03ff07fe07fe01fe00ff81fe00f800f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2690

    .line 242
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_269c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000018003c006e01e783e7c7ffc7ffe7ffe7f7e3e7c1e780e3004200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_26a8

    .line 243
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_26b4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f801f803fa07fe07fe0ffe0ff01fe003f001f007e01fc003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_26c0

    .line 244
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_26cc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006001f801fc07fc07ff07ff07fc01fe007f807e00ff007f803f001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_26d8

    .line 245
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_26e4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000043064f8e7ffe7ffe7ffe7ffe7ffe0fe40fe00fe00fc003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 233
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_spartan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_26f0

    .line 248
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_26fc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0ff01ff87ffe7ffe73fe73fe7ffe7fe27fe63ffc1ff80ff807e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2708

    .line 250
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2714

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c27ffe7ffe7ffe3ffc3ffc1bf813f807f007e007c003c003c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2720

    .line 251
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_272c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff81ff83ffc3ffc7ffe7ff27fe07ff27ff27ffe7fe7ff06780060000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2738

    .line 253
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2744

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004fc07ff07ff87ffe7ffe3ffc3ffc1ffc1ff81ff80ff00ff007e000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2750

    .line 254
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_275c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fc01fc01fc01fc03ff87ff07fc07f807fc07f803fc01ffc0ff801f80010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2768

    .line 255
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2774

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "3ff07ff87ff84ffc07fc1ffc1ffc3ffe7ffe7f1e7f1e7f7e3ffc1ffc07f80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 246
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_varn"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2780

    .line 258
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_278c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffc7fff73fe63fe6ffe7ffe7fee7fce3fe40ff00ff007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2798

    .line 260
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_27a4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004f20fef3ff7ffe7ffe1ff809f001f00bf007e007e003c001c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_27b0

    .line 261
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_27bc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffc3ffc7ffe7ffefffffff37fe27fe07fe1fff17ff24e20040004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_27c8

    .line 263
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_27d4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c3e18180ff807f007e007e007f007e007e007e003e007900c0003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_27e0

    .line 264
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_27ec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f807fc03ff07ff87ff87ffc7ff87ff07ff87ff81ffc07fc00f800380010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_27f8

    .line 265
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2804

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000f000fe07fc1ffc3ffe3ffe3ffe1ffe1ffe7ffe3ff83ff00f000e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 256
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_warden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2810

    .line 268
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_281c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07e01ff83ffe67fe67fe7ffe7ffe7ffe7ffe3ffc1fcc1fc807e003e007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2828

    .line 270
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2834

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c807fce7ffe7ffe3ffe3fe21fe01fe80ff007e007e007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2840

    .line 271
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_284c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "05a00ff01ff83ffc3ffc67fe43fe43fe47ff7ffe7ffe7ffe7ffe7f1c66000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2858

    .line 273
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2864

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e03fe7ffc7ff83ff01ff01ff03ff03ff03ff01fe0086008400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2870

    .line 274
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_287c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018f03fe3ffe7ffe7ffe7ffe7fff7ffe7ffe7ffc7ffc3fbc3f0010000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2888

    .line 275
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2894

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff01ff81ffc3ffc3ffe3ffe7f9e7f1e7807780070004000c00040000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 266
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "seraph"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_28a0

    .line 278
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_28ac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01800180438221c419fc1fe00fe807f807e003c0038001800180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_28b8

    .line 280
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_28c4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0024003c203c1c7e0ffe07fe03fe01fe00de005e003c003c0018001800000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_28d0

    .line 281
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_28dc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001c007801f007f00fe03fc03f803f003e007c003c00380020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 276
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sovereign"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_28e8

    .line 284
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_28f4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "07e00ff01ff813f837fc7ffe7ffe7ffe3ffe1fe40fe007e007e007e001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2900

    .line 286
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_290c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007807fc07fc07ff27ffe3ffe3ff23fe03fe03fe01fe01740034002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2918

    .line 287
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2924

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06600ff00ff81ff81ff81bf823fc27fc77fe7ffe7ffefffe7f7e7e1e3c001000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2930

    .line 289
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_293c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e00390078607ef07ffc7ffc3ffe0ffc0ffe07fc03fc03fc03f800600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2948

    .line 290
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2954

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001e003f007fc0e1c0e3e1ffe7ffe7ffe3ffe1ffe0ff00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2960

    .line 291
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_296c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffc7ffc7ffe7ffe7ffe7ffe7ffe7ffc3ffc1ff007f003f001f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 282
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sunlance"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2978

    .line 294
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2984

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "1ff83ffc7ffe1ff817f807fc4ffe7ffe7ffe7fe21fe407e007e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2990

    .line 296
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_299c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004003fc3ffc7fc67f867ffe7ffe7ffe39fc11f801e007e007e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_29a8

    .line 297
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_29b4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffc3ffc7ffe7ffe7ffefffe7e3e7c3e7c1e7806700620000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_29c0

    .line 299
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_29cc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000fc0ffe3ffe7ffe3ffc3ff81ff81ff81ff81ff81ff01ff00c200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_29d8

    .line 300
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_29e4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00600078007c01fc01fc03fe07fe1ffc7ffe1ffc0ffc0ff80fc00f800e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_29f0

    .line 301
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_29fc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0b583ffe7fff3ffe1ffc17f823f021f063f07ff07fe07fc07f803f001e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 292
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tempest"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a08

    .line 304
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a14

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003fc07fe077c07fe07fe07fe1fbe73bc7ffc3ff81fe00fc007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a20

    .line 305
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a2c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000220ffe1ffc7ff07fe03fc03fe03f807fe0ffe07fc07e007e0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a38

    .line 307
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a44

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000de07fe3ffe7ff87ff83fe03fe01fe01fe01fc00fc0078004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a50

    .line 308
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a5c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007e00fe00fc07fc1ffc3ffe3ffe3ffe3ffe2ffe0ff81ff00fe003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a68

    .line 309
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a74

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffe7ffe7ffc7ff87ff87fe07fe07fe07fe07fe03ff03ff01ff00f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a80

    .line 311
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a8c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008007800fe01ffc3ffe7ffc7ff87ff83fe03fc03fc01f800f000b000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a98

    .line 312
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2aa4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038003f003f003fe03ffc7ffc7ff07ff07ffc3ffc1ff00fe003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ab0

    .line 313
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2abc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018003e01fc01fc03fc1ffc1ffe3ffe3ffe1ffe03fc07fc00f800300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ac8

    .line 314
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ad4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001a627efefffe7fff7ffe7ffc3ffc1ff81ff80bf003800180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 302
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tidewarden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ae0

    .line 317
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2aec

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "05a01ff87ffe7ffa3ff07ff2fffffffe7ffe47fe47fe7fec23c403c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2af8

    .line 319
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b04

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001f801fe01f1c0c0c38607dc07fc07ff03ffc1ffc0ffc07f800f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b10

    .line 320
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b1c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06407ff07ffe1ffe1e3c1c3e3f3e1ffe07fe0ffe0ffe1ffc1f880f0007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 315
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tortoise"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b28

    .line 323
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b34

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03400ff07ffefbff71fe73fe7ffe3ffc3ffc1fe01fe00ff00ff007e003c00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b40

    .line 325
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b4c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000e3ff7ffe71fe73fe7ff63fe41fc01fe81ff80ff00ff00ff003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b58

    .line 326
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b64

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002fe03ffc3ffc7ffe7ffe7ffe7ffe7ffe7ffe7e7e783e781e581f00180000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b70

    .line 328
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b7c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c0007c087c187cfe3ffe3ffc3ffc3ffc3ffc0ff80ff007e003c001c00080"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b88

    .line 329
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b94

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800ff01ff00ffc0ffe01fe01fe03fe0ffc3f9c3f0e3f0c3f0c7f980f100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ba0

    .line 330
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bac

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0002003e0dfc3ffc7ff87ff87fe07fe03ff01ff01fc01f801f801fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 321
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "verdant"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2bb8

    .line 333
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bc4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008003c003e047e2c783cfffcfffffffdffbdffb1ff817e80180018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2bd0

    .line 335
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bdc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "40024002e003d80fce7fdfffffffdffbdffb5ff81ff803c00180018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2be8

    .line 336
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bf4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003800fe00ff00ff00ff81ffc1ffc3bfe71c671c661c300c000c000800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c00

    .line 338
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c0c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003c003e007e007e038f1e0e3e3e7ffe7ffe7ffe7f7e3e3e7e3c1e003c001000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c18

    .line 339
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c24

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "38007c007c007e00ff80fff87ffc7ffc787e7e3e7efe7c7c7c3c003c000c0004"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c30

    .line 340
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c3c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03801ff07ffc7f867f863ffc3ffc3ffc33f841fc27f87ff84fe80fe007800300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 331
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "warlord"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c48

    .line 343
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c54

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "05a01ff81ff807f807fc67fe7ffe7ff63fe03fe41ff81ff807e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c60

    .line 345
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c6c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000604673fe7ffe7ffe3ffa3ff43ff41ffc1ff807e00ff007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c78

    .line 346
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c84

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "02801ff03ff83ff87ffc7ffc7ffc7ffc7ffcfffe5ffe1ffe1ffc07fc0f200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c90

    .line 348
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c9c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003f007ff67ffe7ffe7ffe7ffc3ffc3ff83bb81d380c30046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ca8

    .line 349
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2cb4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001f003f803f80ff03ff87ffc7ff83ff81fe007e007f003f801f00040"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2cc0

    .line 350
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ccc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "2bc07ff07ff03ff03ff81ff80ffc07e207f60ffe3ffe3ffc1ff81ff80c780000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 341
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "wraith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2cd8

    .line 353
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ce4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000e600fe01fe07ff07fc07fc03ff01ffe07fe03fc01f801f000f000e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2cf0

    .line 354
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2cfc

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000080018007800fc01fe43ffc07fe03fe03fe03fe0ffc1ffc03f803e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d08

    .line 356
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d14

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007007fc07fe07ff07ffe7ffe3ffc3ff01ff01fe00fe007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d20

    .line 357
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d2c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000020007001f803fe07fe1ffe0ffe01fc03f807f81fe07fc01f8003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d38

    .line 358
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d44

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001f00ffe0ffe1ffc1ffc7ff87f90ffc07fc07fc03fc01ff00e400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d50

    .line 360
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d5c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001c001a00fe00ffc0ff80fd07ff87ff07ff03fa01fc00f8006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d68

    .line 361
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d74

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000020002c007e004f805f807ff03fe03fe03ff80e7c03f801f800e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d80

    .line 362
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d8c

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038007c00fa00fb40ffc0ffc1ffe3ffe7ffe3ffc1ff81fc0038007800400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d98

    .line 363
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2da4

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000080c381ff81ffc1fb83fbc67fc4ffc0ff807f800f800f800f00020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 351
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    return-void

    .line 40
    :array_1b38
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3dd4024b    # 0.10352f
        0x3f287fcc    # 0.6582f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 42
    :array_1b44
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3f207fcc
    .end array-data

    :array_1b50
    .array-data 4
        0x3ebf7f8d
        0x3f26002a    # 0.64844f
        0x3f24ffeb    # 0.64453f
        0x3f69c044    # 0.91309f
    .end array-data

    .line 43
    :array_1b5c
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f173ffb
        0x3e878034
    .end array-data

    :array_1b68
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3dd4024b    # 0.10352f
        0x3f29800a
        0x3f01c044    # 0.50684f
    .end array-data

    .line 45
    :array_1b74
    .array-data 4
        0x0
        0x0
        0x3eaa8049
        0x3f4e7ff6
    .end array-data

    :array_1b80
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f07bfc6
        0x3f2a4010
        0x3f6a4010
    .end array-data

    .line 46
    :array_1b8c
    .array-data 4
        0x3eab7fe1
        0x0
        0x3f29ffd6    # 0.66406f
        0x3f44ffeb    # 0.76953f
    .end array-data

    :array_1b98
    .array-data 4
        0x3ec00000    # 0.375f
        0x3db1fddf    # 0.08691f
        0x3f1f3ffb
        0x3ea7ff58    # 0.32812f
    .end array-data

    .line 48
    :array_1ba4
    .array-data 4
        0x3ea97f63    # 0.33105f
        0x0
        0x3f13ffac    # 0.57812f
        0x3ef6ffc1    # 0.48242f
    .end array-data

    :array_1bb0
    .array-data 4
        0x3eaaff6d    # 0.33398f
        0x3eb9003f    # 0.36133f
        0x3f29c044    # 0.66309f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 49
    :array_1bbc
    .array-data 4
        0x0
        0x0
        0x3ea87fcc    # 0.3291f
        0x3f3cffeb    # 0.73828f
    .end array-data

    :array_1bc8
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3f43c01a
        0x3f207fcc
        0x3f6d7fb7
    .end array-data

    .line 50
    :array_1bd4
    .array-data 4
        0x3f14801f
        0x0
        0x3f587fcc    # 0.8457f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 51
    :array_1be0
    .array-data 4
        0x3e1e00d2    # 0.1543f
        0x3d1800a8    # 0.03711f
        0x3f587fcc    # 0.8457f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 53
    :array_1bec
    .array-data 4
        0x0
        0x0
        0x3f31003f    # 0.69141f
        0x3f6a8049
    .end array-data

    :array_1bf8
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x3cdff823    # 0.02734f
        0x3f19800a
        0x3ea00000    # 0.3125f
    .end array-data

    .line 55
    :array_1c04
    .array-data 4
        0x3f3cffeb    # 0.73828f
        0x0
        0x3f71003f    # 0.94141f
        0x3e92007e    # 0.28516f
    .end array-data

    :array_1c10
    .array-data 4
        0x3e07ff58    # 0.13281f
        0x3ea9003f    # 0.33008f
        0x3f5e002a    # 0.86719f
        0x3f780000    # 0.96875f
    .end array-data

    .line 56
    :array_1c1c
    .array-data 4
        0x0
        0x0
        0x3f3c0054    # 0.73438f
        0x3f237fe1
    .end array-data

    .line 57
    :array_1c28
    .array-data 4
        0x3e5bff04    # 0.21484f
        0x3d40053e    # 0.04688f
        0x3f3f3ffb
        0x3f754025
    .end array-data

    .line 59
    :array_1c34
    .array-data 4
        0x0
        0x0
        0x3f08403a
        0x3f693fd1
    .end array-data

    :array_1c40
    .array-data 4
        0x3f13404f    # 0.5752f
        0x3f057fb7
        0x3f4ec02f
        0x3f67bfc6
    .end array-data

    .line 60
    :array_1c4c
    .array-data 4
        0x3f08c005
        0x0
        0x3f443fe6    # 0.7666f
        0x3ec4801f
    .end array-data

    :array_1c58
    .array-data 4
        0x3ee57fb7
        0x3c7feb07    # 0.01562f
        0x3f2abfdb
        0x3efe7ff6
    .end array-data

    .line 62
    :array_1c64
    .array-data 4
        0x3ede7ff6
        0x0
        0x3f273ffb
        0x3ef6809d    # 0.48145f
    .end array-data

    :array_1c70
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3eae7ff6
        0x3ee87fcc    # 0.4541f
        0x3f50c005
    .end array-data

    .line 63
    :array_1c7c
    .array-data 4
        0x3f27bfc6
        0x0
        0x3f693fd1
        0x3ef30015    # 0.47461f
    .end array-data

    :array_1c88
    .array-data 4
        0x3eb30015    # 0.34961f
        0x3ed6002a    # 0.41797f
        0x3f48403a
        0x3f7c0054    # 0.98438f
    .end array-data

    .line 64
    :array_1c94
    .array-data 4
        0x0
        0x0
        0x3edd805e
        0x3f11003f    # 0.56641f
    .end array-data

    :array_1ca0
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3c2ff6d3    # 0.01074f
        0x3f180000    # 0.59375f
        0x3f0b0015    # 0.54297f
    .end array-data

    .line 66
    :array_1cac
    .array-data 4
        0x0
        0x0
        0x3e7800a8    # 0.24219f
        0x3f08403a
    .end array-data

    :array_1cb8
    .array-data 4
        0x3f0c3fe6
        0x3e838088    # 0.25684f
        0x3f51800a
        0x3f23ffac    # 0.64062f
    .end array-data

    .line 67
    :array_1cc4
    .array-data 4
        0x3f16002a    # 0.58594f
        0x0
        0x3f5b404f
        0x3ec4801f
    .end array-data

    :array_1cd0
    .array-data 4
        0x3e2f0069    # 0.1709f
        0x3ebcffeb    # 0.36914f
        0x3f02bfdb
        0x3f654025
    .end array-data

    .line 68
    :array_1cdc
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x0
        0x3f157fb7
        0x3f06c02f
    .end array-data

    :array_1ce8
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3f27bfc6
        0x3f4c0054    # 0.79688f
        0x3f7d4025
    .end array-data

    .line 69
    :array_1cf4
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3f073ffb
        0x3f307fcc
        0x3f5cbfb1    # 0.8623f
    .end array-data

    .line 70
    :array_1d00
    .array-data 4
        0x3e5cffeb    # 0.21582f
        0x3e19ffd6    # 0.15039f
        0x3f48c005
        0x3f59003f    # 0.84766f
    .end array-data

    .line 72
    :array_1d0c
    .array-data 4
        0x0
        0x0
        0x3f11800a
        0x3f328049
    .end array-data

    :array_1d18
    .array-data 4
        0x3e66002a    # 0.22461f
        0x3df00150    # 0.11719f
        0x3f47bfc6
        0x3f19003f    # 0.59766f
    .end array-data

    .line 74
    :array_1d24
    .array-data 4
        0x0
        0x0
        0x3f0e3fbc    # 0.55566f
        0x3ef6002a    # 0.48047f
    .end array-data

    :array_1d30
    .array-data 4
        0x3e56ffc1    # 0.20996f
        0x3f130015    # 0.57422f
        0x3f4a4010
        0x3f64ffeb    # 0.89453f
    .end array-data

    .line 75
    :array_1d3c
    .array-data 4
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f14801f
        0x3f4d7fb7
    .end array-data

    .line 76
    :array_1d48
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3e12007e    # 0.14258f
        0x3f2ec02f
        0x3f5c0054    # 0.85938f
    .end array-data

    .line 78
    :array_1d54
    .array-data 4
        0x0
        0x0
        0x3ebb7fe1
        0x3f378034    # 0.7168f
    .end array-data

    :array_1d60
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x3e150093    # 0.14551f
        0x3f263fbc    # 0.64941f
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 80
    :array_1d6c
    .array-data 4
        0x3ec30015    # 0.38086f
        0x0
        0x3f2b0015    # 0.66797f
        0x3e827fa2
    .end array-data

    :array_1d78
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ec0ff97    # 0.37695f
        0x3f307fcc
        0x3f628049
    .end array-data

    .line 81
    :array_1d84
    .array-data 4
        0x0
        0x0
        0x3ec2007e    # 0.37891f
        0x3f01ffd6    # 0.50781f
    .end array-data

    .line 82
    :array_1d90
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d40053e    # 0.04688f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 84
    :array_1d9c
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f68403a
    .end array-data

    :array_1da8
    .array-data 4
        0x3ea4801f
        0x3d0c0054    # 0.03418f
        0x3f2bc01a    # 0.6709f
        0x3f207fcc
    .end array-data

    .line 86
    :array_1db4
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3f17bfc6
    .end array-data

    :array_1dc0
    .array-data 4
        0x3e9e7ff6
        0x3f124010
        0x3f300000    # 0.6875f
        0x3f77bfc6
    .end array-data

    .line 87
    :array_1dcc
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f3abfdb
        0x3ecaff6d    # 0.39648f
    .end array-data

    :array_1dd8
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3d2bfdb5    # 0.04199f
        0x3f2c801f
        0x3edf0069    # 0.43555f
    .end array-data

    .line 89
    :array_1de4
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_1df0
    .array-data 4
        0x3ea27fa2
        0x3ee00000    # 0.4375f
        0x3f2e002a    # 0.67969f
        0x3f3c3fe6
    .end array-data

    .line 90
    :array_1dfc
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f36c02f
        0x3e987fcc
    .end array-data

    :array_1e08
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f40c005
        0x3f2ec02f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 91
    :array_1e14
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3e997f63    # 0.2998f
        0x3f373ffb
        0x3f030015    # 0.51172f
    .end array-data

    .line 92
    :array_1e20
    .array-data 4
        0x3e8cffeb    # 0.27539f
        0x3d43fe5d    # 0.04785f
        0x3f39800a
        0x3f730015    # 0.94922f
    .end array-data

    .line 94
    :array_1e2c
    .array-data 4
        0x0
        0x0
        0x3ee6002a    # 0.44922f
        0x3f66c02f
    .end array-data

    :array_1e38
    .array-data 4
        0x3eba8049
        0x3c40053e    # 0.01172f
        0x3f1dbff0
        0x3ea00000    # 0.3125f
    .end array-data

    .line 96
    :array_1e44
    .array-data 4
        0x3ee00000    # 0.4375f
        0x0
        0x3f307fcc
        0x3e99ffd6    # 0.30078f
    .end array-data

    :array_1e50
    .array-data 4
        0x3e900000    # 0.28125f
        0x3e99ffd6    # 0.30078f
        0x3f378034    # 0.7168f
        0x3f724010
    .end array-data

    .line 97
    :array_1e5c
    .array-data 4
        0x0
        0x0
        0x3edf0069    # 0.43555f
        0x3f254025
    .end array-data

    :array_1e68
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3d1ffd61    # 0.03906f
        0x3f143fe6    # 0.5791f
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 99
    :array_1e74
    .array-data 4
        0x0
        0x0
        0x3eaf7f8d
        0x3f280000    # 0.65625f
    .end array-data

    :array_1e80
    .array-data 4
        0x3f0c0054    # 0.54688f
        0x3e9f7f8d
        0x3f46c02f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 100
    :array_1e8c
    .array-data 4
        0x3eb08073
        0x0
        0x3f130015    # 0.57422f
        0x3ec9003f    # 0.39258f
    .end array-data

    :array_1e98
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3f20403a
        0x3f337fe1
        0x3f75bff0
    .end array-data

    .line 101
    :array_1ea4
    .array-data 4
        0x3f137fe1
        0x0
        0x3f7b7fe1
        0x3eaaff6d    # 0.33398f
    .end array-data

    .line 102
    :array_1eb0
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f430015    # 0.76172f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 104
    :array_1ebc
    .array-data 4
        0x0
        0x0
        0x3f06002a    # 0.52344f
        0x3f6b0015    # 0.91797f
    .end array-data

    :array_1ec8
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f428049
        0x3f730015    # 0.94922f
    .end array-data

    .line 106
    :array_1ed4
    .array-data 4
        0x0
        0x0
        0x3f057fb7
        0x3f69003f    # 0.91016f
    .end array-data

    :array_1ee0
    .array-data 4
        0x3e200000    # 0.15625f
        0x3f26ffc1    # 0.65234f
        0x3ec3ffac    # 0.38281f
        0x3f757fb7
    .end array-data

    .line 107
    :array_1eec
    .array-data 4
        0x3f067ff6
        0x0
        0x3f407fcc
        0x3e9cffeb    # 0.30664f
    .end array-data

    .line 108
    :array_1ef8
    .array-data 4
        0x3e200000    # 0.15625f
        0x3d37fe09    # 0.04492f
        0x3f578034    # 0.8418f
        0x3f730015    # 0.94922f
    .end array-data

    .line 110
    :array_1f04
    .array-data 4
        0x0
        0x0
        0x3f2f8034
        0x3f678034    # 0.9043f
    .end array-data

    :array_1f10
    .array-data 4
        0x3e270111    # 0.16309f
        0x3d3c01a3    # 0.0459f
        0x3f563fbc    # 0.83691f
        0x3f4e7ff6
    .end array-data

    .line 112
    :array_1f1c
    .array-data 4
        0x0
        0x0
        0x3f2c801f
        0x3f42bfdb
    .end array-data

    :array_1f28
    .array-data 4
        0x3e838088    # 0.25684f
        0x3f4e002a    # 0.80469f
        0x3f3d7fb7
        0x3f76c02f
    .end array-data

    .line 113
    :array_1f34
    .array-data 4
        0x0
        0x3f43404f    # 0.7627f
        0x3ef78034    # 0.4834f
        0x3f6c0054    # 0.92188f
    .end array-data

    :array_1f40
    .array-data 4
        0x3eacffeb    # 0.33789f
        0x3d300150    # 0.04297f
        0x3f273ffb
        0x3f757fb7
    .end array-data

    .line 115
    :array_1f4c
    .array-data 4
        0x0
        0x0
        0x3ea1800a
        0x3f6a8049
    .end array-data

    :array_1f58
    .array-data 4
        0x3f273ffb
        0x3e76ffc1    # 0.24121f
        0x3f69ffd6    # 0.91406f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 116
    :array_1f64
    .array-data 4
        0x3f14801f
        0x0
        0x3f573ffb
        0x3f2abfdb
    .end array-data

    :array_1f70
    .array-data 4
        0x3dadff82    # 0.08496f
        0x3e70ff97    # 0.23535f
        0x3eb0ff97    # 0.3457f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 117
    :array_1f7c
    .array-data 4
        0x3ea27fa2
        0x0
        0x3f13ffac    # 0.57812f
        0x3f2c3fe6
    .end array-data

    .line 118
    :array_1f88
    .array-data 4
        0x3e6aff6d    # 0.22949f
        0x3d43fe5d    # 0.04785f
        0x3f454025
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 120
    :array_1f94
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f67bfc6
    .end array-data

    :array_1fa0
    .array-data 4
        0x3e7eff19    # 0.24902f
        0x3d280496    # 0.04102f
        0x3f3ec02f
        0x3f00403a
    .end array-data

    .line 122
    :array_1fac
    .array-data 4
        0x0
        0x3ef30015    # 0.47461f
        0x3efdff82    # 0.49609f
        0x3f6f3ffb
    .end array-data

    :array_1fb8
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3ef6809d    # 0.48145f
        0x3f443fe6    # 0.7666f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 123
    :array_1fc4
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_1fd0
    .array-data 4
        0x3f0cffeb    # 0.55078f
        0x3e96809d    # 0.29395f
        0x3f4e002a    # 0.80469f
        0x3f1d4025
    .end array-data

    .line 125
    :array_1fdc
    .array-data 4
        0x3ed4801f
        0x3ea7ff58    # 0.32812f
        0x3f2b404f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_1fe8
    .array-data 4
        0x3e52007e    # 0.20508f
        0x3d40053e    # 0.04688f
        0x3f1e3fbc    # 0.61816f
        0x3f630015    # 0.88672f
    .end array-data

    .line 126
    :array_1ff4
    .array-data 4
        0x0
        0x0
        0x3ed38088    # 0.41309f
        0x3f56ffc1    # 0.83984f
    .end array-data

    :array_2000
    .array-data 4
        0x3eb50093    # 0.35352f
        0x3f200000    # 0.625f
        0x3f4b404f
        0x3f737fe1
    .end array-data

    .line 127
    :array_200c
    .array-data 4
        0x3ed4801f
        0x0
        0x3f5b0015    # 0.85547f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 128
    :array_2018
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3d280496    # 0.04102f
        0x3f3b0015    # 0.73047f
        0x3f74801f
    .end array-data

    .line 130
    :array_2024
    .array-data 4
        0x0
        0x0
        0x3eecffeb    # 0.46289f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_2030
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3cf0068e    # 0.0293f
        0x3f3b7fe1
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 132
    :array_203c
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f2a8049
    .end array-data

    :array_2048
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f34801f
        0x3f280000    # 0.65625f
        0x3f778034    # 0.9668f
    .end array-data

    .line 133
    :array_2054
    .array-data 4
        0x3ef2007e    # 0.47266f
        0x0
        0x3f4e002a    # 0.80469f
        0x3e86002a    # 0.26172f
    .end array-data

    .line 134
    :array_2060
    .array-data 4
        0x3e4a0126    # 0.19727f
        0x3d43fe5d    # 0.04785f
        0x3f4d7fb7
        0x3f73c01a
    .end array-data

    .line 136
    :array_206c
    .array-data 4
        0x0
        0x0
        0x3f1b0015    # 0.60547f
        0x3f678034    # 0.9043f
    .end array-data

    :array_2078
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3d43fe5d    # 0.04785f
        0x3f21003f    # 0.62891f
        0x3f730015    # 0.94922f
    .end array-data

    .line 138
    :array_2084
    .array-data 4
        0x0
        0x0
        0x3edc7f78    # 0.43066f
        0x3f66c02f
    .end array-data

    :array_2090
    .array-data 4
        0x3f2d7fb7
        0x3ec6ffc1    # 0.38867f
        0x3f600000    # 0.875f
        0x3f5c801f
    .end array-data

    .line 139
    :array_209c
    .array-data 4
        0x3edd805e
        0x0
        0x3f213fd1
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_20a8
    .array-data 4
        0x3eb87fcc
        0x3d3404ea    # 0.04395f
        0x3f23ffac    # 0.64062f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 141
    :array_20b4
    .array-data 4
        0x0
        0x0
        0x3e8f7f8d
        0x3f69003f    # 0.91016f
    .end array-data

    :array_20c0
    .array-data 4
        0x3e49003f    # 0.19629f
        0x3ec6002a    # 0.38672f
        0x3ebb7fe1
        0x3f5dbff0
    .end array-data

    .line 142
    :array_20cc
    .array-data 4
        0x3e908073
        0x0
        0x3ee78034
        0x3ef57fb7
    .end array-data

    :array_20d8
    .array-data 4
        0x3f224010
        0x3ec6809d    # 0.3877f
        0x3f4d7fb7
        0x3f5dbff0
    .end array-data

    .line 143
    :array_20e4
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x0
        0x3f1f8034
        0x3ef50093    # 0.47852f
    .end array-data

    .line 144
    :array_20f0
    .array-data 4
        0x3dda0275    # 0.10645f
        0x3e1e00d2    # 0.1543f
        0x3e99003f    # 0.29883f
        0x3f1e3fbc    # 0.61816f
    .end array-data

    .line 146
    :array_20fc
    .array-data 4
        0x3efe7ff6
        0x0
        0x3f307fcc
        0x3eed805e
    .end array-data

    :array_2108
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3cdff823    # 0.02734f
        0x3f4e3fbc    # 0.80566f
        0x3f754025
    .end array-data

    .line 147
    :array_2114
    .array-data 4
        0x0
        0x0
        0x3efd805e
        0x3f6e3fbc    # 0.93066f
    .end array-data

    :array_2120
    .array-data 4
        0x3ec97f63    # 0.39355f
        0x3c87fcb9    # 0.0166f
        0x3f56002a    # 0.83594f
        0x3f19800a
    .end array-data

    .line 149
    :array_212c
    .array-data 4
        0x0
        0x0
        0x3ee27fa2
        0x3e953f7d    # 0.2915f
    .end array-data

    :array_2138
    .array-data 4
        0x3e12fec5    # 0.14355f
        0x3e030015    # 0.12793f
        0x3eaf0069    # 0.3418f
        0x3f1a4010
    .end array-data

    .line 150
    :array_2144
    .array-data 4
        0x3ee38088    # 0.44434f
        0x3e90bf5d
        0x3f24801f
        0x3f052008    # 0.52002f
    .end array-data

    :array_2150
    .array-data 4
        0x3e90ff97    # 0.2832f
        0x3ed3ffac    # 0.41406f
        0x3f3c801f
        0x3f7a4010
    .end array-data

    .line 151
    :array_215c
    .array-data 4
        0x3ee38088    # 0.44434f
        0x0
        0x3f65bff0
        0x3e90403a    # 0.28174f
    .end array-data

    :array_2168
    .array-data 4
        0x3ece7ff6
        0x3cc0053e    # 0.02344f
        0x3f173ffb
        0x3ed57fb7
    .end array-data

    .line 153
    :array_2174
    .array-data 4
        0x3f1ec02f
        0x0
        0x3f4ec02f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_2180
    .array-data 4
        0x3e0100e7    # 0.12598f
        0x3e400000    # 0.1875f
        0x3ede7ff6
        0x3f324010
    .end array-data

    .line 154
    :array_218c
    .array-data 4
        0x0
        0x0
        0x3e9dff82    # 0.30859f
        0x3f024010
    .end array-data

    :array_2198
    .array-data 4
        0x3f10403a
        0x3e4aff6d    # 0.19824f
        0x3f5effc1    # 0.87109f
        0x3f2f3ffb
    .end array-data

    .line 155
    :array_21a4
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x0
        0x3f1e3fbc    # 0.61816f
        0x3ef9003f    # 0.48633f
    .end array-data

    :array_21b0
    .array-data 4
        0x3e8dff82    # 0.27734f
        0x3f19003f    # 0.59766f
        0x3f30c005
        0x3f7b7fe1
    .end array-data

    .line 156
    :array_21bc
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ef9ffd6    # 0.48828f
        0x3f393fd1
        0x3f5f8034
    .end array-data

    .line 157
    :array_21c8
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3de1ff2e    # 0.11035f
        0x3f2cffeb    # 0.67578f
        0x3f63ffac    # 0.89062f
    .end array-data

    .line 159
    :array_21d4
    .array-data 4
        0x0
        0x0
        0x3eadff82    # 0.33984f
        0x3f47bfc6
    .end array-data

    :array_21e0
    .array-data 4
        0x3ec08073
        0x3de0029f    # 0.10938f
        0x3f1effc1    # 0.62109f
        0x3f024010
    .end array-data

    .line 161
    :array_21ec
    .array-data 4
        0x0
        0x0
        0x3e7b00bd    # 0.24512f
        0x3f4c801f
    .end array-data

    :array_21f8
    .array-data 4
        0x3eaf0069    # 0.3418f
        0x3f03ffac    # 0.51562f
        0x3f287fcc    # 0.6582f
        0x3f64801f
    .end array-data

    .line 162
    :array_2204
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x0
        0x3f10403a
        0x3f41003f    # 0.75391f
    .end array-data

    :array_2210
    .array-data 4
        0x3ec1800a
        0x3d86002a    # 0.06543f
        0x3f1f8034
        0x3ea38088    # 0.31934f
    .end array-data

    .line 164
    :array_221c
    .array-data 4
        0x3e897f63    # 0.26855f
        0x0
        0x3f037fe1
        0x3f01ffd6    # 0.50781f
    .end array-data

    :array_2228
    .array-data 4
        0x3ebc0054    # 0.36719f
        0x3e9b7fe1
        0x3f224010
        0x3f38c005
    .end array-data

    .line 165
    :array_2234
    .array-data 4
        0x0
        0x0
        0x3e887fcc    # 0.2666f
        0x3f56002a    # 0.83594f
    .end array-data

    :array_2240
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f363fbc    # 0.71191f
        0x3f2a4010
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 166
    :array_224c
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f58403a
        0x3ed9ffd6    # 0.42578f
    .end array-data

    .line 167
    :array_2258
    .array-data 4
        0x3e878034
        0x3d8e0221    # 0.06934f
        0x3f3bc01a    # 0.7334f
        0x3f6e7ff6
    .end array-data

    .line 169
    :array_2264
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f5cbfb1    # 0.8623f
    .end array-data

    :array_2270
    .array-data 4
        0x3eaa8049
        0x3d8ffeb0    # 0.07031f
        0x3f3a4010
        0x3f6e3fbc    # 0.93066f
    .end array-data

    .line 171
    :array_227c
    .array-data 4
        0x0
        0x0
        0x3ec9ffd6    # 0.39453f
        0x3f5c3fe6
    .end array-data

    :array_2288
    .array-data 4
        0x3e19ffd6    # 0.15039f
        0x3edf0069    # 0.43555f
        0x3eacffeb    # 0.33789f
        0x3f52bfdb
    .end array-data

    .line 172
    :array_2294
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x0
        0x3f157fb7
        0x3ec6809d    # 0.3877f
    .end array-data

    :array_22a0
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3d37fe09    # 0.04492f
        0x3f29800a
        0x3ec6ffc1    # 0.38867f
    .end array-data

    .line 174
    :array_22ac
    .array-data 4
        0x3f03404f    # 0.5127f
        0x0
        0x3f587fcc    # 0.8457f
        0x3eb00000    # 0.34375f
    .end array-data

    :array_22b8
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3ecaff6d    # 0.39648f
        0x3f413fd1
        0x3f4c3fe6
    .end array-data

    .line 175
    :array_22c4
    .array-data 4
        0x0
        0x0
        0x3f02bfdb
        0x3ecd805e
    .end array-data

    :array_22d0
    .array-data 4
        0x3eac7f78    # 0.33691f
        0x3f380000    # 0.71875f
        0x3f257fb7
        0x3f757fb7
    .end array-data

    .line 176
    :array_22dc
    .array-data 4
        0x3f03404f    # 0.5127f
        0x3eb0ff97    # 0.3457f
        0x3f528049
        0x3f16002a    # 0.58594f
    .end array-data

    .line 177
    :array_22e8
    .array-data 4
        0x3e89ffd6    # 0.26953f
        0x3cf7f8cb    # 0.03027f
        0x3f2cffeb    # 0.67578f
        0x3eed805e
    .end array-data

    .line 179
    :array_22f4
    .array-data 4
        0x0
        0x0
        0x3ed00000    # 0.40625f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_2300
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3eb57fb7
        0x3f40c005
        0x3f36ffc1    # 0.71484f
    .end array-data

    .line 180
    :array_230c
    .array-data 4
        0x3ed0ff97    # 0.4082f
        0x0
        0x3f6cbfb1    # 0.9248f
        0x3eb87fcc
    .end array-data

    :array_2318
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3f23ffac    # 0.64062f
        0x3f43ffac    # 0.76562f
        0x3f7a4010
    .end array-data

    .line 181
    :array_2324
    .array-data 4
        0x3ed0ff97    # 0.4082f
        0x3eb97f63    # 0.3623f
        0x3f70403a
        0x3f330015    # 0.69922f
    .end array-data

    :array_2330
    .array-data 4
        0x3ecb7fe1
        0x3cf0068e    # 0.0293f
        0x3f1a4010
        0x3e7cffeb    # 0.24707f
    .end array-data

    .line 183
    :array_233c
    .array-data 4
        0x3f1effc1    # 0.62109f
        0x0
        0x3f537fe1
        0x3e5eff19    # 0.21777f
    .end array-data

    :array_2348
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3e8a8049
        0x3f2e3fbc    # 0.68066f
        0x3f754025
    .end array-data

    .line 184
    :array_2354
    .array-data 4
        0x0
        0x0
        0x3ee3ffac    # 0.44531f
        0x3f300000    # 0.6875f
    .end array-data

    :array_2360
    .array-data 4
        0x3f193fd1
        0x3f21800a
        0x3f454025
        0x3f6e002a    # 0.92969f
    .end array-data

    .line 185
    :array_236c
    .array-data 4
        0x3ee50093    # 0.44727f
        0x0
        0x3f1e7ff6
        0x3e99003f    # 0.29883f
    .end array-data

    :array_2378
    .array-data 4
        0x3eaa8049
        0x3cf7f8cb    # 0.03027f
        0x3f28403a
        0x3ec08073
    .end array-data

    .line 187
    :array_2384
    .array-data 4
        0x3f028049
        0x0
        0x3f557fb7
        0x3eb0ff97    # 0.3457f
    .end array-data

    :array_2390
    .array-data 4
        0x3ecc7f78    # 0.39941f
        0x3eb6ffc1    # 0.35742f
        0x3f3f3ffb
        0x3f407fcc
    .end array-data

    .line 188
    :array_239c
    .array-data 4
        0x0
        0x0
        0x3eb2007e    # 0.34766f
        0x3ec9ffd6    # 0.39453f
    .end array-data

    :array_23a8
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x3ec9ffd6    # 0.39453f
        0x3ec38088    # 0.38184f
        0x3f43c01a
    .end array-data

    .line 189
    :array_23b4
    .array-data 4
        0x3eb30015    # 0.34961f
        0x0
        0x3f01ffd6    # 0.50781f
        0x3ebd805e
    .end array-data

    :array_23c0
    .array-data 4
        0x3e830015    # 0.25586f
        0x3f413fd1
        0x3f3b404f
        0x3f77bfc6
    .end array-data

    .line 190
    :array_23cc
    .array-data 4
        0x3f028049
        0x3eb2007e    # 0.34766f
        0x3f7c3fe6
        0x3f0f8034
    .end array-data

    .line 191
    :array_23d8
    .array-data 4
        0x3e8c0054    # 0.27344f
        0x3da7ff58    # 0.08203f
        0x3f2f8034
        0x3f6c3fe6
    .end array-data

    .line 193
    :array_23e4
    .array-data 4
        0x0
        0x0
        0x3ed30015    # 0.41211f
        0x3f573ffb
    .end array-data

    :array_23f0
    .array-data 4
        0x3ea7ff58    # 0.32812f
        0x3dd800a8    # 0.10547f
        0x3f2b7fe1
        0x3f48403a
    .end array-data

    .line 195
    :array_23fc
    .array-data 4
        0x0
        0x0
        0x3eaf0069    # 0.3418f
        0x3f2d4025
    .end array-data

    :array_2408
    .array-data 4
        0x3eaa8049
        0x3f48403a
        0x3f25bff0
        0x3f74801f
    .end array-data

    .line 196
    :array_2414
    .array-data 4
        0x3eb00000    # 0.34375f
        0x0
        0x3f287fcc    # 0.6582f
        0x3e30ff97    # 0.17285f
    .end array-data

    .line 197
    :array_2420
    .array-data 4
        0x3e83ffac    # 0.25781f
        0x3d3c01a3    # 0.0459f
        0x3f3dbff0
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 199
    :array_242c
    .array-data 4
        0x0
        0x0
        0x3ef78034    # 0.4834f
        0x3f687fcc    # 0.9082f
    .end array-data

    :array_2438
    .array-data 4
        0x3f1b0015    # 0.60547f
        0x3d2400fc    # 0.04004f
        0x3f43404f    # 0.7627f
        0x3ed1800a
    .end array-data

    .line 201
    :array_2444
    .array-data 4
        0x3ee97f63    # 0.45605f
        0x0
        0x3f1cffeb    # 0.61328f
        0x3ebcffeb    # 0.36914f
    .end array-data

    :array_2450
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3d3c01a3    # 0.0459f
        0x3f33c01a
        0x3f74801f
    .end array-data

    .line 202
    :array_245c
    .array-data 4
        0x0
        0x0
        0x3ee87fcc    # 0.4541f
        0x3f68c005
    .end array-data

    :array_2468
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3c7feb07    # 0.01562f
        0x3f407fcc
        0x3f200000    # 0.625f
    .end array-data

    .line 204
    :array_2474
    .array-data 4
        0x0
        0x0
        0x3f01800a
        0x3f1c0054    # 0.60938f
    .end array-data

    :array_2480
    .array-data 4
        0x3f043fe6    # 0.5166f
        0x3f254025
        0x3f4d7fb7
        0x3f773ffb
    .end array-data

    .line 205
    :array_248c
    .array-data 4
        0x3f01ffd6    # 0.50781f
        0x0
        0x3f4b404f
        0x3ea3ffac    # 0.32031f
    .end array-data

    :array_2498
    .array-data 4
        0x3e3e00d2    # 0.18555f
        0x3f31c044    # 0.69434f
        0x3ec08073
        0x3f767ff6
    .end array-data

    .line 206
    :array_24a4
    .array-data 4
        0x3f4bc01a    # 0.7959f
        0x0
        0x3f7c801f
        0x3e897f63    # 0.26855f
    .end array-data

    .line 207
    :array_24b0
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3d1ffd61    # 0.03906f
        0x3f6e7ff6
        0x3f757fb7
    .end array-data

    .line 209
    :array_24bc
    .array-data 4
        0x0
        0x0
        0x3f5cffeb    # 0.86328f
        0x3f6b7fe1
    .end array-data

    :array_24c8
    .array-data 4
        0x3d8ffeb0    # 0.07031f
        0x3d280496    # 0.04102f
        0x3f278034    # 0.6543f
        0x3f74801f
    .end array-data

    .line 211
    :array_24d4
    .array-data 4
        0x0
        0x0
        0x3f157fb7
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_24e0
    .array-data 4
        0x3f26ffc1    # 0.65234f
        0x3eecffeb    # 0.46289f
        0x3f6d7fb7
        0x3f61003f    # 0.87891f
    .end array-data

    .line 212
    :array_24ec
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5cffeb    # 0.86328f
        0x3ed50093    # 0.41602f
    .end array-data

    .line 213
    :array_24f8
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d43fe5d    # 0.04785f
        0x3f44ffeb    # 0.76953f
        0x3f73c01a
    .end array-data

    .line 215
    :array_2504
    .array-data 4
        0x0
        0x0
        0x3f09ffd6    # 0.53906f
        0x3f678034    # 0.9043f
    .end array-data

    :array_2510
    .array-data 4
        0x3e6d013b    # 0.23145f
        0x3d2bfdb5    # 0.04199f
        0x3f43c01a
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 217
    :array_251c
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3f20403a
    .end array-data

    :array_2528
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x3f2a8049
        0x3f3f8034
        0x3f7a4010
    .end array-data

    .line 218
    :array_2534
    .array-data 4
        0x0
        0x3f20c005
        0x3f00403a
        0x3f707fcc
    .end array-data

    :array_2540
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3e76ffc1    # 0.24121f
        0x3eb6002a    # 0.35547f
        0x3f63c01a
    .end array-data

    .line 220
    :array_254c
    .array-data 4
        0x3ea30015    # 0.31836f
        0x0
        0x3efc0054    # 0.49219f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_2558
    .array-data 4
        0x3f1e3fbc    # 0.61816f
        0x3e7bff04    # 0.24609f
        0x3f4f3ffb
        0x3f61003f    # 0.87891f
    .end array-data

    .line 221
    :array_2564
    .array-data 4
        0x3efcffeb    # 0.49414f
        0x0
        0x3f2f8034
        0x3f21ffd6    # 0.63281f
    .end array-data

    :array_2570
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3d4801f7    # 0.04883f
        0x3f21ffd6    # 0.63281f
        0x3f74801f
    .end array-data

    .line 222
    :array_257c
    .array-data 4
        0x0
        0x0
        0x3ea2007e    # 0.31641f
        0x3f680000    # 0.90625f
    .end array-data

    .line 223
    :array_2588
    .array-data 4
        0x3e4ffeb0    # 0.20312f
        0x3d280496    # 0.04102f
        0x3f4bc01a    # 0.7959f
        0x3f76002a    # 0.96094f
    .end array-data

    .line 225
    :array_2594
    .array-data 4
        0x0
        0x0
        0x3f17bfc6
        0x3f6b7fe1
    .end array-data

    :array_25a0
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3d2400fc    # 0.04004f
        0x3f493fd1
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 227
    :array_25ac
    .array-data 4
        0x0
        0x0
        0x3eed805e
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_25b8
    .array-data 4
        0x3e150093    # 0.14551f
        0x3ec87fcc    # 0.3916f
        0x3ea38088    # 0.31934f
        0x3f51c044    # 0.81934f
    .end array-data

    .line 228
    :array_25c4
    .array-data 4
        0x3eee7ff6
        0x0
        0x3f23c01a
        0x3edaff6d    # 0.42773f
    .end array-data

    :array_25d0
    .array-data 4
        0x3e230015    # 0.15918f
        0x3d04039b    # 0.03223f
        0x3f0fbfc6
        0x3f50403a
    .end array-data

    .line 230
    :array_25dc
    .array-data 4
        0x0
        0x0
        0x3ecdff82    # 0.40234f
        0x3ec7ff58    # 0.39062f
    .end array-data

    :array_25e8
    .array-data 4
        0x3f154025
        0x3e2d013b    # 0.16895f
        0x3f58403a
        0x3f524010
    .end array-data

    .line 231
    :array_25f4
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x0
        0x3f2a8049
        0x3ea6ffc1    # 0.32617f
    .end array-data

    :array_2600
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3f1a8049
        0x3f2abfdb
        0x3f773ffb
    .end array-data

    .line 232
    :array_260c
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x3ea78034
        0x3f48403a
        0x3f021ff3    # 0.5083f
    .end array-data

    .line 233
    :array_2618
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3cc0053e    # 0.02344f
        0x3f300000    # 0.6875f
        0x3f75bff0
    .end array-data

    .line 235
    :array_2624
    .array-data 4
        0x0
        0x0
        0x3ee0ff97    # 0.43945f
        0x3f6fbfc6
    .end array-data

    :array_2630
    .array-data 4
        0x3f113fd1
        0x3f09c044    # 0.53809f
        0x3f463fbc    # 0.77441f
        0x3f64bfb1
    .end array-data

    .line 236
    :array_263c
    .array-data 4
        0x3ee2007e    # 0.44141f
        0x0
        0x3f26002a    # 0.64844f
        0x3eb6002a    # 0.35547f
    .end array-data

    :array_2648
    .array-data 4
        0x3ec38088    # 0.38184f
        0x3bffeb07    # 0.00781f
        0x3f1cbfb1    # 0.6123f
        0x3ec50093    # 0.38477f
    .end array-data

    .line 238
    :array_2654
    .array-data 4
        0x3f1c3fe6
        0x0
        0x3f573ffb
        0x3ec0ff97    # 0.37695f
    .end array-data

    :array_2660
    .array-data 4
        0x3e5800a8    # 0.21094f
        0x3eadff82    # 0.33984f
        0x3ed57fb7
        0x3f707fcc
    .end array-data

    .line 239
    :array_266c
    .array-data 4
        0x3ecdff82    # 0.40234f
        0x0
        0x3f1bc01a    # 0.6084f
        0x3f19800a
    .end array-data

    :array_2678
    .array-data 4
        0x3ec30015    # 0.38086f
        0x3ea50093    # 0.32227f
        0x3f480000    # 0.78125f
        0x3f7dbff0
    .end array-data

    .line 240
    :array_2684
    .array-data 4
        0x0
        0x0
        0x3eccffeb    # 0.40039f
        0x3f2b404f
    .end array-data

    :array_2690
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x3cc7f77b    # 0.02441f
        0x3f1c0054    # 0.60938f
        0x3edaff6d    # 0.42773f
    .end array-data

    .line 242
    :array_269c
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x0
        0x3f357fb7
        0x3ece7ff6
    .end array-data

    :array_26a8
    .array-data 4
        0x3e32007e    # 0.17383f
        0x3e838088    # 0.25684f
        0x3ecdff82    # 0.40234f
        0x3f5c801f
    .end array-data

    .line 243
    :array_26b4
    .array-data 4
        0x3e830015    # 0.25586f
        0x0
        0x3ef800a8    # 0.48438f
        0x3f1abfdb
    .end array-data

    :array_26c0
    .array-data 4
        0x3f10403a
        0x3e850093    # 0.25977f
        0x3f513fd1
        0x3f5dbff0
    .end array-data

    .line 244
    :array_26cc
    .array-data 4
        0x0
        0x0
        0x3e82007e    # 0.25391f
        0x3f1b404f
    .end array-data

    :array_26d8
    .array-data 4
        0x3ea27fa2
        0x3f293fd1
        0x3f27bfc6
        0x3f7abfdb
    .end array-data

    .line 245
    :array_26e4
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x3ecf7f8d
        0x3f530015    # 0.82422f
        0x3f393fd1
    .end array-data

    .line 246
    :array_26f0
    .array-data 4
        0x3e92007e    # 0.28516f
        0x3d3c01a3    # 0.0459f
        0x3f378034    # 0.7168f
        0x3f71ffd6    # 0.94531f
    .end array-data

    .line 248
    :array_26fc
    .array-data 4
        0x0
        0x0
        0x3edcffeb    # 0.43164f
        0x3f663fbc    # 0.89941f
    .end array-data

    :array_2708
    .array-data 4
        0x3e91800a
        0x3d3c01a3    # 0.0459f
        0x3f36c02f
        0x3f1c0054    # 0.60938f
    .end array-data

    .line 250
    :array_2714
    .array-data 4
        0x0
        0x0
        0x3edc0054    # 0.42969f
        0x3f10403a
    .end array-data

    :array_2720
    .array-data 4
        0x3e94801f
        0x3f137fe1
        0x3f34bfb1
        0x3f737fe1
    .end array-data

    .line 251
    :array_272c
    .array-data 4
        0x3edcffeb    # 0.43164f
        0x0
        0x3f59003f    # 0.84766f
        0x3ec00000    # 0.375f
    .end array-data

    :array_2738
    .array-data 4
        0x3ec9ffd6    # 0.39453f
        0x3d37fe09    # 0.04492f
        0x3f1a4010
        0x3ea00000    # 0.3125f
    .end array-data

    .line 253
    :array_2744
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f393fd1
        0x3e89003f    # 0.26758f
    .end array-data

    :array_2750
    .array-data 4
        0x3f19ffd6    # 0.60156f
        0x3e89003f    # 0.26758f
        0x3f40c005
        0x3f654025
    .end array-data

    .line 254
    :array_275c
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x0
        0x3f037fe1
        0x3f20c005
    .end array-data

    :array_2768
    .array-data 4
        0x3e82007e    # 0.25391f
        0x3e96ffc1    # 0.29492f
        0x3f1d4025
        0x3f73404f    # 0.9502f
    .end array-data

    .line 255
    :array_2774
    .array-data 4
        0x0
        0x0
        0x3eb87fcc
        0x3f27bfc6
    .end array-data

    .line 256
    :array_2780
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d40053e    # 0.04688f
        0x3f457fb7
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 258
    :array_278c
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f69003f    # 0.91016f
    .end array-data

    :array_2798
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3cf0068e    # 0.0293f
        0x3f44ffeb    # 0.76953f
        0x3f1abfdb
    .end array-data

    .line 260
    :array_27a4
    .array-data 4
        0x0
        0x0
        0x3f093fd1
        0x3f13404f    # 0.5752f
    .end array-data

    :array_27b0
    .array-data 4
        0x3e670111    # 0.22559f
        0x3f130015    # 0.57422f
        0x3f467ff6
        0x3f778034    # 0.9668f
    .end array-data

    .line 261
    :array_27bc
    .array-data 4
        0x0
        0x3f13c01a
        0x3f0cbfb1    # 0.5498f
        0x3f78403a
    .end array-data

    :array_27c8
    .array-data 4
        0x3ead805e
        0x3d280496    # 0.04102f
        0x3f28c005
        0x3f76002a    # 0.96094f
    .end array-data

    .line 263
    :array_27d4
    .array-data 4
        0x0
        0x0
        0x3ea3ffac    # 0.32031f
        0x3f6b7fe1
    .end array-data

    :array_27e0
    .array-data 4
        0x3f1d7fb7
        0x3e7bff04    # 0.24609f
        0x3f5cbfb1    # 0.8623f
        0x3f667ff6
    .end array-data

    .line 264
    :array_27ec
    .array-data 4
        0x3f0f3ffb
        0x0
        0x3f4e7ff6
        0x3f278034    # 0.6543f
    .end array-data

    :array_27f8
    .array-data 4
        0x3e0c0054    # 0.13672f
        0x3e7eff19    # 0.24902f
        0x3ebe7ff6
        0x3f68403a
    .end array-data

    .line 265
    :array_2804
    .array-data 4
        0x3ea50093    # 0.32227f
        0x0
        0x3f0ec02f
        0x3f287fcc    # 0.6582f
    .end array-data

    .line 266
    :array_2810
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d2400fc    # 0.04004f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 268
    :array_281c
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_2828
    .array-data 4
        0x3eae7ff6
        0x3d37fe09    # 0.04492f
        0x3f29c044    # 0.66309f
        0x3f09800a
    .end array-data

    .line 270
    :array_2834
    .array-data 4
        0x0
        0x0
        0x3ea50093    # 0.32227f
        0x3f7c0054    # 0.98438f
    .end array-data

    :array_2840
    .array-data 4
        0x3ea4801f
        0x3f09ffd6    # 0.53906f
        0x3f2e002a    # 0.67969f
        0x3f737fe1
    .end array-data

    .line 271
    :array_284c
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x0
        0x3f2ec02f
        0x3f530015    # 0.82422f
    .end array-data

    :array_2858
    .array-data 4
        0x3ec0ff97    # 0.37695f
        0x3d1ffd61    # 0.03906f
        0x3f19c044    # 0.60059f
        0x3ea38088    # 0.31934f
    .end array-data

    .line 273
    :array_2864
    .array-data 4
        0x3eb6809d    # 0.35645f
        0x0
        0x3f14801f
        0x3e8f7f8d
    .end array-data

    :array_2870
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3e8c0054    # 0.27344f
        0x3f2d4025
        0x3f473ffb
    .end array-data

    .line 274
    :array_287c
    .array-data 4
        0x0
        0x0
        0x3eb57fb7
        0x3f013fd1
    .end array-data

    :array_2888
    .array-data 4
        0x3ea78034
        0x3f39800a
        0x3f2e3fbc    # 0.68066f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 275
    :array_2894
    .array-data 4
        0x3f14ffeb    # 0.58203f
        0x0
        0x3f6f8034
        0x3e6dff82    # 0.23242f
    .end array-data

    .line 276
    :array_28a0
    .array-data 4
        0x3d9bff04    # 0.07617f
        0x3df7fe09    # 0.12109f
        0x3f6b404f
        0x3f607fcc
    .end array-data

    .line 278
    :array_28ac
    .array-data 4
        0x0
        0x0
        0x3f57bfc6
        0x3f41800a
    .end array-data

    :array_28b8
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3e0ffeb0    # 0.14062f
        0x3f6a8049
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 280
    :array_28c4
    .array-data 4
        0x0
        0x0
        0x3f0e002a    # 0.55469f
        0x3f36ffc1    # 0.71484f
    .end array-data

    :array_28d0
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3ed4801f
        0x3eb3ffac    # 0.35156f
        0x3f51800a
    .end array-data

    .line 281
    :array_28dc
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f61800a
        0x3ece7ff6
    .end array-data

    .line 282
    :array_28e8
    .array-data 4
        0x3e7800a8    # 0.24219f
        0x3d4801f7    # 0.04883f
        0x3f41800a
        0x3f737fe1
    .end array-data

    .line 284
    :array_28f4
    .array-data 4
        0x0
        0x0
        0x3f037fe1
        0x3f66ffc1    # 0.90234f
    .end array-data

    :array_2900
    .array-data 4
        0x3e9f7f8d
        0x3d13fd0d    # 0.03613f
        0x3f230015    # 0.63672f
        0x3ed800a8    # 0.42188f
    .end array-data

    .line 286
    :array_290c
    .array-data 4
        0x3f03c01a
        0x0
        0x3f56ffc1    # 0.83984f
        0x3ec57fb7
    .end array-data

    :array_2918
    .array-data 4
        0x3e78feef    # 0.24316f
        0x3ecc0054    # 0.39844f
        0x3f41800a
        0x3f757fb7
    .end array-data

    .line 287
    :array_2924
    .array-data 4
        0x0
        0x0
        0x3f03404f    # 0.5127f
        0x3f0f8034
    .end array-data

    :array_2930
    .array-data 4
        0x3ed1800a
        0x3c5013a9    # 0.0127f
        0x3f478034    # 0.7793f
        0x3f40c005
    .end array-data

    .line 289
    :array_293c
    .array-data 4
        0x0
        0x0
        0x3ebd805e
        0x3f3d7fb7
    .end array-data

    :array_2948
    .array-data 4
        0x3e600000    # 0.21875f
        0x3eaf0069    # 0.3418f
        0x3ecd805e
        0x3f573ffb
    .end array-data

    .line 290
    :array_2954
    .array-data 4
        0x3ebe7ff6
        0x0
        0x3f0e002a    # 0.55469f
        0x3eff7f8d
    .end array-data

    :array_2960
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f27bfc6
        0x3f2bc01a    # 0.6709f
        0x3f78403a
    .end array-data

    .line 291
    :array_296c
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f68c005
        0x3ea0ff97    # 0.31445f
    .end array-data

    .line 292
    :array_2978
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f30c005
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 294
    :array_2984
    .array-data 4
        0x0
        0x0
        0x3ec3ffac    # 0.38281f
        0x3f67bfc6
    .end array-data

    :array_2990
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f313fd1
        0x3f3cbfb1    # 0.7373f
    .end array-data

    .line 296
    :array_299c
    .array-data 4
        0x0
        0x0
        0x3ec50093    # 0.38477f
        0x3f307fcc
    .end array-data

    :array_29a8
    .array-data 4
        0x3ea4801f
        0x3f430015    # 0.76172f
        0x3f2dbff0
        0x3f73c01a
    .end array-data

    .line 297
    :array_29b4
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x0
        0x3f3e7ff6
        0x3e430015    # 0.19043f
    .end array-data

    :array_29c0
    .array-data 4
        0x3ecb7fe1
        0x3cc7f77b    # 0.02441f
        0x3f18403a
        0x3ea2007e    # 0.31641f
    .end array-data

    .line 299
    :array_29cc
    .array-data 4
        0x3f13c01a
        0x0
        0x3f463fbc    # 0.77441f
        0x3e957fb7
    .end array-data

    :array_29d8
    .array-data 4
        0x3e46002a    # 0.19336f
        0x3e887fcc    # 0.2666f
        0x3eb78034    # 0.3584f
        0x3f34bfb1
    .end array-data

    .line 300
    :array_29e4
    .array-data 4
        0x3ed2007e    # 0.41016f
        0x0
        0x3f13404f    # 0.5752f
        0x3ee0ff97    # 0.43945f
    .end array-data

    :array_29f0
    .array-data 4
        0x3e9c0054    # 0.30469f
        0x3e897f63    # 0.26855f
        0x3f367ff6
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 301
    :array_29fc
    .array-data 4
        0x0
        0x0
        0x3ed0ff97    # 0.4082f
        0x3f30403a
    .end array-data

    .line 302
    :array_2a08
    .array-data 4
        0x3e47ff58    # 0.19531f
        0x3c1003ef    # 0.00879f
        0x3f34ffeb    # 0.70703f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 304
    :array_2a14
    .array-data 4
        0x0
        0x0
        0x3f030015    # 0.51172f
        0x3f74bfb1
    .end array-data

    :array_2a20
    .array-data 4
        0x3f0f8034
        0x3f063fbc    # 0.52441f
        0x3f55bff0
        0x3f7a8049
    .end array-data

    .line 305
    :array_2a2c
    .array-data 4
        0x3f037fe1
        0x0
        0x3f49c044    # 0.78809f
        0x3ee87fcc    # 0.4541f
    .end array-data

    :array_2a38
    .array-data 4
        0x3ea0ff97    # 0.31445f
        0x3cb7fe09    # 0.02246f
        0x3f228049
        0x3ec38088    # 0.38184f
    .end array-data

    .line 307
    :array_2a44
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x3f04bfb1
        0x3f4e002a    # 0.80469f
        0x3f60c005
    .end array-data

    :array_2a50
    .array-data 4
        0x3e200000    # 0.15625f
        0x3eb87fcc
        0x3ec9003f    # 0.39258f
        0x3f607fcc
    .end array-data

    .line 308
    :array_2a5c
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x0
        0x3f387fcc    # 0.7207f
        0x3f043fe6    # 0.5166f
    .end array-data

    :array_2a68
    .array-data 4
        0x3e9c7f78    # 0.30566f
        0x3e950093    # 0.29102f
        0x3f49c044    # 0.78809f
        0x3f7abfdb
    .end array-data

    .line 309
    :array_2a74
    .array-data 4
        0x0
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f30403a
    .end array-data

    :array_2a80
    .array-data 4
        0x3e987fcc
        0x3c70068e    # 0.01465f
        0x3f1ec02f
        0x3ef800a8    # 0.48438f
    .end array-data

    .line 311
    :array_2a8c
    .array-data 4
        0x3f1bc01a    # 0.6084f
        0x0
        0x3f6e3fbc    # 0.93066f
        0x3ef08073
    .end array-data

    :array_2a98
    .array-data 4
        0x3f024010
        0x3e938088    # 0.28809f
        0x3f51c044    # 0.81934f
        0x3f5ec02f
    .end array-data

    .line 312
    :array_2aa4
    .array-data 4
        0x0
        0x0
        0x3e9f0069    # 0.31055f
        0x3f14ffeb    # 0.58203f
    .end array-data

    :array_2ab0
    .array-data 4
        0x3e33ffac    # 0.17578f
        0x3eae7ff6
        0x3ef08073
        0x3f61c044    # 0.88184f
    .end array-data

    .line 313
    :array_2abc
    .array-data 4
        0x3ea00000    # 0.3125f
        0x0
        0x3f1b404f
        0x3f0a8049
    .end array-data

    :array_2ac8
    .array-data 4
        0x3e930015    # 0.28711f
        0x3f2b404f
        0x3f35bff0
        0x3f7cbfb1    # 0.9873f
    .end array-data

    .line 314
    :array_2ad4
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3f0b0015    # 0.54297f
        0x3f3c3fe6
        0x3f5c801f
    .end array-data

    .line 315
    :array_2ae0
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e0f0069    # 0.13965f
        0x3f354025
        0x3f5c3fe6
    .end array-data

    .line 317
    :array_2aec
    .array-data 4
        0x0
        0x0
        0x3ed6809d    # 0.41895f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_2af8
    .array-data 4
        0x3f1d4025
        0x3e5cffeb    # 0.21582f
        0x3f52bfdb
        0x3f4fbfc6
    .end array-data

    .line 319
    :array_2b04
    .array-data 4
        0x3eaf7f8d
        0x0
        0x3f0d4025
        0x3f187fcc    # 0.5957f
    .end array-data

    :array_2b10
    .array-data 4
        0x3e950093    # 0.29102f
        0x3e0f0069    # 0.13965f
        0x3f21c044    # 0.63184f
        0x3f5d4025
    .end array-data

    .line 320
    :array_2b1c
    .array-data 4
        0x0
        0x0
        0x3eae7ff6
        0x3f39800a
    .end array-data

    .line 321
    :array_2b28
    .array-data 4
        0x3e400000    # 0.1875f
        0x3dd5feda    # 0.10449f
        0x3f500000    # 0.8125f
        0x3f654025
    .end array-data

    .line 323
    :array_2b34
    .array-data 4
        0x0
        0x0
        0x3f200000    # 0.625f
        0x3f4a8049
    .end array-data

    :array_2b40
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3dcc0054    # 0.09961f
        0x3f51003f    # 0.81641f
        0x3f493fd1
    .end array-data

    .line 325
    :array_2b4c
    .array-data 4
        0x0
        0x0
        0x3f228049
        0x3f2fbfc6
    .end array-data

    :array_2b58
    .array-data 4
        0x3e8d805e
        0x3f573ffb
        0x3f38403a
        0x3f76002a    # 0.96094f
    .end array-data

    .line 326
    :array_2b64
    .array-data 4
        0x0
        0x3f30403a
        0x3ee30015    # 0.44336f
        0x3f4effc1    # 0.80859f
    .end array-data

    :array_2b70
    .array-data 4
        0x3e987fcc
        0x3dcffeb0    # 0.10156f
        0x3f35bff0
        0x3ee08073
    .end array-data

    .line 328
    :array_2b7c
    .array-data 4
        0x3f030015    # 0.51172f
        0x3ecf0069    # 0.4043f
        0x3f6c801f
        0x3f3dbff0
    .end array-data

    :array_2b88
    .array-data 4
        0x3e350093    # 0.17676f
        0x3ecc0054    # 0.39844f
        0x3f2fbfc6
        0x3f66ffc1    # 0.90234f
    .end array-data

    .line 329
    :array_2b94
    .array-data 4
        0x0
        0x0
        0x3f028049
        0x3f01003f    # 0.50391f
    .end array-data

    :array_2ba0
    .array-data 4
        0x3f1d7fb7
        0x3efd805e
        0x3f52bfdb
        0x3f65bff0
    .end array-data

    .line 330
    :array_2bac
    .array-data 4
        0x3f030015    # 0.51172f
        0x0
        0x3f38403a
        0x3ecdff82    # 0.40234f
    .end array-data

    .line 331
    :array_2bb8
    .array-data 4
        0x3dd2007e    # 0.10254f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 333
    :array_2bc4
    .array-data 4
        0x0
        0x0
        0x3f4bc01a    # 0.7959f
        0x3f5abfdb
    .end array-data

    :array_2bd0
    .array-data 4
        0x3dcffeb0    # 0.10156f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f4bc01a    # 0.7959f
    .end array-data

    .line 335
    :array_2bdc
    .array-data 4
        0x0
        0x0
        0x3f4c0054    # 0.79688f
        0x3f39c044    # 0.72559f
    .end array-data

    :array_2be8
    .array-data 4
        0x3e978034    # 0.2959f
        0x3f33c01a
        0x3f328049
        0x3f72bfdb
    .end array-data

    .line 336
    :array_2bf4
    .array-data 4
        0x0
        0x3f3a4010
        0x3ecd805e
        0x3f793fd1
    .end array-data

    :array_2c00
    .array-data 4
        0x3d9800a8    # 0.07422f
        0x3e7b00bd    # 0.24512f
        0x3ea97f63    # 0.33105f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 338
    :array_2c0c
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x0
        0x3f16002a    # 0.58594f
        0x3f0b0015    # 0.54297f
    .end array-data

    :array_2c18
    .array-data 4
        0x3f28c005
        0x3e80ff97    # 0.25195f
        0x3f6cffeb    # 0.92578f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 339
    :array_2c24
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5abfdb
        0x3f093fd1
    .end array-data

    :array_2c30
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3da5fd8b    # 0.08105f
        0x3f263fbc    # 0.64941f
        0x3f6d4025
    .end array-data

    .line 340
    :array_2c3c
    .array-data 4
        0x0
        0x0
        0x3ea78034
        0x3f587fcc    # 0.8457f
    .end array-data

    .line 341
    :array_2c48
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d3c01a3    # 0.0459f
        0x3f44801f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 343
    :array_2c54
    .array-data 4
        0x0
        0x0
        0x3f09003f    # 0.53516f
        0x3f68403a
    .end array-data

    :array_2c60
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d2bfdb5    # 0.04199f
        0x3f43404f    # 0.7627f
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 345
    :array_2c6c
    .array-data 4
        0x0
        0x0
        0x3f07bfc6
        0x3f20403a
    .end array-data

    :array_2c78
    .array-data 4
        0x3e897f63    # 0.26855f
        0x3f23c01a
        0x3f34801f
        0x3f74bfb1
    .end array-data

    .line 346
    :array_2c84
    .array-data 4
        0x3f08403a
        0x0
        0x3f780000    # 0.96875f
        0x3ea2007e    # 0.31641f
    .end array-data

    :array_2c90
    .array-data 4
        0x3eb800a8    # 0.35938f
        0x3d2400fc    # 0.04004f
        0x3f213fd1
        0x3e93ffac    # 0.28906f
    .end array-data

    .line 348
    :array_2c9c
    .array-data 4
        0x3f11c044    # 0.56934f
        0x0
        0x3f56ffc1    # 0.83984f
        0x3e7eff19    # 0.24902f
    .end array-data

    :array_2ca8
    .array-data 4
        0x3f1d4025
        0x3e9e7ff6
        0x3f45bff0
        0x3f5effc1    # 0.87109f
    .end array-data

    .line 349
    :array_2cb4
    .array-data 4
        0x3ed1800a
        0x0
        0x3f113fd1
        0x3f0fbfc6
    .end array-data

    :array_2cc0
    .array-data 4
        0x3e6a0126    # 0.22852f
        0x3e89ffd6    # 0.26953f
        0x3f22bfdb
        0x3f74bfb1
    .end array-data

    .line 350
    :array_2ccc
    .array-data 4
        0x0
        0x0
        0x3ed08073
        0x3f2fbfc6
    .end array-data

    .line 351
    :array_2cd8
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3cf7f8cb    # 0.03027f
        0x3f4c801f
        0x3f79800a
    .end array-data

    .line 353
    :array_2ce4
    .array-data 4
        0x0
        0x0
        0x3ef9003f    # 0.48633f
        0x3f71c044    # 0.94434f
    .end array-data

    :array_2cf0
    .array-data 4
        0x3e350093    # 0.17676f
        0x3f0b7fe1
        0x3ed1800a
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 354
    :array_2cfc
    .array-data 4
        0x3ef9ffd6    # 0.48828f
        0x0
        0x3f387fcc    # 0.7207f
        0x3ed30015    # 0.41211f
    .end array-data

    :array_2d08
    .array-data 4
        0x3edaff6d    # 0.42773f
        0x3c1003ef    # 0.00879f
        0x3f26c02f
        0x3ec9003f    # 0.39258f
    .end array-data

    .line 356
    :array_2d14
    .array-data 4
        0x3f00c005
        0x3f09800a
        0x3f39ffd6    # 0.72656f
        0x3f6bc01a    # 0.9209f
    .end array-data

    :array_2d20
    .array-data 4
        0x3e350093    # 0.17676f
        0x3e83ffac    # 0.25781f
        0x3ef2007e    # 0.47266f
        0x3f4b0015    # 0.79297f
    .end array-data

    .line 357
    :array_2d2c
    .array-data 4
        0x3f00c005
        0x0
        0x3f4c801f
        0x3f09003f    # 0.53516f
    .end array-data

    :array_2d38
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3ec00000    # 0.375f
        0x3f524010
        0x3f7c801f
    .end array-data

    .line 358
    :array_2d44
    .array-data 4
        0x0
        0x0
        0x3f00403a
        0x3f1c801f
    .end array-data

    :array_2d50
    .array-data 4
        0x3ec57fb7
        0x3c5013a9    # 0.0127f
        0x3f14bfb1
        0x3ed57fb7
    .end array-data

    .line 360
    :array_2d5c
    .array-data 4
        0x3f1f3ffb
        0x0
        0x3f513fd1
        0x3ecf0069    # 0.4043f
    .end array-data

    :array_2d68
    .array-data 4
        0x3ef50093    # 0.47852f
        0x3e8c7f78    # 0.27441f
        0x3f500000    # 0.8125f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 361
    :array_2d74
    .array-data 4
        0x3e927fa2
        0x0
        0x3f1ec02f
        0x3edc0054    # 0.42969f
    .end array-data

    :array_2d80
    .array-data 4
        0x3e4100e7    # 0.18848f
        0x3eab7fe1
        0x3ef2007e    # 0.47266f
        0x3f628049
    .end array-data

    .line 362
    :array_2d8c
    .array-data 4
        0x0
        0x0
        0x3e91800a
        0x3f0cbfb1    # 0.5498f
    .end array-data

    :array_2d98
    .array-data 4
        0x3ed30015    # 0.41211f
        0x3f15bff0
        0x3f36c02f
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 363
    :array_2da4
    .array-data 4
        0x3f1f3ffb
        0x3ed00000    # 0.40625f
        0x3f6c801f
        0x3f4f3ffb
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
