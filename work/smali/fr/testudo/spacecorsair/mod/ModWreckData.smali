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
.field static final ATLASES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    .line 41
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "albatros"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2f9a

    .line 43
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fa6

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

    fill-array-data v6, :array_2fb2

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fbe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e01fe6ffe7ffe3ffc7ffe7ffe3ffc3ff80ff00fe00ff007e007600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2fca

    .line 46
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fd6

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

    fill-array-data v6, :array_2fe2

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_2fee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e00fe01fe0ffe6ffe1ffc0ff81ff01fe01ff00fe00fe004400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_2ffa

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3006

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018003f003f007ff87ff87ff87ffc7ffe7ff23fe07fe07fc07e4030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3012

    .line 50
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_301e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003027f07ff87ff8fff81ffc0ffc07fc07fc07fe01fe007e001e00160000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 41
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "aurora"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_302a

    .line 53
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3036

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

    fill-array-data v6, :array_3042

    .line 55
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_304e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e60fe7ffc3ffc3ffc1ff81ff00ff007e007e007c003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_305a

    .line 56
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3066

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

    fill-array-data v6, :array_3072

    .line 59
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_307e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "010001d401fc01fe03ff007e03fe0ffe39fe3df80fe00fe007c007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_308a

    .line 60
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3096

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

    fill-array-data v6, :array_30a2

    .line 62
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30ae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003d00ff00ff01ffc3ff83ff83ff03ff83fe03ff01fe00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30ba

    .line 63
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c007c007e01fe01fe01fe03fe07fe07fe1ffe1ffc0ff807c003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_30d2

    .line 64
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30de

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

    fill-array-data v6, :array_30ea

    .line 66
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_30f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000180038007e00ff03ff01ffe1ff87ff07ff01ff03ff01fe01fc007800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3102

    .line 67
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_310e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018007f007f807fc07ff87ff87ffc7ffc3ff81fe00ff003c000c000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_311a

    .line 68
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3126

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000080038007c037e07ff00fe03fe07fe3ffe0ffe07fe03f801f800e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3132

    .line 69
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_313e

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

    fill-array-data v6, :array_314a

    .line 72
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3156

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

    fill-array-data v6, :array_3162

    .line 74
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_316e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018019e07bf77ff27fe23ff03ff03ffc1ff80ff00ff007e003c000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_317a

    .line 75
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3186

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

    fill-array-data v6, :array_3192

    .line 78
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_319e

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

    fill-array-data v6, :array_31aa

    .line 80
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c00fc0dfe3ffe7ffeffff7fff7ffe7ffc1ff81ff00fe007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_31c2

    .line 81
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31ce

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

    fill-array-data v6, :array_31da

    .line 84
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31e6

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

    fill-array-data v6, :array_31f2

    .line 86
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_31fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003e0ffe7ffec7fe4ffe7ffe3ffc3ffc1ff80ff007e007e007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_320a

    .line 87
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3216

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

    fill-array-data v6, :array_3222

    .line 89
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_322e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c1c277fe3ffc3ffc3ffc1bf811f801f00ff007e007e003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_323a

    .line 90
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3246

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000047de7ffe7ff663e243c243c267e77ffeffff7ffe7ffe7f8f7f8f77020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3252

    .line 91
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_325e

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

    const-string v1, "cap_helion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_326a

    .line 94
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3276

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000e001f0036002de00feb67f3d9e308c02c003c00100010000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3282

    .line 95
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_328e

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

    fill-array-data v6, :array_329a

    .line 97
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32a6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f803f00ff80ff81ff83ff83ffc37e817e807c003c00380010001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32b2

    .line 98
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32be

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800020003801fc01fe03f671e61fff13ff51fe41fe03fe07fc0ff807f00080"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32ca

    .line 99
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008007901fec27c047805f807fe0ffe0fff07ffc7fe6738433801f800fe00100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_32e2

    .line 100
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_32ee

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

    fill-array-data v6, :array_32fa

    .line 102
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3306

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003001f007f01ff87ffe63f627e407e007e001c003c00180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3312

    .line 103
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_331e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000001000701fe01fe07fe3fce1fc81f887ff87ff83ff83ff01fe00fc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_332a

    .line 104
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3336

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f81c7c107c507c517c5bfc9feeffeedffe4ffc473866303c203c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3342

    .line 105
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_334e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003c003e007c86788778c3f9e1f3e0fbe0ffe0f0e1e0e5c00700060000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_335a

    .line 106
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3366

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000080008000c100c107e103f3e7f3e3ffe3ffe1dfc00f80058001000100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 92
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_ironclad"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3372

    .line 109
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_337e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006000f001f801fc43ffe7ffe7ff87ff87ff87ffc7ffc3ff01fe007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_338a

    .line 110
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3396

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

    fill-array-data v6, :array_33a2

    .line 112
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33ae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000008003800f801f80ffc3ffe3efc7ffefffe7ffe71f831f8006000200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33ba

    .line 113
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001ff83ffe1ffe0ffe3ffe3ffe0ffe0ffc07f803fc03fc03fe00fc01fc0020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33d2

    .line 114
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33de

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000078007e007f807fc07fc03fc83ffc7ffc7f7e7ff4fff07fe07f007c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_33ea

    .line 115
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_33f6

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

    fill-array-data v6, :array_3402

    .line 117
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_340e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c0013c0f3c3ffe3ffe3ffe7fff7ffe7f9e7e0e7e043e00100000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_341a

    .line 118
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3426

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007001f807f807f007f003fc83ff83ffc3ff87ff87ff07f003f003e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3432

    .line 119
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_343e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000f0007c047c0c7e3ffe1ffc1ffc7e3e7f3c3f3c3f7c3ffe0ffc07f80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_344a

    .line 120
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3456

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001b807fe07fe07fe3ffc7ffc67f80ffe03fe1ffe3ffe3ffe2ffe07fc0008"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3462

    .line 121
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_346e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008204720e3e2e7e7f7e7ffcfff8ffc07fc07f0076007400200020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 107
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_kretari"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_347a

    .line 124
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3486

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007c007f00fc04fc03ff03ff07ffe7ffe7fbe7ffe1ff807e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3492

    .line 125
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_349e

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

    fill-array-data v6, :array_34aa

    .line 127
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008009000f107b987bfe7cfe3ffc2ff427e007e003c003c003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34c2

    .line 128
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34ce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000002000600ec01f80ff20ffc1ff823f863fe7ffe07fe03f800c800080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34da

    .line 129
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34e6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000060002c001e401fc07ff03f3c3f3eff7e7ff87ff07fe07f0020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_34f2

    .line 130
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_34fe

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

    fill-array-data v6, :array_350a

    .line 132
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3516

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000c003c00ff03f987f9e3ffc7ffe4ff20fe00fe00fd0078001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3522

    .line 133
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_352e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004000f00ff007f803fa07e017ea1ff07ff03ff03f800b80018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_353a

    .line 134
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3546

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003c001f2c1ffebfdefffe7e3c7e1c7e303e601fe00f80080004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3552

    .line 135
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_355e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000000012006200e701f223e063e1c7ff47fc83fc00fe007c00e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_356a

    .line 136
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3576

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000bc02fc01fc03fe03fe0ffc0bfc43f861f83ff00ff007f00fc001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 122
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_reaver"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3582

    .line 139
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_358e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000002001e007801f003f01ff80ff007c803d003e007c00f001c0030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_359a

    .line 140
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35a6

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

    fill-array-data v6, :array_35b2

    .line 142
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35be

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002c087c187f7e7ffe3ffe2ffa27f20ff80ff80dc80d90049004a000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35ca

    .line 143
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003000fc17fc79fc21fe0ffe0ffe07fe1ffc7ff03fe003f800f800f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35e2

    .line 144
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_35ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003e001fc03ff81ff85ff87ffe7ffe3ffc1fec0ff81ff01b6002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_35fa

    .line 145
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3606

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

    fill-array-data v6, :array_3612

    .line 147
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_361e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000003c007e039fc31f87ffc3ffe7fde73cc738c31981918092000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_362a

    .line 148
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3636

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000017c00fe04fe067e07fc017f003f800f807f803fc01fe00f000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3642

    .line 149
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_364e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003000e80ff80ffa039e0ffe1ff81fc03f803fe03f807f801e000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_365a

    .line 150
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3666

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003e06e787fc670fe387c18f818fe39fc3ff80ff803fc03f807f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3672

    .line 151
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_367e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000bc00fc82fee6ffe7bfef1fe71fe71be7b1e380e381c183808100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 137
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_spartan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_368a

    .line 154
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3696

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001fe01fe03fe02fc06fc1ffc39fc7dfc7ff83f701fe00fc0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36a2

    .line 155
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36ae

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

    fill-array-data v6, :array_36ba

    .line 157
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000008001c207ff07ff87ffc3ffe3ffc0ff80fe007e007c003c003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36d2

    .line 158
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36de

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000004001c01fc07f20ffe07fc07fc07f80ffc3ff81ff007f003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_36ea

    .line 159
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_36f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000400070003e001fe05ff07ffc7ffe3ff81ff03ff83ff01e001c0008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3702

    .line 160
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_370e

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

    fill-array-data v6, :array_371a

    .line 162
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3726

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018001c007f80ff84ff87ffc7ffe7ffe3ffc0fc80fc007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3732

    .line 163
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_373e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000009801fc03fe03fc0ffc1ff80ff80ffe3ffc7ff03ff00ff801f000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_374a

    .line 164
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3756

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000c003fc07fe07ff07ff01ff00ffe3ffe3ff81fe81f801f800f8001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3762

    .line 165
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_376e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001f21ffe3ffe7ffefffc7ffc7ffc7ffe7ffe23fc01f80078001000100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_377a

    .line 166
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3786

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018007ff87ff83ff87ff83ffe7ffe7ffe7ffc7ffc7ff80ff807f007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 152
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_varn"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3792

    .line 169
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_379e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "010001fc01fe01fe007e07feff7e7efe7cfe3e7c1ef00fe007c007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37aa

    .line 170
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37b6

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

    fill-array-data v6, :array_37c2

    .line 172
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37ce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000020007000fbe3ffe7ffe7ff07fe07fe07f803f003f001e001c000c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37da

    .line 173
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37e6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007c00ff00ffc7ffc7ff87ff87ffc7ffc3ff83ff83ff03fc01fc003800100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_37f2

    .line 174
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_37fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000400fc0ffc3ffc3ffe7ffe7ffe7ffe7ffc1ffe1ffe1ffe183c001c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_380a

    .line 175
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3816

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

    fill-array-data v6, :array_3822

    .line 177
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_382e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000040064016787e7ffe3ffc3ff037f817f01ff00fe007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_383a

    .line 178
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3846

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c007c00ff00ff01f981ff83ffc3ffe3ffc1ff81ff87ffe7ffc0e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3852

    .line 179
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_385e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000cf01ff83ffe3ffe3ffc7ff83ff83ffe3ffe7ffc7ff83ff80ff003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_386a

    .line 180
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3876

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001001f007fc07fe1ffc3ff83ff85ff87ff81ff80ffc1ff80ff807f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3882

    .line 181
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_388e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000002184218c258c7fce7ffe7f9efe1fe41fe00e4006400200020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 167
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cap_warden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_389a

    .line 184
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38a6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c07fe03fe0ffc3ff83ff87bf87bf07ff073e033e01fc00f8007000200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_38b2

    .line 185
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38be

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

    fill-array-data v6, :array_38ca

    .line 187
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004003f00ff80ffe0ff83ff87ffc7ff07fe03fc03f801f801f000e000400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_38e2

    .line 188
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_38ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003c007f003fe03ff81ff83ff87ffe7ffc7ff83ff07ff03fe01f8007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_38fa

    .line 189
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3906

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001801fc02fc07fc3ffe7ffe3ffe3ffe3ffc1ff81ff803f8007800700000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3912

    .line 190
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_391e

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

    fill-array-data v6, :array_392a

    .line 192
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3936

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038003e047f87ffe3ffc3ffc3ffc1ff81ff00ff00fe007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3942

    .line 193
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_394e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003c007f81ffc1ffc1ffc07fe07fe0ffe0ffe0ffc1ff87ff07fe039c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_395a

    .line 194
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3966

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001e61ffc7ffc7ffc7ff87ff83ff07fe03ffc1ff81ffc1ffc1ff80f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3972

    .line 195
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_397e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f800ff81ff01ff85fe01fe01ff01ffc1ffc3fe03fe03fe01ff027e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_398a

    .line 196
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3996

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004008400fc07fe67ff67ffe7ffe7ffe7ffe7efefc7f783e401e00020000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 182
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cardinal"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39a2

    .line 199
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39ae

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

    fill-array-data v6, :array_39ba

    .line 201
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e70fe7ffc7ffc7ff83ff83ff83ff01ff00fe00fc00380038001000100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_39d2

    .line 202
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39de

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

    fill-array-data v6, :array_39ea

    .line 204
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_39f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c011c0e3c0ffe1ffe0ffe0ffc3ff03fe07fc03f803f801f000c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a02

    .line 205
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a0e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007800fc01ff81ff81fce3f8e7f847ff87ff87ff03ff81fe00fc007c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a1a

    .line 206
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a26

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffe7ffeffffffff67fe63fe03fc07f807f003f003c001800000"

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

    const-string v1, "cobalt"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a32

    .line 209
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a3e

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

    fill-array-data v6, :array_3a4a

    .line 211
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a56

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06000f801f803fe03fc83ffc7ffe7ffe7ffe33fc13f803e007e007c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a62

    .line 212
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a6e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003f007f807fc07fc07ff03ffc1ffc3ffe1ffe01fe00fe00fc003800380000"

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

    const-string v1, "crimson_throne"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a7a

    .line 215
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a86

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002ffc7ffe7ffe0f3c3e3c7c7e7dfe7ffe7ffe3ffe2ffc3ff81ff808180000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3a92

    .line 216
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3a9e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc3ffc7ffe7ffe7ffe7ffe7ffe7ffe7e7e7c1a7020300020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v10

    new-array v4, v9, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3aaa

    .line 218
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ab6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000e007fbe7ffe3ffe3ffc3ffc7ffc7ffc37dc339831181c38183008200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ac2

    .line 219
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ace

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e003fc07ffe7ffe7ffe7fce7fc63fec3ffe7ffe7ffe7ffe33fc00fc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ada

    .line 220
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ae6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000823fc3df879fe79fe7bfc7ffc7ffe7ff83ff83ff833fc21fc00fc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3af2

    .line 221
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3afe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ffc7ffe7ffe7ffe7ffe3ffe3ffe1ffa1ffa7ff27cf4780838000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v11

    const/4 v4, 0x5

    new-array v4, v4, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b0a

    .line 223
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b16

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c003c04ff07ff07ffe7ffe7ffa7ff83ffc3bdc311c1808180000200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b22

    .line 224
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b2e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000010007c007f807f80ffc0ffc0bfe07fc17f81ff07ff07ff81ff000f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b3a

    .line 225
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b46

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000c003f01ff811fe00fe21fc77fc7ffc7ffc7c7c78787c707fe03e800400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b52

    .line 226
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b5e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001804f00fc01fc03fc83fe03ffc7ffc7ffe7ffe3ffe0ffc03f801c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b6a

    .line 227
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b76

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ff87ffc7ffc7ffc3ffe1ffe1fe61fc21fe41ff807f803f803f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 213
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "foundry"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3b82

    .line 230
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b8e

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

    fill-array-data v6, :array_3b9a

    .line 232
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ba6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038fc63fee3ffffffffffffff7fee7fe63ffc1ff807e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3bb2

    .line 233
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bbe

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

    fill-array-data v6, :array_3bca

    .line 235
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bd6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "339c7ffe7ffe7ffe7ffc7ffc23fc20fc31fc3ffc3ffc7ffe7ffc3ff807c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3be2

    .line 236
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3bee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003000f803fc073c0c0c380c7f787ff87ff87ffe7ffc7ffc1ffc03fc00f80020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3bfa

    .line 237
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c06

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0c000f001fc00fe03ff03ffc0ffe0ffe1ffe1ffe1ffe0ffe1ff83f801f000400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 228
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "graywall"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c12

    .line 240
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c1e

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

    fill-array-data v6, :array_3c2a

    .line 242
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c36

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00002e007f1e3ffe3ffc1ff81f880fd007e007e007e007c003c0018001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c42

    .line 243
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c4e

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

    fill-array-data v6, :array_3c5a

    .line 245
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c66

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006003fe07ff07ff87ff87ffc7ffe7ff81ff81ff80ff807f801f800f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c72

    .line 246
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c7e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018007e01ff07fe1ffe1ffe07fe0ffe1ff81fe03fc07f003f001c000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c8a

    .line 247
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3c96

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "012403fe07fe07fe0ffc1ff81ff83fe07fc07f807f80ff007e007e0074000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 238
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hornet"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ca2

    .line 250
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cae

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

    fill-array-data v6, :array_3cba

    .line 252
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cc6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000471c27fe27ffe7ffe3ffc3ffc11f809f007e003c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3cd2

    .line 253
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cde

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ee00ff01ff03ff83ffc7ffc7ffc7ffc7ffe3ffe7cfe783e583018200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 248
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "hydra"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3cea

    .line 256
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3cf6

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

    fill-array-data v6, :array_3d02

    .line 258
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d0e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "7f007f807e887e1c7fbe7ffe3f1e1f1e3ffc7fd07f803f003e0006001c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d1a

    .line 259
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d26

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

    fill-array-data v6, :array_3d32

    .line 261
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d3e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "1fd83ffe3ffe1f8e3ffc1ffc1ff81ffc03fc71fe3ffc0ff80ff007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d4a

    .line 262
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d56

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003800fe01ff03ff83ffc7ffc7ffe3ffe1ffe3fbc3c1c7e301ff00f800200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d62

    .line 263
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d6e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004001f007f80ff81ffc3ffe3ffc7ffc7ffc7ff83fe03ff03ff807f001f000c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 254
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "imperator"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d7a

    .line 266
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d86

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e007e03fe03fe0ffe03fc03fc07f807e03fe03f801e0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3d92

    .line 267
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3d9e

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

    fill-array-data v6, :array_3daa

    .line 269
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3db6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000c000700078007fe07ff83ff83ffe1ffc0dfc01fe0078003000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3dc2

    .line 270
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3dce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001e003e007e01fe00fc01fe1ffc0ff80ff03fe00fc007800c000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3dda

    .line 271
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3de6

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

    fill-array-data v6, :array_3df2

    .line 273
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3dfe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c017e03ff03ffe3ff81ffc0ff80ff81fe01ff00fe00fe007e001400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e0a

    .line 274
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e16

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000006001e01f7e0fff07fe1ffe2ffe0ffe1ffc07fc01f803f800f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e22

    .line 275
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e2e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000430063c07fc0fff87ff87ff87ff87ff03ffc3ff01f801f80070000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e3a

    .line 276
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e46

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000078047f47ff2fff2fffe7ffe7ffe7ff67ff67ffe7ffe7c3c383810000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 264
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "ironside"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e52

    .line 279
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e5e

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

    fill-array-data v6, :array_3e6a

    .line 281
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e76

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000fc03fc1ffc3ffc3ffcfffefffe7ff27fe27fe67ffe7ffe3ff80ff007c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3e82

    .line 282
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e8e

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

    fill-array-data v6, :array_3e9a

    .line 284
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ea6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c001e007f61ffffff7fffffffffffffff7ffe3ffc1ff80ff007f003c0"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3eb2

    .line 285
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ebe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00200ff047fe03fe5ffefffe7ffe7ffe3fe23fe03fe63ffe3ffe3ffe3f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3eca

    .line 286
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ed6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff81ff83ffc3ffc3ffc7ffeffffffffffffffffff9f700e70060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 277
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "leviathan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3ee2

    .line 289
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3eee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001801f801f807fc13f063e063f043e063e033e007e003f803e000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3efa

    .line 290
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f06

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

    fill-array-data v6, :array_3f12

    .line 292
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f1e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c003e007f807f007f01ff01ff83ff87ffe1ffe0ffc1ff83ffc799e0800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f2a

    .line 293
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f36

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003003e007f007f807f823c043f843fc43fa21f809f803f803f801f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f42

    .line 294
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f4e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f000f800f801fc01fc00f880f820fc21fc20fc41ff01fc00f800f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f5a

    .line 295
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f66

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

    fill-array-data v6, :array_3f72

    .line 297
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f7e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000060006003e40ffc7ff81ffc3ffc3ff81ff03ff87ffc7fdc779c30180000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f8a

    .line 298
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3f96

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000018001f803fd21ff83fe03fc07fc07fc03f801fc01fe01fc00f8007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fa2

    .line 299
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001e007e007e01ff80fe40fe207e207c21fc41fd01fc00f800f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fba

    .line 300
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fc6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000000001803f807fc0fe81ffe7ffe7ffc7ff47fc07fc07f0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fd2

    .line 301
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fde

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000038007fc7ffe7ffc7ffc3ffc3ffe0ffe07f807f803f0031001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 287
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mantis"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3fea

    .line 304
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ff6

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

    fill-array-data v6, :array_4002

    .line 306
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_400e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000718077c67f4fbe2fffe7ff87ffc3ffc01f80bfc0ffc0338031001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_401a

    .line 307
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4026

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

    fill-array-data v6, :array_4032

    .line 309
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_403e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038e7ffe7ffc7ffc7ffc1e781e601c400c700c7004600460046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_404a

    .line 310
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4056

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000600260024006c5fecffe5fff7f3f7f1e7f1e7e3e7e7e301c000c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4062

    .line 311
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_406e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000080008101818383c383c7c3c7c3e7ffe7ffefffe7ffe7ffe7ce038400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 302
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "monolith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_407a

    .line 314
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4086

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003801f800fc01fc07fc0ffc3ffe0ffe0ffc3ff87ff81ff00fe00f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4092

    .line 315
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_409e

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

    fill-array-data v6, :array_40aa

    .line 317
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000c101e39fe7ffe7ffc7ff83ff83ff01fe00fc00fc007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_40c2

    .line 318
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40ce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000020003c007c007e00ff807fe07fe03ff07ff87ff83ff01f001e000f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_40da

    .line 319
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40e6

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

    fill-array-data v6, :array_40f2

    .line 321
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_40fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000030003b00ffe0ffc1ff01ff83ff87fc03fc03f803f801f001f000e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_410a

    .line 322
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4116

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038003d003f803fc07ffc7ffc3ffc1ffc1ffe7ff83ff81ff00fc007800100"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4122

    .line 323
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_412e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000600be01fe07fe0ffe3ffe1ffe3ffe7ffe3ffe3ffc60fc003e001c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_413a

    .line 324
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4146

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001c021c2238f63cff3ffe7ffe7ffcfff07ff03fc03f800f80060006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 312
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "moth"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4152

    .line 327
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_415e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004000f000b800fc01fe01fe01be03be07fe3ffe73ce0180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_416a

    .line 328
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4176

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

    fill-array-data v6, :array_4182

    .line 330
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_418e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000004e00fe01fe03ff05ff87ffc3ff80fe007c00f8007c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_419a

    .line 331
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41a6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003201ff03ff03ffc7ffc7ffc3ffc3ffc3ff83ff03ff07f807f003e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_41b2

    .line 332
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41be

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000200060007000f400fe00ff83ffe0ffc0ff80ffc1ffe7ffc0ffc00fe0020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_41ca

    .line 333
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41d6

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

    fill-array-data v6, :array_41e2

    .line 335
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_41ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000004600ff01ff81ff83ffc0ffe1ffc3fd81fd00f8007c007c0078001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_41fa

    .line 336
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4206

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000db803fc17fc17fe1ffe0ffe1ffc3ffc3ffc0ffc03fe007e003c0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4212

    .line 337
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_421e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000100018001c003c00fe81ff83ff03fe03ffc3ff87fe03fc83fc07f000800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_422a

    .line 338
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4236

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000000200060006000c000e001fc03fe03ff07ff80ffc07fe09fc00780000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4242

    .line 339
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_424e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008007800fc01fe07ff8fffa7ffe3ffc0ffc0ff40fe006e0042000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v9

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 325
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mule"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_425a

    .line 342
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4266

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

    fill-array-data v6, :array_4272

    .line 344
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_427e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000073de7fc27f867fce7ffe7ffe7ffe7ffe3ffc07e007e00ff007e003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_428a

    .line 345
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4296

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ff87ffc7ffc7ffefffefffe07ff07fe013e001e001e001c00300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 340
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raptor"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_42a2

    .line 348
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42ae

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

    fill-array-data v6, :array_42ba

    .line 350
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003c007f807fe01ff01ff003f803f807f00ff003f001f80078003c00060000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_42d2

    .line 351
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42de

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

    fill-array-data v6, :array_42ea

    .line 353
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000832c47fc67ffe7ffe7ffc3ffc31fc11f80bf00ff00ff00d30042000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4302

    .line 354
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_430e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ffc1ffc3ffe3ffe7ffe7ffe7ffc7ffc7ffc7ffe3ffe3ffc07fc03f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_431a

    .line 355
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4326

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001fc01fe03ff81ff83ffc1ffe1ffe1ffe7ffc7ffc1ffe3ffc7ffc3ff00180"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 346
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raven"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4332

    .line 358
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_433e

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

    fill-array-data v6, :array_434a

    .line 360
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4356

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "24007e007f003f427ffc7ff03fc07f807c807d003e003c001c00180008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4362

    .line 361
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_436e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000600070047c1c3ffe3ffe1ffc03f801f800f8007e001c001c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 356
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sanctum"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_437a

    .line 364
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4386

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

    fill-array-data v6, :array_4392

    .line 366
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_439e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000030fc7ffe7ffe7ffe7ffe7ffe7ffe7ffc09f009f007e007c003c001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43aa

    .line 367
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43b6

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

    fill-array-data v6, :array_43c2

    .line 369
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43ce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c001f001fc03fc0ffc0ffc183c403e00fe1ffc1ff87ffc7ff83fc01800"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43da

    .line 370
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43e6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "008003c00fe03fc03fe01ff01ff03ff87ff07fe03ff03ffc7ffe3ff807f00030"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43f2

    .line 371
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_43fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "17607ff87ff67fc23ff83ff01ff03ff01ff01ff007f00ff03ff01fe00fc00200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 362
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_helion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_440a

    .line 374
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4416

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

    fill-array-data v6, :array_4422

    .line 376
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_442e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01f803fa07fe1bf830f877fcf7fe77fe37fe0ffe0ffe05f6007400e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_443a

    .line 377
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4446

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

    fill-array-data v6, :array_4452

    .line 379
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_445e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000001c019c07ee07ee0fce1ffc1ff03fe07fc00e003c001c0018000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_446a

    .line 380
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4476

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000800240078027083d387e7e377c133807bc01f800780078003800080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4482

    .line 381
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_448e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001ff81ff85ffa7ff263fe63fc3ff81ff81fe007e003e003c0030002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 372
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_ironclad"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_449a

    .line 384
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44a6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "08001fe07fc0ffc07fc07f207fc07ff07fb87fff3fbe1ffc07e003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44b2

    .line 385
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44be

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

    fill-array-data v6, :array_44ca

    .line 387
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000100018801fc07fc27fce7ffe3ffc1ff81ff00ff00fe007e007c001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44e2

    .line 388
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_44ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f003f007fe07fe03ff83fe07ffc7ff03fe03ff07ffc7ffc1ff003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_44fa

    .line 389
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4506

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

    fill-array-data v6, :array_4512

    .line 391
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_451e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008000c001c003f007f81ff01ff03ffc3ff80ff00fe007e003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_452a

    .line 392
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4536

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e007ee0ffc07f203f0c3fc07ff07fd03fe03ff07ffc7ff01f000f000200"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4542

    .line 393
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_454e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000070007803fe0fff3ffc02fc0bfe0ffe03fc03fc1ffe03fe00f803f00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_455a

    .line 394
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4566

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006e83ffc3ffe7ffefffe7ff63ff83fd83ff01ff817d80380039003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 382
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_reaver"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4572

    .line 397
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_457e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001f003f803fc07fc03fe07fe07fc0ff87ff873f807f01fc01fc005800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_458a

    .line 398
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4596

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

    fill-array-data v6, :array_45a2

    .line 400
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45ae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003a003e003fc07f807f83ffc3ffc7ffc7ff63ffc3ff81e700c2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_45ba

    .line 401
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f001fc07f80ff80ffc0ffc1ffe1ffc07f807f807f03ff001e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_45d2

    .line 402
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45de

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

    fill-array-data v6, :array_45ea

    .line 404
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000000018003c006e01e783e7c7ffc7ffe7ffe7f7e3e7c1e780e3004200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4602

    .line 405
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_460e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000f801f803fa07fe07fe0ffe0ff01fe003f001f007e01fc003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_461a

    .line 406
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4626

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000006001f801fc07fc07ff07ff07fc01fe007f807e00ff007f803f001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4632

    .line 407
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_463e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000043064f8e7ffe7ffe7ffe7ffe7ffe0fe40fe00fe00fc003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 395
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_spartan"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_464a

    .line 410
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4656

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

    fill-array-data v6, :array_4662

    .line 412
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_466e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000001c27ffe7ffe7ffe3ffc3ffc1bf813f807f007e007c003c003c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_467a

    .line 413
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4686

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

    fill-array-data v6, :array_4692

    .line 415
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_469e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004fc07ff07ff87ffe7ffe3ffc3ffc1ffc1ff81ff80ff00ff007e000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_46aa

    .line 416
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fc01fc01fc01fc03ff87ff07fc07f807fc07f803fc01ffc0ff801f80010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_46c2

    .line 417
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46ce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "3ff07ff87ff84ffc07fc1ffc1ffc3ffe7ffe7f1e7f1e7f7e3ffc1ffc07f80000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 408
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_varn"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_46da

    .line 420
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46e6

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

    fill-array-data v6, :array_46f2

    .line 422
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_46fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004f20fef3ff7ffe7ffe1ff809f001f00bf007e007e003c001c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_470a

    .line 423
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4716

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

    fill-array-data v6, :array_4722

    .line 425
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_472e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c3e18180ff807f007e007e007f007e007e007e003e007900c0003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_473a

    .line 426
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4746

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000f807fc03ff07ff87ff87ffc7ff87ff07ff87ff81ffc07fc00f800380010"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4752

    .line 427
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_475e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004000f000fe07fc1ffc3ffe3ffe3ffe1ffe1ffe7ffe3ff83ff00f000e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 418
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "secret_warden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_476a

    .line 430
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4776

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

    fill-array-data v6, :array_4782

    .line 432
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_478e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c807fce7ffe7ffe3ffe3fe21fe01fe80ff007e007e007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_479a

    .line 433
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_47a6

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

    fill-array-data v6, :array_47b2

    .line 435
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_47be

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006003e03fe7ffc7ff83ff01ff01ff03ff03ff03ff01fe0086008400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_47ca

    .line 436
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_47d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018f03fe3ffe7ffe7ffe7ffe7fff7ffe7ffe7ffc7ffc3fbc3f0010000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_47e2

    .line 437
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_47ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff01ff81ffc3ffc3ffe3ffe7f9e7f1e7807780070004000c00040000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 428
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "seraph"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_47fa

    .line 440
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4806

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

    fill-array-data v6, :array_4812

    .line 442
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_481e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0024003c203c1c7e0ffe07fe03fe01fe00de005e003c003c0018001800000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_482a

    .line 443
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4836

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001c007801f007f00fe03fc03f803f003e007c003c00380020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 438
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sovereign"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4842

    .line 446
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_484e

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

    fill-array-data v6, :array_485a

    .line 448
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4866

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007807fc07fc07ff27ffe3ffe3ff23fe03fe03fe01fe01740034002000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4872

    .line 449
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_487e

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

    fill-array-data v6, :array_488a

    .line 451
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4896

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001e00390078607ef07ffc7ffc3ffe0ffc0ffe07fc03fc03fc03f800600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_48a2

    .line 452
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_48ae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001e003f007fc0e1c0e3e1ffe7ffe7ffe3ffe1ffe0ff00fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_48ba

    .line 453
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_48c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003ffc7ffc7ffe7ffe7ffe7ffe7ffe7ffc3ffc1ff007f003f001f000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 444
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "sunlance"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_48d2

    .line 456
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_48de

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

    fill-array-data v6, :array_48ea

    .line 458
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_48f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "004003fc3ffc7fc67f867ffe7ffe7ffe39fc11f801e007e007e003c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4902

    .line 459
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_490e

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

    fill-array-data v6, :array_491a

    .line 461
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4926

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007000fc0ffe3ffe7ffe3ffc3ff81ff81ff81ff81ff81ff01ff00c200000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4932

    .line 462
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_493e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00600078007c01fc01fc03fe07fe1ffc7ffe1ffc0ffc0ff80fc00f800e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_494a

    .line 463
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4956

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0b583ffe7fff3ffe1ffc17f823f021f063f07ff07fe07fc07f803f001e000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 454
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tempest"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4962

    .line 466
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_496e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000003fc07fe077c07fe07fe07fe1fbe73bc7ffc3ff81fe00fc007c003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_497a

    .line 467
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4986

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

    fill-array-data v6, :array_4992

    .line 469
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_499e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000de07fe3ffe7ff87ff83fe03fe01fe01fe01fc00fc0078004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_49aa

    .line 470
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_49b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000007e00fe00fc07fc1ffc3ffe3ffe3ffe3ffe2ffe0ff81ff00fe003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_49c2

    .line 471
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_49ce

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

    fill-array-data v6, :array_49da

    .line 473
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_49e6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000008007800fe01ffc3ffe7ffc7ff87ff83fe03fc03fc01f800f000b000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_49f2

    .line 474
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_49fe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000038003f003f003fe03ffc7ffc7ff07ff07ffc3ffc1ff00fe003e001c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4a0a

    .line 475
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a16

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000018003e01fc01fc03fc1ffc1ffe3ffe3ffe1ffe03fc07fc00f800300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4a22

    .line 476
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a2e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001a627efefffe7fff7ffe7ffc3ffc1ff81ff80bf003800180018000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 464
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tidewarden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4a3a

    .line 479
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a46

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

    fill-array-data v6, :array_4a52

    .line 481
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a5e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001f801fe01f1c0c0c38607dc07fc07ff03ffc1ffc0ffc07f800f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4a6a

    .line 482
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a76

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06407ff07ffe1ffe1e3c1c3e3f3e1ffe07fe0ffe0ffe1ffc1f880f0007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 477
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tortoise"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4a82

    .line 485
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a8e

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

    fill-array-data v6, :array_4a9a

    .line 487
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4aa6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000e3ff7ffe71fe73fe7ff63fe41fc01fe81ff80ff00ff00ff003c001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4ab2

    .line 488
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4abe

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

    fill-array-data v6, :array_4aca

    .line 490
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4ad6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000c0007c087c187cfe3ffe3ffc3ffc3ffc3ffc0ff80ff007e003c001c00080"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4ae2

    .line 491
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4aee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00800ff01ff00ffc0ffe01fe01fe03fe0ffc3f9c3f0e3f0c3f0c7f980f100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4afa

    .line 492
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b06

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0002003e0dfc3ffc7ff87ff87fe07fe03ff01ff01fc01f801f801fc007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 483
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 493
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "verdant"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4b12

    .line 495
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b1e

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

    fill-array-data v6, :array_4b2a

    .line 497
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b36

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "40024002e003d80fce7fdfffffffdffbdffb5ff81ff803c00180018001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4b42

    .line 498
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b4e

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

    fill-array-data v6, :array_4b5a

    .line 500
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b66

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "003c003e007e007e038f1e0e3e3e7ffe7ffe7ffe7f7e3e3e7e3c1e003c001000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4b72

    .line 501
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b7e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "38007c007c007e00ff80fff87ffc7ffc787e7e3e7efe7c7c7c3c003c000c0004"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4b8a

    .line 502
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4b96

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "03801ff07ffc7f867f863ffc3ffc3ffc33f841fc27f87ff84fe80fe007800300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 493
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "warlord"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4ba2

    .line 505
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4bae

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

    fill-array-data v6, :array_4bba

    .line 507
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4bc6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000604673fe7ffe7ffe3ffa3ff43ff41ffc1ff807e00ff007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4bd2

    .line 508
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4bde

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

    fill-array-data v6, :array_4bea

    .line 510
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4bf6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000003f007ff67ffe7ffe7ffe7ffc3ffc3ff83bb81d380c30046000400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c02

    .line 511
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c0e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000000e001f003f803f80ff03ff87ffc7ff83ff81fe007e007f003f801f00040"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c1a

    .line 512
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c26

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "2bc07ff07ff03ff03ff81ff80ffc07e207f60ffe3ffe3ffc1ff81ff80c780000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 503
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "wraith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v12, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c32

    .line 515
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c3e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000e600fe01fe07ff07fc07fc03ff01ffe07fe03fc01f801f000f000e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c4a

    .line 516
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c56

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

    fill-array-data v6, :array_4c62

    .line 518
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c6e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007007fc07fe07ff07ffe7ffe3ffc3ff01ff01fe00fe007c0078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c7a

    .line 519
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c86

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000020007001f803fe07fe1ffe0ffe01fc03f807f81fe07fc01f8003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4c92

    .line 520
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4c9e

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

    fill-array-data v6, :array_4caa

    .line 522
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4cb6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000004001c001a00fe00ffc0ff80fd07ff87ff07ff03fa01fc00f8006000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4cc2

    .line 523
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4cce

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000020002c007e004f805f807ff03fe03fe03ff80e7c03f801f800e000600000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4cda

    .line 524
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4ce6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000038007c00fa00fb40ffc0ffc1ffe3ffe7ffe3ffc1ff81fc0038007800400"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4cf2

    .line 525
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4cfe

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000000080c381ff81ffc1fb83fbc67fc4ffc0ff807f800f800f800f00020"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 513
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_albatros_v1"

    const-string v2, "wreck_albatros_v1_r4a57af44e8faa71c8f71baff"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_albatros_v2"

    const-string v2, "wreck_albatros_v2_r794d53a1a467b076edeccc3c"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_albatros_v3"

    const-string v2, "wreck_albatros_v3_rc5f3d761e3d25c37fce48997"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_aurora_v1"

    const-string v2, "wreck_aurora_v1_ref78aa0710c77f57a8d7ddce"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_aurora_v2"

    const-string v2, "wreck_aurora_v2_r36419f7e36fedb1a84b6b314"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastille_debris"

    const-string v2, "wreck_bastille_debris_rbb76e5de884cedfe295cc673"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastille_v1"

    const-string v2, "wreck_bastille_v1_r70f68bfcd2bb4a1a8efa8494"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastille_v2"

    const-string v2, "wreck_bastille_v2_r792b35255f924c39f60cfbd8"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastille_v3"

    const-string v2, "wreck_bastille_v3_r471bb343abc04e22b7853a9a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastion_v1"

    const-string v2, "wreck_bastion_v1_r37247fd7a63c3fc82f4813f4"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 536
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bastion_v2"

    const-string v2, "wreck_bastion_v2_rf34e539e563eea7939346a92"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bulldog_v1"

    const-string v2, "wreck_bulldog_v1_r744f7ddb3b9a4bd6e5a0ce8b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bulldog_v2"

    const-string v2, "wreck_bulldog_v2_rc23298cd248aabeec838cd37"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bulwark_v1"

    const-string v2, "wreck_bulwark_v1_r825b8f6ca9e69421876462d7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bulwark_v2"

    const-string v2, "wreck_bulwark_v2_r097e2013c366260d51d492bd"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_bulwark_v3"

    const-string v2, "wreck_bulwark_v3_r7dd4ba9afcd843fac37fb782"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_helion_debris"

    const-string v2, "wreck_cap_helion_debris_r57ee1e32937ef6e40b15f281"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_helion_v1"

    const-string v2, "wreck_cap_helion_v1_rb46cafe258494a3acbf0c8da"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_helion_v2"

    const-string v2, "wreck_cap_helion_v2_r52cfbeb4c2dc24bb4c165fc7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_helion_v3"

    const-string v2, "wreck_cap_helion_v3_r557514b0af60bf3e7f087ced"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_ironclad_debris"

    const-string v2, "wreck_cap_ironclad_debris_r821cefb77fd2cb403f1608b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_ironclad_v1"

    const-string v2, "wreck_cap_ironclad_v1_r43ea3e09c8ce77c5248fcfca"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_ironclad_v2"

    const-string v2, "wreck_cap_ironclad_v2_ra419cd9c1db10c66ba787ca0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_ironclad_v3"

    const-string v2, "wreck_cap_ironclad_v3_r400332e813ae2fc87c8d0f61"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_kretari_debris"

    const-string v2, "wreck_cap_kretari_debris_r3f6d24b212e93508bc20886c"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_kretari_v1"

    const-string v2, "wreck_cap_kretari_v1_r337e4792594e947e6a258930"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_kretari_v2"

    const-string v2, "wreck_cap_kretari_v2_re742f5ab6cc00a6524dabfd0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_kretari_v3"

    const-string v2, "wreck_cap_kretari_v3_r17fc67867e384da51b66d9bd"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_reaver_debris"

    const-string v2, "wreck_cap_reaver_debris_rf0b739b2401bd37de9114da5"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_reaver_v1"

    const-string v2, "wreck_cap_reaver_v1_racc94c69f74904f457e26ea2"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 556
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_reaver_v2"

    const-string v2, "wreck_cap_reaver_v2_r9547439cc228efef330f2b52"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_reaver_v3"

    const-string v2, "wreck_cap_reaver_v3_r955062ec0c5cab460c83a9cc"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_spartan_debris"

    const-string v2, "wreck_cap_spartan_debris_r99db4937de23832e1c7a983a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_spartan_v1"

    const-string v2, "wreck_cap_spartan_v1_rfdd45181a344da2b759ec162"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 560
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_spartan_v2"

    const-string v2, "wreck_cap_spartan_v2_r5c10f7c2afd86431473b2101"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_spartan_v3"

    const-string v2, "wreck_cap_spartan_v3_r3db02397670e8c28e6c5882b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_varn_debris"

    const-string v2, "wreck_cap_varn_debris_r8b7eef50b109434b93c873cb"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_varn_v1"

    const-string v2, "wreck_cap_varn_v1_ra2763d0350eb45387127c756"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 564
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_varn_v2"

    const-string v2, "wreck_cap_varn_v2_rb1dd140e40b7392875f33202"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_varn_v3"

    const-string v2, "wreck_cap_varn_v3_r19bb420536099fe5d874e096"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_warden_debris"

    const-string v2, "wreck_cap_warden_debris_re6010f94d4277bdbd2a14daa"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_warden_v1"

    const-string v2, "wreck_cap_warden_v1_r357e4883c866da593e36fa45"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_warden_v2"

    const-string v2, "wreck_cap_warden_v2_r3d916ca9ec2aed21979d9b83"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cap_warden_v3"

    const-string v2, "wreck_cap_warden_v3_r41dec17bb56dc17774689b08"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cardinal_v1"

    const-string v2, "wreck_cardinal_v1_r5e16c7798147309e76cd7579"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cardinal_v2"

    const-string v2, "wreck_cardinal_v2_rd2aa734af39d4b09f655b75f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cardinal_v3"

    const-string v2, "wreck_cardinal_v3_r8c19fb1156a42c04e0b064cc"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cobalt_v1"

    const-string v2, "wreck_cobalt_v1_r8dcd4faf78d3cc3814035b73"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_cobalt_v2"

    const-string v2, "wreck_cobalt_v2_r60871b5d768856a657e0a4dd"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_crimson_throne_debris"

    const-string v2, "wreck_crimson_throne_debris_r301075fa56f1b01f2c7fa859"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_crimson_throne_v1"

    const-string v2, "wreck_crimson_throne_v1_r2b8aa01c740e51c412a5e9a6"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 577
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_crimson_throne_v2"

    const-string v2, "wreck_crimson_throne_v2_rc877a21f84229cf68832f4ed"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 578
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_crimson_throne_v3"

    const-string v2, "wreck_crimson_throne_v3_r77a1fd8c37c02cc41475e18e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 579
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_foundry_v1"

    const-string v2, "wreck_foundry_v1_r9e8bcfc65b577122d4d5d698"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_foundry_v2"

    const-string v2, "wreck_foundry_v2_rb964b5f9b1a94ebbf9b42510"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 581
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_foundry_v3"

    const-string v2, "wreck_foundry_v3_rae5a3efa78dbccabfe5e83e9"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_graywall_v1"

    const-string v2, "wreck_graywall_v1_r92141c7b99da55a114c73826"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 583
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_graywall_v2"

    const-string v2, "wreck_graywall_v2_rc52a940b5cbefc60a9b262ec"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_graywall_v3"

    const-string v2, "wreck_graywall_v3_rf1fb593224cc039915f6cefd"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_hornet_v1"

    const-string v2, "wreck_hornet_v1_rd7c0bf2976f397cc0febf7f4"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_hornet_v2"

    const-string v2, "wreck_hornet_v2_r1953cc4362f2575073016fa2"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 587
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_hydra_v1"

    const-string v2, "wreck_hydra_v1_rc8de8bdb1a464790f0930541"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_hydra_v2"

    const-string v2, "wreck_hydra_v2_r4442b79d5ee3a3b0570602a6"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_hydra_v3"

    const-string v2, "wreck_hydra_v3_rf5eab2806c3eb2fd2f13eb48"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_imperator_debris"

    const-string v2, "wreck_imperator_debris_r970a096e36f3bc9afad26148"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_imperator_v1"

    const-string v2, "wreck_imperator_v1_rae5ef7a97329d5a5fef58118"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_imperator_v2"

    const-string v2, "wreck_imperator_v2_r03f1d4c94cff73c2282dfbfa"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_imperator_v3"

    const-string v2, "wreck_imperator_v3_r4b1bb387e18c315728bd1d52"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_ironside_v1"

    const-string v2, "wreck_ironside_v1_r315380362400b775be8759f5"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_ironside_v2"

    const-string v2, "wreck_ironside_v2_r66be84a5947ecc60e1f90967"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_ironside_v3"

    const-string v2, "wreck_ironside_v3_rccb2f1d47868ee686f347741"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_leviathan_debris"

    const-string v2, "wreck_leviathan_debris_r93d582b566b180fe4593776e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 598
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_leviathan_v1"

    const-string v2, "wreck_leviathan_v1_rba09b75805b6d39a04379f29"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_leviathan_v2"

    const-string v2, "wreck_leviathan_v2_r3fbb4fdd9de218c16efc049a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 600
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_leviathan_v3"

    const-string v2, "wreck_leviathan_v3_r96575fba363f94ef86a15ae6"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 601
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_mantis_v1"

    const-string v2, "wreck_mantis_v1_r25f356729627d814d29bbe3c"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 602
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_mantis_v2"

    const-string v2, "wreck_mantis_v2_r6bc2942b2db34fe1b73b4e1b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_mantis_v3"

    const-string v2, "wreck_mantis_v3_ref5cad08e54bfd2870da6ba8"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 604
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_monolith_debris"

    const-string v2, "wreck_monolith_debris_rbfe4a0a1bfc8350739a413f7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_monolith_v1"

    const-string v2, "wreck_monolith_v1_rb2c8a7789992781d39801db8"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_monolith_v2"

    const-string v2, "wreck_monolith_v2_rfa5fe947138f14ba4e49dfee"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_monolith_v3"

    const-string v2, "wreck_monolith_v3_re59f045e5c53821572220ab7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_moth_debris"

    const-string v2, "wreck_moth_debris_r201eb8ba6c4e97f3cc98a5fc"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_moth_v1"

    const-string v2, "wreck_moth_v1_r3d879a2f6e649bb1abf6054e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_moth_v2"

    const-string v2, "wreck_moth_v2_ra829504cc827ad3603466141"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_moth_v3"

    const-string v2, "wreck_moth_v3_rc130a0444626a53e928daa61"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_mule_v1"

    const-string v2, "wreck_mule_v1_rbaa1d2b91a76556e72095b25"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_mule_v2"

    const-string v2, "wreck_mule_v2_r1c7fe72f5af228b8e8d68169"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_raptor_v1"

    const-string v2, "wreck_raptor_v1_r5fa79f49aca61c9cccc16336"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 615
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_raptor_v2"

    const-string v2, "wreck_raptor_v2_re2c3529b363200f53d553721"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_raptor_v3"

    const-string v2, "wreck_raptor_v3_r64f5bceaf1f1aa16bed50067"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_raven_v1"

    const-string v2, "wreck_raven_v1_rdf73b63008cf754faad07c99"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 618
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_raven_v2"

    const-string v2, "wreck_raven_v2_radb626adeac2279b28ded86b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 619
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sanctum_v1"

    const-string v2, "wreck_sanctum_v1_rbd4ebb278b3124a202502e63"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sanctum_v2"

    const-string v2, "wreck_sanctum_v2_r10bfff2db3f3cb970909c5f7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sanctum_v3"

    const-string v2, "wreck_sanctum_v3_r8c355a8f64aff1033cca9f45"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_helion_v1"

    const-string v2, "wreck_secret_helion_v1_r35b4291c176bda723025e539"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_helion_v2"

    const-string v2, "wreck_secret_helion_v2_r76e63315c73840954eabd153"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_helion_v3"

    const-string v2, "wreck_secret_helion_v3_rfd42ff82f8445c3973cdd59d"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_ironclad_debris"

    const-string v2, "wreck_secret_ironclad_debris_r3d4e9d4e6c30d62b7b9f8abc"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_ironclad_v1"

    const-string v2, "wreck_secret_ironclad_v1_r085d4e31a671d0ecdc07fc41"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 627
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_ironclad_v2"

    const-string v2, "wreck_secret_ironclad_v2_r8551f2a8cb8e88bbabbb0ce2"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_ironclad_v3"

    const-string v2, "wreck_secret_ironclad_v3_r3f16101fa1a3a7bbc0dc5b63"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_reaver_debris"

    const-string v2, "wreck_secret_reaver_debris_r052a30e39670dd52e4df1fd8"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_reaver_v1"

    const-string v2, "wreck_secret_reaver_v1_rb6cf88a2aef21a8fa6d97768"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_reaver_v2"

    const-string v2, "wreck_secret_reaver_v2_r31d5630005894aae53ed9667"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_reaver_v3"

    const-string v2, "wreck_secret_reaver_v3_r9fcaa0a63a0d2a1ba5141fb3"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 633
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_spartan_v1"

    const-string v2, "wreck_secret_spartan_v1_r3774738cc9f1da5c0aa3fe84"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_spartan_v2"

    const-string v2, "wreck_secret_spartan_v2_r2df431afc05aeb1613d4947e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_spartan_v3"

    const-string v2, "wreck_secret_spartan_v3_r70dde93562120d77e24d0014"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_varn_v1"

    const-string v2, "wreck_secret_varn_v1_r6704cb1e860ca8c385295635"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_varn_v2"

    const-string v2, "wreck_secret_varn_v2_rea95abc0dc66f1ade47c9bcb"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_varn_v3"

    const-string v2, "wreck_secret_varn_v3_r610e1c3239159020cfa44c77"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_warden_v1"

    const-string v2, "wreck_secret_warden_v1_r16cd6c846c02491492b5d90a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_warden_v2"

    const-string v2, "wreck_secret_warden_v2_r2359d98d497acd5be4e8d63b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_secret_warden_v3"

    const-string v2, "wreck_secret_warden_v3_r3b14b10d7ae74703ee5f5a9e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 642
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_seraph_v1"

    const-string v2, "wreck_seraph_v1_r7ad1d616c6b0cc22c49c5e3e"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_seraph_v2"

    const-string v2, "wreck_seraph_v2_r5e8849164ce91507c9bf1214"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sovereign_v1"

    const-string v2, "wreck_sovereign_v1_r50c765d07db5cc7a7a3398a9"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sovereign_v2"

    const-string v2, "wreck_sovereign_v2_r3e606a0608fa3a4d3130303f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sovereign_v3"

    const-string v2, "wreck_sovereign_v3_r0d55e7388e67d80f8ec31473"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sunlance_v1"

    const-string v2, "wreck_sunlance_v1_r4692bd5f49b2ce8c48a20d7f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sunlance_v2"

    const-string v2, "wreck_sunlance_v2_rffb5620443df31541b016a37"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_sunlance_v3"

    const-string v2, "wreck_sunlance_v3_r5364623d8b3ce4b9d9eaf62a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 650
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tempest_debris"

    const-string v2, "wreck_tempest_debris_r5f67ea739e2ca48d10b9835a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tempest_v1"

    const-string v2, "wreck_tempest_v1_rcf36cb4263631192c2209809"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 652
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tempest_v2"

    const-string v2, "wreck_tempest_v2_rda9b12fa7e25529a41b2a0d5"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tempest_v3"

    const-string v2, "wreck_tempest_v3_r885b11b654a48a1a9ec3c848"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tidewarden_v1"

    const-string v2, "wreck_tidewarden_v1_r0ff2f8c1aef9d9f55482cda7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tidewarden_v2"

    const-string v2, "wreck_tidewarden_v2_r785f5928d87ec8f61891605f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 656
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tortoise_v1"

    const-string v2, "wreck_tortoise_v1_rb2f802db998dbd64bb32f58b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tortoise_v2"

    const-string v2, "wreck_tortoise_v2_rd4f4dee267c1cd95258691a8"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 658
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_tortoise_v3"

    const-string v2, "wreck_tortoise_v3_r922eb03d9a9ab748a550d916"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_verdant_v1"

    const-string v2, "wreck_verdant_v1_rfede41ab8fc059afc7f76664"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_verdant_v2"

    const-string v2, "wreck_verdant_v2_r9b347ac18b6e1e17799ff307"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_verdant_v3"

    const-string v2, "wreck_verdant_v3_r19aa14294c705d253e301771"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_warlord_v1"

    const-string v2, "wreck_warlord_v1_rb0900d7f7f679ffddf070152"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 663
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_warlord_v2"

    const-string v2, "wreck_warlord_v2_r99ec315cfb96c5c226c2a39a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 664
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_warlord_v3"

    const-string v2, "wreck_warlord_v3_r0174b2be97f66a6bd3883d8a"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_wraith_debris"

    const-string v2, "wreck_wraith_debris_r1a619eb6d3d2c9ffb83d5262"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_wraith_v1"

    const-string v2, "wreck_wraith_v1_r54872614179fa184d491f0cf"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 667
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_wraith_v2"

    const-string v2, "wreck_wraith_v2_r5ef34ac689f97e717811b9b7"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->ATLASES:Ljava/util/HashMap;

    const-string v1, "wreck_wraith_v3"

    const-string v2, "wreck_wraith_v3_rd012c963db00c61019a211fa"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    return-void

    .line 41
    nop

    :array_2f9a
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3d1c0443    # 0.03809f
        0x3f2f3ffb
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 43
    :array_2fa6
    .array-data 4
        0x0
        0x0
        0x3ebf7f8d
        0x3f6d4025
    .end array-data

    :array_2fb2
    .array-data 4
        0x3eab7fe1
        0x3dd2007e    # 0.10254f
        0x3f29800a
        0x3f337fe1
    .end array-data

    .line 45
    :array_2fbe
    .array-data 4
        0x0
        0x0
        0x3ea78034
        0x3f193fd1
    .end array-data

    :array_2fca
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f200000    # 0.625f
        0x3f263fbc    # 0.64941f
        0x3f693fd1
    .end array-data

    .line 46
    :array_2fd6
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x0
        0x3f24801f
        0x3e927fa2
    .end array-data

    :array_2fe2
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d280496    # 0.04102f
        0x3f287fcc    # 0.6582f
        0x3f11c044    # 0.56934f
    .end array-data

    .line 48
    :array_2fee
    .array-data 4
        0x0
        0x0
        0x3eacffeb    # 0.33789f
        0x3f073ffb
    .end array-data

    :array_2ffa
    .array-data 4
        0x3f05bff0
        0x3ee6ffc1    # 0.45117f
        0x3f36ffc1    # 0.71484f
        0x3f39003f    # 0.72266f
    .end array-data

    .line 49
    :array_3006
    .array-data 4
        0x3f31003f    # 0.69141f
        0x0
        0x3f624010
        0x3e8aff6d    # 0.27148f
    .end array-data

    :array_3012
    .array-data 4
        0x3e99003f    # 0.29883f
        0x3f167ff6
        0x3f26002a    # 0.64844f
        0x3f72bfdb
    .end array-data

    .line 50
    :array_301e
    .array-data 4
        0x3eadff82    # 0.33984f
        0x0
        0x3f307fcc
        0x3eb87fcc
    .end array-data

    .line 51
    :array_302a
    .array-data 4
        0x3e1e00d2    # 0.1543f
        0x3d1800a8    # 0.03711f
        0x3f587fcc    # 0.8457f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 53
    :array_3036
    .array-data 4
        0x0
        0x0
        0x3f31003f    # 0.69141f
        0x3f6a8049
    .end array-data

    :array_3042
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x3cdff823    # 0.02734f
        0x3f19800a
        0x3ea00000    # 0.3125f
    .end array-data

    .line 55
    :array_304e
    .array-data 4
        0x3f3cffeb    # 0.73828f
        0x0
        0x3f71003f    # 0.94141f
        0x3e92007e    # 0.28516f
    .end array-data

    :array_305a
    .array-data 4
        0x3e07ff58    # 0.13281f
        0x3ea9003f    # 0.33008f
        0x3f5e002a    # 0.86719f
        0x3f780000    # 0.96875f
    .end array-data

    .line 56
    :array_3066
    .array-data 4
        0x0
        0x0
        0x3f3c0054    # 0.73438f
        0x3f237fe1
    .end array-data

    .line 57
    :array_3072
    .array-data 4
        0x3e5bff04    # 0.21484f
        0x3d40053e    # 0.04688f
        0x3f3f3ffb
        0x3f754025
    .end array-data

    .line 59
    :array_307e
    .array-data 4
        0x0
        0x0
        0x3f08403a
        0x3f693fd1
    .end array-data

    :array_308a
    .array-data 4
        0x3f13404f    # 0.5752f
        0x3f057fb7
        0x3f4ec02f
        0x3f67bfc6
    .end array-data

    .line 60
    :array_3096
    .array-data 4
        0x3f08c005
        0x0
        0x3f443fe6    # 0.7666f
        0x3ec4801f
    .end array-data

    :array_30a2
    .array-data 4
        0x3ee57fb7
        0x3c7feb07    # 0.01562f
        0x3f2abfdb
        0x3efe7ff6
    .end array-data

    .line 62
    :array_30ae
    .array-data 4
        0x3ede7ff6
        0x0
        0x3f273ffb
        0x3ef6809d    # 0.48145f
    .end array-data

    :array_30ba
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3eae7ff6
        0x3ee87fcc    # 0.4541f
        0x3f50c005
    .end array-data

    .line 63
    :array_30c6
    .array-data 4
        0x3f27bfc6
        0x0
        0x3f693fd1
        0x3ef30015    # 0.47461f
    .end array-data

    :array_30d2
    .array-data 4
        0x3eb30015    # 0.34961f
        0x3ed6002a    # 0.41797f
        0x3f48403a
        0x3f7c0054    # 0.98438f
    .end array-data

    .line 64
    :array_30de
    .array-data 4
        0x0
        0x0
        0x3edd805e
        0x3f11003f    # 0.56641f
    .end array-data

    :array_30ea
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3c2ff6d3    # 0.01074f
        0x3f180000    # 0.59375f
        0x3f0b0015    # 0.54297f
    .end array-data

    .line 66
    :array_30f6
    .array-data 4
        0x0
        0x0
        0x3e7800a8    # 0.24219f
        0x3f08403a
    .end array-data

    :array_3102
    .array-data 4
        0x3f0c3fe6
        0x3e838088    # 0.25684f
        0x3f51800a
        0x3f23ffac    # 0.64062f
    .end array-data

    .line 67
    :array_310e
    .array-data 4
        0x3f16002a    # 0.58594f
        0x0
        0x3f5b404f
        0x3ec4801f
    .end array-data

    :array_311a
    .array-data 4
        0x3e2f0069    # 0.1709f
        0x3ebcffeb    # 0.36914f
        0x3f02bfdb
        0x3f654025
    .end array-data

    .line 68
    :array_3126
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x0
        0x3f157fb7
        0x3f06c02f
    .end array-data

    :array_3132
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3f27bfc6
        0x3f4c0054    # 0.79688f
        0x3f7d4025
    .end array-data

    .line 69
    :array_313e
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3f073ffb
        0x3f307fcc
        0x3f5cbfb1    # 0.8623f
    .end array-data

    .line 70
    :array_314a
    .array-data 4
        0x3e5cffeb    # 0.21582f
        0x3e19ffd6    # 0.15039f
        0x3f48c005
        0x3f59003f    # 0.84766f
    .end array-data

    .line 72
    :array_3156
    .array-data 4
        0x0
        0x0
        0x3f11800a
        0x3f328049
    .end array-data

    :array_3162
    .array-data 4
        0x3e66002a    # 0.22461f
        0x3df00150    # 0.11719f
        0x3f47bfc6
        0x3f19003f    # 0.59766f
    .end array-data

    .line 74
    :array_316e
    .array-data 4
        0x0
        0x0
        0x3f0e3fbc    # 0.55566f
        0x3ef6002a    # 0.48047f
    .end array-data

    :array_317a
    .array-data 4
        0x3e56ffc1    # 0.20996f
        0x3f130015    # 0.57422f
        0x3f4a4010
        0x3f64ffeb    # 0.89453f
    .end array-data

    .line 75
    :array_3186
    .array-data 4
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f14801f
        0x3f4d7fb7
    .end array-data

    .line 76
    :array_3192
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3e12007e    # 0.14258f
        0x3f2ec02f
        0x3f5c0054    # 0.85938f
    .end array-data

    .line 78
    :array_319e
    .array-data 4
        0x0
        0x0
        0x3ebb7fe1
        0x3f378034    # 0.7168f
    .end array-data

    :array_31aa
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x3e150093    # 0.14551f
        0x3f263fbc    # 0.64941f
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 80
    :array_31b6
    .array-data 4
        0x3ec30015    # 0.38086f
        0x0
        0x3f2b0015    # 0.66797f
        0x3e827fa2
    .end array-data

    :array_31c2
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ec0ff97    # 0.37695f
        0x3f307fcc
        0x3f628049
    .end array-data

    .line 81
    :array_31ce
    .array-data 4
        0x0
        0x0
        0x3ec2007e    # 0.37891f
        0x3f01ffd6    # 0.50781f
    .end array-data

    .line 82
    :array_31da
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d40053e    # 0.04688f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 84
    :array_31e6
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f68403a
    .end array-data

    :array_31f2
    .array-data 4
        0x3ea4801f
        0x3d0c0054    # 0.03418f
        0x3f2bc01a    # 0.6709f
        0x3f207fcc
    .end array-data

    .line 86
    :array_31fe
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3f17bfc6
    .end array-data

    :array_320a
    .array-data 4
        0x3e9e7ff6
        0x3f124010
        0x3f300000    # 0.6875f
        0x3f77bfc6
    .end array-data

    .line 87
    :array_3216
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f3abfdb
        0x3ecaff6d    # 0.39648f
    .end array-data

    :array_3222
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3d2bfdb5    # 0.04199f
        0x3f2c801f
        0x3edf0069    # 0.43555f
    .end array-data

    .line 89
    :array_322e
    .array-data 4
        0x0
        0x0
        0x3eb30015    # 0.34961f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_323a
    .array-data 4
        0x3ea27fa2
        0x3ee00000    # 0.4375f
        0x3f2e002a    # 0.67969f
        0x3f3c3fe6
    .end array-data

    .line 90
    :array_3246
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x0
        0x3f36c02f
        0x3e987fcc
    .end array-data

    :array_3252
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f40c005
        0x3f2ec02f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 91
    :array_325e
    .array-data 4
        0x3eb3ffac    # 0.35156f
        0x3e997f63    # 0.2998f
        0x3f373ffb
        0x3f030015    # 0.51172f
    .end array-data

    .line 92
    :array_326a
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3c40053e    # 0.01172f
        0x3f71c044    # 0.94434f
        0x3f7b0015    # 0.98047f
    .end array-data

    .line 94
    :array_3276
    .array-data 4
        0x0
        0x0
        0x3f680000    # 0.90625f
        0x3ef800a8    # 0.48438f
    .end array-data

    :array_3282
    .array-data 4
        0x3f307fcc
        0x3f278034    # 0.6543f
        0x3f700000    # 0.9375f
        0x3f69003f    # 0.91016f
    .end array-data

    .line 95
    :array_328e
    .array-data 4
        0x0
        0x3ef87fcc
        0x3e7e00d2    # 0.24805f
        0x3f1cffeb    # 0.61328f
    .end array-data

    :array_329a
    .array-data 4
        0x3eaa8049
        0x3be02214    # 0.00684f
        0x3f27bfc6
        0x3f06c02f
    .end array-data

    .line 97
    :array_32a6
    .array-data 4
        0x0
        0x0
        0x3ea50093    # 0.32227f
        0x3f04ffeb    # 0.51953f
    .end array-data

    :array_32b2
    .array-data 4
        0x3d13fd0d    # 0.03613f
        0x3eb9003f    # 0.36133f
        0x3ebaff6d    # 0.36523f
        0x3f32bfdb
    .end array-data

    .line 98
    :array_32be
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3eef7f8d
        0x3f273ffb
        0x3f4e002a    # 0.80469f
    .end array-data

    :array_32ca
    .array-data 4
        0x3f1fbfc6
        0x3ebb7fe1
        0x3f76ffc1    # 0.96484f
        0x3f31c044    # 0.69434f
    .end array-data

    .line 99
    :array_32d6
    .array-data 4
        0x3f27bfc6
        0x3eef7f8d
        0x3f7effc1    # 0.99609f
        0x3f4bc01a    # 0.7959f
    .end array-data

    :array_32e2
    .array-data 4
        0x3e5eff19    # 0.21777f
        0x3f03ffac    # 0.51562f
        0x3f39ffd6    # 0.72656f
        0x3f7b404f
    .end array-data

    .line 100
    :array_32ee
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x0
        0x3f554025
        0x3eee7ff6
    .end array-data

    :array_32fa
    .array-data 4
        0x3eaf7f8d
        0x3bc0053e    # 0.00586f
        0x3f293fd1
        0x3ee0ff97    # 0.43945f
    .end array-data

    .line 102
    :array_3306
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_3312
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3eb30015    # 0.34961f
        0x3eb87fcc
        0x3f0e3fbc    # 0.55566f
    .end array-data

    .line 103
    :array_331e
    .array-data 4
        0x0
        0x3f24ffeb    # 0.64453f
        0x3eaa8049
        0x3f59c044    # 0.85059f
    .end array-data

    :array_332a
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3ebc0054    # 0.36719f
        0x3f7a4010
        0x3f3cbfb1    # 0.7373f
    .end array-data

    .line 104
    :array_3336
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f6fbfc6
        0x3ebd805e
    .end array-data

    :array_3342
    .array-data 4
        0x3d1ffd61    # 0.03906f
        0x3f073ffb
        0x3eb2007e    # 0.34766f
        0x3f3c0054    # 0.73438f
    .end array-data

    .line 105
    :array_334e
    .array-data 4
        0x3eab7fe1
        0x3f24ffeb    # 0.64453f
        0x3f24bfb1
        0x3f59c044    # 0.85059f
    .end array-data

    :array_335a
    .array-data 4
        0x3e5b00bd    # 0.21387f
        0x3f36c02f
        0x3f424010
        0x3f7c0054    # 0.98438f
    .end array-data

    .line 106
    :array_3366
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3ebe7ff6
        0x3f5d7fb7
        0x3f24801f
    .end array-data

    .line 107
    :array_3372
    .array-data 4
        0x3f378034    # 0.7168f
        0x3df60179    # 0.12012f
        0x3f70403a
        0x3ec4801f
    .end array-data

    .line 109
    :array_337e
    .array-data 4
        0x0
        0x3efb3fa7    # 0.49072f
        0x3e630015    # 0.22168f
        0x3f1f6018
    .end array-data

    :array_338a
    .array-data 4
        0x3d8e0221    # 0.06934f
        0x3c2ff6d3    # 0.01074f
        0x3f6e3fbc    # 0.93066f
        0x3f7d7fb7
    .end array-data

    .line 110
    :array_3396
    .array-data 4
        0x0
        0x0
        0x3f5c801f
        0x3efac083    # 0.48975f
    .end array-data

    :array_33a2
    .array-data 4
        0x3e908073
        0x3c1003ef    # 0.00879f
        0x3f6cffeb    # 0.92578f
        0x3f0e7ff6
    .end array-data

    .line 112
    :array_33ae
    .array-data 4
        0x3ea50093    # 0.32227f
        0x0
        0x3f773ffb
        0x3e8c408e
    .end array-data

    :array_33ba
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3dc00000    # 0.09375f
        0x3eb78034    # 0.3584f
        0x3f30403a
    .end array-data

    .line 113
    :array_33c6
    .array-data 4
        0x0
        0x0
        0x3ea3ffac    # 0.32031f
        0x3e983f92    # 0.29736f
    .end array-data

    :array_33d2
    .array-data 4
        0x3f073ffb
        0x3ec57fb7
        0x3f767ff6
        0x3f6c0054    # 0.92188f
    .end array-data

    .line 114
    :array_33de
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3e8cbfb1    # 0.2749f
        0x3f41c044    # 0.75684f
        0x3f0b0015    # 0.54297f
    .end array-data

    :array_33ea
    .array-data 4
        0x3d2400fc    # 0.04004f
        0x3f26ffc1    # 0.65234f
        0x3f29800a
        0x3f7c3fe6
    .end array-data

    .line 115
    :array_33f6
    .array-data 4
        0x0
        0x3f0b404f
        0x3f1f3ffb
        0x3f35e00d    # 0.71045f
    .end array-data

    :array_3402
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3bc0053e    # 0.00586f
        0x3f213fd1
        0x3ecf0069    # 0.4043f
    .end array-data

    .line 117
    :array_340e
    .array-data 4
        0x0
        0x3edb3fa7    # 0.42822f
        0x3f0fbfc6
        0x3f209fe8
    .end array-data

    :array_341a
    .array-data 4
        0x3f18403a
        0x3dd5feda    # 0.10449f
        0x3f70c005
        0x3f0c0054    # 0.54688f
    .end array-data

    .line 118
    :array_3426
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x0
        0x3f26ffc1    # 0.65234f
        0x3e627fa2    # 0.22119f
    .end array-data

    :array_3432
    .array-data 4
        0x3eac7f78    # 0.33691f
        0x3eb800a8    # 0.35938f
        0x3f343fe6    # 0.7041f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 119
    :array_343e
    .array-data 4
        0x3f10403a
        0x3edb3fa7    # 0.42822f
        0x3f6e3fbc    # 0.93066f
        0x3f1d2008    # 0.61377f
    .end array-data

    :array_344a
    .array-data 4
        0x3d1c0443    # 0.03809f
        0x3ebe7ff6
        0x3eaf7f8d
        0x3f754025
    .end array-data

    .line 120
    :array_3456
    .array-data 4
        0x0
        0x0
        0x3e9c0054    # 0.30469f
        0x3e96002a    # 0.29297f
    .end array-data

    :array_3462
    .array-data 4
        0x3e8f7f8d
        0x3f137fe1
        0x3f757fb7
        0x3f7c801f
    .end array-data

    .line 121
    :array_346e
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x3e638088    # 0.22217f
        0x3f7c3fe6
        0x3edac083    # 0.42725f
    .end array-data

    .line 122
    :array_347a
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3cdff823    # 0.02734f
        0x3f407fcc
        0x3f7a4010
    .end array-data

    .line 124
    :array_3486
    .array-data 4
        0x0
        0x0
        0x3f01800a
        0x3f73404f    # 0.9502f
    .end array-data

    :array_3492
    .array-data 4
        0x3e18feef    # 0.14941f
        0x3f1e3fbc    # 0.61816f
        0x3ea3ffac    # 0.32031f
        0x3f6fbfc6
    .end array-data

    .line 125
    :array_349e
    .array-data 4
        0x3f01ffd6    # 0.50781f
        0x0
        0x3f2dbff0
        0x3ea30015    # 0.31836f
    .end array-data

    :array_34aa
    .array-data 4
        0x3e99003f    # 0.29883f
        0x3be02214    # 0.00684f
        0x3f32bfdb
        0x3ee57fb7
    .end array-data

    .line 127
    :array_34b6
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e6f0069    # 0.2334f
        0x3f30403a
        0x3ee87fcc    # 0.4541f
    .end array-data

    :array_34c2
    .array-data 4
        0x3e33ffac    # 0.17578f
        0x3e9f0069    # 0.31055f
        0x3eecffeb    # 0.46289f
        0x3f478034    # 0.7793f
    .end array-data

    .line 128
    :array_34ce
    .array-data 4
        0x0
        0x0
        0x3e930015    # 0.28711f
        0x3e700150    # 0.23438f
    .end array-data

    :array_34da
    .array-data 4
        0x3efaff6d    # 0.49023f
        0x3eab7fe1
        0x3f537fe1
        0x3f4cbfb1    # 0.7998f
    .end array-data

    .line 129
    :array_34e6
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x0
        0x3f200000    # 0.625f
        0x3e6dff82    # 0.23242f
    .end array-data

    :array_34f2
    .array-data 4
        0x3e78feef    # 0.24316f
        0x3f2f3ffb
        0x3f40403a
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 130
    :array_34fe
    .array-data 4
        0x0
        0x3ee9003f    # 0.45508f
        0x3f01ffd6    # 0.50781f
        0x3f1b5fc4
    .end array-data

    :array_350a
    .array-data 4
        0x3ec4801f
        0x3c5ff823    # 0.01367f
        0x3f1c801f
        0x3eb9ffd6    # 0.36328f
    .end array-data

    .line 132
    :array_3516
    .array-data 4
        0x3f44ffeb    # 0.76953f
        0x0
        0x3f7f3ffb
        0x3eb30015    # 0.34961f
    .end array-data

    :array_3522
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3e600000    # 0.21875f
        0x3ee9003f    # 0.45508f
        0x3f1effc1    # 0.62109f
    .end array-data

    .line 133
    :array_352e
    .array-data 4
        0x3eadff82    # 0.33984f
        0x0
        0x3f1cffeb    # 0.61328f
        0x3ecdff82    # 0.40234f
    .end array-data

    :array_353a
    .array-data 4
        0x3ef08073
        0x3e5e00d2    # 0.2168f
        0x3f4ec02f
        0x3f21800a
    .end array-data

    .line 134
    :array_3546
    .array-data 4
        0x0
        0x0
        0x3eacffeb    # 0.33789f
        0x3ed3ffac    # 0.41406f
    .end array-data

    :array_3552
    .array-data 4
        0x3e3bff04    # 0.18359f
        0x3f1d7fb7
        0x3ec9003f    # 0.39258f
        0x3f73404f    # 0.9502f
    .end array-data

    .line 135
    :array_355e
    .array-data 4
        0x3f44ffeb    # 0.76953f
        0x3eb3ffac    # 0.35156f
        0x3f7a8049
        0x3f2fbfc6
    .end array-data

    :array_356a
    .array-data 4
        0x3ebcffeb    # 0.36914f
        0x3f14ffeb    # 0.58203f
        0x3f4c0054    # 0.79688f
        0x3f7b7fe1
    .end array-data

    .line 136
    :array_3576
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3ecf0069    # 0.4043f
        0x3f44801f
        0x3f4e002a    # 0.80469f
    .end array-data

    .line 137
    :array_3582
    .array-data 4
        0x3e69003f    # 0.22754f
        0x3c5ff823    # 0.01367f
        0x3ec1800a
        0x3eac0054    # 0.33594f
    .end array-data

    .line 139
    :array_358e
    .array-data 4
        0x3f15bff0
        0x0
        0x3f3c3fe6
        0x3ea50093    # 0.32227f
    .end array-data

    :array_359a
    .array-data 4
        0x3e550093    # 0.20801f
        0x3cf0068e    # 0.0293f
        0x3f4a8049
        0x3f7c3fe6
    .end array-data

    .line 140
    :array_35a6
    .array-data 4
        0x0
        0x0
        0x3f154025
        0x3f74bfb1
    .end array-data

    :array_35b2
    .array-data 4
        0x3e997f63    # 0.2998f
        0x3be02214    # 0.00684f
        0x3f378034    # 0.7168f
        0x3ed00000    # 0.40625f
    .end array-data

    .line 142
    :array_35be
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3e58811b    # 0.21143f
        0x3f29c044    # 0.66309f
        0x3ed27fa2
    .end array-data

    :array_35ca
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3eac7f78    # 0.33691f
        0x3ed9ffd6    # 0.42578f
        0x3f51800a
    .end array-data

    .line 143
    :array_35d6
    .array-data 4
        0x0
        0x0
        0x3e79ffd6    # 0.24414f
        0x3e767f4e    # 0.24072f
    .end array-data

    :array_35e2
    .array-data 4
        0x3ed97f63    # 0.4248f
        0x3ec57fb7
        0x3f4dbff0
        0x3f4e7ff6
    .end array-data

    .line 144
    :array_35ee
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x0
        0x3f200000    # 0.625f
        0x3e578034    # 0.21045f
    .end array-data

    :array_35fa
    .array-data 4
        0x3e808073
        0x3f3f8034
        0x3f3b0015    # 0.73047f
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 145
    :array_3606
    .array-data 4
        0x0
        0x3ed30015    # 0.41211f
        0x3ef57fb7
        0x3f08403a
    .end array-data

    :array_3612
    .array-data 4
        0x3ea38088    # 0.31934f
        0x3bc0053e    # 0.00586f
        0x3f29800a
        0x3ea2007e    # 0.31641f
    .end array-data

    .line 147
    :array_361e
    .array-data 4
        0x3f093fd1
        0x3ee7ff58    # 0.45312f
        0x3f61003f    # 0.87891f
        0x3f437fe1
    .end array-data

    :array_362a
    .array-data 4
        0x3f16ffc1    # 0.58984f
        0x3e4aff6d    # 0.19824f
        0x3f5e3fbc    # 0.86816f
        0x3f51003f    # 0.81641f
    .end array-data

    .line 148
    :array_3636
    .array-data 4
        0x0
        0x0
        0x3e8e7ff6
        0x3f1e3fbc    # 0.61816f
    .end array-data

    :array_3642
    .array-data 4
        0x3e04ff43    # 0.12988f
        0x3e52007e    # 0.20508f
        0x3ec4801f
        0x3f513fd1
    .end array-data

    .line 149
    :array_364e
    .array-data 4
        0x3e8f7f8d
        0x0
        0x3f08c005
        0x3f1cbfb1    # 0.6123f
    .end array-data

    :array_365a
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3ea27fa2
        0x3f22bfdb
        0x3f44bfb1
    .end array-data

    .line 150
    :array_3666
    .array-data 4
        0x3f093fd1
        0x0
        0x3f4f8034
        0x3ee6ffc1    # 0.45117f
    .end array-data

    :array_3672
    .array-data 4
        0x3e6a0126    # 0.22852f
        0x3f3b0015    # 0.73047f
        0x3f3effc1    # 0.74609f
        0x3f7d4025
    .end array-data

    .line 151
    :array_367e
    .array-data 4
        0x0
        0x3f1ec02f
        0x3f04801f
        0x3f61003f    # 0.87891f
    .end array-data

    .line 152
    :array_368a
    .array-data 4
        0x3e400000    # 0.1875f
        0x3c20125a    # 0.00977f
        0x3f254025
        0x3f7c801f
    .end array-data

    .line 154
    :array_3696
    .array-data 4
        0x0
        0x0
        0x3eea8049
        0x3f79ffd6    # 0.97656f
    .end array-data

    :array_36a2
    .array-data 4
        0x3ef87fcc
        0x3f11003f    # 0.56641f
        0x3f463fbc    # 0.77441f
        0x3f7cbfb1    # 0.9873f
    .end array-data

    .line 155
    :array_36ae
    .array-data 4
        0x3eeb7fe1
        0x0
        0x3f3fbfc6
        0x3ed78034    # 0.4209f
    .end array-data

    :array_36ba
    .array-data 4
        0x3eb9ffd6    # 0.36328f
        0x3c2ff6d3    # 0.01074f
        0x3f228049
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 157
    :array_36c6
    .array-data 4
        0x3f043fe6    # 0.5166f
        0x0
        0x3f49c044    # 0.78809f
        0x3ec78034
    .end array-data

    :array_36d2
    .array-data 4
        0x3e5bff04    # 0.21484f
        0x3e950093    # 0.29102f
        0x3ee9ffd6    # 0.45703f
        0x3f3e002a    # 0.74219f
    .end array-data

    .line 158
    :array_36de
    .array-data 4
        0x0
        0x0
        0x3e7800a8    # 0.24219f
        0x3ee6ffc1    # 0.45117f
    .end array-data

    :array_36ea
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x3eb50093    # 0.35352f
        0x3f413fd1
        0x3f42bfdb
    .end array-data

    .line 159
    :array_36f6
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x0
        0x3f03c01a
        0x3ed08073
    .end array-data

    :array_3702
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3f26002a    # 0.64844f
        0x3f3e7ff6
        0x3f7bc01a    # 0.9834f
    .end array-data

    .line 160
    :array_370e
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3ed1800a
        0x3f41ffd6    # 0.75781f
        0x3f3e7ff6
    .end array-data

    :array_371a
    .array-data 4
        0x3ec27fa2
        0x3c1003ef    # 0.00879f
        0x3f19ffd6    # 0.60156f
        0x3eddff82    # 0.43359f
    .end array-data

    .line 162
    :array_3726
    .array-data 4
        0x0
        0x0
        0x3e630015    # 0.22168f
        0x3ed97f63    # 0.4248f
    .end array-data

    :array_3732
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3e99003f    # 0.29883f
        0x3ee9ffd6    # 0.45703f
        0x3f33c01a
    .end array-data

    .line 163
    :array_373e
    .array-data 4
        0x3f1abfdb
        0x0
        0x3f53ffac    # 0.82812f
        0x3ece7ff6
    .end array-data

    :array_374a
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x3eac7f78    # 0.33691f
        0x3f3b0015    # 0.73047f
        0x3f293fd1
    .end array-data

    .line 164
    :array_3756
    .array-data 4
        0x3f1abfdb
        0x3ecf7f8d
        0x3f593fd1
        0x3f3abfdb
    .end array-data

    :array_3762
    .array-data 4
        0x3ec2007e    # 0.37891f
        0x3f11ffd6    # 0.57031f
        0x3f41ffd6    # 0.75781f
        0x3f7c801f
    .end array-data

    .line 165
    :array_376e
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x0
        0x3f1a4010
        0x3ed50093    # 0.41602f
    .end array-data

    :array_377a
    .array-data 4
        0x3e4dff82    # 0.20117f
        0x3f367ff6
        0x3eb6ffc1    # 0.35742f
        0x3f773ffb
    .end array-data

    .line 166
    :array_3786
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x3ed6002a    # 0.41797f
        0x3ec27fa2
        0x3f2bc01a    # 0.6709f
    .end array-data

    .line 167
    :array_3792
    .array-data 4
        0x3e2aff6d    # 0.16699f
        0x3bc0053e    # 0.00586f
        0x3f49c044    # 0.78809f
        0x3f7e002a    # 0.99219f
    .end array-data

    .line 169
    :array_379e
    .array-data 4
        0x0
        0x0
        0x3f1effc1    # 0.62109f
        0x3f7c801f
    .end array-data

    :array_37aa
    .array-data 4
        0x3f19800a
        0x3f2effc1    # 0.68359f
        0x3f58c005
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 170
    :array_37b6
    .array-data 4
        0x3f1f8034
        0x0
        0x3f5ec02f
        0x3e76ffc1    # 0.24121f
    .end array-data

    :array_37c2
    .array-data 4
        0x3e2c0054    # 0.16797f
        0x3c20125a    # 0.00977f
        0x3f24bfb1
        0x3f173ffb
    .end array-data

    .line 172
    :array_37ce
    .array-data 4
        0x0
        0x0
        0x3ef38088    # 0.47559f
        0x3f14bfb1
    .end array-data

    :array_37da
    .array-data 4
        0x3f037fe1
        0x3eb800a8    # 0.35938f
        0x3f593fd1
        0x3f4b0015    # 0.79297f
    .end array-data

    .line 173
    :array_37e6
    .array-data 4
        0x3ef4801f
        0x0
        0x3f500000    # 0.8125f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_37f2
    .array-data 4
        0x3e21ff2e    # 0.1582f
        0x3f087fcc    # 0.5332f
        0x3ed50093    # 0.41602f
        0x3f4e3fbc    # 0.80566f
    .end array-data

    .line 174
    :array_37fe
    .array-data 4
        0x3ef4801f
        0x3edf0069    # 0.43555f
        0x3f3c3fe6
        0x3f354025
    .end array-data

    :array_380a
    .array-data 4
        0x3e6d013b    # 0.23145f
        0x3f400000    # 0.75f
        0x3f41800a
        0x3f7d7fb7
    .end array-data

    .line 175
    :array_3816
    .array-data 4
        0x0
        0x3f35bff0
        0x3f063fbc    # 0.52441f
        0x3f73404f    # 0.9502f
    .end array-data

    :array_3822
    .array-data 4
        0x3e9c0054    # 0.30469f
        0x3bffeb07    # 0.00781f
        0x3f2b7fe1
        0x3ec3ffac    # 0.38281f
    .end array-data

    .line 177
    :array_382e
    .array-data 4
        0x3ef6809d    # 0.48145f
        0x3e5eff19    # 0.21777f
        0x3f58c005
        0x3ecf7f8d
    .end array-data

    :array_383a
    .array-data 4
        0x3ece7ff6
        0x3e9dff82    # 0.30859f
        0x3f17bfc6
        0x3f4b404f
    .end array-data

    .line 178
    :array_3846
    .array-data 4
        0x0
        0x0
        0x3e41ff2e    # 0.18945f
        0x3e78811b    # 0.24268f
    .end array-data

    :array_3852
    .array-data 4
        0x3de1ff2e    # 0.11035f
        0x3ea78034
        0x3ebb7fe1
        0x3f42bfdb
    .end array-data

    .line 179
    :array_385e
    .array-data 4
        0x3ef6809d    # 0.48145f
        0x0
        0x3f3cbfb1    # 0.7373f
        0x3e5e00d2    # 0.2168f
    .end array-data

    :array_386a
    .array-data 4
        0x3f1bc01a    # 0.6084f
        0x3eae7ff6
        0x3f657fb7
        0x3f480000    # 0.78125f
    .end array-data

    .line 180
    :array_3876
    .array-data 4
        0x3e4400fc    # 0.19141f
        0x0
        0x3ef57fb7
        0x3e617ebb    # 0.22021f
    .end array-data

    :array_3882
    .array-data 4
        0x3e29003f    # 0.16504f
        0x3f44801f
        0x3f4fbfc6
        0x3f7dbff0
    .end array-data

    .line 181
    :array_388e
    .array-data 4
        0x0
        0x3ed00000    # 0.40625f
        0x3f257fb7
        0x3f04a03c
    .end array-data

    .line 182
    :array_389a
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3be02214    # 0.00684f
        0x3f26002a    # 0.64844f
        0x3f7e3fbc    # 0.99316f
    .end array-data

    .line 184
    :array_38a6
    .array-data 4
        0x0
        0x0
        0x3ec30015    # 0.38086f
        0x3f7c801f
    .end array-data

    :array_38b2
    .array-data 4
        0x3f04bfb1
        0x3f263fbc    # 0.64941f
        0x3f3f8034
        0x3f79ffd6    # 0.97656f
    .end array-data

    .line 185
    :array_38be
    .array-data 4
        0x3ec3ffac    # 0.38281f
        0x0
        0x3f1cbfb1    # 0.6123f
        0x3ea78034
    .end array-data

    :array_38ca
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3bffeb07    # 0.00781f
        0x3f180000    # 0.59375f
        0x3f037fe1
    .end array-data

    .line 187
    :array_38d6
    .array-data 4
        0x0
        0x0
        0x3e900000    # 0.28125f
        0x3f01800a
    .end array-data

    :array_38e2
    .array-data 4
        0x3f030015    # 0.51172f
        0x3ea4801f
        0x3f380000    # 0.71875f
        0x3f3a8049
    .end array-data

    .line 188
    :array_38ee
    .array-data 4
        0x3e90ff97    # 0.2832f
        0x0
        0x3efaff6d    # 0.49023f
        0x3ed08073
    .end array-data

    :array_38fa
    .array-data 4
        0x3e69003f    # 0.22754f
        0x3ee27fa2
        0x3efa8049
        0x3f528049
    .end array-data

    .line 189
    :array_3906
    .array-data 4
        0x3efc0054    # 0.49219f
        0x0
        0x3f41003f    # 0.75391f
        0x3ec27fa2
    .end array-data

    :array_3912
    .array-data 4
        0x3e978034    # 0.2959f
        0x3f34ffeb    # 0.70703f
        0x3f3b404f
        0x3f7c3fe6
    .end array-data

    .line 190
    :array_391e
    .array-data 4
        0x3efc0054    # 0.49219f
        0x3ec38088    # 0.38184f
        0x3f6d7fb7
        0x3f29003f    # 0.66016f
    .end array-data

    :array_392a
    .array-data 4
        0x3ebf7f8d
        0x3c40053e    # 0.01172f
        0x3f1f3ffb
        0x3ed30015    # 0.41211f
    .end array-data

    .line 192
    :array_3936
    .array-data 4
        0x0
        0x0
        0x3e7e00d2    # 0.24805f
        0x3eccffeb    # 0.40039f
    .end array-data

    :array_3942
    .array-data 4
        0x3e8b7fe1
        0x3eb6809d    # 0.35645f
        0x3ed97f63    # 0.4248f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 193
    :array_394e
    .array-data 4
        0x3ed4801f
        0x0
        0x3f113fd1
        0x3ebf7f8d
    .end array-data

    :array_395a
    .array-data 4
        0x3f0fbfc6
        0x3ebdff82    # 0.37109f
        0x3f39800a
        0x3f42bfdb
    .end array-data

    .line 194
    :array_3966
    .array-data 4
        0x3e800000    # 0.25f
        0x0
        0x3ed38088    # 0.41309f
        0x3ec78034
    .end array-data

    :array_3972
    .array-data 4
        0x3ee2007e    # 0.44141f
        0x3ed6ffc1    # 0.41992f
        0x3f093fd1
        0x3f478034    # 0.7793f
    .end array-data

    .line 195
    :array_397e
    .array-data 4
        0x3f11c044    # 0.56934f
        0x0
        0x3f29ffd6    # 0.66406f
        0x3eb800a8    # 0.35938f
    .end array-data

    :array_398a
    .array-data 4
        0x3e89ffd6    # 0.26953f
        0x3f437fe1
        0x3f3abfdb
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 196
    :array_3996
    .array-data 4
        0x3ed4801f
        0x3ec08073
        0x3f600000    # 0.875f
        0x3f19c044    # 0.60059f
    .end array-data

    .line 197
    :array_39a2
    .array-data 4
        0x3e8cffeb    # 0.27539f
        0x3d43fe5d    # 0.04785f
        0x3f39800a
        0x3f730015    # 0.94922f
    .end array-data

    .line 199
    :array_39ae
    .array-data 4
        0x0
        0x0
        0x3ee6002a    # 0.44922f
        0x3f66c02f
    .end array-data

    :array_39ba
    .array-data 4
        0x3eba8049
        0x3c40053e    # 0.01172f
        0x3f1dbff0
        0x3ea00000    # 0.3125f
    .end array-data

    .line 201
    :array_39c6
    .array-data 4
        0x3ee00000    # 0.4375f
        0x0
        0x3f307fcc
        0x3e99ffd6    # 0.30078f
    .end array-data

    :array_39d2
    .array-data 4
        0x3e900000    # 0.28125f
        0x3e99ffd6    # 0.30078f
        0x3f378034    # 0.7168f
        0x3f724010
    .end array-data

    .line 202
    :array_39de
    .array-data 4
        0x0
        0x0
        0x3edf0069    # 0.43555f
        0x3f254025
    .end array-data

    :array_39ea
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3d1ffd61    # 0.03906f
        0x3f143fe6    # 0.5791f
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 204
    :array_39f6
    .array-data 4
        0x0
        0x0
        0x3eaf7f8d
        0x3f280000    # 0.65625f
    .end array-data

    :array_3a02
    .array-data 4
        0x3f0c0054    # 0.54688f
        0x3e9f7f8d
        0x3f46c02f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 205
    :array_3a0e
    .array-data 4
        0x3eb08073
        0x0
        0x3f130015    # 0.57422f
        0x3ec9003f    # 0.39258f
    .end array-data

    :array_3a1a
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3f20403a
        0x3f337fe1
        0x3f75bff0
    .end array-data

    .line 206
    :array_3a26
    .array-data 4
        0x3f137fe1
        0x0
        0x3f7b7fe1
        0x3eaaff6d    # 0.33398f
    .end array-data

    .line 207
    :array_3a32
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f430015    # 0.76172f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 209
    :array_3a3e
    .array-data 4
        0x0
        0x0
        0x3f06002a    # 0.52344f
        0x3f6b0015    # 0.91797f
    .end array-data

    :array_3a4a
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f428049
        0x3f730015    # 0.94922f
    .end array-data

    .line 211
    :array_3a56
    .array-data 4
        0x0
        0x0
        0x3f057fb7
        0x3f69003f    # 0.91016f
    .end array-data

    :array_3a62
    .array-data 4
        0x3e200000    # 0.15625f
        0x3f26ffc1    # 0.65234f
        0x3ec3ffac    # 0.38281f
        0x3f757fb7
    .end array-data

    .line 212
    :array_3a6e
    .array-data 4
        0x3f067ff6
        0x0
        0x3f407fcc
        0x3e9cffeb    # 0.30664f
    .end array-data

    .line 213
    :array_3a7a
    .array-data 4
        0x3ea00000    # 0.3125f
        0x0
        0x3f2f3ffb
        0x3f5c801f
    .end array-data

    .line 215
    :array_3a86
    .array-data 4
        0x0
        0x0
        0x3ebe7ff6
        0x3f5c801f
    .end array-data

    :array_3a92
    .array-data 4
        0x3eb2007e    # 0.34766f
        0x3f513fd1
        0x3f23ffac    # 0.64062f
        0x3f7effc1    # 0.99609f
    .end array-data

    .line 216
    :array_3a9e
    .array-data 4
        0x3ebf7f8d
        0x0
        0x3f2abfdb
        0x3e36ffc1    # 0.17871f
    .end array-data

    :array_3aaa
    .array-data 4
        0x3eab7fe1
        0x3b801f75    # 0.00391f
        0x3f267ff6
        0x3e91800a
    .end array-data

    .line 218
    :array_3ab6
    .array-data 4
        0x3ec97f63    # 0.39355f
        0x3e96002a    # 0.29297f
        0x3f357fb7
        0x3f12bfdb
    .end array-data

    :array_3ac2
    .array-data 4
        0x3e987fcc
        0x3e86809d    # 0.2627f
        0x3f307fcc
        0x3f11003f    # 0.56641f
    .end array-data

    .line 219
    :array_3ace
    .array-data 4
        0x0
        0x0
        0x3ec87fcc    # 0.3916f
        0x3e9b7fe1
    .end array-data

    :array_3ada
    .array-data 4
        0x3e96809d    # 0.29395f
        0x3f093fd1
        0x3f2e7ff6
        0x3f53c01a
    .end array-data

    .line 220
    :array_3ae6
    .array-data 4
        0x3ec97f63    # 0.39355f
        0x0
        0x3f480000    # 0.78125f
        0x3e950093    # 0.29102f
    .end array-data

    :array_3af2
    .array-data 4
        0x3eb27fa2
        0x3f4abfdb
        0x3f23ffac    # 0.64062f
        0x3f7dbff0
    .end array-data

    .line 221
    :array_3afe
    .array-data 4
        0x0
        0x3e9c7f78    # 0.30566f
        0x3e957fb7
        0x3f013fd1
    .end array-data

    :array_3b0a
    .array-data 4
        0x3eb57fb7
        0x3aff9724    # 0.00195f
        0x3f24ffeb    # 0.64453f
        0x3eac7f78    # 0.33691f
    .end array-data

    .line 223
    :array_3b16
    .array-data 4
        0x3f01800a
        0x0
        0x3f4bc01a    # 0.7959f
        0x3eab7fe1
    .end array-data

    :array_3b22
    .array-data 4
        0x3e997f63    # 0.2998f
        0x3e8d805e
        0x3ee0ff97    # 0.43945f
        0x3f16c02f
    .end array-data

    .line 224
    :array_3b2e
    .array-data 4
        0x3f4c3fe6
        0x0
        0x3f700000    # 0.9375f
        0x3ea00000    # 0.3125f
    .end array-data

    :array_3b3a
    .array-data 4
        0x3ed87fcc
        0x3e94801f
        0x3f2bc01a    # 0.6709f
        0x3f2b404f
    .end array-data

    .line 225
    :array_3b46
    .array-data 4
        0x3e830015    # 0.25586f
        0x0
        0x3f01003f    # 0.50391f
        0x3ec2007e    # 0.37891f
    .end array-data

    :array_3b52
    .array-data 4
        0x3f0e3fbc    # 0.55566f
        0x3f1e002a    # 0.61719f
        0x3f2f8034
        0x3f59003f    # 0.84766f
    .end array-data

    .line 226
    :array_3b5e
    .array-data 4
        0x3f4c3fe6
        0x3ea0ff97    # 0.31445f
        0x3f6d7fb7
        0x3f0b7fe1
    .end array-data

    :array_3b6a
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f17bfc6
        0x3f13ffac    # 0.57812f
        0x3f7ec02f
    .end array-data

    .line 227
    :array_3b76
    .array-data 4
        0x0
        0x0
        0x3e82007e    # 0.25391f
        0x3ecdff82    # 0.40234f
    .end array-data

    .line 228
    :array_3b82
    .array-data 4
        0x3e200000    # 0.15625f
        0x3d37fe09    # 0.04492f
        0x3f578034    # 0.8418f
        0x3f730015    # 0.94922f
    .end array-data

    .line 230
    :array_3b8e
    .array-data 4
        0x0
        0x0
        0x3f2f8034
        0x3f678034    # 0.9043f
    .end array-data

    :array_3b9a
    .array-data 4
        0x3e270111    # 0.16309f
        0x3d3c01a3    # 0.0459f
        0x3f563fbc    # 0.83691f
        0x3f4e7ff6
    .end array-data

    .line 232
    :array_3ba6
    .array-data 4
        0x0
        0x0
        0x3f2c801f
        0x3f42bfdb
    .end array-data

    :array_3bb2
    .array-data 4
        0x3e838088    # 0.25684f
        0x3f4e002a    # 0.80469f
        0x3f3d7fb7
        0x3f76c02f
    .end array-data

    .line 233
    :array_3bbe
    .array-data 4
        0x0
        0x3f43404f    # 0.7627f
        0x3ef78034    # 0.4834f
        0x3f6c0054    # 0.92188f
    .end array-data

    :array_3bca
    .array-data 4
        0x3eacffeb    # 0.33789f
        0x3d300150    # 0.04297f
        0x3f273ffb
        0x3f757fb7
    .end array-data

    .line 235
    :array_3bd6
    .array-data 4
        0x0
        0x0
        0x3ea1800a
        0x3f6a8049
    .end array-data

    :array_3be2
    .array-data 4
        0x3f273ffb
        0x3e76ffc1    # 0.24121f
        0x3f69ffd6    # 0.91406f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 236
    :array_3bee
    .array-data 4
        0x3f14801f
        0x0
        0x3f573ffb
        0x3f2abfdb
    .end array-data

    :array_3bfa
    .array-data 4
        0x3dadff82    # 0.08496f
        0x3e70ff97    # 0.23535f
        0x3eb0ff97    # 0.3457f
        0x3f687fcc    # 0.9082f
    .end array-data

    .line 237
    :array_3c06
    .array-data 4
        0x3ea27fa2
        0x0
        0x3f13ffac    # 0.57812f
        0x3f2c3fe6
    .end array-data

    .line 238
    :array_3c12
    .array-data 4
        0x3e6aff6d    # 0.22949f
        0x3d43fe5d    # 0.04785f
        0x3f454025
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 240
    :array_3c1e
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f67bfc6
    .end array-data

    :array_3c2a
    .array-data 4
        0x3e7eff19    # 0.24902f
        0x3d280496    # 0.04102f
        0x3f3ec02f
        0x3f00403a
    .end array-data

    .line 242
    :array_3c36
    .array-data 4
        0x0
        0x3ef30015    # 0.47461f
        0x3efdff82    # 0.49609f
        0x3f6f3ffb
    .end array-data

    :array_3c42
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3ef6809d    # 0.48145f
        0x3f443fe6    # 0.7666f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 243
    :array_3c4e
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_3c5a
    .array-data 4
        0x3f0cffeb    # 0.55078f
        0x3e96809d    # 0.29395f
        0x3f4e002a    # 0.80469f
        0x3f1d4025
    .end array-data

    .line 245
    :array_3c66
    .array-data 4
        0x3ed4801f
        0x3ea7ff58    # 0.32812f
        0x3f2b404f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_3c72
    .array-data 4
        0x3e52007e    # 0.20508f
        0x3d40053e    # 0.04688f
        0x3f1e3fbc    # 0.61816f
        0x3f630015    # 0.88672f
    .end array-data

    .line 246
    :array_3c7e
    .array-data 4
        0x0
        0x0
        0x3ed38088    # 0.41309f
        0x3f56ffc1    # 0.83984f
    .end array-data

    :array_3c8a
    .array-data 4
        0x3eb50093    # 0.35352f
        0x3f200000    # 0.625f
        0x3f4b404f
        0x3f737fe1
    .end array-data

    .line 247
    :array_3c96
    .array-data 4
        0x3ed4801f
        0x0
        0x3f5b0015    # 0.85547f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 248
    :array_3ca2
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3d280496    # 0.04102f
        0x3f3b0015    # 0.73047f
        0x3f74801f
    .end array-data

    .line 250
    :array_3cae
    .array-data 4
        0x0
        0x0
        0x3eecffeb    # 0.46289f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_3cba
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3cf0068e    # 0.0293f
        0x3f3b7fe1
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 252
    :array_3cc6
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f2a8049
    .end array-data

    :array_3cd2
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f34801f
        0x3f280000    # 0.65625f
        0x3f778034    # 0.9668f
    .end array-data

    .line 253
    :array_3cde
    .array-data 4
        0x3ef2007e    # 0.47266f
        0x0
        0x3f4e002a    # 0.80469f
        0x3e86002a    # 0.26172f
    .end array-data

    .line 254
    :array_3cea
    .array-data 4
        0x3e4a0126    # 0.19727f
        0x3d43fe5d    # 0.04785f
        0x3f4d7fb7
        0x3f73c01a
    .end array-data

    .line 256
    :array_3cf6
    .array-data 4
        0x0
        0x0
        0x3f1b0015    # 0.60547f
        0x3f678034    # 0.9043f
    .end array-data

    :array_3d02
    .array-data 4
        0x3e4aff6d    # 0.19824f
        0x3d43fe5d    # 0.04785f
        0x3f21003f    # 0.62891f
        0x3f730015    # 0.94922f
    .end array-data

    .line 258
    :array_3d0e
    .array-data 4
        0x0
        0x0
        0x3edc7f78    # 0.43066f
        0x3f66c02f
    .end array-data

    :array_3d1a
    .array-data 4
        0x3f2d7fb7
        0x3ec6ffc1    # 0.38867f
        0x3f600000    # 0.875f
        0x3f5c801f
    .end array-data

    .line 259
    :array_3d26
    .array-data 4
        0x3edd805e
        0x0
        0x3f213fd1
        0x3ef2007e    # 0.47266f
    .end array-data

    :array_3d32
    .array-data 4
        0x3eb87fcc
        0x3d3404ea    # 0.04395f
        0x3f23ffac    # 0.64062f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 261
    :array_3d3e
    .array-data 4
        0x0
        0x0
        0x3e8f7f8d
        0x3f69003f    # 0.91016f
    .end array-data

    :array_3d4a
    .array-data 4
        0x3e49003f    # 0.19629f
        0x3ec6002a    # 0.38672f
        0x3ebb7fe1
        0x3f5dbff0
    .end array-data

    .line 262
    :array_3d56
    .array-data 4
        0x3e908073
        0x0
        0x3ee78034
        0x3ef57fb7
    .end array-data

    :array_3d62
    .array-data 4
        0x3f224010
        0x3ec6809d    # 0.3877f
        0x3f4d7fb7
        0x3f5dbff0
    .end array-data

    .line 263
    :array_3d6e
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x0
        0x3f1f8034
        0x3ef50093    # 0.47852f
    .end array-data

    .line 264
    :array_3d7a
    .array-data 4
        0x3dda0275    # 0.10645f
        0x3e1e00d2    # 0.1543f
        0x3e99003f    # 0.29883f
        0x3f1e3fbc    # 0.61816f
    .end array-data

    .line 266
    :array_3d86
    .array-data 4
        0x3efe7ff6
        0x0
        0x3f307fcc
        0x3eed805e
    .end array-data

    :array_3d92
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3cdff823    # 0.02734f
        0x3f4e3fbc    # 0.80566f
        0x3f754025
    .end array-data

    .line 267
    :array_3d9e
    .array-data 4
        0x0
        0x0
        0x3efd805e
        0x3f6e3fbc    # 0.93066f
    .end array-data

    :array_3daa
    .array-data 4
        0x3ec97f63    # 0.39355f
        0x3c87fcb9    # 0.0166f
        0x3f56002a    # 0.83594f
        0x3f19800a
    .end array-data

    .line 269
    :array_3db6
    .array-data 4
        0x0
        0x0
        0x3ee27fa2
        0x3e953f7d    # 0.2915f
    .end array-data

    :array_3dc2
    .array-data 4
        0x3e12fec5    # 0.14355f
        0x3e030015    # 0.12793f
        0x3eaf0069    # 0.3418f
        0x3f1a4010
    .end array-data

    .line 270
    :array_3dce
    .array-data 4
        0x3ee38088    # 0.44434f
        0x3e90bf5d
        0x3f24801f
        0x3f052008    # 0.52002f
    .end array-data

    :array_3dda
    .array-data 4
        0x3e90ff97    # 0.2832f
        0x3ed3ffac    # 0.41406f
        0x3f3c801f
        0x3f7a4010
    .end array-data

    .line 271
    :array_3de6
    .array-data 4
        0x3ee38088    # 0.44434f
        0x0
        0x3f65bff0
        0x3e90403a    # 0.28174f
    .end array-data

    :array_3df2
    .array-data 4
        0x3ece7ff6
        0x3cc0053e    # 0.02344f
        0x3f173ffb
        0x3ed57fb7
    .end array-data

    .line 273
    :array_3dfe
    .array-data 4
        0x3f1ec02f
        0x0
        0x3f4ec02f
        0x3ec97f63    # 0.39355f
    .end array-data

    :array_3e0a
    .array-data 4
        0x3e0100e7    # 0.12598f
        0x3e400000    # 0.1875f
        0x3ede7ff6
        0x3f324010
    .end array-data

    .line 274
    :array_3e16
    .array-data 4
        0x0
        0x0
        0x3e9dff82    # 0.30859f
        0x3f024010
    .end array-data

    :array_3e22
    .array-data 4
        0x3f10403a
        0x3e4aff6d    # 0.19824f
        0x3f5effc1    # 0.87109f
        0x3f2f3ffb
    .end array-data

    .line 275
    :array_3e2e
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x0
        0x3f1e3fbc    # 0.61816f
        0x3ef9003f    # 0.48633f
    .end array-data

    :array_3e3a
    .array-data 4
        0x3e8dff82    # 0.27734f
        0x3f19003f    # 0.59766f
        0x3f30c005
        0x3f7b7fe1
    .end array-data

    .line 276
    :array_3e46
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ef9ffd6    # 0.48828f
        0x3f393fd1
        0x3f5f8034
    .end array-data

    .line 277
    :array_3e52
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3de1ff2e    # 0.11035f
        0x3f2cffeb    # 0.67578f
        0x3f63ffac    # 0.89062f
    .end array-data

    .line 279
    :array_3e5e
    .array-data 4
        0x0
        0x0
        0x3eadff82    # 0.33984f
        0x3f47bfc6
    .end array-data

    :array_3e6a
    .array-data 4
        0x3ec08073
        0x3de0029f    # 0.10938f
        0x3f1effc1    # 0.62109f
        0x3f024010
    .end array-data

    .line 281
    :array_3e76
    .array-data 4
        0x0
        0x0
        0x3e7b00bd    # 0.24512f
        0x3f4c801f
    .end array-data

    :array_3e82
    .array-data 4
        0x3eaf0069    # 0.3418f
        0x3f03ffac    # 0.51562f
        0x3f287fcc    # 0.6582f
        0x3f64801f
    .end array-data

    .line 282
    :array_3e8e
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x0
        0x3f10403a
        0x3f41003f    # 0.75391f
    .end array-data

    :array_3e9a
    .array-data 4
        0x3ec1800a
        0x3d86002a    # 0.06543f
        0x3f1f8034
        0x3ea38088    # 0.31934f
    .end array-data

    .line 284
    :array_3ea6
    .array-data 4
        0x3e897f63    # 0.26855f
        0x0
        0x3f037fe1
        0x3f01ffd6    # 0.50781f
    .end array-data

    :array_3eb2
    .array-data 4
        0x3ebc0054    # 0.36719f
        0x3e9b7fe1
        0x3f224010
        0x3f38c005
    .end array-data

    .line 285
    :array_3ebe
    .array-data 4
        0x0
        0x0
        0x3e887fcc    # 0.2666f
        0x3f56002a    # 0.83594f
    .end array-data

    :array_3eca
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f363fbc    # 0.71191f
        0x3f2a4010
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 286
    :array_3ed6
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f58403a
        0x3ed9ffd6    # 0.42578f
    .end array-data

    .line 287
    :array_3ee2
    .array-data 4
        0x3f19c044    # 0.60059f
        0x3e7e00d2    # 0.24805f
        0x3f3f8034
        0x3f41ffd6    # 0.75781f
    .end array-data

    .line 289
    :array_3eee
    .array-data 4
        0x3e96002a    # 0.29297f
        0x0
        0x3ee1800a
        0x3f028049
    .end array-data

    :array_3efa
    .array-data 4
        0x3e957fb7
        0x3b801f75    # 0.00391f
        0x3f154025
        0x3f7e7ff6
    .end array-data

    .line 290
    :array_3f06
    .array-data 4
        0x0
        0x0
        0x3e950093    # 0.29102f
        0x3f7d7fb7
    .end array-data

    :array_3f12
    .array-data 4
        0x3edaff6d    # 0.42773f
        0x3b40053e    # 0.00293f
        0x3f128049
        0x3f267ff6
    .end array-data

    .line 292
    :array_3f1e
    .array-data 4
        0x0
        0x0
        0x3e13ffac    # 0.14453f
        0x3f25bff0
    .end array-data

    :array_3f2a
    .array-data 4
        0x3f0d4025
        0x3e9f7f8d
        0x3f30c005
        0x3f3d4025
    .end array-data

    .line 293
    :array_3f36
    .array-data 4
        0x3ea78034
        0x0
        0x3eee7ff6
        0x3edaff6d    # 0.42773f
    .end array-data

    :array_3f42
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3e8f0069    # 0.2793f
        0x3ee27fa2
        0x3f52bfdb
    .end array-data

    .line 294
    :array_3f4e
    .array-data 4
        0x3e15feda    # 0.14648f
        0x0
        0x3ea6809d    # 0.3252f
        0x3f0b404f
    .end array-data

    :array_3f5a
    .array-data 4
        0x3ec27fa2
        0x3f30c005
        0x3f1b404f
        0x3f7c801f
    .end array-data

    .line 295
    :array_3f66
    .array-data 4
        0x3eef7f8d
        0x0
        0x3f31c044    # 0.69434f
        0x3e978034    # 0.2959f
    .end array-data

    :array_3f72
    .array-data 4
        0x3ed9ffd6    # 0.42578f
        0x3c20125a    # 0.00977f
        0x3f10c005
        0x3eac7f78    # 0.33691f
    .end array-data

    .line 297
    :array_3f7e
    .array-data 4
        0x3ec1800a
        0x0
        0x3f04801f
        0x3ea78034
    .end array-data

    :array_3f8a
    .array-data 4
        0x3f0a4010
        0x3e3cffeb    # 0.18457f
        0x3f373ffb
        0x3f107fcc
    .end array-data

    .line 298
    :array_3f96
    .array-data 4
        0x3e4d013b    # 0.2002f
        0x0
        0x3ec08073
        0x3ec27fa2
    .end array-data

    :array_3fa2
    .array-data 4
        0x3e750093    # 0.23926f
        0x3e7b00bd    # 0.24512f
        0x3ee00000    # 0.4375f
        0x3f4d7fb7
    .end array-data

    .line 299
    :array_3fae
    .array-data 4
        0x0
        0x0
        0x3e4aff6d    # 0.19824f
        0x3f0ec02f
    .end array-data

    :array_3fba
    .array-data 4
        0x3f100000    # 0.5625f
        0x3f12bfdb
        0x3f3f3ffb
        0x3f524010
    .end array-data

    .line 300
    :array_3fc6
    .array-data 4
        0x3f04ffeb    # 0.51953f
        0x0
        0x3f343fe6    # 0.7041f
        0x3e7e00d2    # 0.24805f
    .end array-data

    :array_3fd2
    .array-data 4
        0x3ec0ff97    # 0.37695f
        0x3f3e3fbc    # 0.74316f
        0x3f1c801f
        0x3f7d7fb7
    .end array-data

    .line 301
    :array_3fde
    .array-data 4
        0x3f34bfb1
        0x0
        0x3f70c005
        0x3e7cffeb    # 0.24707f
    .end array-data

    .line 302
    :array_3fea
    .array-data 4
        0x3e878034
        0x3d8e0221    # 0.06934f
        0x3f3bc01a    # 0.7334f
        0x3f6e7ff6
    .end array-data

    .line 304
    :array_3ff6
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f5cbfb1    # 0.8623f
    .end array-data

    :array_4002
    .array-data 4
        0x3eaa8049
        0x3d8ffeb0    # 0.07031f
        0x3f3a4010
        0x3f6e3fbc    # 0.93066f
    .end array-data

    .line 306
    :array_400e
    .array-data 4
        0x0
        0x0
        0x3ec9ffd6    # 0.39453f
        0x3f5c3fe6
    .end array-data

    :array_401a
    .array-data 4
        0x3e19ffd6    # 0.15039f
        0x3edf0069    # 0.43555f
        0x3eacffeb    # 0.33789f
        0x3f52bfdb
    .end array-data

    .line 307
    :array_4026
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x0
        0x3f157fb7
        0x3ec6809d    # 0.3877f
    .end array-data

    :array_4032
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3d37fe09    # 0.04492f
        0x3f29800a
        0x3ec6ffc1    # 0.38867f
    .end array-data

    .line 309
    :array_403e
    .array-data 4
        0x3f03404f    # 0.5127f
        0x0
        0x3f587fcc    # 0.8457f
        0x3eb00000    # 0.34375f
    .end array-data

    :array_404a
    .array-data 4
        0x3e79ffd6    # 0.24414f
        0x3ecaff6d    # 0.39648f
        0x3f413fd1
        0x3f4c3fe6
    .end array-data

    .line 310
    :array_4056
    .array-data 4
        0x0
        0x0
        0x3f02bfdb
        0x3ecd805e
    .end array-data

    :array_4062
    .array-data 4
        0x3eac7f78    # 0.33691f
        0x3f380000    # 0.71875f
        0x3f257fb7
        0x3f757fb7
    .end array-data

    .line 311
    :array_406e
    .array-data 4
        0x3f03404f    # 0.5127f
        0x3eb0ff97    # 0.3457f
        0x3f528049
        0x3f16002a    # 0.58594f
    .end array-data

    .line 312
    :array_407a
    .array-data 4
        0x3e1cffeb    # 0.15332f
        0x3ea4801f
        0x3ead805e
        0x3f243fe6    # 0.6416f
    .end array-data

    .line 314
    :array_4086
    .array-data 4
        0x3f0bc01a    # 0.5459f
        0x0
        0x3f3b404f
        0x3ea3ffac    # 0.32031f
    .end array-data

    :array_4092
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3c7feb07    # 0.01562f
        0x3f463fbc    # 0.77441f
        0x3f7c801f
    .end array-data

    .line 315
    :array_409e
    .array-data 4
        0x0
        0x0
        0x3f0b404f
        0x3f787fcc    # 0.9707f
    .end array-data

    :array_40aa
    .array-data 4
        0x3e8cffeb    # 0.27539f
        0x3c40053e    # 0.01172f
        0x3f2c3fe6
        0x3f01800a
    .end array-data

    .line 317
    :array_40b6
    .array-data 4
        0x3f028049
        0x0
        0x3f68403a
        0x3efcffeb    # 0.49414f
    .end array-data

    :array_40c2
    .array-data 4
        0x3f09800a
        0x3eb9ffd6    # 0.36328f
        0x3f4e7ff6
        0x3f443fe6    # 0.7666f
    .end array-data

    .line 318
    :array_40ce
    .array-data 4
        0x3f028049
        0x3efdff82    # 0.49609f
        0x3f478034    # 0.7793f
        0x3f663fbc    # 0.89941f
    .end array-data

    :array_40da
    .array-data 4
        0x3e46002a    # 0.19336f
        0x3ef97f63    # 0.4873f
        0x3f337fe1
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 319
    :array_40e6
    .array-data 4
        0x0
        0x0
        0x3f01ffd6    # 0.50781f
        0x3f00403a
    .end array-data

    :array_40f2
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3c20125a    # 0.00977f
        0x3f1b404f
        0x3eef0069    # 0.4668f
    .end array-data

    .line 321
    :array_40fe
    .array-data 4
        0x0
        0x0
        0x3e9f7f8d
        0x3ee9ffd6    # 0.45703f
    .end array-data

    :array_410a
    .array-data 4
        0x3f187fcc    # 0.5957f
        0x3e9b7fe1
        0x3f5e7ff6
        0x3f3bc01a    # 0.7334f
    .end array-data

    .line 322
    :array_4116
    .array-data 4
        0x3ea08073
        0x0
        0x3f163fbc    # 0.58691f
        0x3edc0054    # 0.42969f
    .end array-data

    :array_4122
    .array-data 4
        0x3e30ff97    # 0.17285f
        0x3ef4801f
        0x3ed6809d    # 0.41895f
        0x3f578034    # 0.8418f
    .end array-data

    .line 323
    :array_412e
    .array-data 4
        0x3f16c02f
        0x0
        0x3f55bff0
        0x3eba8049
    .end array-data

    :array_413a
    .array-data 4
        0x3e87ff58    # 0.26562f
        0x3f2e3fbc    # 0.68066f
        0x3f43404f    # 0.7627f
        0x3f7a8049
    .end array-data

    .line 324
    :array_4146
    .array-data 4
        0x3ea08073
        0x3edcffeb    # 0.43164f
        0x3f4f8034
        0x3f3abfdb
    .end array-data

    .line 325
    :array_4152
    .array-data 4
        0x3d000000    # 0.03125f
        0x3c5013a9    # 0.0127f
        0x3f76002a    # 0.96094f
        0x3f700000    # 0.9375f
    .end array-data

    .line 327
    :array_415e
    .array-data 4
        0x0
        0x0
        0x3f6e002a    # 0.92969f
        0x3eecbfb1    # 0.4624f
    .end array-data

    :array_416a
    .array-data 4
        0x3f0effc1    # 0.55859f
        0x3eda8049
        0x3f78403a
        0x3f778034    # 0.9668f
    .end array-data

    .line 328
    :array_4176
    .array-data 4
        0x0
        0x3eed4025    # 0.46338f
        0x3ed27fa2
        0x3f3bc01a    # 0.7334f
    .end array-data

    :array_4182
    .array-data 4
        0x3ec78034
        0x3d2bfdb5    # 0.04199f
        0x3f180000    # 0.59375f
        0x3ed30015    # 0.41211f
    .end array-data

    .line 330
    :array_418e
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3eed805e
        0x3f10c005
        0x3f557fb7
    .end array-data

    :array_419a
    .array-data 4
        0x3f13404f    # 0.5752f
        0x3e5e00d2    # 0.2168f
        0x3f73c01a
        0x3f0a4010
    .end array-data

    .line 331
    :array_41a6
    .array-data 4
        0x3f113fd1
        0x3eed805e
        0x3f71c044    # 0.94434f
        0x3f49800a
    .end array-data

    :array_41b2
    .array-data 4
        0x3d3404ea    # 0.04395f
        0x3e5cffeb    # 0.21582f
        0x3ece7ff6
        0x3f66c02f
    .end array-data

    .line 332
    :array_41be
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f2f8034
    .end array-data

    :array_41ca
    .array-data 4
        0x3ebb7fe1
        0x3eff0069    # 0.49805f
        0x3f707fcc
        0x3f75bff0
    .end array-data

    .line 333
    :array_41d6
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x0
        0x3f6f3ffb
        0x3eec7f78    # 0.46191f
    .end array-data

    :array_41e2
    .array-data 4
        0x3ed00000    # 0.40625f
        0x0
        0x3f14801f
        0x3ebdff82    # 0.37109f
    .end array-data

    .line 335
    :array_41ee
    .array-data 4
        0x3f4c0054    # 0.79688f
        0x0
        0x3f787fcc    # 0.9707f
        0x3e3e00d2    # 0.18555f
    .end array-data

    :array_41fa
    .array-data 4
        0x3b9fe868    # 0.00488f
        0x3e13ffac    # 0.14453f
        0x3ed6809d    # 0.41895f
        0x3efcffeb    # 0.49414f
    .end array-data

    .line 336
    :array_4206
    .array-data 4
        0x0
        0x3eae3fbc    # 0.34033f
        0x3ed3ffac    # 0.41406f
        0x3f03e037    # 0.51514f
    .end array-data

    :array_4212
    .array-data 4
        0x3f0b0015    # 0.54297f
        0x3e24ff43    # 0.16113f
        0x3f7ec02f
        0x3f56ffc1    # 0.83984f
    .end array-data

    .line 337
    :array_421e
    .array-data 4
        0x0
        0x0
        0x3ee78034
        0x3eadc098    # 0.33936f
    .end array-data

    :array_422a
    .array-data 4
        0x3c97f62b    # 0.01855f
        0x3efd805e
        0x3eaf7f8d
        0x3f5a8049
    .end array-data

    .line 338
    :array_4236
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x3e66002a    # 0.22461f
        0x3f473ffb
        0x3ecec02f    # 0.40381f
    .end array-data

    :array_4242
    .array-data 4
        0x3e9cffeb    # 0.30664f
        0x3f0d7fb7
        0x3f25bff0
        0x3f800000    # 1.0f
    .end array-data

    .line 339
    :array_424e
    .array-data 4
        0x3ee87fcc    # 0.4541f
        0x0
        0x3f4b7fe1
        0x3e64ff43    # 0.22363f
    .end array-data

    .line 340
    :array_425a
    .array-data 4
        0x3e8c0054    # 0.27344f
        0x3da7ff58    # 0.08203f
        0x3f2f8034
        0x3f6c3fe6
    .end array-data

    .line 342
    :array_4266
    .array-data 4
        0x0
        0x0
        0x3ed30015    # 0.41211f
        0x3f573ffb
    .end array-data

    :array_4272
    .array-data 4
        0x3ea7ff58    # 0.32812f
        0x3dd800a8    # 0.10547f
        0x3f2b7fe1
        0x3f48403a
    .end array-data

    .line 344
    :array_427e
    .array-data 4
        0x0
        0x0
        0x3eaf0069    # 0.3418f
        0x3f2d4025
    .end array-data

    :array_428a
    .array-data 4
        0x3eaa8049
        0x3f48403a
        0x3f25bff0
        0x3f74801f
    .end array-data

    .line 345
    :array_4296
    .array-data 4
        0x3eb00000    # 0.34375f
        0x0
        0x3f287fcc    # 0.6582f
        0x3e30ff97    # 0.17285f
    .end array-data

    .line 346
    :array_42a2
    .array-data 4
        0x3e83ffac    # 0.25781f
        0x3d3c01a3    # 0.0459f
        0x3f3dbff0
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 348
    :array_42ae
    .array-data 4
        0x0
        0x0
        0x3ef78034    # 0.4834f
        0x3f687fcc    # 0.9082f
    .end array-data

    :array_42ba
    .array-data 4
        0x3f1b0015    # 0.60547f
        0x3d2400fc    # 0.04004f
        0x3f43404f    # 0.7627f
        0x3ed1800a
    .end array-data

    .line 350
    :array_42c6
    .array-data 4
        0x3ee97f63    # 0.45605f
        0x0
        0x3f1cffeb    # 0.61328f
        0x3ebcffeb    # 0.36914f
    .end array-data

    :array_42d2
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3d3c01a3    # 0.0459f
        0x3f33c01a
        0x3f74801f
    .end array-data

    .line 351
    :array_42de
    .array-data 4
        0x0
        0x0
        0x3ee87fcc    # 0.4541f
        0x3f68c005
    .end array-data

    :array_42ea
    .array-data 4
        0x3e7bff04    # 0.24609f
        0x3c7feb07    # 0.01562f
        0x3f407fcc
        0x3f200000    # 0.625f
    .end array-data

    .line 353
    :array_42f6
    .array-data 4
        0x0
        0x0
        0x3f01800a
        0x3f1c0054    # 0.60938f
    .end array-data

    :array_4302
    .array-data 4
        0x3f043fe6    # 0.5166f
        0x3f254025
        0x3f4d7fb7
        0x3f773ffb
    .end array-data

    .line 354
    :array_430e
    .array-data 4
        0x3f01ffd6    # 0.50781f
        0x0
        0x3f4b404f
        0x3ea3ffac    # 0.32031f
    .end array-data

    :array_431a
    .array-data 4
        0x3e3e00d2    # 0.18555f
        0x3f31c044    # 0.69434f
        0x3ec08073
        0x3f767ff6
    .end array-data

    .line 355
    :array_4326
    .array-data 4
        0x3f4bc01a    # 0.7959f
        0x0
        0x3f7c801f
        0x3e897f63    # 0.26855f
    .end array-data

    .line 356
    :array_4332
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3d1ffd61    # 0.03906f
        0x3f6e7ff6
        0x3f757fb7
    .end array-data

    .line 358
    :array_433e
    .array-data 4
        0x0
        0x0
        0x3f5cffeb    # 0.86328f
        0x3f6b7fe1
    .end array-data

    :array_434a
    .array-data 4
        0x3d8ffeb0    # 0.07031f
        0x3d280496    # 0.04102f
        0x3f278034    # 0.6543f
        0x3f74801f
    .end array-data

    .line 360
    :array_4356
    .array-data 4
        0x0
        0x0
        0x3f157fb7
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_4362
    .array-data 4
        0x3f26ffc1    # 0.65234f
        0x3eecffeb    # 0.46289f
        0x3f6d7fb7
        0x3f61003f    # 0.87891f
    .end array-data

    .line 361
    :array_436e
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5cffeb    # 0.86328f
        0x3ed50093    # 0.41602f
    .end array-data

    .line 362
    :array_437a
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d43fe5d    # 0.04785f
        0x3f44ffeb    # 0.76953f
        0x3f73c01a
    .end array-data

    .line 364
    :array_4386
    .array-data 4
        0x0
        0x0
        0x3f09ffd6    # 0.53906f
        0x3f678034    # 0.9043f
    .end array-data

    :array_4392
    .array-data 4
        0x3e6d013b    # 0.23145f
        0x3d2bfdb5    # 0.04199f
        0x3f43c01a
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 366
    :array_439e
    .array-data 4
        0x0
        0x0
        0x3f087fcc    # 0.5332f
        0x3f20403a
    .end array-data

    :array_43aa
    .array-data 4
        0x3e7cffeb    # 0.24707f
        0x3f2a8049
        0x3f3f8034
        0x3f7a4010
    .end array-data

    .line 367
    :array_43b6
    .array-data 4
        0x0
        0x3f20c005
        0x3f00403a
        0x3f707fcc
    .end array-data

    :array_43c2
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3e76ffc1    # 0.24121f
        0x3eb6002a    # 0.35547f
        0x3f63c01a
    .end array-data

    .line 369
    :array_43ce
    .array-data 4
        0x3ea30015    # 0.31836f
        0x0
        0x3efc0054    # 0.49219f
        0x3f26002a    # 0.64844f
    .end array-data

    :array_43da
    .array-data 4
        0x3f1e3fbc    # 0.61816f
        0x3e7bff04    # 0.24609f
        0x3f4f3ffb
        0x3f61003f    # 0.87891f
    .end array-data

    .line 370
    :array_43e6
    .array-data 4
        0x3efcffeb    # 0.49414f
        0x0
        0x3f2f8034
        0x3f21ffd6    # 0.63281f
    .end array-data

    :array_43f2
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3d4801f7    # 0.04883f
        0x3f21ffd6    # 0.63281f
        0x3f74801f
    .end array-data

    .line 371
    :array_43fe
    .array-data 4
        0x0
        0x0
        0x3ea2007e    # 0.31641f
        0x3f680000    # 0.90625f
    .end array-data

    .line 372
    :array_440a
    .array-data 4
        0x3e4ffeb0    # 0.20312f
        0x3d280496    # 0.04102f
        0x3f4bc01a    # 0.7959f
        0x3f76002a    # 0.96094f
    .end array-data

    .line 374
    :array_4416
    .array-data 4
        0x0
        0x0
        0x3f17bfc6
        0x3f6b7fe1
    .end array-data

    :array_4422
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3d2400fc    # 0.04004f
        0x3f493fd1
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 376
    :array_442e
    .array-data 4
        0x0
        0x0
        0x3eed805e
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_443a
    .array-data 4
        0x3e150093    # 0.14551f
        0x3ec87fcc    # 0.3916f
        0x3ea38088    # 0.31934f
        0x3f51c044    # 0.81934f
    .end array-data

    .line 377
    :array_4446
    .array-data 4
        0x3eee7ff6
        0x0
        0x3f23c01a
        0x3edaff6d    # 0.42773f
    .end array-data

    :array_4452
    .array-data 4
        0x3e230015    # 0.15918f
        0x3d04039b    # 0.03223f
        0x3f0fbfc6
        0x3f50403a
    .end array-data

    .line 379
    :array_445e
    .array-data 4
        0x0
        0x0
        0x3ecdff82    # 0.40234f
        0x3ec7ff58    # 0.39062f
    .end array-data

    :array_446a
    .array-data 4
        0x3f154025
        0x3e2d013b    # 0.16895f
        0x3f58403a
        0x3f524010
    .end array-data

    .line 380
    :array_4476
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x0
        0x3f2a8049
        0x3ea6ffc1    # 0.32617f
    .end array-data

    :array_4482
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3f1a8049
        0x3f2abfdb
        0x3f773ffb
    .end array-data

    .line 381
    :array_448e
    .array-data 4
        0x3ecf0069    # 0.4043f
        0x3ea78034
        0x3f48403a
        0x3f021ff3    # 0.5083f
    .end array-data

    .line 382
    :array_449a
    .array-data 4
        0x3e83ffac    # 0.25781f
        0x3ca80496    # 0.02051f
        0x3f524010
        0x3f724010
    .end array-data

    .line 384
    :array_44a6
    .array-data 4
        0x0
        0x0
        0x3f10403a
        0x3f6cffeb    # 0.92578f
    .end array-data

    :array_44b2
    .array-data 4
        0x3e0f0069    # 0.13965f
        0x3f0a8049
        0x3ecc0054    # 0.39844f
        0x3f730015    # 0.94922f
    .end array-data

    .line 385
    :array_44be
    .array-data 4
        0x3f10c005
        0x0
        0x3f530015    # 0.82422f
        0x3ed0ff97    # 0.4082f
    .end array-data

    :array_44ca
    .array-data 4
        0x3eb6002a    # 0.35547f
        0x3ca80496    # 0.02051f
        0x3f21800a
        0x3ea78034
    .end array-data

    .line 387
    :array_44d6
    .array-data 4
        0x3f2b7fe1
        0x0
        0x3f71ffd6    # 0.94531f
        0x3e9cffeb    # 0.30664f
    .end array-data

    :array_44e2
    .array-data 4
        0x3f193fd1
        0x3e857fb7
        0x3f51c044    # 0.81934f
        0x3f667ff6
    .end array-data

    .line 388
    :array_44ee
    .array-data 4
        0x3ee50093    # 0.44727f
        0x0
        0x3f2b0015    # 0.66797f
        0x3f23c01a
    .end array-data

    :array_44fa
    .array-data 4
        0x3e350093    # 0.17676f
        0x3e84801f
        0x3f1f3ffb
        0x3f7abfdb
    .end array-data

    .line 389
    :array_4506
    .array-data 4
        0x0
        0x0
        0x3ee3ffac    # 0.44531f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_4512
    .array-data 4
        0x3eaf7f8d
        0x3c5ff823    # 0.01367f
        0x3f278034    # 0.6543f
        0x3eff0069    # 0.49805f
    .end array-data

    .line 391
    :array_451e
    .array-data 4
        0x3f1f8034
        0x0
        0x3f6f3ffb
        0x3ef800a8    # 0.48438f
    .end array-data

    :array_452a
    .array-data 4
        0x3f11800a
        0x3e6f0069    # 0.2334f
        0x3f64ffeb    # 0.89453f
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 392
    :array_4536
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x0
        0x3f1effc1    # 0.62109f
        0x3f1f3ffb
    .end array-data

    :array_4542
    .array-data 4
        0x3dd800a8    # 0.10547f
        0x3e6400fc    # 0.22266f
        0x3ecc0054    # 0.39844f
        0x3f66c02f
    .end array-data

    .line 393
    :array_454e
    .array-data 4
        0x0
        0x0
        0x3e96002a    # 0.29297f
        0x3f2dbff0
    .end array-data

    :array_455a
    .array-data 4
        0x3e8f7f8d
        0x3f343fe6    # 0.7041f
        0x3f2e3fbc    # 0.68066f
        0x3f7c3fe6
    .end array-data

    .line 394
    :array_4566
    .array-data 4
        0x3e96ffc1    # 0.29492f
        0x3f1fbfc6
        0x3f31ffd6    # 0.69531f
        0x3f67bfc6
    .end array-data

    .line 395
    :array_4572
    .array-data 4
        0x3e7e00d2    # 0.24805f
        0x3cc0053e    # 0.02344f
        0x3f300000    # 0.6875f
        0x3f75bff0
    .end array-data

    .line 397
    :array_457e
    .array-data 4
        0x0
        0x0
        0x3ee0ff97    # 0.43945f
        0x3f6fbfc6
    .end array-data

    :array_458a
    .array-data 4
        0x3f113fd1
        0x3f09c044    # 0.53809f
        0x3f463fbc    # 0.77441f
        0x3f64bfb1
    .end array-data

    .line 398
    :array_4596
    .array-data 4
        0x3ee2007e    # 0.44141f
        0x0
        0x3f26002a    # 0.64844f
        0x3eb6002a    # 0.35547f
    .end array-data

    :array_45a2
    .array-data 4
        0x3ec38088    # 0.38184f
        0x3bffeb07    # 0.00781f
        0x3f1cbfb1    # 0.6123f
        0x3ec50093    # 0.38477f
    .end array-data

    .line 400
    :array_45ae
    .array-data 4
        0x3f1c3fe6
        0x0
        0x3f573ffb
        0x3ec0ff97    # 0.37695f
    .end array-data

    :array_45ba
    .array-data 4
        0x3e5800a8    # 0.21094f
        0x3eadff82    # 0.33984f
        0x3ed57fb7
        0x3f707fcc
    .end array-data

    .line 401
    :array_45c6
    .array-data 4
        0x3ecdff82    # 0.40234f
        0x0
        0x3f1bc01a    # 0.6084f
        0x3f19800a
    .end array-data

    :array_45d2
    .array-data 4
        0x3ec30015    # 0.38086f
        0x3ea50093    # 0.32227f
        0x3f480000    # 0.78125f
        0x3f7dbff0
    .end array-data

    .line 402
    :array_45de
    .array-data 4
        0x0
        0x0
        0x3eccffeb    # 0.40039f
        0x3f2b404f
    .end array-data

    :array_45ea
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x3cc7f77b    # 0.02441f
        0x3f1c0054    # 0.60938f
        0x3edaff6d    # 0.42773f
    .end array-data

    .line 404
    :array_45f6
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x0
        0x3f357fb7
        0x3ece7ff6
    .end array-data

    :array_4602
    .array-data 4
        0x3e32007e    # 0.17383f
        0x3e838088    # 0.25684f
        0x3ecdff82    # 0.40234f
        0x3f5c801f
    .end array-data

    .line 405
    :array_460e
    .array-data 4
        0x3e830015    # 0.25586f
        0x0
        0x3ef800a8    # 0.48438f
        0x3f1abfdb
    .end array-data

    :array_461a
    .array-data 4
        0x3f10403a
        0x3e850093    # 0.25977f
        0x3f513fd1
        0x3f5dbff0
    .end array-data

    .line 406
    :array_4626
    .array-data 4
        0x0
        0x0
        0x3e82007e    # 0.25391f
        0x3f1b404f
    .end array-data

    :array_4632
    .array-data 4
        0x3ea27fa2
        0x3f293fd1
        0x3f27bfc6
        0x3f7abfdb
    .end array-data

    .line 407
    :array_463e
    .array-data 4
        0x3ef9003f    # 0.48633f
        0x3ecf7f8d
        0x3f530015    # 0.82422f
        0x3f393fd1
    .end array-data

    .line 408
    :array_464a
    .array-data 4
        0x3e92007e    # 0.28516f
        0x3d3c01a3    # 0.0459f
        0x3f378034    # 0.7168f
        0x3f71ffd6    # 0.94531f
    .end array-data

    .line 410
    :array_4656
    .array-data 4
        0x0
        0x0
        0x3edcffeb    # 0.43164f
        0x3f663fbc    # 0.89941f
    .end array-data

    :array_4662
    .array-data 4
        0x3e91800a
        0x3d3c01a3    # 0.0459f
        0x3f36c02f
        0x3f1c0054    # 0.60938f
    .end array-data

    .line 412
    :array_466e
    .array-data 4
        0x0
        0x0
        0x3edc0054    # 0.42969f
        0x3f10403a
    .end array-data

    :array_467a
    .array-data 4
        0x3e94801f
        0x3f137fe1
        0x3f34bfb1
        0x3f737fe1
    .end array-data

    .line 413
    :array_4686
    .array-data 4
        0x3edcffeb    # 0.43164f
        0x0
        0x3f59003f    # 0.84766f
        0x3ec00000    # 0.375f
    .end array-data

    :array_4692
    .array-data 4
        0x3ec9ffd6    # 0.39453f
        0x3d37fe09    # 0.04492f
        0x3f1a4010
        0x3ea00000    # 0.3125f
    .end array-data

    .line 415
    :array_469e
    .array-data 4
        0x3f03ffac    # 0.51562f
        0x0
        0x3f393fd1
        0x3e89003f    # 0.26758f
    .end array-data

    :array_46aa
    .array-data 4
        0x3f19ffd6    # 0.60156f
        0x3e89003f    # 0.26758f
        0x3f40c005
        0x3f654025
    .end array-data

    .line 416
    :array_46b6
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x0
        0x3f037fe1
        0x3f20c005
    .end array-data

    :array_46c2
    .array-data 4
        0x3e82007e    # 0.25391f
        0x3e96ffc1    # 0.29492f
        0x3f1d4025
        0x3f73404f    # 0.9502f
    .end array-data

    .line 417
    :array_46ce
    .array-data 4
        0x0
        0x0
        0x3eb87fcc
        0x3f27bfc6
    .end array-data

    .line 418
    :array_46da
    .array-data 4
        0x3e6c0054    # 0.23047f
        0x3d40053e    # 0.04688f
        0x3f457fb7
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 420
    :array_46e6
    .array-data 4
        0x0
        0x0
        0x3f0a8049
        0x3f69003f    # 0.91016f
    .end array-data

    :array_46f2
    .array-data 4
        0x3e6f0069    # 0.2334f
        0x3cf0068e    # 0.0293f
        0x3f44ffeb    # 0.76953f
        0x3f1abfdb
    .end array-data

    .line 422
    :array_46fe
    .array-data 4
        0x0
        0x0
        0x3f093fd1
        0x3f13404f    # 0.5752f
    .end array-data

    :array_470a
    .array-data 4
        0x3e670111    # 0.22559f
        0x3f130015    # 0.57422f
        0x3f467ff6
        0x3f778034    # 0.9668f
    .end array-data

    .line 423
    :array_4716
    .array-data 4
        0x0
        0x3f13c01a
        0x3f0cbfb1    # 0.5498f
        0x3f78403a
    .end array-data

    :array_4722
    .array-data 4
        0x3ead805e
        0x3d280496    # 0.04102f
        0x3f28c005
        0x3f76002a    # 0.96094f
    .end array-data

    .line 425
    :array_472e
    .array-data 4
        0x0
        0x0
        0x3ea3ffac    # 0.32031f
        0x3f6b7fe1
    .end array-data

    :array_473a
    .array-data 4
        0x3f1d7fb7
        0x3e7bff04    # 0.24609f
        0x3f5cbfb1    # 0.8623f
        0x3f667ff6
    .end array-data

    .line 426
    :array_4746
    .array-data 4
        0x3f0f3ffb
        0x0
        0x3f4e7ff6
        0x3f278034    # 0.6543f
    .end array-data

    :array_4752
    .array-data 4
        0x3e0c0054    # 0.13672f
        0x3e7eff19    # 0.24902f
        0x3ebe7ff6
        0x3f68403a
    .end array-data

    .line 427
    :array_475e
    .array-data 4
        0x3ea50093    # 0.32227f
        0x0
        0x3f0ec02f
        0x3f287fcc    # 0.6582f
    .end array-data

    .line 428
    :array_476a
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3d2400fc    # 0.04004f
        0x3f2e002a    # 0.67969f
        0x3f743fe6    # 0.9541f
    .end array-data

    .line 430
    :array_4776
    .array-data 4
        0x0
        0x0
        0x3eb800a8    # 0.35938f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_4782
    .array-data 4
        0x3eae7ff6
        0x3d37fe09    # 0.04492f
        0x3f29c044    # 0.66309f
        0x3f09800a
    .end array-data

    .line 432
    :array_478e
    .array-data 4
        0x0
        0x0
        0x3ea50093    # 0.32227f
        0x3f7c0054    # 0.98438f
    .end array-data

    :array_479a
    .array-data 4
        0x3ea4801f
        0x3f09ffd6    # 0.53906f
        0x3f2e002a    # 0.67969f
        0x3f737fe1
    .end array-data

    .line 433
    :array_47a6
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x0
        0x3f2ec02f
        0x3f530015    # 0.82422f
    .end array-data

    :array_47b2
    .array-data 4
        0x3ec0ff97    # 0.37695f
        0x3d1ffd61    # 0.03906f
        0x3f19c044    # 0.60059f
        0x3ea38088    # 0.31934f
    .end array-data

    .line 435
    :array_47be
    .array-data 4
        0x3eb6809d    # 0.35645f
        0x0
        0x3f14801f
        0x3e8f7f8d
    .end array-data

    :array_47ca
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3e8c0054    # 0.27344f
        0x3f2d4025
        0x3f473ffb
    .end array-data

    .line 436
    :array_47d6
    .array-data 4
        0x0
        0x0
        0x3eb57fb7
        0x3f013fd1
    .end array-data

    :array_47e2
    .array-data 4
        0x3ea78034
        0x3f39800a
        0x3f2e3fbc    # 0.68066f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 437
    :array_47ee
    .array-data 4
        0x3f14ffeb    # 0.58203f
        0x0
        0x3f6f8034
        0x3e6dff82    # 0.23242f
    .end array-data

    .line 438
    :array_47fa
    .array-data 4
        0x3d9bff04    # 0.07617f
        0x3df7fe09    # 0.12109f
        0x3f6b404f
        0x3f607fcc
    .end array-data

    .line 440
    :array_4806
    .array-data 4
        0x0
        0x0
        0x3f57bfc6
        0x3f41800a
    .end array-data

    :array_4812
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3e0ffeb0    # 0.14062f
        0x3f6a8049
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 442
    :array_481e
    .array-data 4
        0x0
        0x0
        0x3f0e002a    # 0.55469f
        0x3f36ffc1    # 0.71484f
    .end array-data

    :array_482a
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3ed4801f
        0x3eb3ffac    # 0.35156f
        0x3f51800a
    .end array-data

    .line 443
    :array_4836
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f61800a
        0x3ece7ff6
    .end array-data

    .line 444
    :array_4842
    .array-data 4
        0x3e7800a8    # 0.24219f
        0x3d4801f7    # 0.04883f
        0x3f41800a
        0x3f737fe1
    .end array-data

    .line 446
    :array_484e
    .array-data 4
        0x0
        0x0
        0x3f037fe1
        0x3f66ffc1    # 0.90234f
    .end array-data

    :array_485a
    .array-data 4
        0x3e9f7f8d
        0x3d13fd0d    # 0.03613f
        0x3f230015    # 0.63672f
        0x3ed800a8    # 0.42188f
    .end array-data

    .line 448
    :array_4866
    .array-data 4
        0x3f03c01a
        0x0
        0x3f56ffc1    # 0.83984f
        0x3ec57fb7
    .end array-data

    :array_4872
    .array-data 4
        0x3e78feef    # 0.24316f
        0x3ecc0054    # 0.39844f
        0x3f41800a
        0x3f757fb7
    .end array-data

    .line 449
    :array_487e
    .array-data 4
        0x0
        0x0
        0x3f03404f    # 0.5127f
        0x3f0f8034
    .end array-data

    :array_488a
    .array-data 4
        0x3ed1800a
        0x3c5013a9    # 0.0127f
        0x3f478034    # 0.7793f
        0x3f40c005
    .end array-data

    .line 451
    :array_4896
    .array-data 4
        0x0
        0x0
        0x3ebd805e
        0x3f3d7fb7
    .end array-data

    :array_48a2
    .array-data 4
        0x3e600000    # 0.21875f
        0x3eaf0069    # 0.3418f
        0x3ecd805e
        0x3f573ffb
    .end array-data

    .line 452
    :array_48ae
    .array-data 4
        0x3ebe7ff6
        0x0
        0x3f0e002a    # 0.55469f
        0x3eff7f8d
    .end array-data

    :array_48ba
    .array-data 4
        0x3ea30015    # 0.31836f
        0x3f27bfc6
        0x3f2bc01a    # 0.6709f
        0x3f78403a
    .end array-data

    .line 453
    :array_48c6
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f68c005
        0x3ea0ff97    # 0.31445f
    .end array-data

    .line 454
    :array_48d2
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f30c005
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 456
    :array_48de
    .array-data 4
        0x0
        0x0
        0x3ec3ffac    # 0.38281f
        0x3f67bfc6
    .end array-data

    :array_48ea
    .array-data 4
        0x3e9d805e
        0x3d43fe5d    # 0.04785f
        0x3f313fd1
        0x3f3cbfb1    # 0.7373f
    .end array-data

    .line 458
    :array_48f6
    .array-data 4
        0x0
        0x0
        0x3ec50093    # 0.38477f
        0x3f307fcc
    .end array-data

    :array_4902
    .array-data 4
        0x3ea4801f
        0x3f430015    # 0.76172f
        0x3f2dbff0
        0x3f73c01a
    .end array-data

    .line 459
    :array_490e
    .array-data 4
        0x3ec6002a    # 0.38672f
        0x0
        0x3f3e7ff6
        0x3e430015    # 0.19043f
    .end array-data

    :array_491a
    .array-data 4
        0x3ecb7fe1
        0x3cc7f77b    # 0.02441f
        0x3f18403a
        0x3ea2007e    # 0.31641f
    .end array-data

    .line 461
    :array_4926
    .array-data 4
        0x3f13c01a
        0x0
        0x3f463fbc    # 0.77441f
        0x3e957fb7
    .end array-data

    :array_4932
    .array-data 4
        0x3e46002a    # 0.19336f
        0x3e887fcc    # 0.2666f
        0x3eb78034    # 0.3584f
        0x3f34bfb1
    .end array-data

    .line 462
    :array_493e
    .array-data 4
        0x3ed2007e    # 0.41016f
        0x0
        0x3f13404f    # 0.5752f
        0x3ee0ff97    # 0.43945f
    .end array-data

    :array_494a
    .array-data 4
        0x3e9c0054    # 0.30469f
        0x3e897f63    # 0.26855f
        0x3f367ff6
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 463
    :array_4956
    .array-data 4
        0x0
        0x0
        0x3ed0ff97    # 0.4082f
        0x3f30403a
    .end array-data

    .line 464
    :array_4962
    .array-data 4
        0x3e47ff58    # 0.19531f
        0x3c1003ef    # 0.00879f
        0x3f34ffeb    # 0.70703f
        0x3f76ffc1    # 0.96484f
    .end array-data

    .line 466
    :array_496e
    .array-data 4
        0x0
        0x0
        0x3f030015    # 0.51172f
        0x3f74bfb1
    .end array-data

    :array_497a
    .array-data 4
        0x3f0f8034
        0x3f063fbc    # 0.52441f
        0x3f55bff0
        0x3f7a8049
    .end array-data

    .line 467
    :array_4986
    .array-data 4
        0x3f037fe1
        0x0
        0x3f49c044    # 0.78809f
        0x3ee87fcc    # 0.4541f
    .end array-data

    :array_4992
    .array-data 4
        0x3ea0ff97    # 0.31445f
        0x3cb7fe09    # 0.02246f
        0x3f228049
        0x3ec38088    # 0.38184f
    .end array-data

    .line 469
    :array_499e
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x3f04bfb1
        0x3f4e002a    # 0.80469f
        0x3f60c005
    .end array-data

    :array_49aa
    .array-data 4
        0x3e200000    # 0.15625f
        0x3eb87fcc
        0x3ec9003f    # 0.39258f
        0x3f607fcc
    .end array-data

    .line 470
    :array_49b6
    .array-data 4
        0x3ef800a8    # 0.48438f
        0x0
        0x3f387fcc    # 0.7207f
        0x3f043fe6    # 0.5166f
    .end array-data

    :array_49c2
    .array-data 4
        0x3e9c7f78    # 0.30566f
        0x3e950093    # 0.29102f
        0x3f49c044    # 0.78809f
        0x3f7abfdb
    .end array-data

    .line 471
    :array_49ce
    .array-data 4
        0x0
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f30403a
    .end array-data

    :array_49da
    .array-data 4
        0x3e987fcc
        0x3c70068e    # 0.01465f
        0x3f1ec02f
        0x3ef800a8    # 0.48438f
    .end array-data

    .line 473
    :array_49e6
    .array-data 4
        0x3f1bc01a    # 0.6084f
        0x0
        0x3f6e3fbc    # 0.93066f
        0x3ef08073
    .end array-data

    :array_49f2
    .array-data 4
        0x3f024010
        0x3e938088    # 0.28809f
        0x3f51c044    # 0.81934f
        0x3f5ec02f
    .end array-data

    .line 474
    :array_49fe
    .array-data 4
        0x0
        0x0
        0x3e9f0069    # 0.31055f
        0x3f14ffeb    # 0.58203f
    .end array-data

    :array_4a0a
    .array-data 4
        0x3e33ffac    # 0.17578f
        0x3eae7ff6
        0x3ef08073
        0x3f61c044    # 0.88184f
    .end array-data

    .line 475
    :array_4a16
    .array-data 4
        0x3ea00000    # 0.3125f
        0x0
        0x3f1b404f
        0x3f0a8049
    .end array-data

    :array_4a22
    .array-data 4
        0x3e930015    # 0.28711f
        0x3f2b404f
        0x3f35bff0
        0x3f7cbfb1    # 0.9873f
    .end array-data

    .line 476
    :array_4a2e
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3f0b0015    # 0.54297f
        0x3f3c3fe6
        0x3f5c801f
    .end array-data

    .line 477
    :array_4a3a
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e0f0069    # 0.13965f
        0x3f354025
        0x3f5c3fe6
    .end array-data

    .line 479
    :array_4a46
    .array-data 4
        0x0
        0x0
        0x3ed6809d    # 0.41895f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_4a52
    .array-data 4
        0x3f1d4025
        0x3e5cffeb    # 0.21582f
        0x3f52bfdb
        0x3f4fbfc6
    .end array-data

    .line 481
    :array_4a5e
    .array-data 4
        0x3eaf7f8d
        0x0
        0x3f0d4025
        0x3f187fcc    # 0.5957f
    .end array-data

    :array_4a6a
    .array-data 4
        0x3e950093    # 0.29102f
        0x3e0f0069    # 0.13965f
        0x3f21c044    # 0.63184f
        0x3f5d4025
    .end array-data

    .line 482
    :array_4a76
    .array-data 4
        0x0
        0x0
        0x3eae7ff6
        0x3f39800a
    .end array-data

    .line 483
    :array_4a82
    .array-data 4
        0x3e400000    # 0.1875f
        0x3dd5feda    # 0.10449f
        0x3f500000    # 0.8125f
        0x3f654025
    .end array-data

    .line 485
    :array_4a8e
    .array-data 4
        0x0
        0x0
        0x3f200000    # 0.625f
        0x3f4a8049
    .end array-data

    :array_4a9a
    .array-data 4
        0x3e39ffd6    # 0.18164f
        0x3dcc0054    # 0.09961f
        0x3f51003f    # 0.81641f
        0x3f493fd1
    .end array-data

    .line 487
    :array_4aa6
    .array-data 4
        0x0
        0x0
        0x3f228049
        0x3f2fbfc6
    .end array-data

    :array_4ab2
    .array-data 4
        0x3e8d805e
        0x3f573ffb
        0x3f38403a
        0x3f76002a    # 0.96094f
    .end array-data

    .line 488
    :array_4abe
    .array-data 4
        0x0
        0x3f30403a
        0x3ee30015    # 0.44336f
        0x3f4effc1    # 0.80859f
    .end array-data

    :array_4aca
    .array-data 4
        0x3e987fcc
        0x3dcffeb0    # 0.10156f
        0x3f35bff0
        0x3ee08073
    .end array-data

    .line 490
    :array_4ad6
    .array-data 4
        0x3f030015    # 0.51172f
        0x3ecf0069    # 0.4043f
        0x3f6c801f
        0x3f3dbff0
    .end array-data

    :array_4ae2
    .array-data 4
        0x3e350093    # 0.17676f
        0x3ecc0054    # 0.39844f
        0x3f2fbfc6
        0x3f66ffc1    # 0.90234f
    .end array-data

    .line 491
    :array_4aee
    .array-data 4
        0x0
        0x0
        0x3f028049
        0x3f01003f    # 0.50391f
    .end array-data

    :array_4afa
    .array-data 4
        0x3f1d7fb7
        0x3efd805e
        0x3f52bfdb
        0x3f65bff0
    .end array-data

    .line 492
    :array_4b06
    .array-data 4
        0x3f030015    # 0.51172f
        0x0
        0x3f38403a
        0x3ecdff82    # 0.40234f
    .end array-data

    .line 493
    :array_4b12
    .array-data 4
        0x3dd2007e    # 0.10254f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f6cbfb1    # 0.9248f
    .end array-data

    .line 495
    :array_4b1e
    .array-data 4
        0x0
        0x0
        0x3f4bc01a    # 0.7959f
        0x3f5abfdb
    .end array-data

    :array_4b2a
    .array-data 4
        0x3dcffeb0    # 0.10156f
        0x3d8ffeb0    # 0.07031f
        0x3f66002a    # 0.89844f
        0x3f4bc01a    # 0.7959f
    .end array-data

    .line 497
    :array_4b36
    .array-data 4
        0x0
        0x0
        0x3f4c0054    # 0.79688f
        0x3f39c044    # 0.72559f
    .end array-data

    :array_4b42
    .array-data 4
        0x3e978034    # 0.2959f
        0x3f33c01a
        0x3f328049
        0x3f72bfdb
    .end array-data

    .line 498
    :array_4b4e
    .array-data 4
        0x0
        0x3f3a4010
        0x3ecd805e
        0x3f793fd1
    .end array-data

    :array_4b5a
    .array-data 4
        0x3d9800a8    # 0.07422f
        0x3e7b00bd    # 0.24512f
        0x3ea97f63    # 0.33105f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 500
    :array_4b66
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x0
        0x3f16002a    # 0.58594f
        0x3f0b0015    # 0.54297f
    .end array-data

    :array_4b72
    .array-data 4
        0x3f28c005
        0x3e80ff97    # 0.25195f
        0x3f6cffeb    # 0.92578f
        0x3f49c044    # 0.78809f
    .end array-data

    .line 501
    :array_4b7e
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5abfdb
        0x3f093fd1
    .end array-data

    :array_4b8a
    .array-data 4
        0x3ea50093    # 0.32227f
        0x3da5fd8b    # 0.08105f
        0x3f263fbc    # 0.64941f
        0x3f6d4025
    .end array-data

    .line 502
    :array_4b96
    .array-data 4
        0x0
        0x0
        0x3ea78034
        0x3f587fcc    # 0.8457f
    .end array-data

    .line 503
    :array_4ba2
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d3c01a3    # 0.0459f
        0x3f44801f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 505
    :array_4bae
    .array-data 4
        0x0
        0x0
        0x3f09003f    # 0.53516f
        0x3f68403a
    .end array-data

    :array_4bba
    .array-data 4
        0x3e6dff82    # 0.23242f
        0x3d2bfdb5    # 0.04199f
        0x3f43404f    # 0.7627f
        0x3f2b0015    # 0.66797f
    .end array-data

    .line 507
    :array_4bc6
    .array-data 4
        0x0
        0x0
        0x3f07bfc6
        0x3f20403a
    .end array-data

    :array_4bd2
    .array-data 4
        0x3e897f63    # 0.26855f
        0x3f23c01a
        0x3f34801f
        0x3f74bfb1
    .end array-data

    .line 508
    :array_4bde
    .array-data 4
        0x3f08403a
        0x0
        0x3f780000    # 0.96875f
        0x3ea2007e    # 0.31641f
    .end array-data

    :array_4bea
    .array-data 4
        0x3eb800a8    # 0.35938f
        0x3d2400fc    # 0.04004f
        0x3f213fd1
        0x3e93ffac    # 0.28906f
    .end array-data

    .line 510
    :array_4bf6
    .array-data 4
        0x3f11c044    # 0.56934f
        0x0
        0x3f56ffc1    # 0.83984f
        0x3e7eff19    # 0.24902f
    .end array-data

    :array_4c02
    .array-data 4
        0x3f1d4025
        0x3e9e7ff6
        0x3f45bff0
        0x3f5effc1    # 0.87109f
    .end array-data

    .line 511
    :array_4c0e
    .array-data 4
        0x3ed1800a
        0x0
        0x3f113fd1
        0x3f0fbfc6
    .end array-data

    :array_4c1a
    .array-data 4
        0x3e6a0126    # 0.22852f
        0x3e89ffd6    # 0.26953f
        0x3f22bfdb
        0x3f74bfb1
    .end array-data

    .line 512
    :array_4c26
    .array-data 4
        0x0
        0x0
        0x3ed08073
        0x3f2fbfc6
    .end array-data

    .line 513
    :array_4c32
    .array-data 4
        0x3ea00000    # 0.3125f
        0x3cf7f8cb    # 0.03027f
        0x3f4c801f
        0x3f79800a
    .end array-data

    .line 515
    :array_4c3e
    .array-data 4
        0x0
        0x0
        0x3ef9003f    # 0.48633f
        0x3f71c044    # 0.94434f
    .end array-data

    :array_4c4a
    .array-data 4
        0x3e350093    # 0.17676f
        0x3f0b7fe1
        0x3ed1800a
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 516
    :array_4c56
    .array-data 4
        0x3ef9ffd6    # 0.48828f
        0x0
        0x3f387fcc    # 0.7207f
        0x3ed30015    # 0.41211f
    .end array-data

    :array_4c62
    .array-data 4
        0x3edaff6d    # 0.42773f
        0x3c1003ef    # 0.00879f
        0x3f26c02f
        0x3ec9003f    # 0.39258f
    .end array-data

    .line 518
    :array_4c6e
    .array-data 4
        0x3f00c005
        0x3f09800a
        0x3f39ffd6    # 0.72656f
        0x3f6bc01a    # 0.9209f
    .end array-data

    :array_4c7a
    .array-data 4
        0x3e350093    # 0.17676f
        0x3e83ffac    # 0.25781f
        0x3ef2007e    # 0.47266f
        0x3f4b0015    # 0.79297f
    .end array-data

    .line 519
    :array_4c86
    .array-data 4
        0x3f00c005
        0x0
        0x3f4c801f
        0x3f09003f    # 0.53516f
    .end array-data

    :array_4c92
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x3ec00000    # 0.375f
        0x3f524010
        0x3f7c801f
    .end array-data

    .line 520
    :array_4c9e
    .array-data 4
        0x0
        0x0
        0x3f00403a
        0x3f1c801f
    .end array-data

    :array_4caa
    .array-data 4
        0x3ec57fb7
        0x3c5013a9    # 0.0127f
        0x3f14bfb1
        0x3ed57fb7
    .end array-data

    .line 522
    :array_4cb6
    .array-data 4
        0x3f1f3ffb
        0x0
        0x3f513fd1
        0x3ecf0069    # 0.4043f
    .end array-data

    :array_4cc2
    .array-data 4
        0x3ef50093    # 0.47852f
        0x3e8c7f78    # 0.27441f
        0x3f500000    # 0.8125f
        0x3f343fe6    # 0.7041f
    .end array-data

    .line 523
    :array_4cce
    .array-data 4
        0x3e927fa2
        0x0
        0x3f1ec02f
        0x3edc0054    # 0.42969f
    .end array-data

    :array_4cda
    .array-data 4
        0x3e4100e7    # 0.18848f
        0x3eab7fe1
        0x3ef2007e    # 0.47266f
        0x3f628049
    .end array-data

    .line 524
    :array_4ce6
    .array-data 4
        0x0
        0x0
        0x3e91800a
        0x3f0cbfb1    # 0.5498f
    .end array-data

    :array_4cf2
    .array-data 4
        0x3ed30015    # 0.41211f
        0x3f15bff0
        0x3f36c02f
        0x3f7cffeb    # 0.98828f
    .end array-data

    .line 525
    :array_4cfe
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
    .line 31
    return-object p0
.end method

.method private static m(Ljava/lang/String;)[J
    .registers 9

    .prologue
    const/16 v7, 0x10

    const/4 v6, 0x4

    .line 34
    new-array v1, v6, [J

    .line 35
    const/4 v0, 0x0

    :goto_6
    if-ge v0, v6, :cond_2f

    .line 36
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

    .line 35
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 37
    :cond_2f
    return-object v1
.end method
