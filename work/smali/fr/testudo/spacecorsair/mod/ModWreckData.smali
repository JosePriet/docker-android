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

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a2e

    .line 42
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a3a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001c701ef83fec3ffc78fe7ffe7ffe7dfe7ffe3ffe1fd80fe00fb007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v10

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a46

    .line 44
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a52

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e01fe6ffe7ffe3ffc7ffe7ffe3ffc3ff80ff00fe00ff007e007600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a5e

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a6a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000a200ff81ffc3ffc3ffc3ffe7ffd7ff87ff07fe07fc07e807c0078000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a76

    .line 47
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a82

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e00fe01fe0ffe6ffe1ffc0ff81ff01fe01ff00fe00fe004400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2a8e

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2a9a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018003f003f007ff87ff87ff87ffc7ffe7ff23fe07fe07fc07e4030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2aa6

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ab2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003027f07ff87ff8fff81ffc0ffc07fc07fc07fe01fe007e001e00160000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 40
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "aurora"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2abe

    .line 52
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2aca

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

    fill-array-data v6, :array_2ad6

    .line 54
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ae2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e60fe7ffc3ffc3ffc1ff81ff00ff007e007e007c003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2aee

    .line 55
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2afa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004003c007e007e00ff07ff877fa63fe27fc37fc1ff80ff80ff00ff007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 50
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bastille"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b06

    .line 58
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b12

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "010001d401fc01fe03ff007e03fe0ffe39fe3df80fe00fe007c007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b1e

    .line 59
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b2a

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

    fill-array-data v6, :array_2b36

    .line 61
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b42

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003d00ff00ff01ffc3ff83ff83ff03ff83fe03ff01fe00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b4e

    .line 62
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b5a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c007c007e01fe01fe01fe03fe07fe07fe1ffe1ffc0ff807c003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b66

    .line 63
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b72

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

    fill-array-data v6, :array_2b7e

    .line 65
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2b8a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000180038007e00ff03ff01ffe1ff87ff07ff01ff03ff01fe01fc007800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2b96

    .line 66
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ba2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018007f007f807fc07ff87ff87ffc7ffc3ff81fe00ff003c000c000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2bae

    .line 67
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000080038007c037e07ff00fe03fe07fe3ffe0ffe07fe03f801f800e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2bc6

    .line 68
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bd2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000030007003fc0ffe0ffe1ffe1ffe1ffc1e641860000010004000c0000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 56
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bastion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2bde

    .line 71
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2bea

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

    fill-array-data v6, :array_2bf6

    .line 73
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c02

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018019e07bf77ff27fe23ff03ff03ffc1ff80ff00ff007e003c000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c0e

    .line 74
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c1a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001818381c3e7c7e7efe7efffe73fe63fe61fe707e723e243c040c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 69
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bulldog"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c26

    .line 77
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c32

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

    fill-array-data v6, :array_2c3e

    .line 79
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c4a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c00fc0dfe3ffe7ffeffff7fff7ffe7ffc1ff81ff00fe007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c56

    .line 80
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c62

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0db01ff83ffc4ffe47f66fe27fc27fc63fec7ffe7ffe7ffe3ffc1ff80f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 75
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bulwark"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c6e

    .line 83
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c7a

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

    fill-array-data v6, :array_2c86

    .line 85
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2c92

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003e0ffe7ffec7fe4ffe7ffe3ffc3ffc1ff80ff007e007e007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2c9e

    .line 86
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2caa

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

    fill-array-data v6, :array_2cb6

    .line 88
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2cc2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c1c277fe3ffc3ffc3ffc1bf811f801f00ff007e007e003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2cce

    .line 89
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2cda

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000047de7ffe7ff663e243c243c267e77ffeffff7ffe7ffe7f8f7f8f77020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ce6

    .line 90
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2cf2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08101db81ff83ffc3ffc3ffc3ffc7ffe7ffefffffbfff1fff1fe60fe60660000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 81
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_helion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2cfe

    .line 93
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d0a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000e001f0036002de00feb67f3d9e308c02c003c00100010000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d16

    .line 94
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d22

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000400fe03fe07fc0ff81ff83ffc3ff87fc07fc07c0078006000600040000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d2e

    .line 96
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d3a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f803f00ff80ff81ff83ff83ffc37e817e807c003c00380010001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d46

    .line 97
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d52

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800020003801fc01fe03f671e61fff13ff51fe41fe03fe07fc0ff807f00080"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d5e

    .line 98
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d6a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008007901fec27c047805f807fe0ffe0fff07ffc7fe6738433801f800fe00100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d76

    .line 99
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d82

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000a001a011f07bfe7ff63ffc1ff80ff00fe007e007c00660044002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2d8e

    .line 101
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2d9a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003001f007f01ff87ffe63f627e407e007e001c003c00180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2da6

    .line 102
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2db2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000001000701fe01fe07fe3fce1fc81f887ff87ff83ff83ff01fe00fc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2dbe

    .line 103
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2dca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f81c7c107c507c517c5bfc9feeffeedffe4ffc473866303c203c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2dd6

    .line 104
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2de2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003c003e007c86788778c3f9e1f3e0fbe0ffe0f0e1e0e5c00700060000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2dee

    .line 105
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2dfa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000080008000c100c107e103f3e7f3e3ffe3ffe1dfc00f80058001000100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 91
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_ironclad"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e06

    .line 108
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e12

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006000f001f801fc43ffe7ffe7ff87ff87ff87ffc7ffc3ff01fe007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e1e

    .line 109
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e2a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e1c7f7eff7f7fbe7f9e7fbe7efe7efe01fe01fe01fe03fe03c600800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e36

    .line 111
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e42

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000008003800f801f80ffc3ffe3efc7ffefffe7ffe71f831f8006000200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e4e

    .line 112
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e5a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001ff83ffe1ffe0ffe3ffe3ffe0ffe0ffc07f803fc03fc03fe00fc01fc0020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e66

    .line 113
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e72

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000078007e007f807fc07fc03fc83ffc7ffc7f7e7ff4fff07fe07f007c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e7e

    .line 114
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2e8a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000505078f0f8f87cfe7fff7fff7fff0fff0ffe0bfe03c8038004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2e96

    .line 116
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ea2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c0013c0f3c3ffe3ffe3ffe7fff7ffe7f9e7e0e7e043e00100000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2eae

    .line 117
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2eba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007001f807f807f007f003fc83ff83ffc3ff87ff87ff07f003f003e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ec6

    .line 118
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ed2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f0007c047c0c7e3ffe1ffc1ffc7e3e7f3c3f3c3f7c3ffe0ffc07f80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ede

    .line 119
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2eea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001b807fe07fe07fe3ffc7ffc67f80ffe03fe1ffe3ffe3ffe2ffe07fc0008"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ef6

    .line 120
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f02

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008204720e3e2e7e7f7e7ffcfff8ffc07fc07f0076007400200020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 106
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_kretari"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f0e

    .line 123
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f1a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007c007f00fc04fc03ff03ff07ffe7ffe7fbe7ffe1ff807e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f26

    .line 124
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f32

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008000c00060006000c203de03fe0ffc1ff03fe00ff007f00fc00b800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f3e

    .line 126
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f4a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008009000f107b987bfe7cfe3ffc2ff427e007e003c003c003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f56

    .line 127
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f62

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000002000600ec01f80ff20ffc1ff823f863fe7ffe07fe03f800c800080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f6e

    .line 128
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f7a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000060002c001e401fc07ff03f3c3f3eff7e7ff87ff07fe07f0020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f86

    .line 129
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2f92

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008004f00cf00ff007f007f417f80ff067f63cf61cfc1878003000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f9e

    .line 131
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2faa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000c003c00ff03f987f9e3ffc7ffe4ff20fe00fe00fd0078001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2fb6

    .line 132
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fc2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004000f00ff007f803fa07e017ea1ff07ff03ff03f800b80018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2fce

    .line 133
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fda

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003c001f2c1ffebfdefffe7e3c7e1c7e303e601fe00f80080004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2fe6

    .line 134
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2ff2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000000012006200e701f223e063e1c7ff47fc83fc00fe007c00e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ffe

    .line 135
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_300a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000bc02fc01fc03fe03fe0ffc0bfc43f861f83ff00ff007f00fc001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 121
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_reaver"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3016

    .line 138
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3022

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000002001e007801f003f01ff80ff007c803d003e007c00f001c0030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_302e

    .line 139
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_303a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001fe83cfc7cfe7e7e7e7e7e7a3f7c1e783ef01e701ec00f800f0005000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3046

    .line 141
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3052

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002c087c187f7e7ffe3ffe2ffa27f20ff80ff80dc80d90049004a000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_305e

    .line 142
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_306a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003000fc17fc79fc21fe0ffe0ffe07fe1ffc7ff03fe003f800f800f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3076

    .line 143
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3082

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003e001fc03ff81ff85ff87ffe7ffe3ffc1fec0ff81ff01b6002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_308e

    .line 144
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_309a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e341f7c3f7c7ffe7ffe7ffefffe7ffe7ffc67fe27fc07f801c001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30a6

    .line 146
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000003c007e039fc31f87ffc3ffe7fde73cc738c31981918092000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30be

    .line 147
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30ca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000017c00fe04fe067e07fc017f003f800f807f803fc01fe00f000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30d6

    .line 148
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003000e80ff80ffa039e0ffe1ff81fc03f803fe03f807f801e000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30ee

    .line 149
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30fa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003e06e787fc670fe387c18f818fe39fc3ff80ff803fc03f807f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3106

    .line 150
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3112

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000bc00fc82fee6ffe7bfef1fe71fe71be7b1e380e381c183808100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 136
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_spartan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_311e

    .line 153
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_312a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001fe01fe03fe02fc06fc1ffc39fc7dfc7ff83f701fe00fc0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3136

    .line 154
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3142

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e03fc0ffc3ffc7ff87ff07ff03ff03fe03e007e007800700030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_314e

    .line 156
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_315a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000008001c207ff07ff87ffc3ffe3ffc0ff80fe007e007c003c003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3166

    .line 157
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3172

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000004001c01fc07f20ffe07fc07fc07f80ffc3ff81ff007f003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_317e

    .line 158
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_318a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000400070003e001fe05ff07ffc7ffe3ff81ff03ff83ff01e001c0008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3196

    .line 159
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31a2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003e7c7e7e7f7effff7fff7ffe3ffe3ffe1ffc07ec00e800e0004000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_31ae

    .line 161
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018001c007f80ff84ff87ffc7ffe7ffe3ffc0fc80fc007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_31c6

    .line 162
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31d2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000009801fc03fe03fc0ffc1ff80ff80ffe3ffc7ff03ff00ff801f000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_31de

    .line 163
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31ea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000c003fc07fe07ff07ff01ff00ffe3ffe3ff81fe81f801f800f8001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_31f6

    .line 164
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3202

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001f21ffe3ffe7ffefffc7ffc7ffc7ffe7ffe23fc01f80078001000100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_320e

    .line 165
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_321a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018007ff87ff83ff87ff83ffe7ffe7ffe7ffc7ffc7ff80ff807f007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 151
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_varn"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3226

    .line 168
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3232

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "010001fc01fe01fe007e07feff7e7efe7cfe3e7c1ef00fe007c007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_323e

    .line 169
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_324a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001800fc021e063e0ffe1ffc7ffc7ff8fff8fffcfff87ff07e0030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3256

    .line 171
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3262

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000020007000fbe3ffe7ffe7ff07fe07fe07f803f003f001e001c000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_326e

    .line 172
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_327a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007c00ff00ffc7ffc7ff87ff87ffc7ffc3ff83ff83ff03fc01fc003800100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3286

    .line 173
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3292

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000400fc0ffc3ffc3ffe7ffe7ffe7ffe7ffc1ffe1ffe1ffe183c001c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_329e

    .line 174
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32aa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000001a01ffc3ffe3ffe7ffe7ffe7fff4ffe47e647c001c0018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32b6

    .line 176
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32c2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000040064016787e7ffe3ffc3ff037f817f01ff00fe007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32ce

    .line 177
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32da

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c007c00ff00ff01f981ff83ffc3ffe3ffc1ff81ff87ffe7ffc0e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32e6

    .line 178
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32f2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000cf01ff83ffe3ffe3ffc7ff83ff83ffe3ffe7ffc7ff83ff80ff003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32fe

    .line 179
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_330a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001001f007fc07fe1ffc3ff83ff85ff87ff81ff80ffc1ff80ff807f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3316

    .line 180
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3322

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000002184218c258c7fce7ffe7f9efe1fe41fe00e4006400200020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 166
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_warden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_332e

    .line 183
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_333a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c07fe03fe0ffc3ff83ff87bf87bf07ff073e033e01fc00f8007000200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3346

    .line 184
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3352

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001201fe039817903f207fe03fe07fe07fe07f803c001c001c000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_335e

    .line 186
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_336a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003f00ff80ffe0ff83ff87ffc7ff07fe03fc03f801f801f000e000400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3376

    .line 187
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3382

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003c007f003fe03ff81ff83ff87ffe7ffc7ff83ff07ff03fe01f8007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_338e

    .line 188
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_339a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001801fc02fc07fc3ffe7ffe3ffe3ffe3ffc1ff81ff803f8007800700000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33a6

    .line 189
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000810289c78de79fe7fff7ffffffe7ffc7fe81fc00fc00f00060000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33be

    .line 191
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33ca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038003e047f87ffe3ffc3ffc3ffc1ff81ff00ff00fe007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33d6

    .line 192
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003c007f81ffc1ffc1ffc07fe07fe0ffe0ffe0ffc1ff87ff07fe039c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33ee

    .line 193
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33fa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001e61ffc7ffc7ffc7ff87ff83ff07fe03ffc1ff81ffc1ffc1ff80f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3406

    .line 194
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3412

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f800ff81ff01ff85fe01fe01ff01ffc1ffc3fe03fe03fe01ff027e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_341e

    .line 195
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_342a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004008400fc07fe67ff67ffe7ffe7ffe7ffe7efefc7f783e401e00020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 181
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cardinal"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3436

    .line 198
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3442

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

    fill-array-data v6, :array_344e

    .line 200
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_345a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e70fe7ffc7ffc7ff83ff83ff83ff01ff00fe00fc00380038001000100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3466

    .line 201
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3472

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

    fill-array-data v6, :array_347e

    .line 203
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_348a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c011c0e3c0ffe1ffe0ffe0ffc3ff03fe07fc03f803f801f000c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3496

    .line 204
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34a2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007800fc01ff81ff81fce3f8e7f847ff87ff87ff03ff81fe00fc007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34ae

    .line 205
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffe7ffeffffffff67fe63fe03fc07f807f003f003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 196
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cobalt"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34c6

    .line 208
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34d2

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

    fill-array-data v6, :array_34de

    .line 210
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34ea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06000f801f803fe03fc83ffc7ffe7ffe7ffe33fc13f803e007e007c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34f6

    .line 211
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3502

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003f007f807fc07fc07ff03ffc1ffc3ffe1ffe01fe00fe00fc003800380000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 206
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "crimson_throne"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_350e

    .line 214
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_351a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002ffc7ffe7ffe0f3c3e3c7c7e7dfe7ffe7ffe3ffe2ffc3ff81ff808180000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3526

    .line 215
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3532

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffc7ffe7ffe7ffe7ffe7ffe7ffe7e7e7c1a7020300020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_353e

    .line 217
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_354a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "02900ff80ff80ffc1ffe0ffc0ffc1e1c1e1e7f7e1ffe1ffc0ffc07fc0cd80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3556

    .line 219
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3562

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c003c04ff07ff07ffe7ffe7ffa7ff83ffc3bdc311c1808180000200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_356e

    .line 220
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_357a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000010007c007f807f80ffc0ffc0bfe07fc17f81ff07ff07ff81ff000f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3586

    .line 221
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3592

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c003f01ff811fe00fe21fc77fc7ffc7ffc7c7c78787c707fe03e800400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_359e

    .line 222
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35aa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001804f00fc01fc03fc83fe03ffc7ffc7ffe7ffe3ffe0ffc03f801c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35b6

    .line 223
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35c2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ff87ffc7ffc7ffc3ffe1ffe1fe61fc21fe41ff807f803f803f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 212
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "foundry"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35ce

    .line 226
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35da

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

    fill-array-data v6, :array_35e6

    .line 228
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35f2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038fc63fee3ffffffffffffff7fee7fe63ffc1ff807e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35fe

    .line 229
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_360a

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

    fill-array-data v6, :array_3616

    .line 231
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3622

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "339c7ffe7ffe7ffe7ffc7ffc23fc20fc31fc3ffc3ffc7ffe7ffc3ff807c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_362e

    .line 232
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_363a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003000f803fc073c0c0c380c7f787ff87ff87ffe7ffc7ffc1ffc03fc00f80020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3646

    .line 233
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3652

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0c000f001fc00fe03ff03ffc0ffe0ffe1ffe1ffe1ffe0ffe1ff83f801f000400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 224
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "graywall"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_365e

    .line 236
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_366a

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

    fill-array-data v6, :array_3676

    .line 238
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3682

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002e007f1e3ffe3ffc1ff81f880fd007e007e007e007c003c0018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_368e

    .line 239
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_369a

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

    fill-array-data v6, :array_36a6

    .line 241
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006003fe07ff07ff87ff87ffc7ffe7ff81ff81ff80ff807f801f800f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36be

    .line 242
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36ca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018007e01ff07fe1ffe1ffe07fe0ffe1ff81fe03fc07f003f001c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36d6

    .line 243
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "012403fe07fe07fe0ffc1ff81ff83fe07fc07f807f80ff007e007e0074000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 234
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hornet"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36ee

    .line 246
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36fa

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

    fill-array-data v6, :array_3706

    .line 248
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3712

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000471c27fe27ffe7ffe3ffc3ffc11f809f007e003c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_371e

    .line 249
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_372a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ee00ff01ff03ff83ffc7ffc7ffc7ffc7ffe3ffe7cfe783e583018200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 244
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hydra"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3736

    .line 252
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3742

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

    fill-array-data v6, :array_374e

    .line 254
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_375a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "7f007f807e887e1c7fbe7ffe3f1e1f1e3ffc7fd07f803f003e0006001c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3766

    .line 255
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3772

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

    fill-array-data v6, :array_377e

    .line 257
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_378a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "1fd83ffe3ffe1f8e3ffc1ffc1ff81ffc03fc71fe3ffc0ff80ff007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3796

    .line 258
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37a2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003800fe01ff03ff83ffc7ffc7ffe3ffe1ffe3fbc3c1c7e301ff00f800200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37ae

    .line 259
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004001f007f80ff81ffc3ffe3ffc7ffc7ffc7ff83fe03ff03ff807f001f000c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 250
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "imperator"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37c6

    .line 262
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37d2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e007e03fe03fe0ffe03fc03fc07f807e03fe03f801e0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37de

    .line 263
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37ea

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

    fill-array-data v6, :array_37f6

    .line 265
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3802

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000c000700078007fe07ff83ff83ffe1ffc0dfc01fe0078003000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_380e

    .line 266
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_381a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001e003e007e01fe00fc01fe1ffc0ff80ff03fe00fc007800c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3826

    .line 267
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3832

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

    fill-array-data v6, :array_383e

    .line 269
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_384a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c017e03ff03ffe3ff81ffc0ff80ff81fe01ff00fe00fe007e001400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3856

    .line 270
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3862

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000006001e01f7e0fff07fe1ffe2ffe0ffe1ffc07fc01f803f800f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_386e

    .line 271
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_387a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000430063c07fc0fff87ff87ff87ff87ff03ffc3ff01f801f80070000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3886

    .line 272
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3892

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000078047f47ff2fff2fffe7ffe7ffe7ff67ff67ffe7ffe7c3c383810000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 260
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "ironside"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_389e

    .line 275
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38aa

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

    fill-array-data v6, :array_38b6

    .line 277
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38c2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000fc03fc1ffc3ffc3ffcfffefffe7ff27fe27fe67ffe7ffe3ff80ff007c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_38ce

    .line 278
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38da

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

    fill-array-data v6, :array_38e6

    .line 280
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38f2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c001e007f61ffffff7fffffffffffffff7ffe3ffc1ff80ff007f003c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_38fe

    .line 281
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_390a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00200ff047fe03fe5ffefffe7ffe7ffe3fe23fe03fe63ffe3ffe3ffe3f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3916

    .line 282
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3922

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff81ff83ffc3ffc3ffc7ffeffffffffffffffffff9f700e70060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 273
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "leviathan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_392e

    .line 285
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_393a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001801f801f807fc13f063e063f043e063e033e007e003f803e000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3946

    .line 286
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3952

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "18803fe037e037f01ff007f81ff803f803fa3ff807f00fc03f801f003f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_395e

    .line 288
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_396a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c003e007f807f007f01ff01ff83ff87ffe1ffe0ffc1ff83ffc799e0800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3976

    .line 289
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3982

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003003e007f007f807f823c043f843fc43fa21f809f803f803f801f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_398e

    .line 290
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_399a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f000f800f801fc01fc00f880f820fc21fc20fc41ff01fc00f800f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39a6

    .line 291
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003fe07fee7ff67ffe3ffc3ffc3ffc3ff81ff01fe00fe00f8004000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39be

    .line 293
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39ca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000060006003e40ffc7ff81ffc3ffc3ff81ff03ff87ffc7fdc779c30180000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39d6

    .line 294
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018001f803fd21ff83fe03fc07fc07fc03f801fc01fe01fc00f8007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39ee

    .line 295
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39fa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001e007e007e01ff80fe40fe207e207c21fc41fd01fc00f800f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a06

    .line 296
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a12

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000000001803f807fc0fe81ffe7ffe7ffc7ff47fc07fc07f0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a1e

    .line 297
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a2a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000038007fc7ffe7ffc7ffc3ffc3ffe0ffe07f807f803f0031001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 283
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mantis"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a36

    .line 300
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a42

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

    fill-array-data v6, :array_3a4e

    .line 302
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a5a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000718077c67f4fbe2fffe7ff87ffc3ffc01f80bfc0ffc0338031001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a66

    .line 303
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a72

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

    fill-array-data v6, :array_3a7e

    .line 305
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a8a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038e7ffe7ffc7ffc7ffc1e781e601c400c700c7004600460046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a96

    .line 306
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3aa2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000600260024006c5fecffe5fff7f3f7f1e7f1e7e3e7e7e301c000c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3aae

    .line 307
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3aba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000080008101818383c383c7c3c7c3e7ffe7ffefffe7ffe7ffe7ce038400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 298
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "monolith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ac6

    .line 310
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ad2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003801f800fc01fc07fc0ffc3ffe0ffe0ffc3ff87ff81ff00fe00f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ade

    .line 311
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3aea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000017d87ffe7ffe7fde7f9c7fb87fc07fc03f001fc00ff007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3af6

    .line 313
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b02

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c101e39fe7ffe7ffc7ff83ff83ff01fe00fc00fc007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b0e

    .line 314
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b1a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000020003c007c007e00ff807fe07fe03ff07ff87ff83ff01f001e000f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b26

    .line 315
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b32

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000bf81ff83ffc7ffe7ffe7ffe3ffe1ffe0ffe07fe03fe00fe00fc000c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b3e

    .line 317
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b4a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000030003b00ffe0ffc1ff01ff83ff87fc03fc03f803f801f001f000e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b56

    .line 318
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b62

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038003d003f803fc07ffc7ffc3ffc1ffc1ffe7ff83ff81ff00fc007800100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b6e

    .line 319
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b7a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000600be01fe07fe0ffe3ffe1ffe3ffe7ffe3ffe3ffc60fc003e001c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b86

    .line 320
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b92

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001c021c2238f63cff3ffe7ffe7ffcfff07ff03fc03f800f80060006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 308
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "moth"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b9e

    .line 323
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3baa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004000f000b800fc01fe01fe01be03be07fe3ffe73ce0180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3bb6

    .line 324
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bc2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000002000300070007801fe03fc07f81ff03fe07f807e003c0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3bce

    .line 326
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bda

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000004e00fe01fe03ff05ff87ffc3ff80fe007c00f8007c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3be6

    .line 327
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bf2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003201ff03ff03ffc7ffc7ffc3ffc3ffc3ff83ff03ff07f807f003e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3bfe

    .line 328
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c0a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000200060007000f400fe00ff83ffe0ffc0ff80ffc1ffe7ffc0ffc00fe0020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c16

    .line 329
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c22

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000080018023c027e037e03fe0ffc0ff81ff83ff87f787c18203800200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c2e

    .line 331
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c3a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000004600ff01ff81ff83ffc0ffe1ffc3fd81fd00f8007c007c0078001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c46

    .line 332
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c52

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000db803fc17fc17fe1ffe0ffe1ffc3ffc3ffc0ffc03fe007e003c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c5e

    .line 333
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c6a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000100018001c003c00fe81ff83ff03fe03ffc3ff87fe03fc83fc07f000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c76

    .line 334
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c82

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000200060006000c000e001fc03fe03ff07ff80ffc07fe09fc00780000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c8e

    .line 335
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c9a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008007800fc01fe07ff8fffa7ffe3ffc0ffc0ff40fe006e0042000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 321
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mule"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ca6

    .line 338
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cb2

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

    fill-array-data v6, :array_3cbe

    .line 340
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000073de7fc27f867fce7ffe7ffe7ffe7ffe3ffc07e007e00ff007e003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3cd6

    .line 341
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ce2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ff87ffc7ffc7ffefffefffe07ff07fe013e001e001e001c00300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 336
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raptor"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3cee

    .line 344
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cfa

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

    fill-array-data v6, :array_3d06

    .line 346
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d12

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003c007f807fe01ff01ff003f803f807f00ff003f001f80078003c00060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d1e

    .line 347
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d2a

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

    fill-array-data v6, :array_3d36

    .line 349
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d42

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000832c47fc67ffe7ffe7ffc3ffc31fc11f80bf00ff00ff00d30042000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d4e

    .line 350
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d5a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ffc1ffc3ffe3ffe7ffe7ffe7ffc7ffc7ffc7ffe3ffe3ffc07fc03f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d66

    .line 351
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d72

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001fc01fe03ff81ff83ffc1ffe1ffe1ffe7ffc7ffc1ffe3ffc7ffc3ff00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 342
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raven"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d7e

    .line 354
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d8a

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

    fill-array-data v6, :array_3d96

    .line 356
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3da2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "24007e007f003f427ffc7ff03fc07f807c807d003e003c001c00180008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3dae

    .line 357
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3dba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000600070047c1c3ffe3ffe1ffc03f801f800f8007e001c001c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 352
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sanctum"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3dc6

    .line 360
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3dd2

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

    fill-array-data v6, :array_3dde

    .line 362
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3dea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000030fc7ffe7ffe7ffe7ffe7ffe7ffe7ffc09f009f007e007c003c001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3df6

    .line 363
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e02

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

    fill-array-data v6, :array_3e0e

    .line 365
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e1a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c001f001fc03fc0ffc0ffc183c403e00fe1ffc1ff87ffc7ff83fc01800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e26

    .line 366
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e32

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008003c00fe03fc03fe01ff01ff03ff87ff07fe03ff03ffc7ffe3ff807f00030"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e3e

    .line 367
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e4a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "17607ff87ff67fc23ff83ff01ff03ff01ff01ff007f00ff03ff01fe00fc00200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 358
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_helion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e56

    .line 370
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e62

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

    fill-array-data v6, :array_3e6e

    .line 372
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e7a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01f803fa07fe1bf830f877fcf7fe77fe37fe0ffe0ffe05f6007400e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e86

    .line 373
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e92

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

    fill-array-data v6, :array_3e9e

    .line 375
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3eaa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000001c019c07ee07ee0fce1ffc1ff03fe07fc00e003c001c0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3eb6

    .line 376
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ec2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000800240078027083d387e7e377c133807bc01f800780078003800080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ece

    .line 377
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3eda

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff85ffa7ff263fe63fc3ff81ff81fe007e003e003c0030002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 368
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_ironclad"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ee6

    .line 380
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ef2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001fe07fc0ffc07fc07f207fc07ff07fb87fff3fbe1ffc07e003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3efe

    .line 381
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f0a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001f801fc00ff01ff81ffe1ffe1ffe3ffe0ffc1ff803f801fc001c00380000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f16

    .line 383
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f22

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000100018801fc07fc27fce7ffe3ffc1ff81ff00ff00fe007e007c001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f2e

    .line 384
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f3a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f003f007fe07fe03ff83fe07ffc7ff03fe03ff07ffc7ffc1ff003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f46

    .line 385
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f52

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007ff07ff87ffc3f3e1fff1ffe07fe07fe1ffe0ffe0ffe07fe03fe007c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v11

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f5e

    .line 387
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f6a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008000c001c003f007f81ff01ff03ffc3ff80ff00fe007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f76

    .line 388
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f82

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e007ee0ffc07f203f0c3fc07ff07fd03fe03ff07ffc7ff01f000f000200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f8e

    .line 389
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f9a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000070007803fe0fff3ffc02fc0bfe0ffe03fc03fc1ffe03fe00f803f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fa6

    .line 390
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fb2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006e83ffc3ffe7ffefffe7ff63ff83fd83ff01ff817d80380039003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 378
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fbe

    .line 393
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001f003f803fc07fc03fe07fe07fc0ff87ff873f807f01fc01fc005800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fd6

    .line 394
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fe2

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

    fill-array-data v6, :array_3fee

    .line 396
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ffa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003a003e003fc07f807f83ffc3ffc7ffc7ff63ffc3ff81e700c2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4006

    .line 397
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4012

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f001fc07f80ff80ffc0ffc1ffe1ffc07f807f807f03ff001e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_401e

    .line 398
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_402a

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

    fill-array-data v6, :array_4036

    .line 400
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4042

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000018003c006e01e783e7c7ffc7ffe7ffe7f7e3e7c1e780e3004200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_404e

    .line 401
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_405a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f801f803fa07fe07fe0ffe0ff01fe003f001f007e01fc003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4066

    .line 402
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4072

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006001f801fc07fc07ff07ff07fc01fe007f807e00ff007f803f001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_407e

    .line 403
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_408a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000043064f8e7ffe7ffe7ffe7ffe7ffe0fe40fe00fe00fc003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 391
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_spartan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4096

    .line 406
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40a2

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

    fill-array-data v6, :array_40ae

    .line 408
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c27ffe7ffe7ffe3ffc3ffc1bf813f807f007e007c003c003c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_40c6

    .line 409
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40d2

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

    fill-array-data v6, :array_40de

    .line 411
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40ea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004fc07ff07ff87ffe7ffe3ffc3ffc1ffc1ff81ff80ff00ff007e000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_40f6

    .line 412
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4102

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fc01fc01fc01fc03ff87ff07fc07f807fc07f803fc01ffc0ff801f80010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_410e

    .line 413
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_411a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "3ff07ff87ff84ffc07fc1ffc1ffc3ffe7ffe7f1e7f1e7f7e3ffc1ffc07f80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 404
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_varn"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4126

    .line 416
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4132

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

    fill-array-data v6, :array_413e

    .line 418
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_414a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004f20fef3ff7ffe7ffe1ff809f001f00bf007e007e003c001c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4156

    .line 419
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4162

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

    fill-array-data v6, :array_416e

    .line 421
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_417a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c3e18180ff807f007e007e007f007e007e007e003e007900c0003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4186

    .line 422
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4192

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f807fc03ff07ff87ff87ffc7ff87ff07ff87ff81ffc07fc00f800380010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_419e

    .line 423
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41aa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000f000fe07fc1ffc3ffe3ffe3ffe1ffe1ffe7ffe3ff83ff00f000e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 414
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_warden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_41b6

    .line 426
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41c2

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

    fill-array-data v6, :array_41ce

    .line 428
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41da

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c807fce7ffe7ffe3ffe3fe21fe01fe80ff007e007e007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_41e6

    .line 429
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41f2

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

    fill-array-data v6, :array_41fe

    .line 431
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_420a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e03fe7ffc7ff83ff01ff01ff03ff03ff03ff01fe0086008400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4216

    .line 432
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4222

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018f03fe3ffe7ffe7ffe7ffe7fff7ffe7ffe7ffc7ffc3fbc3f0010000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_422e

    .line 433
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_423a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff01ff81ffc3ffc3ffe3ffe7f9e7f1e7807780070004000c00040000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 424
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "seraph"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4246

    .line 436
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4252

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

    fill-array-data v6, :array_425e

    .line 438
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_426a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0024003c203c1c7e0ffe07fe03fe01fe00de005e003c003c0018001800000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4276

    .line 439
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4282

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001c007801f007f00fe03fc03f803f003e007c003c00380020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 434
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sovereign"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_428e

    .line 442
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_429a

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

    fill-array-data v6, :array_42a6

    .line 444
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007807fc07fc07ff27ffe3ffe3ff23fe03fe03fe01fe01740034002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_42be

    .line 445
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42ca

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

    fill-array-data v6, :array_42d6

    .line 447
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e00390078607ef07ffc7ffc3ffe0ffc0ffe07fc03fc03fc03f800600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_42ee

    .line 448
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42fa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001e003f007fc0e1c0e3e1ffe7ffe7ffe3ffe1ffe0ff00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4306

    .line 449
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4312

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffc7ffc7ffe7ffe7ffe7ffe7ffe7ffc3ffc1ff007f003f001f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 440
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sunlance"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_431e

    .line 452
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_432a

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

    fill-array-data v6, :array_4336

    .line 454
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4342

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004003fc3ffc7fc67f867ffe7ffe7ffe39fc11f801e007e007e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_434e

    .line 455
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_435a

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

    fill-array-data v6, :array_4366

    .line 457
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4372

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000fc0ffe3ffe7ffe3ffc3ff81ff81ff81ff81ff81ff01ff00c200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_437e

    .line 458
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_438a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00600078007c01fc01fc03fe07fe1ffc7ffe1ffc0ffc0ff80fc00f800e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4396

    .line 459
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43a2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0b583ffe7fff3ffe1ffc17f823f021f063f07ff07fe07fc07f803f001e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 450
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tempest"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43ae

    .line 462
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003fc07fe077c07fe07fe07fe1fbe73bc7ffc3ff81fe00fc007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43c6

    .line 463
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43d2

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

    fill-array-data v6, :array_43de

    .line 465
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43ea

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000de07fe3ffe7ff87ff83fe03fe01fe01fe01fc00fc0078004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43f6

    .line 466
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4402

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007e00fe00fc07fc1ffc3ffe3ffe3ffe3ffe2ffe0ff81ff00fe003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_440e

    .line 467
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_441a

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

    fill-array-data v6, :array_4426

    .line 469
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4432

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008007800fe01ffc3ffe7ffc7ff87ff83fe03fc03fc01f800f000b000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_443e

    .line 470
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_444a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038003f003f003fe03ffc7ffc7ff07ff07ffc3ffc1ff00fe003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4456

    .line 471
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4462

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018003e01fc01fc03fc1ffc1ffe3ffe3ffe1ffe03fc07fc00f800300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_446e

    .line 472
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_447a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001a627efefffe7fff7ffe7ffc3ffc1ff81ff80bf003800180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 460
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tidewarden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4486

    .line 475
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4492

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

    fill-array-data v6, :array_449e

    .line 477
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44aa

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001f801fe01f1c0c0c38607dc07fc07ff03ffc1ffc0ffc07f800f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44b6

    .line 478
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44c2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06407ff07ffe1ffe1e3c1c3e3f3e1ffe07fe0ffe0ffe1ffc1f880f0007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 473
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tortoise"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44ce

    .line 481
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44da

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

    fill-array-data v6, :array_44e6

    .line 483
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44f2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000e3ff7ffe71fe73fe7ff63fe41fc01fe81ff80ff00ff00ff003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44fe

    .line 484
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_450a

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

    fill-array-data v6, :array_4516

    .line 486
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4522

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c0007c087c187cfe3ffe3ffc3ffc3ffc3ffc0ff80ff007e003c001c00080"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_452e

    .line 487
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_453a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800ff01ff00ffc0ffe01fe01fe03fe0ffc3f9c3f0e3f0c3f0c7f980f100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4546

    .line 488
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4552

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0002003e0dfc3ffc7ff87ff87fe07fe03ff01ff01fc01f801f801fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 479
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "verdant"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_455e

    .line 491
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_456a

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

    fill-array-data v6, :array_4576

    .line 493
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4582

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "40024002e003d80fce7fdfffffffdffbdffb5ff81ff803c00180018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_458e

    .line 494
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_459a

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

    fill-array-data v6, :array_45a6

    .line 496
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45b2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003c003e007e007e038f1e0e3e3e7ffe7ffe7ffe7f7e3e3e7e3c1e003c001000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_45be

    .line 497
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45ca

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "38007c007c007e00ff80fff87ffc7ffc787e7e3e7efe7c7c7c3c003c000c0004"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_45d6

    .line 498
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45e2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03801ff07ffc7f867f863ffc3ffc3ffc33f841fc27f87ff84fe80fe007800300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 489
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "warlord"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_45ee

    .line 501
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45fa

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

    fill-array-data v6, :array_4606

    .line 503
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4612

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000604673fe7ffe7ffe3ffa3ff43ff41ffc1ff807e00ff007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_461e

    .line 504
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_462a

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

    fill-array-data v6, :array_4636

    .line 506
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4642

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003f007ff67ffe7ffe7ffe7ffc3ffc3ff83bb81d380c30046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_464e

    .line 507
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_465a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001f003f803f80ff03ff87ffc7ff83ff81fe007e007f003f801f00040"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4666

    .line 508
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4672

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "2bc07ff07ff03ff03ff81ff80ffc07e207f60ffe3ffe3ffc1ff81ff80c780000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 499
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "wraith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_467e

    .line 511
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_468a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000e600fe01fe07ff07fc07fc03ff01ffe07fe03fc01f801f000f000e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4696

    .line 512
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46a2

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

    fill-array-data v6, :array_46ae

    .line 514
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46ba

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007007fc07fe07ff07ffe7ffe3ffc3ff01ff01fe00fe007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_46c6

    .line 515
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46d2

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000020007001f803fe07fe1ffe0ffe01fc03f807f81fe07fc01f8003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_46de

    .line 516
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46ea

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

    fill-array-data v6, :array_46f6

    .line 518
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4702

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001c001a00fe00ffc0ff80fd07ff87ff07ff03fa01fc00f8006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_470e

    .line 519
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_471a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000020002c007e004f805f807ff03fe03fe03ff80e7c03f801f800e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4726

    .line 520
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4732

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038007c00fa00fb40ffc0ffc1ffe3ffe7ffe3ffc1ff81fc0038007800400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_473e

    .line 521
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_474a

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000080c381ff81ffc1fb83fbc67fc4ffc0ff807f800f800f800f00020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 509
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    return-void

    .line 40
    :array_2a2e
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3d1c0443    # 0.03809f
        0x3f2f3ffb
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 42
    :array_2a3a
    .array-data 4
        0x0
        0x0
        0x3ebf7f8d
        0x3f6d4025
    .end array-data

    :array_2a46
    .array-data 4
        0x3eab7fe1
        0x3dd2007e    # 0.10254f
        0x3f29800a
        0x3f337fe1
    .end array-data

    .line 44
    :array_2a52
    .array-data 4
        0x0
        0x0
        0x3ea78034
        0x3f193fd1
    .end array-data

    :array_2a5e
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f200000    # 0.625f
        0x3f263fbc    # 0.64941f
        0x3f693fd1
    .end array-data

    .line 45
    :array_2a6a
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x0
        0x3f24801f
        0x3e927fa2
    .end array-data

    :array_2a76
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d280496    # 0.04102f
        0x3f287fcc    # 0.6582f
        0x3f11c044    # 0.56934f
    .end array-data

    .line 47
    :array_2a82
    .array-data 4
        0x0
        0x0
        0x3eacffeb    # 0.33789f
        0x3f073ffb
    .end array-data

    :array_2a8e
    .array-data 4
        0x3f05bff0
        0x3ee6ffc1    # 0.45117f
        0x3f36ffc1    # 0.71484f
        0x3f39003f    # 0.72266f
    .end array-data

    .line 48
    :array_2a9a
    .array-data 4
        0x3f31003f    # 0.69141f
        0x0
        0x3f624010
        0x3e8aff6d    # 0.27148f
    .end array-data

    :array_2aa6
    .array-data 4
        0x3e99003f    # 0.29883f
        0x3f167ff6
        0x3f26002a    # 0.64844f
        0x3f72bfdb
    .end array-data

    .line 49
    :array_2ab2
    .array-data 4
        0x3eadff82    # 0.33984f
        0x0
        0x3f307fcc
        0x3eb87fcc
    .end array-data

    .line 50
    :array_2abe
    .array-data 4
        0x3e1e00d2    # 0.1543f
        0x3d1800a8    # 0.03711f
        0x3f587fcc    # 0.8457f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 52
    :array_2aca
    .array-data 4
        0x0
        0x0
        0x3f31003f    # 0.69141f
        0x3f6a8049
    .end array-data

    :array_2ad6
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x3cdff823    # 0.02734f
        0x3f19800a
        0x3ea00000    # 0.3125f
    .end array-data

    .line 54
    :array_2ae2
    .array-data 4
        0x3f3cffeb    # 0.73828f
        0x0
        0x3f71003f    # 0.94141f
        0x3e92007e    # 0.28516f
    .end array-data

    :array_2aee
    .array-data 4
        0x3e07ff58    # 0.13281f
        0x3ea9003f    # 0.33008f
        0x3f5e002a    # 0.86719f
        0x3f780000    # 0.96875f
    .end array-data

    .line 55
    :array_2afa
    .array-data 4
        0x0
        0x0
        0x3f3c0054    # 0.73438f
        0x3f237fe1
    .end array-data

    .line 56
    :array_2b06
    .array-data 4
        0x3e5bff04    # 0.21484f
        0x3d40053e    # 0.04688f
        0x3f3f3ffb
        0x3f754025
    .end array-data

    .line 58
    :array_2b12
    .array-data 4
        0x0
        0x0
        0x3f08403a
        0x3f693fd1
    .end array-data

    :array_2b1e
    .array-data 4
        0x3f13404f    # 0.5752f
        0x3f057fb7
        0x3f4ec02f
        0x3f67bfc6
    .end array-data

    .line 59
    :array_2b2a
    .array-data 4
        0x3f08c005
        0x0
        0x3f443fe6    # 0.7666f
        0x3ec4801f
    .end array-data

    :array_2b36
    .array-data 4
        0x3ee57fb7
        0x3c7feb07    # 0.01562f
        0x3f2abfdb
        0x3efe7ff6
    .end array-data

    .line 61
    :array_2b42
    .array-data 4
        0x3ede7ff6
        0x0
        0x3f273ffb
        0x3ef6809d    # 0.48145f
    .end array-data

    :array_2b4e
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3eae7ff6
        0x3ee87fcc    # 0.4541f
        0x3f50c005
    .end array-data

    .line 62
    :array_2b5a
    .array-data 4
        0x3f27bfc6
        0x0
        0x3f693fd1
        0x3ef30015    # 0.47461f
    .end array-data

    :array_2b66
    .array-data 4
        0x3eb30015    # 0.34961f
        0x3ed6002a    # 0.41797f
        0x3f48403a
        0x3f7c0054    # 0.98438f
    .end array-data

    .line 63
    :array_2b72
    .array-data 4
        0x0
        0x0
        0x3edd805e
        0x3f11003f    # 0.56641f
    .end array-data

    :array_2b7e
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3c2ff6d3    # 0.01074f
        0x3f180000    # 0.59375f
        0x3f0b0015    # 0.54297f
    .end array-data

    .line 65
    :array_2b8a
    .array-data 4
        0x0
        0x0
        0x3e7800a8    # 0.24219f
        0x3f08403a
    .end array-data

    :array_2b96
    .array-data 4
        0x3f0c3fe6
        0x3e838088    # 0.25684f
        0x3f51800a
        0x3f23ffac    # 0.64062f
    .end array-data

    .line 66
    :array_2ba2
    .array-data 4
        0x3f16002a    # 0.58594f
        0x0
        0x3f5b404f
        0x3ec4801f
    .end array-data

    :array_2bae
    .array-data 4
        0x3e2f0069    # 0.1709f
        0x3ebcffeb    # 0.36914f
        0x3f02bfdb
        0x3f654025
    .end array-data

    .line 67
    :array_2bba
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x0
        0x3f157fb7
        0x3f06c02f
    .end array-data

    :array_2bc6
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3f27bfc6
        0x3f4c0054    # 0.79688f
        0x3f7d4025
    .end array-data

    .line 68
    :array_2bd2
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3f073ffb
        0x3f307fcc
        0x3f5cbfb1    # 0.8623f
    .end array-data

    .line 69
    :array_2bde
    .array-data 4
        0x3e5cffeb    # 0.21582f
        0x3e19ffd6    # 0.15039f
        0x3f48c005
        0x3f59003f    # 0.84766f
    .end array-data

    .line 71
    :array_2bea
    .array-data 4
        0x0
        0x0
        0x3f11800a
        0x3f328049
    .end array-data

    :array_2bf6
    .array-data 4
        0x3e66002a    # 0.22461f
        0x3df00150    # 0.11719f
        0x3f47bfc6
        0x3f19003f    # 0.59766f
    .end array-data

    .line 73
    :array_2c02
    .array-data 4
        0x0
        0x0
        0x3f0e3fbc    # 0.55566f
        0x3ef6002a    # 0.48047f
    .end array-data

    :array_2c0e
    .array-data 4
        0x3e56ffc1    # 0.20996f
        0x3f130015    # 0.57422f
        0x3f4a4010
        0x3f64ffeb    # 0.89453f
    .end array-data

    .line 74
    :array_2c1a
    .array-data 4
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f14801f
        0x3f4d7fb7
    .end array-data

    .line 75
    :array_2c26
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3e12007e    # 0.14258f
        0x3f2ec02f
        0x3f5c0054    # 0.85938f
    .end array-data

    .line 77
    :array_2c32
    .array-data 4
        0x0
        0x0
        0x3ebb7fe1
        0x3f378034    # 0.7168f
    .end array-data

    :array_2c3e
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x3e150093    # 0.14551f
        0x3f263fbc    # 0.64941f
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 79
    :array_2c4a
    .array-data 4
        0x3ec30015    # 0.38086f
        0x0
        0x3f2b0015    # 0.66797f
        0x3e827fa2
    .end array-data

    :array_2c56
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ec0ff97    # 0.37695f
        0x3f307fcc
        0x3f628049
    .end array-data

    .line 80
    :array_2c62
    .array-data 4
        0x0
        0x0
        0x3ec2007e    # 0.37891f
        0x3f01ffd6    # 0.50781f
    .end array-data

    .line 81
    :array_2c6e
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d40053e    # 0.04688f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 83
    :array_2c7a
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f68403a
    .end array-data

    :array_2c86
    .array-data 4
        0x3ea4801f
        0x3d0c0054    # 0.03418f
        0x3f2bc01a    # 0.6709f
        0x3f207fcc
    .end array-data

    .line 85
    :array_2c92
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3f17bfc6
    .end array-data

    :array_2c9e
    .array-data 4
        0x3e9e7ff6
        0x3f124010
        0x3f300000    # 0.6875f
        0x3f77bfc6
    .end array-data

    .line 86
    :array_2caa
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f3abfdb
        0x3ecaff6d    # 0.39648f
    .end array-data

    :array_2cb6
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3d2bfdb5    # 0.04199f
        0x3f2c801f
        0x3edf0069    # 0.43555f
    .end array-data

    .line 88
    :array_2cc2
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_2cce
    .array-data 4
        0x3ea27fa2
        0x3ee00000    # 0.4375f
        0x3f2e002a    # 0.67969f
        0x3f3c3fe6
    .end array-data

    .line 89
    :array_2cda
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f36c02f
        0x3e987fcc
    .end array-data

    :array_2ce6
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f40c005
        0x3f2ec02f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 90
    :array_2cf2
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3e997f63    # 0.2998f
        0x3f373ffb
        0x3f030015    # 0.51172f
    .end array-data

    .line 91
    :array_2cfe
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3c40053e    # 0.01172f
        0x3f71c044    # 0.94434f
        0x3f7b0015    # 0.98047f
    .end array-data

    .line 93
    :array_2d0a
    .array-data 4
        0x0
        0x0
        0x3f680000    # 0.90625f
        0x3ef800a8    # 0.48438f
    .end array-data

    :array_2d16
    .array-data 4
        0x3f307fcc
        0x3f278034    # 0.6543f
        0x3f700000    # 0.9375f
        0x3f69003f    # 0.91016f
    .end array-data

    .line 94
    :array_2d22
    .array-data 4
        0x0
        0x3ef87fcc
        0x3e7e00d2    # 0.24805f
        0x3f1cffeb    # 0.61328f
    .end array-data

    :array_2d2e
    .array-data 4
        0x3eaa8049
        0x3be02214    # 0.00684f
        0x3f27bfc6
        0x3f06c02f
    .end array-data

    .line 96
    :array_2d3a
    .array-data 4
        0x0
        0x0
        0x3ea50093    # 0.32227f
        0x3f04ffeb    # 0.51953f
    .end array-data

    :array_2d46
    .array-data 4
        0x3d13fd0d    # 0.03613f
        0x3eb9003f    # 0.36133f
        0x3ebaff6d    # 0.36523f
        0x3f32bfdb
    .end array-data

    .line 97
    :array_2d52
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3eef7f8d
        0x3f273ffb
        0x3f4e002a    # 0.80469f
    .end array-data

    :array_2d5e
    .array-data 4
        0x3f1fbfc6
        0x3ebb7fe1
        0x3f76ffc1    # 0.96484f
        0x3f31c044    # 0.69434f
    .end array-data

    .line 98
    :array_2d6a
    .array-data 4
        0x3f27bfc6
        0x3eef7f8d
        0x3f7effc1    # 0.99609f
        0x3f4bc01a    # 0.7959f
    .end array-data

    :array_2d76
    .array-data 4
        0x3e5eff19    # 0.21777f
        0x3f03ffac    # 0.51562f
        0x3f39ffd6    # 0.72656f
        0x3f7b404f
    .end array-data

    .line 99
    :array_2d82
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x0
        0x3f554025
        0x3eee7ff6
    .end array-data

    :array_2d8e
    .array-data 4
        0x3eaf7f8d
        0x3bc0053e    # 0.00586f
        0x3f293fd1
        0x3ee0ff97    # 0.43945f
    .end array-data

    .line 101
    :array_2d9a
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_2da6
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3eb30015    # 0.34961f
        0x3eb87fcc
        0x3f0e3fbc    # 0.55566f
    .end array-data

    .line 102
    :array_2db2
    .array-data 4
        0x0
        0x3f24ffeb    # 0.64453f
        0x3eaa8049
        0x3f59c044    # 0.85059f
    .end array-data

    :array_2dbe
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3ebc0054    # 0.36719f
        0x3f7a4010
        0x3f3cbfb1    # 0.7373f
    .end array-data

    .line 103
    :array_2dca
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f6fbfc6
        0x3ebd805e
    .end array-data

    :array_2dd6
    .array-data 4
        0x3d1ffd61    # 0.03906f
        0x3f073ffb
        0x3eb2007e    # 0.34766f
        0x3f3c0054    # 0.73438f
    .end array-data

    .line 104
    :array_2de2
    .array-data 4
        0x3eab7fe1
        0x3f24ffeb    # 0.64453f
        0x3f24bfb1
        0x3f59c044    # 0.85059f
    .end array-data

    :array_2dee
    .array-data 4
        0x3e5b00bd    # 0.21387f
        0x3f36c02f
        0x3f424010
        0x3f7c0054    # 0.98438f
    .end array-data

    .line 105
    :array_2dfa
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3ebe7ff6
        0x3f5d7fb7
        0x3f24801f
    .end array-data

    .line 106
    :array_2e06
    .array-data 4
        0x3f378034    # 0.7168f
        0x3df60179    # 0.12012f
        0x3f70403a
        0x3ec4801f
    .end array-data

    .line 108
    :array_2e12
    .array-data 4
        0x0
        0x3efb3fa7    # 0.49072f
        0x3e630015    # 0.22168f
        0x3f1f6018
    .end array-data

    :array_2e1e
    .array-data 4
        0x3d8e0221    # 0.06934f
        0x3c2ff6d3    # 0.01074f
        0x3f6e3fbc    # 0.93066f
        0x3f7d7fb7
    .end array-data

    .line 109
    :array_2e2a
    .array-data 4
        0x0
        0x0
        0x3f5c801f
        0x3efac083    # 0.48975f
    .end array-data

    :array_2e36
    .array-data 4
        0x3e908073
        0x3c1003ef    # 0.00879f
        0x3f6cffeb    # 0.92578f
        0x3f0e7ff6
    .end array-data

    .line 111
    :array_2e42
    .array-data 4
        0x3ea50093    # 0.32227f
        0x0
        0x3f773ffb
        0x3e8c408e
    .end array-data

    :array_2e4e
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3dc00000    # 0.09375f
        0x3eb78034    # 0.3584f
        0x3f30403a
    .end array-data

    .line 112
    :array_2e5a
    .array-data 4
        0x0
        0x0
        0x3ea3ffac    # 0.32031f
        0x3e983f92    # 0.29736f
    .end array-data

    :array_2e66
    .array-data 4
        0x3f073ffb
        0x3ec57fb7
        0x3f767ff6
        0x3f6c0054    # 0.92188f
    .end array-data

    .line 113
    :array_2e72
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3e8cbfb1    # 0.2749f
        0x3f41c044    # 0.75684f
        0x3f0b0015    # 0.54297f
    .end array-data

    :array_2e7e
    .array-data 4
        0x3d2400fc    # 0.04004f
        0x3f26ffc1    # 0.65234f
        0x3f29800a
        0x3f7c3fe6
    .end array-data

    .line 114
    :array_2e8a
    .array-data 4
        0x0
        0x3f0b404f
        0x3f1f3ffb
        0x3f35e00d    # 0.71045f
    .end array-data

    :array_2e96
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3bc0053e    # 0.00586f
        0x3f213fd1
        0x3ecf0069    # 0.4043f
    .end array-data

    .line 116
    :array_2ea2
    .array-data 4
        0x0
        0x3edb3fa7    # 0.42822f
        0x3f0fbfc6
        0x3f209fe8
    .end array-data

    :array_2eae
    .array-data 4
        0x3f18403a
        0x3dd5feda    # 0.10449f
        0x3f70c005
        0x3f0c0054    # 0.54688f
    .end array-data

    .line 117
    :array_2eba
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x0
        0x3f26ffc1    # 0.65234f
        0x3e627fa2    # 0.22119f
    .end array-data

    :array_2ec6
    .array-data 4
        0x3eac7f78    # 0.33691f
        0x3eb800a8    # 0.35938f
        0x3f343fe6    # 0.7041f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 118
    :array_2ed2
    .array-data 4
        0x3f10403a
        0x3edb3fa7    # 0.42822f
        0x3f6e3fbc    # 0.93066f
        0x3f1d2008    # 0.61377f
    .end array-data

    :array_2ede
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3ebe7ff6
        0x3eaf7f8d
        0x3f754025
    .end array-data

    .line 119
    :array_2eea
    .array-data 4
        0x0
        0x0
        0x3e9c0054    # 0.30469f
        0x3e96002a    # 0.29297f
    .end array-data

    :array_2ef6
    .array-data 4
        0x3e8f7f8d
        0x3f137fe1
        0x3f757fb7
        0x3f7c801f
    .end array-data

    .line 120
    :array_2f02
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x3e638088    # 0.22217f
        0x3f7c3fe6
        0x3edac083    # 0.42725f
    .end array-data

    .line 121
    :array_2f0e
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3cdff823    # 0.02734f
        0x3f407fcc
        0x3f7a4010
    .end array-data

    .line 123
    :array_2f1a
    .array-data 4
        0x0
        0x0
        0x3f01800a
        0x3f73404f    # 0.9502f
    .end array-data

    :array_2f26
    .array-data 4
        0x3e18feef    # 0.14941f
        0x3f1e3fbc    # 0.61816f
        0x3ea3ffac    # 0.32031f
        0x3f6fbfc6
    .end array-data

    .line 124
    :array_2f32
    .array-data 4
        0x3f01ffd6    # 0.50781f
        0x0
        0x3f2dbff0
        0x3ea30015    # 0.31836f
    .end array-data

    :array_2f3e
    .array-data 4
        0x3e99003f    # 0.29883f
        0x3be02214    # 0.00684f
        0x3f32bfdb
        0x3ee57fb7
    .end array-data

    .line 126
    :array_2f4a
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e6f0069    # 0.2334f
        0x3f30403a
        0x3ee87fcc    # 0.4541f
    .end array-data

    :array_2f56
    .array-data 4
        0x3e33ffac    # 0.17578f
        0x3e9f0069    # 0.31055f
        0x3eecffeb    # 0.46289f
        0x3f478034    # 0.7793f
    .end array-data

    .line 127
    :array_2f62
    .array-data 4
        0x0
        0x0
        0x3e930015    # 0.28711f
        0x3e700150    # 0.23438f
    .end array-data

    :array_2f6e
    .array-data 4
        0x3efaff6d    # 0.49023f
        0x3eab7fe1
        0x3f537fe1
        0x3f4cbfb1    # 0.7998f
    .end array-data

    .line 128
    :array_2f7a
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x0
        0x3f200000    # 0.625f
        0x3e6dff82    # 0.23242f
    .end array-data

    :array_2f86
    .array-data 4
        0x3e78feef    # 0.24316f
        0x3f2f3ffb
        0x3f40403a
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 129
    :array_2f92
    .array-data 4
        0x0
        0x3ee9003f    # 0.45508f
        0x3f01ffd6    # 0.50781f
        0x3f1b5fc4
    .end array-data

    :array_2f9e
    .array-data 4
        0x3ec4801f
        0x3c5ff823    # 0.01367f
        0x3f1c801f
        0x3eb9ffd6    # 0.36328f
    .end array-data

    .line 131
    :array_2faa
    .array-data 4
        0x3f44ffeb    # 0.76953f
        0x0
        0x3f7f3ffb
        0x3eb30015    # 0.34961f
    .end array-data

    :array_2fb6
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3e600000    # 0.21875f
        0x3ee9003f    # 0.45508f
        0x3f1effc1    # 0.62109f
    .end array-data

    .line 132
    :array_2fc2
    .array-data 4
        0x3eadff82    # 0.33984f
        0x0
        0x3f1cffeb    # 0.61328f
        0x3ecdff82    # 0.40234f
    .end array-data

    :array_2fce
    .array-data 4
        0x3ef08073
        0x3e5e00d2    # 0.2168f
        0x3f4ec02f
        0x3f21800a
    .end array-data

    .line 133
    :array_2fda
    .array-data 4
        0x0
        0x0
        0x3eacffeb    # 0.33789f
        0x3ed3ffac    # 0.41406f
    .end array-data

    :array_2fe6
    .array-data 4
        0x3e3bff04    # 0.18359f
        0x3f1d7fb7
        0x3ec9003f    # 0.39258f
        0x3f73404f    # 0.9502f
    .end array-data

    .line 134
    :array_2ff2
    .array-data 4
        0x3f44ffeb    # 0.76953f
        0x3eb3ffac    # 0.35156f
        0x3f7a8049
        0x3f2fbfc6
    .end array-data

    :array_2ffe
    .array-data 4
        0x3ebcffeb    # 0.36914f
        0x3f14ffeb    # 0.58203f
        0x3f4c0054    # 0.79688f
        0x3f7b7fe1
    .end array-data

    .line 135
    :array_300a
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3ecf0069    # 0.4043f
        0x3f44801f
        0x3f4e002a    # 0.80469f
    .end array-data

    .line 136
    :array_3016
    .array-data 4
        0x3e69003f    # 0.22754f
        0x3c5ff823    # 0.01367f
        0x3ec1800a
        0x3eac0054    # 0.33594f
    .end array-data

    .line 138
    :array_3022
    .array-data 4
        0x3f15bff0
        0x0
        0x3f3c3fe6
        0x3ea50093    # 0.32227f
    .end array-data

    :array_302e
    .array-data 4
        0x3e550093    # 0.20801f
        0x3cf0068e    # 0.0293f
        0x3f4a8049
        0x3f7c3fe6
    .end array-data

    .line 139
    :array_303a
    .array-data 4
        0x0
        0x0
        0x3f154025
        0x3f74bfb1
    .end array-data

    :array_3046
    .array-data 4
        0x3e997f63    # 0.2998f
        0x3be02214    # 0.00684f
        0x3f378034    # 0.7168f
        0x3ed00000    # 0.40625f
    .end array-data

    .line 141
    :array_3052
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3e58811b    # 0.21143f
        0x3f29c044    # 0.66309f
        0x3ed27fa2
    .end array-data

    :array_305e
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3eac7f78    # 0.33691f
        0x3ed9ffd6    # 0.42578f
        0x3f51800a
    .end array-data

    .line 142
    :array_306a
    .array-data 4
        0x0
        0x0
        0x3e79ffd6    # 0.24414f
        0x3e767f4e    # 0.24072f
    .end array-data

    :array_3076
    .array-data 4
        0x3ed97f63    # 0.4248f
        0x3ec57fb7
        0x3f4dbff0
        0x3f4e7ff6
    .end array-data

    .line 143
    :array_3082
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x0
        0x3f200000    # 0.625f
        0x3e578034    # 0.21045f
    .end array-data

    :array_308e
    .array-data 4
        0x3e808073
        0x3f3f8034
        0x3f3b0015    # 0.73047f
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 144
    :array_309a
    .array-data 4
        0x0
        0x3ed30015    # 0.41211f
        0x3ef57fb7
        0x3f08403a
    .end array-data

    :array_30a6
    .array-data 4
        0x3ea38088    # 0.31934f
        0x3bc0053e    # 0.00586f
        0x3f29800a
        0x3ea2007e    # 0.31641f
    .end array-data

    .line 146
    :array_30b2
    .array-data 4
        0x3f093fd1
        0x3ee7ff58    # 0.45312f
        0x3f61003f    # 0.87891f
        0x3f437fe1
    .end array-data

    :array_30be
    .array-data 4
        0x3f16ffc1    # 0.58984f
        0x3e4aff6d    # 0.19824f
        0x3f5e3fbc    # 0.86816f
        0x3f51003f    # 0.81641f
    .end array-data

    .line 147
    :array_30ca
    .array-data 4
        0x0
        0x0
        0x3e8e7ff6
        0x3f1e3fbc    # 0.61816f
    .end array-data

    :array_30d6
    .array-data 4
        0x3e04ff43    # 0.12988f
        0x3e52007e    # 0.20508f
        0x3ec4801f
        0x3f513fd1
    .end array-data

    .line 148
    :array_30e2
    .array-data 4
        0x3e8f7f8d
        0x0
        0x3f08c005
        0x3f1cbfb1    # 0.6123f
    .end array-data

    :array_30ee
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3ea27fa2
        0x3f22bfdb
        0x3f44bfb1
    .end array-data

    .line 149
    :array_30fa
    .array-data 4
        0x3f093fd1
        0x0
        0x3f4f8034
        0x3ee6ffc1    # 0.45117f
    .end array-data

    :array_3106
    .array-data 4
        0x3e6a0126    # 0.22852f
        0x3f3b0015    # 0.73047f
        0x3f3effc1    # 0.74609f
        0x3f7d4025
    .end array-data

    .line 150
    :array_3112
    .array-data 4
        0x0
        0x3f1ec02f
        0x3f04801f
        0x3f61003f    # 0.87891f
    .end array-data

    .line 151
    :array_311e
    .array-data 4
        0x3e400000    # 0.1875f
        0x3c20125a    # 0.00977f
        0x3f254025
        0x3f7c801f
    .end array-data

    .line 153
    :array_312a
    .array-data 4
        0x0
        0x0
        0x3eea8049
        0x3f79ffd6    # 0.97656f
    .end array-data

    :array_3136
    .array-data 4
        0x3ef87fcc
        0x3f11003f    # 0.56641f
        0x3f463fbc    # 0.77441f
        0x3f7cbfb1    # 0.9873f
    .end array-data

    .line 154
    :array_3142
    .array-data 4
        0x3eeb7fe1
        0x0
        0x3f3fbfc6
        0x3ed78034    # 0.4209f
    .end array-data

    :array_314e
    .array-data 4
        0x3eb9ffd6    # 0.36328f
        0x3c2ff6d3    # 0.01074f
        0x3f228049
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 156
    :array_315a
    .array-data 4
        0x3f043fe6    # 0.5166f
        0x0
        0x3f49c044    # 0.78809f
        0x3ec78034
    .end array-data

    :array_3166
    .array-data 4
        0x3e5bff04    # 0.21484f
        0x3e950093    # 0.29102f
        0x3ee9ffd6    # 0.45703f
        0x3f3e002a    # 0.74219f
    .end array-data

    .line 157
    :array_3172
    .array-data 4
        0x0
        0x0
        0x3e7800a8    # 0.24219f
        0x3ee6ffc1    # 0.45117f
    .end array-data

    :array_317e
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x3eb50093    # 0.35352f
        0x3f413fd1
        0x3f42bfdb
    .end array-data

    .line 158
    :array_318a
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x0
        0x3f03c01a
        0x3ed08073
    .end array-data

    :array_3196
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3f26002a    # 0.64844f
        0x3f3e7ff6
        0x3f7bc01a    # 0.9834f
    .end array-data

    .line 159
    :array_31a2
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3ed1800a
        0x3f41ffd6    # 0.75781f
        0x3f3e7ff6
    .end array-data

    :array_31ae
    .array-data 4
        0x3ec27fa2
        0x3c1003ef    # 0.00879f
        0x3f19ffd6    # 0.60156f
        0x3eddff82    # 0.43359f
    .end array-data

    .line 161
    :array_31ba
    .array-data 4
        0x0
        0x0
        0x3e630015    # 0.22168f
        0x3ed97f63    # 0.4248f
    .end array-data

    :array_31c6
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3e99003f    # 0.29883f
        0x3ee9ffd6    # 0.45703f
        0x3f33c01a
    .end array-data

    .line 162
    :array_31d2
    .array-data 4
        0x3f1abfdb
        0x0
        0x3f53ffac    # 0.82812f
        0x3ece7ff6
    .end array-data

    :array_31de
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x3eac7f78    # 0.33691f
        0x3f3b0015    # 0.73047f
        0x3f293fd1
    .end array-data

    .line 163
    :array_31ea
    .array-data 4
        0x3f1abfdb
        0x3ecf7f8d
        0x3f593fd1
        0x3f3abfdb
    .end array-data

    :array_31f6
    .array-data 4
        0x3ec2007e    # 0.37891f
        0x3f11ffd6    # 0.57031f
        0x3f41ffd6    # 0.75781f
        0x3f7c801f
    .end array-data

    .line 164
    :array_3202
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x0
        0x3f1a4010
        0x3ed50093    # 0.41602f
    .end array-data

    :array_320e
    .array-data 4
        0x3e4dff82    # 0.20117f
        0x3f367ff6
        0x3eb6ffc1    # 0.35742f
        0x3f773ffb
    .end array-data

    .line 165
    :array_321a
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x3ed6002a    # 0.41797f
        0x3ec27fa2
        0x3f2bc01a    # 0.6709f
    .end array-data

    .line 166
    :array_3226
    .array-data 4
        0x3e2aff6d    # 0.16699f
        0x3bc0053e    # 0.00586f
        0x3f49c044    # 0.78809f
        0x3f7e002a    # 0.99219f
    .end array-data

    .line 168
    :array_3232
    .array-data 4
        0x0
        0x0
        0x3f1effc1    # 0.62109f
        0x3f7c801f
    .end array-data

    :array_323e
    .array-data 4
        0x3f19800a
        0x3f2effc1    # 0.68359f
        0x3f58c005
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 169
    :array_324a
    .array-data 4
        0x3f1f8034
        0x0
        0x3f5ec02f
        0x3e76ffc1    # 0.24121f
    .end array-data

    :array_3256
    .array-data 4
        0x3e2c0054    # 0.16797f
        0x3c20125a    # 0.00977f
        0x3f24bfb1
        0x3f173ffb
    .end array-data

    .line 171
    :array_3262
    .array-data 4
        0x0
        0x0
        0x3ef38088    # 0.47559f
        0x3f14bfb1
    .end array-data

    :array_326e
    .array-data 4
        0x3f037fe1
        0x3eb800a8    # 0.35938f
        0x3f593fd1
        0x3f4b0015    # 0.79297f
    .end array-data

    .line 172
    :array_327a
    .array-data 4
        0x3ef4801f
        0x0
        0x3f500000    # 0.8125f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_3286
    .array-data 4
        0x3e21ff2e    # 0.1582f
        0x3f087fcc    # 0.5332f
        0x3ed50093    # 0.41602f
        0x3f4e3fbc    # 0.80566f
    .end array-data

    .line 173
    :array_3292
    .array-data 4
        0x3ef4801f
        0x3edf0069    # 0.43555f
        0x3f3c3fe6
        0x3f354025
    .end array-data

    :array_329e
    .array-data 4
        0x3e6d013b    # 0.23145f
        0x3f400000    # 0.75f
        0x3f41800a
        0x3f7d7fb7
    .end array-data

    .line 174
    :array_32aa
    .array-data 4
        0x0
        0x3f35bff0
        0x3f063fbc    # 0.52441f
        0x3f73404f    # 0.9502f
    .end array-data

    :array_32b6
    .array-data 4
        0x3e9c0054    # 0.30469f
        0x3bffeb07    # 0.00781f
        0x3f2b7fe1
        0x3ec3ffac    # 0.38281f
    .end array-data

    .line 176
    :array_32c2
    .array-data 4
        0x3ef6809d    # 0.48145f
        0x3e5eff19    # 0.21777f
        0x3f58c005
        0x3ecf7f8d
    .end array-data

    :array_32ce
    .array-data 4
        0x3ece7ff6
        0x3e9dff82    # 0.30859f
        0x3f17bfc6
        0x3f4b404f
    .end array-data

    .line 177
    :array_32da
    .array-data 4
        0x0
        0x0
        0x3e41ff2e    # 0.18945f
        0x3e78811b    # 0.24268f
    .end array-data

    :array_32e6
    .array-data 4
        0x3de1ff2e    # 0.11035f
        0x3ea78034
        0x3ebb7fe1
        0x3f42bfdb
    .end array-data

    .line 178
    :array_32f2
    .array-data 4
        0x3ef6809d    # 0.48145f
        0x0
        0x3f3cbfb1    # 0.7373f
        0x3e5e00d2    # 0.2168f
    .end array-data

    :array_32fe
    .array-data 4
        0x3f1bc01a    # 0.6084f
        0x3eae7ff6
        0x3f657fb7
        0x3f480000    # 0.78125f
    .end array-data

    .line 179
    :array_330a
    .array-data 4
        0x3e4400fc    # 0.19141f
        0x0
        0x3ef57fb7
        0x3e617ebb    # 0.22021f
    .end array-data

    :array_3316
    .array-data 4
        0x3e29003f    # 0.16504f
        0x3f44801f
        0x3f4fbfc6
        0x3f7dbff0
    .end array-data

    .line 180
    :array_3322
    .array-data 4
        0x0
        0x3ed00000    # 0.40625f
        0x3f257fb7
        0x3f04a03c
    .end array-data

    .line 181
    :array_332e
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3be02214    # 0.00684f
        0x3f26002a    # 0.64844f
        0x3f7e3fbc    # 0.99316f
    .end array-data

    .line 183
    :array_333a
    .array-data 4
        0x0
        0x0
        0x3ec30015    # 0.38086f
        0x3f7c801f
    .end array-data

    :array_3346
    .array-data 4
        0x3f04bfb1
        0x3f263fbc    # 0.64941f
        0x3f3f8034
        0x3f79ffd6    # 0.97656f
    .end array-data

    .line 184
    :array_3352
    .array-data 4
        0x3ec3ffac    # 0.38281f
        0x0
        0x3f1cbfb1    # 0.6123f
        0x3ea78034
    .end array-data

    :array_335e
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3bffeb07    # 0.00781f
        0x3f180000    # 0.59375f
        0x3f037fe1
    .end array-data

    .line 186
    :array_336a
    .array-data 4
        0x0
        0x0
        0x3e900000    # 0.28125f
        0x3f01800a
    .end array-data

    :array_3376
    .array-data 4
        0x3f030015    # 0.51172f
        0x3ea4801f
        0x3f380000    # 0.71875f
        0x3f3a8049
    .end array-data

    .line 187
    :array_3382
    .array-data 4
        0x3e90ff97    # 0.2832f
        0x0
        0x3efaff6d    # 0.49023f
        0x3ed08073
    .end array-data

    :array_338e
    .array-data 4
        0x3e69003f    # 0.22754f
        0x3ee27fa2
        0x3efa8049
        0x3f528049
    .end array-data

    .line 188
    :array_339a
    .array-data 4
        0x3efc0054    # 0.49219f
        0x0
        0x3f41003f    # 0.75391f
        0x3ec27fa2
    .end array-data

    :array_33a6
    .array-data 4
        0x3e978034    # 0.2959f
        0x3f34ffeb    # 0.70703f
        0x3f3b404f
        0x3f7c3fe6
    .end array-data

    .line 189
    :array_33b2
    .array-data 4
        0x3efc0054    # 0.49219f
        0x3ec38088    # 0.38184f
        0x3f6d7fb7
        0x3f29003f    # 0.66016f
    .end array-data

    :array_33be
    .array-data 4
        0x3ebf7f8d
        0x3c40053e    # 0.01172f
        0x3f1f3ffb
        0x3ed30015    # 0.41211f
    .end array-data

    .line 191
    :array_33ca
    .array-data 4
        0x0
        0x0
        0x3e7e00d2    # 0.24805f
        0x3eccffeb    # 0.40039f
    .end array-data

    :array_33d6
    .array-data 4
        0x3e8b7fe1
        0x3eb6809d    # 0.35645f
        0x3ed97f63    # 0.4248f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 192
    :array_33e2
    .array-data 4
        0x3ed4801f
        0x0
        0x3f113fd1
        0x3ebf7f8d
    .end array-data

    :array_33ee
    .array-data 4
        0x3f0fbfc6
        0x3ebdff82    # 0.37109f
        0x3f39800a
        0x3f42bfdb
    .end array-data

    .line 193
    :array_33fa
    .array-data 4
        0x3e800000    # 0.25f
        0x0
        0x3ed38088    # 0.41309f
        0x3ec78034
    .end array-data

    :array_3406
    .array-data 4
        0x3ee2007e    # 0.44141f
        0x3ed6ffc1    # 0.41992f
        0x3f093fd1
        0x3f478034    # 0.7793f
    .end array-data

    .line 194
    :array_3412
    .array-data 4
        0x3f11c044    # 0.56934f
        0x0
        0x3f29ffd6    # 0.66406f
        0x3eb800a8    # 0.35938f
    .end array-data

    :array_341e
    .array-data 4
        0x3e89ffd6    # 0.26953f
        0x3f437fe1
        0x3f3abfdb
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 195
    :array_342a
    .array-data 4
        0x3ed4801f
        0x3ec08073
        0x3f600000    # 0.875f
        0x3f19c044    # 0.60059f
    .end array-data

    .line 196
    :array_3436
    .array-data 4
        0x3e8cffeb    # 0.27539f
        0x3d43fe5d    # 0.04785f
        0x3f39800a
        0x3f730015    # 0.94922f
    .end array-data

    .line 198
    :array_3442
    .array-data 4
        0x0
        0x0
        0x3ee6002a    # 0.44922f
        0x3f66c02f
    .end array-data

    :array_344e
    .array-data 4
        0x3eba8049
        0x3c40053e    # 0.01172f
        0x3f1dbff0
        0x3ea00000    # 0.3125f
    .end array-data

    .line 200
    :array_345a
    .array-data 4
        0x3ee00000    # 0.4375f
        0x0
        0x3f307fcc
        0x3e99ffd6    # 0.30078f
    .end array-data

    :array_3466
    .array-data 4
        0x3e900000    # 0.28125f
        0x3e99ffd6    # 0.30078f
        0x3f378034    # 0.7168f
        0x3f724010
    .end array-data

    .line 201
    :array_3472
    .array-data 4
        0x0
        0x0
        0x3edf0069    # 0.43555f
        0x3f254025
    .end array-data

    :array_347e
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3d1ffd61    # 0.03906f
        0x3f143fe6    # 0.5791f
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 203
    :array_348a
    .array-data 4
        0x0
        0x0
        0x3eaf7f8d
        0x3f280000    # 0.65625f
    .end array-data

    :array_3496
    .array-data 4
        0x3f0c0054    # 0.54688f
        0x3e9f7f8d
        0x3f46c02f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 204
    :array_34a2
    .array-data 4
        0x3eb08073
        0x0
        0x3f130015    # 0.57422f
        0x3ec9003f    # 0.39258f
    .end array-data

    :array_34ae
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3f20403a
        0x3f337fe1
        0x3f75bff0
    .end array-data

    .line 205
    :array_34ba
    .array-data 4
        0x3f137fe1
        0x0
        0x3f7b7fe1
        0x3eaaff6d    # 0.33398f
    .end array-data

    .line 206
    :array_34c6
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f430015    # 0.76172f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 208
    :array_34d2
    .array-data 4
        0x0
        0x0
        0x3f06002a    # 0.52344f
        0x3f6b0015    # 0.91797f
    .end array-data

    :array_34de
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f428049
        0x3f730015    # 0.94922f
    .end array-data

    .line 210
    :array_34ea
    .array-data 4
        0x0
        0x0
        0x3f057fb7
        0x3f69003f    # 0.91016f
    .end array-data

    :array_34f6
    .array-data 4
        0x3e200000    # 0.15625f
        0x3f26ffc1    # 0.65234f
        0x3ec3ffac    # 0.38281f
        0x3f757fb7
    .end array-data

    .line 211
    :array_3502
    .array-data 4
        0x3f067ff6
        0x0
        0x3f407fcc
        0x3e9cffeb    # 0.30664f
    .end array-data

    .line 212
    :array_350e
    .array-data 4
        0x3ea00000    # 0.3125f
        0x0
        0x3f2f3ffb
        0x3f5c801f
    .end array-data

    .line 214
    :array_351a
    .array-data 4
        0x0
        0x0
        0x3ebe7ff6
        0x3f5c801f
    .end array-data

    :array_3526
    .array-data 4
        0x3eb2007e    # 0.34766f
        0x3f513fd1
        0x3f23ffac    # 0.64062f
        0x3f7effc1    # 0.99609f
    .end array-data

    .line 215
    :array_3532
    .array-data 4
        0x3ebf7f8d
        0x0
        0x3f2abfdb
        0x3e36ffc1    # 0.17871f
    .end array-data

    :array_353e
    .array-data 4
        0x3e950093    # 0.29102f
        0x3a807358    # 9.8E-4f
        0x3f38403a
        0x3f7d7fb7
    .end array-data

    .line 217
    :array_354a
    .array-data 4
        0x0
        0x0
        0x3edb7fe1
        0x3f7d4025
    .end array-data

    :array_3556
    .array-data 4
        0x3eb57fb7
        0x3aff9724    # 0.00195f
        0x3f24ffeb    # 0.64453f
        0x3eac7f78    # 0.33691f
    .end array-data

    .line 219
    :array_3562
    .array-data 4
        0x3f01800a
        0x0
        0x3f4bc01a    # 0.7959f
        0x3eab7fe1
    .end array-data

    :array_356e
    .array-data 4
        0x3e997f63    # 0.2998f
        0x3e8d805e
        0x3ee0ff97    # 0.43945f
        0x3f16c02f
    .end array-data

    .line 220
    :array_357a
    .array-data 4
        0x3f4c3fe6
        0x0
        0x3f700000    # 0.9375f
        0x3ea00000    # 0.3125f
    .end array-data

    :array_3586
    .array-data 4
        0x3ed87fcc
        0x3e94801f
        0x3f2bc01a    # 0.6709f
        0x3f2b404f
    .end array-data

    .line 221
    :array_3592
    .array-data 4
        0x3e830015    # 0.25586f
        0x0
        0x3f01003f    # 0.50391f
        0x3ec2007e    # 0.37891f
    .end array-data

    :array_359e
    .array-data 4
        0x3f0e3fbc    # 0.55566f
        0x3f1e002a    # 0.61719f
        0x3f2f8034
        0x3f59003f    # 0.84766f
    .end array-data

    .line 222
    :array_35aa
    .array-data 4
        0x3f4c3fe6
        0x3ea0ff97    # 0.31445f
        0x3f6d7fb7
        0x3f0b7fe1
    .end array-data

    :array_35b6
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f17bfc6
        0x3f13ffac    # 0.57812f
        0x3f7ec02f
    .end array-data

    .line 223
    :array_35c2
    .array-data 4
        0x0
        0x0
        0x3e82007e    # 0.25391f
        0x3ecdff82    # 0.40234f
    .end array-data

    .line 224
    :array_35ce
    .array-data 4
        0x3e200000    # 0.15625f
        0x3d37fe09    # 0.04492f
        0x3f578034    # 0.8418f
        0x3f730015    # 0.94922f
    .end array-data

    .line 226
    :array_35da
    .array-data 4
        0x0
        0x0
        0x3f2f8034
        0x3f678034    # 0.9043f
    .end array-data

    :array_35e6
    .array-data 4
        0x3e270111    # 0.16309f
        0x3d3c01a3    # 0.0459f
        0x3f563fbc    # 0.83691f
        0x3f4e7ff6
    .end array-data

    .line 228
    :array_35f2
    .array-data 4
        0x0
        0x0
        0x3f2c801f
        0x3f42bfdb
    .end array-data

    :array_35fe
    .array-data 4
        0x3e838088    # 0.25684f
        0x3f4e002a    # 0.80469f
        0x3f3d7fb7
        0x3f76c02f
    .end array-data

    .line 229
    :array_360a
    .array-data 4
        0x0
        0x3f43404f    # 0.7627f
        0x3ef78034    # 0.4834f
        0x3f6c0054    # 0.92188f
    .end array-data

    :array_3616
    .array-data 4
        0x3eacffeb    # 0.33789f
        0x3d300150    # 0.04297f
        0x3f273ffb
        0x3f757fb7
    .end array-data

    .line 231
    :array_3622
    .array-data 4
        0x0
        0x0
        0x3ea1800a
        0x3f6a8049
    .end array-data

    :array_362e
    .array-data 4
        0x3f273ffb
        0x3e76ffc1    # 0.24121f
        0x3f69ffd6    # 0.91406f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 232
    :array_363a
    .array-data 4
        0x3f14801f
        0x0
        0x3f573ffb
        0x3f2abfdb
    .end array-data

    :array_3646
    .array-data 4
        0x3dadff82    # 0.08496f
        0x3e70ff97    # 0.23535f
        0x3eb0ff97    # 0.3457f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 233
    :array_3652
    .array-data 4
        0x3ea27fa2
        0x0
        0x3f13ffac    # 0.57812f
        0x3f2c3fe6
    .end array-data

    .line 234
    :array_365e
    .array-data 4
        0x3e6aff6d    # 0.22949f
        0x3d43fe5d    # 0.04785f
        0x3f454025
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 236
    :array_366a
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f67bfc6
    .end array-data

    :array_3676
    .array-data 4
        0x3e7eff19    # 0.24902f
        0x3d280496    # 0.04102f
        0x3f3ec02f
        0x3f00403a
    .end array-data

    .line 238
    :array_3682
    .array-data 4
        0x0
        0x3ef30015    # 0.47461f
        0x3efdff82    # 0.49609f
        0x3f6f3ffb
    .end array-data

    :array_368e
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3ef6809d    # 0.48145f
        0x3f443fe6    # 0.7666f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 239
    :array_369a
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_36a6
    .array-data 4
        0x3f0cffeb    # 0.55078f
        0x3e96809d    # 0.29395f
        0x3f4e002a    # 0.80469f
        0x3f1d4025
    .end array-data

    .line 241
    :array_36b2
    .array-data 4
        0x3ed4801f
        0x3ea7ff58    # 0.32812f
        0x3f2b404f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_36be
    .array-data 4
        0x3e52007e    # 0.20508f
        0x3d40053e    # 0.04688f
        0x3f1e3fbc    # 0.61816f
        0x3f630015    # 0.88672f
    .end array-data

    .line 242
    :array_36ca
    .array-data 4
        0x0
        0x0
        0x3ed38088    # 0.41309f
        0x3f56ffc1    # 0.83984f
    .end array-data

    :array_36d6
    .array-data 4
        0x3eb50093    # 0.35352f
        0x3f200000    # 0.625f
        0x3f4b404f
        0x3f737fe1
    .end array-data

    .line 243
    :array_36e2
    .array-data 4
        0x3ed4801f
        0x0
        0x3f5b0015    # 0.85547f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 244
    :array_36ee
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3d280496    # 0.04102f
        0x3f3b0015    # 0.73047f
        0x3f74801f
    .end array-data

    .line 246
    :array_36fa
    .array-data 4
        0x0
        0x0
        0x3eecffeb    # 0.46289f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_3706
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3cf0068e    # 0.0293f
        0x3f3b7fe1
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 248
    :array_3712
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f2a8049
    .end array-data

    :array_371e
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f34801f
        0x3f280000    # 0.65625f
        0x3f778034    # 0.9668f
    .end array-data

    .line 249
    :array_372a
    .array-data 4
        0x3ef2007e    # 0.47266f
        0x0
        0x3f4e002a    # 0.80469f
        0x3e86002a    # 0.26172f
    .end array-data

    .line 250
    :array_3736
    .array-data 4
        0x3e4a0126    # 0.19727f
        0x3d43fe5d    # 0.04785f
        0x3f4d7fb7
        0x3f73c01a
    .end array-data

    .line 252
    :array_3742
    .array-data 4
        0x0
        0x0
        0x3f1b0015    # 0.60547f
        0x3f678034    # 0.9043f
    .end array-data

    :array_374e
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3d43fe5d    # 0.04785f
        0x3f21003f    # 0.62891f
        0x3f730015    # 0.94922f
    .end array-data

    .line 254
    :array_375a
    .array-data 4
        0x0
        0x0
        0x3edc7f78    # 0.43066f
        0x3f66c02f
    .end array-data

    :array_3766
    .array-data 4
        0x3f2d7fb7
        0x3ec6ffc1    # 0.38867f
        0x3f600000    # 0.875f
        0x3f5c801f
    .end array-data

    .line 255
    :array_3772
    .array-data 4
        0x3edd805e
        0x0
        0x3f213fd1
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_377e
    .array-data 4
        0x3eb87fcc
        0x3d3404ea    # 0.04395f
        0x3f23ffac    # 0.64062f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 257
    :array_378a
    .array-data 4
        0x0
        0x0
        0x3e8f7f8d
        0x3f69003f    # 0.91016f
    .end array-data

    :array_3796
    .array-data 4
        0x3e49003f    # 0.19629f
        0x3ec6002a    # 0.38672f
        0x3ebb7fe1
        0x3f5dbff0
    .end array-data

    .line 258
    :array_37a2
    .array-data 4
        0x3e908073
        0x0
        0x3ee78034
        0x3ef57fb7
    .end array-data

    :array_37ae
    .array-data 4
        0x3f224010
        0x3ec6809d    # 0.3877f
        0x3f4d7fb7
        0x3f5dbff0
    .end array-data

    .line 259
    :array_37ba
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x0
        0x3f1f8034
        0x3ef50093    # 0.47852f
    .end array-data

    .line 260
    :array_37c6
    .array-data 4
        0x3dda0275    # 0.10645f
        0x3e1e00d2    # 0.1543f
        0x3e99003f    # 0.29883f
        0x3f1e3fbc    # 0.61816f
    .end array-data

    .line 262
    :array_37d2
    .array-data 4
        0x3efe7ff6
        0x0
        0x3f307fcc
        0x3eed805e
    .end array-data

    :array_37de
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3cdff823    # 0.02734f
        0x3f4e3fbc    # 0.80566f
        0x3f754025
    .end array-data

    .line 263
    :array_37ea
    .array-data 4
        0x0
        0x0
        0x3efd805e
        0x3f6e3fbc    # 0.93066f
    .end array-data

    :array_37f6
    .array-data 4
        0x3ec97f63    # 0.39355f
        0x3c87fcb9    # 0.0166f
        0x3f56002a    # 0.83594f
        0x3f19800a
    .end array-data

    .line 265
    :array_3802
    .array-data 4
        0x0
        0x0
        0x3ee27fa2
        0x3e953f7d    # 0.2915f
    .end array-data

    :array_380e
    .array-data 4
        0x3e12fec5    # 0.14355f
        0x3e030015    # 0.12793f
        0x3eaf0069    # 0.3418f
        0x3f1a4010
    .end array-data

    .line 266
    :array_381a
    .array-data 4
        0x3ee38088    # 0.44434f
        0x3e90bf5d
        0x3f24801f
        0x3f052008    # 0.52002f
    .end array-data

    :array_3826
    .array-data 4
        0x3e90ff97    # 0.2832f
        0x3ed3ffac    # 0.41406f
        0x3f3c801f
        0x3f7a4010
    .end array-data

    .line 267
    :array_3832
    .array-data 4
        0x3ee38088    # 0.44434f
        0x0
        0x3f65bff0
        0x3e90403a    # 0.28174f
    .end array-data

    :array_383e
    .array-data 4
        0x3ece7ff6
        0x3cc0053e    # 0.02344f
        0x3f173ffb
        0x3ed57fb7
    .end array-data

    .line 269
    :array_384a
    .array-data 4
        0x3f1ec02f
        0x0
        0x3f4ec02f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_3856
    .array-data 4
        0x3e0100e7    # 0.12598f
        0x3e400000    # 0.1875f
        0x3ede7ff6
        0x3f324010
    .end array-data

    .line 270
    :array_3862
    .array-data 4
        0x0
        0x0
        0x3e9dff82    # 0.30859f
        0x3f024010
    .end array-data

    :array_386e
    .array-data 4
        0x3f10403a
        0x3e4aff6d    # 0.19824f
        0x3f5effc1    # 0.87109f
        0x3f2f3ffb
    .end array-data

    .line 271
    :array_387a
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x0
        0x3f1e3fbc    # 0.61816f
        0x3ef9003f    # 0.48633f
    .end array-data

    :array_3886
    .array-data 4
        0x3e8dff82    # 0.27734f
        0x3f19003f    # 0.59766f
        0x3f30c005
        0x3f7b7fe1
    .end array-data

    .line 272
    :array_3892
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ef9ffd6    # 0.48828f
        0x3f393fd1
        0x3f5f8034
    .end array-data

    .line 273
    :array_389e
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3de1ff2e    # 0.11035f
        0x3f2cffeb    # 0.67578f
        0x3f63ffac    # 0.89062f
    .end array-data

    .line 275
    :array_38aa
    .array-data 4
        0x0
        0x0
        0x3eadff82    # 0.33984f
        0x3f47bfc6
    .end array-data

    :array_38b6
    .array-data 4
        0x3ec08073
        0x3de0029f    # 0.10938f
        0x3f1effc1    # 0.62109f
        0x3f024010
    .end array-data

    .line 277
    :array_38c2
    .array-data 4
        0x0
        0x0
        0x3e7b00bd    # 0.24512f
        0x3f4c801f
    .end array-data

    :array_38ce
    .array-data 4
        0x3eaf0069    # 0.3418f
        0x3f03ffac    # 0.51562f
        0x3f287fcc    # 0.6582f
        0x3f64801f
    .end array-data

    .line 278
    :array_38da
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x0
        0x3f10403a
        0x3f41003f    # 0.75391f
    .end array-data

    :array_38e6
    .array-data 4
        0x3ec1800a
        0x3d86002a    # 0.06543f
        0x3f1f8034
        0x3ea38088    # 0.31934f
    .end array-data

    .line 280
    :array_38f2
    .array-data 4
        0x3e897f63    # 0.26855f
        0x0
        0x3f037fe1
        0x3f01ffd6    # 0.50781f
    .end array-data

    :array_38fe
    .array-data 4
        0x3ebc0054    # 0.36719f
        0x3e9b7fe1
        0x3f224010
        0x3f38c005
    .end array-data

    .line 281
    :array_390a
    .array-data 4
        0x0
        0x0
        0x3e887fcc    # 0.2666f
        0x3f56002a    # 0.83594f
    .end array-data

    :array_3916
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f363fbc    # 0.71191f
        0x3f2a4010
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 282
    :array_3922
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f58403a
        0x3ed9ffd6    # 0.42578f
    .end array-data

    .line 283
    :array_392e
    .array-data 4
        0x3f19c044    # 0.60059f
        0x3e7e00d2    # 0.24805f
        0x3f3f8034
        0x3f41ffd6    # 0.75781f
    .end array-data

    .line 285
    :array_393a
    .array-data 4
        0x3e96002a    # 0.29297f
        0x0
        0x3ee1800a
        0x3f028049
    .end array-data

    :array_3946
    .array-data 4
        0x3e957fb7
        0x3b801f75    # 0.00391f
        0x3f154025
        0x3f7e7ff6
    .end array-data

    .line 286
    :array_3952
    .array-data 4
        0x0
        0x0
        0x3e950093    # 0.29102f
        0x3f7d7fb7
    .end array-data

    :array_395e
    .array-data 4
        0x3edaff6d    # 0.42773f
        0x3b40053e    # 0.00293f
        0x3f128049
        0x3f267ff6
    .end array-data

    .line 288
    :array_396a
    .array-data 4
        0x0
        0x0
        0x3e13ffac    # 0.14453f
        0x3f25bff0
    .end array-data

    :array_3976
    .array-data 4
        0x3f0d4025
        0x3e9f7f8d
        0x3f30c005
        0x3f3d4025
    .end array-data

    .line 289
    :array_3982
    .array-data 4
        0x3ea78034
        0x0
        0x3eee7ff6
        0x3edaff6d    # 0.42773f
    .end array-data

    :array_398e
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3e8f0069    # 0.2793f
        0x3ee27fa2
        0x3f52bfdb
    .end array-data

    .line 290
    :array_399a
    .array-data 4
        0x3e15feda    # 0.14648f
        0x0
        0x3ea6809d    # 0.3252f
        0x3f0b404f
    .end array-data

    :array_39a6
    .array-data 4
        0x3ec27fa2
        0x3f30c005
        0x3f1b404f
        0x3f7c801f
    .end array-data

    .line 291
    :array_39b2
    .array-data 4
        0x3eef7f8d
        0x0
        0x3f31c044    # 0.69434f
        0x3e978034    # 0.2959f
    .end array-data

    :array_39be
    .array-data 4
        0x3ed9ffd6    # 0.42578f
        0x3c20125a    # 0.00977f
        0x3f10c005
        0x3eac7f78    # 0.33691f
    .end array-data

    .line 293
    :array_39ca
    .array-data 4
        0x3ec1800a
        0x0
        0x3f04801f
        0x3ea78034
    .end array-data

    :array_39d6
    .array-data 4
        0x3f0a4010
        0x3e3cffeb    # 0.18457f
        0x3f373ffb
        0x3f107fcc
    .end array-data

    .line 294
    :array_39e2
    .array-data 4
        0x3e4d013b    # 0.2002f
        0x0
        0x3ec08073
        0x3ec27fa2
    .end array-data

    :array_39ee
    .array-data 4
        0x3e750093    # 0.23926f
        0x3e7b00bd    # 0.24512f
        0x3ee00000    # 0.4375f
        0x3f4d7fb7
    .end array-data

    .line 295
    :array_39fa
    .array-data 4
        0x0
        0x0
        0x3e4aff6d    # 0.19824f
        0x3f0ec02f
    .end array-data

    :array_3a06
    .array-data 4
        0x3f100000    # 0.5625f
        0x3f12bfdb
        0x3f3f3ffb
        0x3f524010
    .end array-data

    .line 296
    :array_3a12
    .array-data 4
        0x3f04ffeb    # 0.51953f
        0x0
        0x3f343fe6    # 0.7041f
        0x3e7e00d2    # 0.24805f
    .end array-data

    :array_3a1e
    .array-data 4
        0x3ec0ff97    # 0.37695f
        0x3f3e3fbc    # 0.74316f
        0x3f1c801f
        0x3f7d7fb7
    .end array-data

    .line 297
    :array_3a2a
    .array-data 4
        0x3f34bfb1
        0x0
        0x3f70c005
        0x3e7cffeb    # 0.24707f
    .end array-data

    .line 298
    :array_3a36
    .array-data 4
        0x3e878034
        0x3d8e0221    # 0.06934f
        0x3f3bc01a    # 0.7334f
        0x3f6e7ff6
    .end array-data

    .line 300
    :array_3a42
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f5cbfb1    # 0.8623f
    .end array-data

    :array_3a4e
    .array-data 4
        0x3eaa8049
        0x3d8ffeb0    # 0.07031f
        0x3f3a4010
        0x3f6e3fbc    # 0.93066f
    .end array-data

    .line 302
    :array_3a5a
    .array-data 4
        0x0
        0x0
        0x3ec9ffd6    # 0.39453f
        0x3f5c3fe6
    .end array-data

    :array_3a66
    .array-data 4
        0x3e19ffd6    # 0.15039f
        0x3edf0069    # 0.43555f
        0x3eacffeb    # 0.33789f
        0x3f52bfdb
    .end array-data

    .line 303
    :array_3a72
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x0
        0x3f157fb7
        0x3ec6809d    # 0.3877f
    .end array-data

    :array_3a7e
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3d37fe09    # 0.04492f
        0x3f29800a
        0x3ec6ffc1    # 0.38867f
    .end array-data

    .line 305
    :array_3a8a
    .array-data 4
        0x3f03404f    # 0.5127f
        0x0
        0x3f587fcc    # 0.8457f
        0x3eb00000    # 0.34375f
    .end array-data

    :array_3a96
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3ecaff6d    # 0.39648f
        0x3f413fd1
        0x3f4c3fe6
    .end array-data

    .line 306
    :array_3aa2
    .array-data 4
        0x0
        0x0
        0x3f02bfdb
        0x3ecd805e
    .end array-data

    :array_3aae
    .array-data 4
        0x3eac7f78    # 0.33691f
        0x3f380000    # 0.71875f
        0x3f257fb7
        0x3f757fb7
    .end array-data

    .line 307
    :array_3aba
    .array-data 4
        0x3f03404f    # 0.5127f
        0x3eb0ff97    # 0.3457f
        0x3f528049
        0x3f16002a    # 0.58594f
    .end array-data

    .line 308
    :array_3ac6
    .array-data 4
        0x3e1cffeb    # 0.15332f
        0x3ea4801f
        0x3ead805e
        0x3f243fe6    # 0.6416f
    .end array-data

    .line 310
    :array_3ad2
    .array-data 4
        0x3f0bc01a    # 0.5459f
        0x0
        0x3f3b404f
        0x3ea3ffac    # 0.32031f
    .end array-data

    :array_3ade
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3c7feb07    # 0.01562f
        0x3f463fbc    # 0.77441f
        0x3f7c801f
    .end array-data

    .line 311
    :array_3aea
    .array-data 4
        0x0
        0x0
        0x3f0b404f
        0x3f787fcc    # 0.9707f
    .end array-data

    :array_3af6
    .array-data 4
        0x3e8cffeb    # 0.27539f
        0x3c40053e    # 0.01172f
        0x3f2c3fe6
        0x3f01800a
    .end array-data

    .line 313
    :array_3b02
    .array-data 4
        0x3f028049
        0x0
        0x3f68403a
        0x3efcffeb    # 0.49414f
    .end array-data

    :array_3b0e
    .array-data 4
        0x3f09800a
        0x3eb9ffd6    # 0.36328f
        0x3f4e7ff6
        0x3f443fe6    # 0.7666f
    .end array-data

    .line 314
    :array_3b1a
    .array-data 4
        0x3f028049
        0x3efdff82    # 0.49609f
        0x3f478034    # 0.7793f
        0x3f663fbc    # 0.89941f
    .end array-data

    :array_3b26
    .array-data 4
        0x3e46002a    # 0.19336f
        0x3ef97f63    # 0.4873f
        0x3f337fe1
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 315
    :array_3b32
    .array-data 4
        0x0
        0x0
        0x3f01ffd6    # 0.50781f
        0x3f00403a
    .end array-data

    :array_3b3e
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3c20125a    # 0.00977f
        0x3f1b404f
        0x3eef0069    # 0.4668f
    .end array-data

    .line 317
    :array_3b4a
    .array-data 4
        0x0
        0x0
        0x3e9f7f8d
        0x3ee9ffd6    # 0.45703f
    .end array-data

    :array_3b56
    .array-data 4
        0x3f187fcc    # 0.5957f
        0x3e9b7fe1
        0x3f5e7ff6
        0x3f3bc01a    # 0.7334f
    .end array-data

    .line 318
    :array_3b62
    .array-data 4
        0x3ea08073
        0x0
        0x3f163fbc    # 0.58691f
        0x3edc0054    # 0.42969f
    .end array-data

    :array_3b6e
    .array-data 4
        0x3e30ff97    # 0.17285f
        0x3ef4801f
        0x3ed6809d    # 0.41895f
        0x3f578034    # 0.8418f
    .end array-data

    .line 319
    :array_3b7a
    .array-data 4
        0x3f16c02f
        0x0
        0x3f55bff0
        0x3eba8049
    .end array-data

    :array_3b86
    .array-data 4
        0x3e87ff58    # 0.26562f
        0x3f2e3fbc    # 0.68066f
        0x3f43404f    # 0.7627f
        0x3f7a8049
    .end array-data

    .line 320
    :array_3b92
    .array-data 4
        0x3ea08073
        0x3edcffeb    # 0.43164f
        0x3f4f8034
        0x3f3abfdb
    .end array-data

    .line 321
    :array_3b9e
    .array-data 4
        0x3d000000    # 0.03125f
        0x3c5013a9    # 0.0127f
        0x3f76002a    # 0.96094f
        0x3f700000    # 0.9375f
    .end array-data

    .line 323
    :array_3baa
    .array-data 4
        0x0
        0x0
        0x3f6e002a    # 0.92969f
        0x3eecbfb1    # 0.4624f
    .end array-data

    :array_3bb6
    .array-data 4
        0x3f0effc1    # 0.55859f
        0x3eda8049
        0x3f78403a
        0x3f778034    # 0.9668f
    .end array-data

    .line 324
    :array_3bc2
    .array-data 4
        0x0
        0x3eed4025    # 0.46338f
        0x3ed27fa2
        0x3f3bc01a    # 0.7334f
    .end array-data

    :array_3bce
    .array-data 4
        0x3ec78034
        0x3d2bfdb5    # 0.04199f
        0x3f180000    # 0.59375f
        0x3ed30015    # 0.41211f
    .end array-data

    .line 326
    :array_3bda
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3eed805e
        0x3f10c005
        0x3f557fb7
    .end array-data

    :array_3be6
    .array-data 4
        0x3f13404f    # 0.5752f
        0x3e5e00d2    # 0.2168f
        0x3f73c01a
        0x3f0a4010
    .end array-data

    .line 327
    :array_3bf2
    .array-data 4
        0x3f113fd1
        0x3eed805e
        0x3f71c044    # 0.94434f
        0x3f49800a
    .end array-data

    :array_3bfe
    .array-data 4
        0x3d3404ea    # 0.04395f
        0x3e5cffeb    # 0.21582f
        0x3ece7ff6
        0x3f66c02f
    .end array-data

    .line 328
    :array_3c0a
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f2f8034
    .end array-data

    :array_3c16
    .array-data 4
        0x3ebb7fe1
        0x3eff0069    # 0.49805f
        0x3f707fcc
        0x3f75bff0
    .end array-data

    .line 329
    :array_3c22
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x0
        0x3f6f3ffb
        0x3eec7f78    # 0.46191f
    .end array-data

    :array_3c2e
    .array-data 4
        0x3ed00000    # 0.40625f
        0x0
        0x3f14801f
        0x3ebdff82    # 0.37109f
    .end array-data

    .line 331
    :array_3c3a
    .array-data 4
        0x3f4c0054    # 0.79688f
        0x0
        0x3f787fcc    # 0.9707f
        0x3e3e00d2    # 0.18555f
    .end array-data

    :array_3c46
    .array-data 4
        0x3b9fe868    # 0.00488f
        0x3e13ffac    # 0.14453f
        0x3ed6809d    # 0.41895f
        0x3efcffeb    # 0.49414f
    .end array-data

    .line 332
    :array_3c52
    .array-data 4
        0x0
        0x3eae3fbc    # 0.34033f
        0x3ed3ffac    # 0.41406f
        0x3f03e037    # 0.51514f
    .end array-data

    :array_3c5e
    .array-data 4
        0x3f0b0015    # 0.54297f
        0x3e24ff43    # 0.16113f
        0x3f7ec02f
        0x3f56ffc1    # 0.83984f
    .end array-data

    .line 333
    :array_3c6a
    .array-data 4
        0x0
        0x0
        0x3ee78034
        0x3eadc098    # 0.33936f
    .end array-data

    :array_3c76
    .array-data 4
        0x3c97f62b    # 0.01855f
        0x3efd805e
        0x3eaf7f8d
        0x3f5a8049
    .end array-data

    .line 334
    :array_3c82
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x3e66002a    # 0.22461f
        0x3f473ffb
        0x3ecec02f    # 0.40381f
    .end array-data

    :array_3c8e
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x3f0d7fb7
        0x3f25bff0
        0x3f800000    # 1.0f
    .end array-data

    .line 335
    :array_3c9a
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x0
        0x3f4b7fe1
        0x3e64ff43    # 0.22363f
    .end array-data

    .line 336
    :array_3ca6
    .array-data 4
        0x3e8c0054    # 0.27344f
        0x3da7ff58    # 0.08203f
        0x3f2f8034
        0x3f6c3fe6
    .end array-data

    .line 338
    :array_3cb2
    .array-data 4
        0x0
        0x0
        0x3ed30015    # 0.41211f
        0x3f573ffb
    .end array-data

    :array_3cbe
    .array-data 4
        0x3ea7ff58    # 0.32812f
        0x3dd800a8    # 0.10547f
        0x3f2b7fe1
        0x3f48403a
    .end array-data

    .line 340
    :array_3cca
    .array-data 4
        0x0
        0x0
        0x3eaf0069    # 0.3418f
        0x3f2d4025
    .end array-data

    :array_3cd6
    .array-data 4
        0x3eaa8049
        0x3f48403a
        0x3f25bff0
        0x3f74801f
    .end array-data

    .line 341
    :array_3ce2
    .array-data 4
        0x3eb00000    # 0.34375f
        0x0
        0x3f287fcc    # 0.6582f
        0x3e30ff97    # 0.17285f
    .end array-data

    .line 342
    :array_3cee
    .array-data 4
        0x3e83ffac    # 0.25781f
        0x3d3c01a3    # 0.0459f
        0x3f3dbff0
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 344
    :array_3cfa
    .array-data 4
        0x0
        0x0
        0x3ef78034    # 0.4834f
        0x3f687fcc    # 0.9082f
    .end array-data

    :array_3d06
    .array-data 4
        0x3f1b0015    # 0.60547f
        0x3d2400fc    # 0.04004f
        0x3f43404f    # 0.7627f
        0x3ed1800a
    .end array-data

    .line 346
    :array_3d12
    .array-data 4
        0x3ee97f63    # 0.45605f
        0x0
        0x3f1cffeb    # 0.61328f
        0x3ebcffeb    # 0.36914f
    .end array-data

    :array_3d1e
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3d3c01a3    # 0.0459f
        0x3f33c01a
        0x3f74801f
    .end array-data

    .line 347
    :array_3d2a
    .array-data 4
        0x0
        0x0
        0x3ee87fcc    # 0.4541f
        0x3f68c005
    .end array-data

    :array_3d36
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3c7feb07    # 0.01562f
        0x3f407fcc
        0x3f200000    # 0.625f
    .end array-data

    .line 349
    :array_3d42
    .array-data 4
        0x0
        0x0
        0x3f01800a
        0x3f1c0054    # 0.60938f
    .end array-data

    :array_3d4e
    .array-data 4
        0x3f043fe6    # 0.5166f
        0x3f254025
        0x3f4d7fb7
        0x3f773ffb
    .end array-data

    .line 350
    :array_3d5a
    .array-data 4
        0x3f01ffd6    # 0.50781f
        0x0
        0x3f4b404f
        0x3ea3ffac    # 0.32031f
    .end array-data

    :array_3d66
    .array-data 4
        0x3e3e00d2    # 0.18555f
        0x3f31c044    # 0.69434f
        0x3ec08073
        0x3f767ff6
    .end array-data

    .line 351
    :array_3d72
    .array-data 4
        0x3f4bc01a    # 0.7959f
        0x0
        0x3f7c801f
        0x3e897f63    # 0.26855f
    .end array-data

    .line 352
    :array_3d7e
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3d1ffd61    # 0.03906f
        0x3f6e7ff6
        0x3f757fb7
    .end array-data

    .line 354
    :array_3d8a
    .array-data 4
        0x0
        0x0
        0x3f5cffeb    # 0.86328f
        0x3f6b7fe1
    .end array-data

    :array_3d96
    .array-data 4
        0x3d8ffeb0    # 0.07031f
        0x3d280496    # 0.04102f
        0x3f278034    # 0.6543f
        0x3f74801f
    .end array-data

    .line 356
    :array_3da2
    .array-data 4
        0x0
        0x0
        0x3f157fb7
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_3dae
    .array-data 4
        0x3f26ffc1    # 0.65234f
        0x3eecffeb    # 0.46289f
        0x3f6d7fb7
        0x3f61003f    # 0.87891f
    .end array-data

    .line 357
    :array_3dba
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5cffeb    # 0.86328f
        0x3ed50093    # 0.41602f
    .end array-data

    .line 358
    :array_3dc6
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d43fe5d    # 0.04785f
        0x3f44ffeb    # 0.76953f
        0x3f73c01a
    .end array-data

    .line 360
    :array_3dd2
    .array-data 4
        0x0
        0x0
        0x3f09ffd6    # 0.53906f
        0x3f678034    # 0.9043f
    .end array-data

    :array_3dde
    .array-data 4
        0x3e6d013b    # 0.23145f
        0x3d2bfdb5    # 0.04199f
        0x3f43c01a
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 362
    :array_3dea
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3f20403a
    .end array-data

    :array_3df6
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x3f2a8049
        0x3f3f8034
        0x3f7a4010
    .end array-data

    .line 363
    :array_3e02
    .array-data 4
        0x0
        0x3f20c005
        0x3f00403a
        0x3f707fcc
    .end array-data

    :array_3e0e
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3e76ffc1    # 0.24121f
        0x3eb6002a    # 0.35547f
        0x3f63c01a
    .end array-data

    .line 365
    :array_3e1a
    .array-data 4
        0x3ea30015    # 0.31836f
        0x0
        0x3efc0054    # 0.49219f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_3e26
    .array-data 4
        0x3f1e3fbc    # 0.61816f
        0x3e7bff04    # 0.24609f
        0x3f4f3ffb
        0x3f61003f    # 0.87891f
    .end array-data

    .line 366
    :array_3e32
    .array-data 4
        0x3efcffeb    # 0.49414f
        0x0
        0x3f2f8034
        0x3f21ffd6    # 0.63281f
    .end array-data

    :array_3e3e
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3d4801f7    # 0.04883f
        0x3f21ffd6    # 0.63281f
        0x3f74801f
    .end array-data

    .line 367
    :array_3e4a
    .array-data 4
        0x0
        0x0
        0x3ea2007e    # 0.31641f
        0x3f680000    # 0.90625f
    .end array-data

    .line 368
    :array_3e56
    .array-data 4
        0x3e4ffeb0    # 0.20312f
        0x3d280496    # 0.04102f
        0x3f4bc01a    # 0.7959f
        0x3f76002a    # 0.96094f
    .end array-data

    .line 370
    :array_3e62
    .array-data 4
        0x0
        0x0
        0x3f17bfc6
        0x3f6b7fe1
    .end array-data

    :array_3e6e
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3d2400fc    # 0.04004f
        0x3f493fd1
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 372
    :array_3e7a
    .array-data 4
        0x0
        0x0
        0x3eed805e
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_3e86
    .array-data 4
        0x3e150093    # 0.14551f
        0x3ec87fcc    # 0.3916f
        0x3ea38088    # 0.31934f
        0x3f51c044    # 0.81934f
    .end array-data

    .line 373
    :array_3e92
    .array-data 4
        0x3eee7ff6
        0x0
        0x3f23c01a
        0x3edaff6d    # 0.42773f
    .end array-data

    :array_3e9e
    .array-data 4
        0x3e230015    # 0.15918f
        0x3d04039b    # 0.03223f
        0x3f0fbfc6
        0x3f50403a
    .end array-data

    .line 375
    :array_3eaa
    .array-data 4
        0x0
        0x0
        0x3ecdff82    # 0.40234f
        0x3ec7ff58    # 0.39062f
    .end array-data

    :array_3eb6
    .array-data 4
        0x3f154025
        0x3e2d013b    # 0.16895f
        0x3f58403a
        0x3f524010
    .end array-data

    .line 376
    :array_3ec2
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x0
        0x3f2a8049
        0x3ea6ffc1    # 0.32617f
    .end array-data

    :array_3ece
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3f1a8049
        0x3f2abfdb
        0x3f773ffb
    .end array-data

    .line 377
    :array_3eda
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x3ea78034
        0x3f48403a
        0x3f021ff3    # 0.5083f
    .end array-data

    .line 378
    :array_3ee6
    .array-data 4
        0x3e83ffac    # 0.25781f
        0x3ca80496    # 0.02051f
        0x3f524010
        0x3f724010
    .end array-data

    .line 380
    :array_3ef2
    .array-data 4
        0x0
        0x0
        0x3f10403a
        0x3f6cffeb    # 0.92578f
    .end array-data

    :array_3efe
    .array-data 4
        0x3e0f0069    # 0.13965f
        0x3f0a8049
        0x3ecc0054    # 0.39844f
        0x3f730015    # 0.94922f
    .end array-data

    .line 381
    :array_3f0a
    .array-data 4
        0x3f10c005
        0x0
        0x3f530015    # 0.82422f
        0x3ed0ff97    # 0.4082f
    .end array-data

    :array_3f16
    .array-data 4
        0x3eb6002a    # 0.35547f
        0x3ca80496    # 0.02051f
        0x3f21800a
        0x3ea78034
    .end array-data

    .line 383
    :array_3f22
    .array-data 4
        0x3f2b7fe1
        0x0
        0x3f71ffd6    # 0.94531f
        0x3e9cffeb    # 0.30664f
    .end array-data

    :array_3f2e
    .array-data 4
        0x3f193fd1
        0x3e857fb7
        0x3f51c044    # 0.81934f
        0x3f667ff6
    .end array-data

    .line 384
    :array_3f3a
    .array-data 4
        0x3ee50093    # 0.44727f
        0x0
        0x3f2b0015    # 0.66797f
        0x3f23c01a
    .end array-data

    :array_3f46
    .array-data 4
        0x3e350093    # 0.17676f
        0x3e84801f
        0x3f1f3ffb
        0x3f7abfdb
    .end array-data

    .line 385
    :array_3f52
    .array-data 4
        0x0
        0x0
        0x3ee3ffac    # 0.44531f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_3f5e
    .array-data 4
        0x3eaf7f8d
        0x3c5ff823    # 0.01367f
        0x3f278034    # 0.6543f
        0x3eff0069    # 0.49805f
    .end array-data

    .line 387
    :array_3f6a
    .array-data 4
        0x3f1f8034
        0x0
        0x3f6f3ffb
        0x3ef800a8    # 0.48438f
    .end array-data

    :array_3f76
    .array-data 4
        0x3f11800a
        0x3e6f0069    # 0.2334f
        0x3f64ffeb    # 0.89453f
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 388
    :array_3f82
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x0
        0x3f1effc1    # 0.62109f
        0x3f1f3ffb
    .end array-data

    :array_3f8e
    .array-data 4
        0x3dd800a8    # 0.10547f
        0x3e6400fc    # 0.22266f
        0x3ecc0054    # 0.39844f
        0x3f66c02f
    .end array-data

    .line 389
    :array_3f9a
    .array-data 4
        0x0
        0x0
        0x3e96002a    # 0.29297f
        0x3f2dbff0
    .end array-data

    :array_3fa6
    .array-data 4
        0x3e8f7f8d
        0x3f343fe6    # 0.7041f
        0x3f2e3fbc    # 0.68066f
        0x3f7c3fe6
    .end array-data

    .line 390
    :array_3fb2
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3f1fbfc6
        0x3f31ffd6    # 0.69531f
        0x3f67bfc6
    .end array-data

    .line 391
    :array_3fbe
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3cc0053e    # 0.02344f
        0x3f300000    # 0.6875f
        0x3f75bff0
    .end array-data

    .line 393
    :array_3fca
    .array-data 4
        0x0
        0x0
        0x3ee0ff97    # 0.43945f
        0x3f6fbfc6
    .end array-data

    :array_3fd6
    .array-data 4
        0x3f113fd1
        0x3f09c044    # 0.53809f
        0x3f463fbc    # 0.77441f
        0x3f64bfb1
    .end array-data

    .line 394
    :array_3fe2
    .array-data 4
        0x3ee2007e    # 0.44141f
        0x0
        0x3f26002a    # 0.64844f
        0x3eb6002a    # 0.35547f
    .end array-data

    :array_3fee
    .array-data 4
        0x3ec38088    # 0.38184f
        0x3bffeb07    # 0.00781f
        0x3f1cbfb1    # 0.6123f
        0x3ec50093    # 0.38477f
    .end array-data

    .line 396
    :array_3ffa
    .array-data 4
        0x3f1c3fe6
        0x0
        0x3f573ffb
        0x3ec0ff97    # 0.37695f
    .end array-data

    :array_4006
    .array-data 4
        0x3e5800a8    # 0.21094f
        0x3eadff82    # 0.33984f
        0x3ed57fb7
        0x3f707fcc
    .end array-data

    .line 397
    :array_4012
    .array-data 4
        0x3ecdff82    # 0.40234f
        0x0
        0x3f1bc01a    # 0.6084f
        0x3f19800a
    .end array-data

    :array_401e
    .array-data 4
        0x3ec30015    # 0.38086f
        0x3ea50093    # 0.32227f
        0x3f480000    # 0.78125f
        0x3f7dbff0
    .end array-data

    .line 398
    :array_402a
    .array-data 4
        0x0
        0x0
        0x3eccffeb    # 0.40039f
        0x3f2b404f
    .end array-data

    :array_4036
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x3cc7f77b    # 0.02441f
        0x3f1c0054    # 0.60938f
        0x3edaff6d    # 0.42773f
    .end array-data

    .line 400
    :array_4042
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x0
        0x3f357fb7
        0x3ece7ff6
    .end array-data

    :array_404e
    .array-data 4
        0x3e32007e    # 0.17383f
        0x3e838088    # 0.25684f
        0x3ecdff82    # 0.40234f
        0x3f5c801f
    .end array-data

    .line 401
    :array_405a
    .array-data 4
        0x3e830015    # 0.25586f
        0x0
        0x3ef800a8    # 0.48438f
        0x3f1abfdb
    .end array-data

    :array_4066
    .array-data 4
        0x3f10403a
        0x3e850093    # 0.25977f
        0x3f513fd1
        0x3f5dbff0
    .end array-data

    .line 402
    :array_4072
    .array-data 4
        0x0
        0x0
        0x3e82007e    # 0.25391f
        0x3f1b404f
    .end array-data

    :array_407e
    .array-data 4
        0x3ea27fa2
        0x3f293fd1
        0x3f27bfc6
        0x3f7abfdb
    .end array-data

    .line 403
    :array_408a
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x3ecf7f8d
        0x3f530015    # 0.82422f
        0x3f393fd1
    .end array-data

    .line 404
    :array_4096
    .array-data 4
        0x3e92007e    # 0.28516f
        0x3d3c01a3    # 0.0459f
        0x3f378034    # 0.7168f
        0x3f71ffd6    # 0.94531f
    .end array-data

    .line 406
    :array_40a2
    .array-data 4
        0x0
        0x0
        0x3edcffeb    # 0.43164f
        0x3f663fbc    # 0.89941f
    .end array-data

    :array_40ae
    .array-data 4
        0x3e91800a
        0x3d3c01a3    # 0.0459f
        0x3f36c02f
        0x3f1c0054    # 0.60938f
    .end array-data

    .line 408
    :array_40ba
    .array-data 4
        0x0
        0x0
        0x3edc0054    # 0.42969f
        0x3f10403a
    .end array-data

    :array_40c6
    .array-data 4
        0x3e94801f
        0x3f137fe1
        0x3f34bfb1
        0x3f737fe1
    .end array-data

    .line 409
    :array_40d2
    .array-data 4
        0x3edcffeb    # 0.43164f
        0x0
        0x3f59003f    # 0.84766f
        0x3ec00000    # 0.375f
    .end array-data

    :array_40de
    .array-data 4
        0x3ec9ffd6    # 0.39453f
        0x3d37fe09    # 0.04492f
        0x3f1a4010
        0x3ea00000    # 0.3125f
    .end array-data

    .line 411
    :array_40ea
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f393fd1
        0x3e89003f    # 0.26758f
    .end array-data

    :array_40f6
    .array-data 4
        0x3f19ffd6    # 0.60156f
        0x3e89003f    # 0.26758f
        0x3f40c005
        0x3f654025
    .end array-data

    .line 412
    :array_4102
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x0
        0x3f037fe1
        0x3f20c005
    .end array-data

    :array_410e
    .array-data 4
        0x3e82007e    # 0.25391f
        0x3e96ffc1    # 0.29492f
        0x3f1d4025
        0x3f73404f    # 0.9502f
    .end array-data

    .line 413
    :array_411a
    .array-data 4
        0x0
        0x0
        0x3eb87fcc
        0x3f27bfc6
    .end array-data

    .line 414
    :array_4126
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d40053e    # 0.04688f
        0x3f457fb7
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 416
    :array_4132
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f69003f    # 0.91016f
    .end array-data

    :array_413e
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3cf0068e    # 0.0293f
        0x3f44ffeb    # 0.76953f
        0x3f1abfdb
    .end array-data

    .line 418
    :array_414a
    .array-data 4
        0x0
        0x0
        0x3f093fd1
        0x3f13404f    # 0.5752f
    .end array-data

    :array_4156
    .array-data 4
        0x3e670111    # 0.22559f
        0x3f130015    # 0.57422f
        0x3f467ff6
        0x3f778034    # 0.9668f
    .end array-data

    .line 419
    :array_4162
    .array-data 4
        0x0
        0x3f13c01a
        0x3f0cbfb1    # 0.5498f
        0x3f78403a
    .end array-data

    :array_416e
    .array-data 4
        0x3ead805e
        0x3d280496    # 0.04102f
        0x3f28c005
        0x3f76002a    # 0.96094f
    .end array-data

    .line 421
    :array_417a
    .array-data 4
        0x0
        0x0
        0x3ea3ffac    # 0.32031f
        0x3f6b7fe1
    .end array-data

    :array_4186
    .array-data 4
        0x3f1d7fb7
        0x3e7bff04    # 0.24609f
        0x3f5cbfb1    # 0.8623f
        0x3f667ff6
    .end array-data

    .line 422
    :array_4192
    .array-data 4
        0x3f0f3ffb
        0x0
        0x3f4e7ff6
        0x3f278034    # 0.6543f
    .end array-data

    :array_419e
    .array-data 4
        0x3e0c0054    # 0.13672f
        0x3e7eff19    # 0.24902f
        0x3ebe7ff6
        0x3f68403a
    .end array-data

    .line 423
    :array_41aa
    .array-data 4
        0x3ea50093    # 0.32227f
        0x0
        0x3f0ec02f
        0x3f287fcc    # 0.6582f
    .end array-data

    .line 424
    :array_41b6
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d2400fc    # 0.04004f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 426
    :array_41c2
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_41ce
    .array-data 4
        0x3eae7ff6
        0x3d37fe09    # 0.04492f
        0x3f29c044    # 0.66309f
        0x3f09800a
    .end array-data

    .line 428
    :array_41da
    .array-data 4
        0x0
        0x0
        0x3ea50093    # 0.32227f
        0x3f7c0054    # 0.98438f
    .end array-data

    :array_41e6
    .array-data 4
        0x3ea4801f
        0x3f09ffd6    # 0.53906f
        0x3f2e002a    # 0.67969f
        0x3f737fe1
    .end array-data

    .line 429
    :array_41f2
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x0
        0x3f2ec02f
        0x3f530015    # 0.82422f
    .end array-data

    :array_41fe
    .array-data 4
        0x3ec0ff97    # 0.37695f
        0x3d1ffd61    # 0.03906f
        0x3f19c044    # 0.60059f
        0x3ea38088    # 0.31934f
    .end array-data

    .line 431
    :array_420a
    .array-data 4
        0x3eb6809d    # 0.35645f
        0x0
        0x3f14801f
        0x3e8f7f8d
    .end array-data

    :array_4216
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3e8c0054    # 0.27344f
        0x3f2d4025
        0x3f473ffb
    .end array-data

    .line 432
    :array_4222
    .array-data 4
        0x0
        0x0
        0x3eb57fb7
        0x3f013fd1
    .end array-data

    :array_422e
    .array-data 4
        0x3ea78034
        0x3f39800a
        0x3f2e3fbc    # 0.68066f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 433
    :array_423a
    .array-data 4
        0x3f14ffeb    # 0.58203f
        0x0
        0x3f6f8034
        0x3e6dff82    # 0.23242f
    .end array-data

    .line 434
    :array_4246
    .array-data 4
        0x3d9bff04    # 0.07617f
        0x3df7fe09    # 0.12109f
        0x3f6b404f
        0x3f607fcc
    .end array-data

    .line 436
    :array_4252
    .array-data 4
        0x0
        0x0
        0x3f57bfc6
        0x3f41800a
    .end array-data

    :array_425e
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3e0ffeb0    # 0.14062f
        0x3f6a8049
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 438
    :array_426a
    .array-data 4
        0x0
        0x0
        0x3f0e002a    # 0.55469f
        0x3f36ffc1    # 0.71484f
    .end array-data

    :array_4276
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3ed4801f
        0x3eb3ffac    # 0.35156f
        0x3f51800a
    .end array-data

    .line 439
    :array_4282
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f61800a
        0x3ece7ff6
    .end array-data

    .line 440
    :array_428e
    .array-data 4
        0x3e7800a8    # 0.24219f
        0x3d4801f7    # 0.04883f
        0x3f41800a
        0x3f737fe1
    .end array-data

    .line 442
    :array_429a
    .array-data 4
        0x0
        0x0
        0x3f037fe1
        0x3f66ffc1    # 0.90234f
    .end array-data

    :array_42a6
    .array-data 4
        0x3e9f7f8d
        0x3d13fd0d    # 0.03613f
        0x3f230015    # 0.63672f
        0x3ed800a8    # 0.42188f
    .end array-data

    .line 444
    :array_42b2
    .array-data 4
        0x3f03c01a
        0x0
        0x3f56ffc1    # 0.83984f
        0x3ec57fb7
    .end array-data

    :array_42be
    .array-data 4
        0x3e78feef    # 0.24316f
        0x3ecc0054    # 0.39844f
        0x3f41800a
        0x3f757fb7
    .end array-data

    .line 445
    :array_42ca
    .array-data 4
        0x0
        0x0
        0x3f03404f    # 0.5127f
        0x3f0f8034
    .end array-data

    :array_42d6
    .array-data 4
        0x3ed1800a
        0x3c5013a9    # 0.0127f
        0x3f478034    # 0.7793f
        0x3f40c005
    .end array-data

    .line 447
    :array_42e2
    .array-data 4
        0x0
        0x0
        0x3ebd805e
        0x3f3d7fb7
    .end array-data

    :array_42ee
    .array-data 4
        0x3e600000    # 0.21875f
        0x3eaf0069    # 0.3418f
        0x3ecd805e
        0x3f573ffb
    .end array-data

    .line 448
    :array_42fa
    .array-data 4
        0x3ebe7ff6
        0x0
        0x3f0e002a    # 0.55469f
        0x3eff7f8d
    .end array-data

    :array_4306
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f27bfc6
        0x3f2bc01a    # 0.6709f
        0x3f78403a
    .end array-data

    .line 449
    :array_4312
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f68c005
        0x3ea0ff97    # 0.31445f
    .end array-data

    .line 450
    :array_431e
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f30c005
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 452
    :array_432a
    .array-data 4
        0x0
        0x0
        0x3ec3ffac    # 0.38281f
        0x3f67bfc6
    .end array-data

    :array_4336
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f313fd1
        0x3f3cbfb1    # 0.7373f
    .end array-data

    .line 454
    :array_4342
    .array-data 4
        0x0
        0x0
        0x3ec50093    # 0.38477f
        0x3f307fcc
    .end array-data

    :array_434e
    .array-data 4
        0x3ea4801f
        0x3f430015    # 0.76172f
        0x3f2dbff0
        0x3f73c01a
    .end array-data

    .line 455
    :array_435a
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x0
        0x3f3e7ff6
        0x3e430015    # 0.19043f
    .end array-data

    :array_4366
    .array-data 4
        0x3ecb7fe1
        0x3cc7f77b    # 0.02441f
        0x3f18403a
        0x3ea2007e    # 0.31641f
    .end array-data

    .line 457
    :array_4372
    .array-data 4
        0x3f13c01a
        0x0
        0x3f463fbc    # 0.77441f
        0x3e957fb7
    .end array-data

    :array_437e
    .array-data 4
        0x3e46002a    # 0.19336f
        0x3e887fcc    # 0.2666f
        0x3eb78034    # 0.3584f
        0x3f34bfb1
    .end array-data

    .line 458
    :array_438a
    .array-data 4
        0x3ed2007e    # 0.41016f
        0x0
        0x3f13404f    # 0.5752f
        0x3ee0ff97    # 0.43945f
    .end array-data

    :array_4396
    .array-data 4
        0x3e9c0054    # 0.30469f
        0x3e897f63    # 0.26855f
        0x3f367ff6
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 459
    :array_43a2
    .array-data 4
        0x0
        0x0
        0x3ed0ff97    # 0.4082f
        0x3f30403a
    .end array-data

    .line 460
    :array_43ae
    .array-data 4
        0x3e47ff58    # 0.19531f
        0x3c1003ef    # 0.00879f
        0x3f34ffeb    # 0.70703f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 462
    :array_43ba
    .array-data 4
        0x0
        0x0
        0x3f030015    # 0.51172f
        0x3f74bfb1
    .end array-data

    :array_43c6
    .array-data 4
        0x3f0f8034
        0x3f063fbc    # 0.52441f
        0x3f55bff0
        0x3f7a8049
    .end array-data

    .line 463
    :array_43d2
    .array-data 4
        0x3f037fe1
        0x0
        0x3f49c044    # 0.78809f
        0x3ee87fcc    # 0.4541f
    .end array-data

    :array_43de
    .array-data 4
        0x3ea0ff97    # 0.31445f
        0x3cb7fe09    # 0.02246f
        0x3f228049
        0x3ec38088    # 0.38184f
    .end array-data

    .line 465
    :array_43ea
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x3f04bfb1
        0x3f4e002a    # 0.80469f
        0x3f60c005
    .end array-data

    :array_43f6
    .array-data 4
        0x3e200000    # 0.15625f
        0x3eb87fcc
        0x3ec9003f    # 0.39258f
        0x3f607fcc
    .end array-data

    .line 466
    :array_4402
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x0
        0x3f387fcc    # 0.7207f
        0x3f043fe6    # 0.5166f
    .end array-data

    :array_440e
    .array-data 4
        0x3e9c7f78    # 0.30566f
        0x3e950093    # 0.29102f
        0x3f49c044    # 0.78809f
        0x3f7abfdb
    .end array-data

    .line 467
    :array_441a
    .array-data 4
        0x0
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f30403a
    .end array-data

    :array_4426
    .array-data 4
        0x3e987fcc
        0x3c70068e    # 0.01465f
        0x3f1ec02f
        0x3ef800a8    # 0.48438f
    .end array-data

    .line 469
    :array_4432
    .array-data 4
        0x3f1bc01a    # 0.6084f
        0x0
        0x3f6e3fbc    # 0.93066f
        0x3ef08073
    .end array-data

    :array_443e
    .array-data 4
        0x3f024010
        0x3e938088    # 0.28809f
        0x3f51c044    # 0.81934f
        0x3f5ec02f
    .end array-data

    .line 470
    :array_444a
    .array-data 4
        0x0
        0x0
        0x3e9f0069    # 0.31055f
        0x3f14ffeb    # 0.58203f
    .end array-data

    :array_4456
    .array-data 4
        0x3e33ffac    # 0.17578f
        0x3eae7ff6
        0x3ef08073
        0x3f61c044    # 0.88184f
    .end array-data

    .line 471
    :array_4462
    .array-data 4
        0x3ea00000    # 0.3125f
        0x0
        0x3f1b404f
        0x3f0a8049
    .end array-data

    :array_446e
    .array-data 4
        0x3e930015    # 0.28711f
        0x3f2b404f
        0x3f35bff0
        0x3f7cbfb1    # 0.9873f
    .end array-data

    .line 472
    :array_447a
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3f0b0015    # 0.54297f
        0x3f3c3fe6
        0x3f5c801f
    .end array-data

    .line 473
    :array_4486
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e0f0069    # 0.13965f
        0x3f354025
        0x3f5c3fe6
    .end array-data

    .line 475
    :array_4492
    .array-data 4
        0x0
        0x0
        0x3ed6809d    # 0.41895f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_449e
    .array-data 4
        0x3f1d4025
        0x3e5cffeb    # 0.21582f
        0x3f52bfdb
        0x3f4fbfc6
    .end array-data

    .line 477
    :array_44aa
    .array-data 4
        0x3eaf7f8d
        0x0
        0x3f0d4025
        0x3f187fcc    # 0.5957f
    .end array-data

    :array_44b6
    .array-data 4
        0x3e950093    # 0.29102f
        0x3e0f0069    # 0.13965f
        0x3f21c044    # 0.63184f
        0x3f5d4025
    .end array-data

    .line 478
    :array_44c2
    .array-data 4
        0x0
        0x0
        0x3eae7ff6
        0x3f39800a
    .end array-data

    .line 479
    :array_44ce
    .array-data 4
        0x3e400000    # 0.1875f
        0x3dd5feda    # 0.10449f
        0x3f500000    # 0.8125f
        0x3f654025
    .end array-data

    .line 481
    :array_44da
    .array-data 4
        0x0
        0x0
        0x3f200000    # 0.625f
        0x3f4a8049
    .end array-data

    :array_44e6
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3dcc0054    # 0.09961f
        0x3f51003f    # 0.81641f
        0x3f493fd1
    .end array-data

    .line 483
    :array_44f2
    .array-data 4
        0x0
        0x0
        0x3f228049
        0x3f2fbfc6
    .end array-data

    :array_44fe
    .array-data 4
        0x3e8d805e
        0x3f573ffb
        0x3f38403a
        0x3f76002a    # 0.96094f
    .end array-data

    .line 484
    :array_450a
    .array-data 4
        0x0
        0x3f30403a
        0x3ee30015    # 0.44336f
        0x3f4effc1    # 0.80859f
    .end array-data

    :array_4516
    .array-data 4
        0x3e987fcc
        0x3dcffeb0    # 0.10156f
        0x3f35bff0
        0x3ee08073
    .end array-data

    .line 486
    :array_4522
    .array-data 4
        0x3f030015    # 0.51172f
        0x3ecf0069    # 0.4043f
        0x3f6c801f
        0x3f3dbff0
    .end array-data

    :array_452e
    .array-data 4
        0x3e350093    # 0.17676f
        0x3ecc0054    # 0.39844f
        0x3f2fbfc6
        0x3f66ffc1    # 0.90234f
    .end array-data

    .line 487
    :array_453a
    .array-data 4
        0x0
        0x0
        0x3f028049
        0x3f01003f    # 0.50391f
    .end array-data

    :array_4546
    .array-data 4
        0x3f1d7fb7
        0x3efd805e
        0x3f52bfdb
        0x3f65bff0
    .end array-data

    .line 488
    :array_4552
    .array-data 4
        0x3f030015    # 0.51172f
        0x0
        0x3f38403a
        0x3ecdff82    # 0.40234f
    .end array-data

    .line 489
    :array_455e
    .array-data 4
        0x3dd2007e    # 0.10254f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 491
    :array_456a
    .array-data 4
        0x0
        0x0
        0x3f4bc01a    # 0.7959f
        0x3f5abfdb
    .end array-data

    :array_4576
    .array-data 4
        0x3dcffeb0    # 0.10156f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f4bc01a    # 0.7959f
    .end array-data

    .line 493
    :array_4582
    .array-data 4
        0x0
        0x0
        0x3f4c0054    # 0.79688f
        0x3f39c044    # 0.72559f
    .end array-data

    :array_458e
    .array-data 4
        0x3e978034    # 0.2959f
        0x3f33c01a
        0x3f328049
        0x3f72bfdb
    .end array-data

    .line 494
    :array_459a
    .array-data 4
        0x0
        0x3f3a4010
        0x3ecd805e
        0x3f793fd1
    .end array-data

    :array_45a6
    .array-data 4
        0x3d9800a8    # 0.07422f
        0x3e7b00bd    # 0.24512f
        0x3ea97f63    # 0.33105f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 496
    :array_45b2
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x0
        0x3f16002a    # 0.58594f
        0x3f0b0015    # 0.54297f
    .end array-data

    :array_45be
    .array-data 4
        0x3f28c005
        0x3e80ff97    # 0.25195f
        0x3f6cffeb    # 0.92578f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 497
    :array_45ca
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5abfdb
        0x3f093fd1
    .end array-data

    :array_45d6
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3da5fd8b    # 0.08105f
        0x3f263fbc    # 0.64941f
        0x3f6d4025
    .end array-data

    .line 498
    :array_45e2
    .array-data 4
        0x0
        0x0
        0x3ea78034
        0x3f587fcc    # 0.8457f
    .end array-data

    .line 499
    :array_45ee
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d3c01a3    # 0.0459f
        0x3f44801f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 501
    :array_45fa
    .array-data 4
        0x0
        0x0
        0x3f09003f    # 0.53516f
        0x3f68403a
    .end array-data

    :array_4606
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d2bfdb5    # 0.04199f
        0x3f43404f    # 0.7627f
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 503
    :array_4612
    .array-data 4
        0x0
        0x0
        0x3f07bfc6
        0x3f20403a
    .end array-data

    :array_461e
    .array-data 4
        0x3e897f63    # 0.26855f
        0x3f23c01a
        0x3f34801f
        0x3f74bfb1
    .end array-data

    .line 504
    :array_462a
    .array-data 4
        0x3f08403a
        0x0
        0x3f780000    # 0.96875f
        0x3ea2007e    # 0.31641f
    .end array-data

    :array_4636
    .array-data 4
        0x3eb800a8    # 0.35938f
        0x3d2400fc    # 0.04004f
        0x3f213fd1
        0x3e93ffac    # 0.28906f
    .end array-data

    .line 506
    :array_4642
    .array-data 4
        0x3f11c044    # 0.56934f
        0x0
        0x3f56ffc1    # 0.83984f
        0x3e7eff19    # 0.24902f
    .end array-data

    :array_464e
    .array-data 4
        0x3f1d4025
        0x3e9e7ff6
        0x3f45bff0
        0x3f5effc1    # 0.87109f
    .end array-data

    .line 507
    :array_465a
    .array-data 4
        0x3ed1800a
        0x0
        0x3f113fd1
        0x3f0fbfc6
    .end array-data

    :array_4666
    .array-data 4
        0x3e6a0126    # 0.22852f
        0x3e89ffd6    # 0.26953f
        0x3f22bfdb
        0x3f74bfb1
    .end array-data

    .line 508
    :array_4672
    .array-data 4
        0x0
        0x0
        0x3ed08073
        0x3f2fbfc6
    .end array-data

    .line 509
    :array_467e
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3cf7f8cb    # 0.03027f
        0x3f4c801f
        0x3f79800a
    .end array-data

    .line 511
    :array_468a
    .array-data 4
        0x0
        0x0
        0x3ef9003f    # 0.48633f
        0x3f71c044    # 0.94434f
    .end array-data

    :array_4696
    .array-data 4
        0x3e350093    # 0.17676f
        0x3f0b7fe1
        0x3ed1800a
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 512
    :array_46a2
    .array-data 4
        0x3ef9ffd6    # 0.48828f
        0x0
        0x3f387fcc    # 0.7207f
        0x3ed30015    # 0.41211f
    .end array-data

    :array_46ae
    .array-data 4
        0x3edaff6d    # 0.42773f
        0x3c1003ef    # 0.00879f
        0x3f26c02f
        0x3ec9003f    # 0.39258f
    .end array-data

    .line 514
    :array_46ba
    .array-data 4
        0x3f00c005
        0x3f09800a
        0x3f39ffd6    # 0.72656f
        0x3f6bc01a    # 0.9209f
    .end array-data

    :array_46c6
    .array-data 4
        0x3e350093    # 0.17676f
        0x3e83ffac    # 0.25781f
        0x3ef2007e    # 0.47266f
        0x3f4b0015    # 0.79297f
    .end array-data

    .line 515
    :array_46d2
    .array-data 4
        0x3f00c005
        0x0
        0x3f4c801f
        0x3f09003f    # 0.53516f
    .end array-data

    :array_46de
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3ec00000    # 0.375f
        0x3f524010
        0x3f7c801f
    .end array-data

    .line 516
    :array_46ea
    .array-data 4
        0x0
        0x0
        0x3f00403a
        0x3f1c801f
    .end array-data

    :array_46f6
    .array-data 4
        0x3ec57fb7
        0x3c5013a9    # 0.0127f
        0x3f14bfb1
        0x3ed57fb7
    .end array-data

    .line 518
    :array_4702
    .array-data 4
        0x3f1f3ffb
        0x0
        0x3f513fd1
        0x3ecf0069    # 0.4043f
    .end array-data

    :array_470e
    .array-data 4
        0x3ef50093    # 0.47852f
        0x3e8c7f78    # 0.27441f
        0x3f500000    # 0.8125f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 519
    :array_471a
    .array-data 4
        0x3e927fa2
        0x0
        0x3f1ec02f
        0x3edc0054    # 0.42969f
    .end array-data

    :array_4726
    .array-data 4
        0x3e4100e7    # 0.18848f
        0x3eab7fe1
        0x3ef2007e    # 0.47266f
        0x3f628049
    .end array-data

    .line 520
    :array_4732
    .array-data 4
        0x0
        0x0
        0x3e91800a
        0x3f0cbfb1    # 0.5498f
    .end array-data

    :array_473e
    .array-data 4
        0x3ed30015    # 0.41211f
        0x3f15bff0
        0x3f36c02f
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 521
    :array_474a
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
