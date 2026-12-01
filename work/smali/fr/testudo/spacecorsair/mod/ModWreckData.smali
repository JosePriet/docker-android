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

    fill-array-data v6, :array_65c

    .line 42
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_668

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c03fe7ffe7ffe7ffe7ffe7ffe7ffe3ffc1ff80ff00ff007e007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_674

    .line 43
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_680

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

    fill-array-data v6, :array_68c

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_698

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c007f727ffc7ff83ff83ffc1ff80fe00fe00ff00fe007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_6a4

    .line 46
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_6b0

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

    fill-array-data v6, :array_6bc

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_6c8

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000077b67ffe3ffc0ff83fe83ff83ff81ff81ff01ff00ff00ff00d2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_6d4

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_6e0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff81ff87ff27ff27ff647fe47fe7ffe7ffe7ffe7ffe7ffe7ffc3ffc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_6ec

    .line 50
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_6f8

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

    fill-array-data v6, :array_704

    .line 53
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_710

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

    fill-array-data v6, :array_71c

    .line 55
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_728

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001e60fe7ffc3ffc3ffc1ff81ff00ff007e007e007c003c0038001000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_734

    .line 56
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_740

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

    const-string v1, "bastion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_74c

    .line 59
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_758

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

    fill-array-data v6, :array_764

    .line 61
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_770

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018019e07bf77ff27fe23ff03ff03ffc1ff80ff00ff007e003c000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_77c

    .line 62
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_788

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001818381c3e7c7e7efe7efffe73fe63fe61fe707e723e243c040c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 57
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "bulldog"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_794

    .line 65
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_7a0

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

    fill-array-data v6, :array_7ac

    .line 67
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_7b8

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000001c00fc0dfe3ffe7ffeffff7fff7ffe7ffc1ff81ff00fe007e003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_7c4

    .line 68
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_7d0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0db01ff83ffc4ffe47f66fe27fc27fc63fec7ffe7ffe7ffe3ffc1ff80f800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 63
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "cobalt"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_7dc

    .line 71
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_7e8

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

    fill-array-data v6, :array_7f4

    .line 73
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_800

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06000f801f803fe03fc83ffc7ffe7ffe7ffe33fc13f803e007e007c003c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_80c

    .line 74
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_818

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00003f007f807fc07fc07ff03ffc1ffc3ffe1ffe01fe00fe00fc003800380000"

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

    const-string v1, "hornet"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_824

    .line 77
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_830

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

    fill-array-data v6, :array_83c

    .line 79
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_848

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000471c27fe27ffe7ffe3ffc3ffc11f809f007e003c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_854

    .line 80
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_860

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ee00ff01ff03ff83ffc7ffc7ffc7ffc7ffe3ffe7cfe783e583018200000"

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

    const-string v1, "monolith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_86c

    .line 83
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_878

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006007e03fc1fe87ff87ff03ff01fe00fc00fc00fc00780078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_884

    .line 84
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_890

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e007e03fe3ffefffe7ffe7ffe7ffe7ffc7ff07fc07f00380030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_89c

    .line 85
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_8a8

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

    fill-array-data v6, :array_8b4

    .line 87
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_8c0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007ede7ffe7ffe7ffc3ffc1ff81ff81ff80ff00ff007e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_8cc

    .line 88
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_8d8

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007f807fe07fa07fa07fe0ffe1ffe7ffe7ffc7ffe7ffc7ffc3fc81fd00300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_8e4

    .line 89
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_8f0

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

    fill-array-data v6, :array_8fc

    .line 91
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_908

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000037e1fe47fe467fc3ffc1ff017f00fd00fe007e007c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_914

    .line 92
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_920

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000078fc7ffe7ffe0ffe0ffe5ffe7ffe7ffc3ffe0ffe7ffe3ffe1ff81f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_92c

    .line 93
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_938

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fde1e7e3e3e3ffe1ffc1ffc3ffc7ffc7ff83ff03ff83ff03fe00bc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_944

    .line 94
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_950

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000005401ff01ffc3ffc7ffc7ffe7ffeffceffcfffde7ffe7ffe3fb81d100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 81
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "mule"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_95c

    .line 97
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_968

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

    fill-array-data v6, :array_974

    .line 99
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_980

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000073de7fc27f867fce7ffe7ffe7ffe7ffe3ffc07e007e00ff007e003800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_98c

    .line 100
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_998

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001ff83ff87ffc7ffc7ffefffefffe07ff07fe013e001e001e001c00300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 95
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "raven"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_9a4

    .line 103
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_9b0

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

    fill-array-data v6, :array_9bc

    .line 105
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_9c8

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "24007e007f003f427ffc7ff03fc07f807c807d003e003c001c00180008000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_9d4

    .line 106
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_9e0

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00004000600070047c1c3ffe3ffe1ffc03f801f800f8007e001c001c00080000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 101
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "seraph"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_9ec

    .line 109
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_9f8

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

    fill-array-data v6, :array_a04

    .line 111
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_a10

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0024003c203c1c7e0ffe07fe03fe01fe00de005e003c003c0018001800000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_a1c

    .line 112
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_a28

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001c007801f007f00fe03fc03f803f003e007c003c00380020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 107
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "tidewarden"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_a34

    .line 115
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_a40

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

    fill-array-data v6, :array_a4c

    .line 117
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_a58

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "01001f801fe01f1c0c0c38607dc07fc07ff03ffc1ffc0ffc07f800f000300000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_a64

    .line 118
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_a70

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "06407ff07ffe1ffe1e3c1c3e3f3e1ffe07fe0ffe0ffe1ffc1f880f0007000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 113
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    return-void

    .line 40
    nop

    :array_65c
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3dd4024b    # 0.10352f
        0x3f287fcc    # 0.6582f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 42
    :array_668
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3f207fcc
    .end array-data

    :array_674
    .array-data 4
        0x3ebf7f8d
        0x3f26002a    # 0.64844f
        0x3f24ffeb    # 0.64453f
        0x3f69c044    # 0.91309f
    .end array-data

    .line 43
    :array_680
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f173ffb
        0x3e878034
    .end array-data

    :array_68c
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3dd4024b    # 0.10352f
        0x3f29800a
        0x3f01c044    # 0.50684f
    .end array-data

    .line 45
    :array_698
    .array-data 4
        0x0
        0x0
        0x3eaa8049
        0x3f4e7ff6
    .end array-data

    :array_6a4
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f07bfc6
        0x3f2a4010
        0x3f6a4010
    .end array-data

    .line 46
    :array_6b0
    .array-data 4
        0x3eab7fe1
        0x0
        0x3f29ffd6    # 0.66406f
        0x3f44ffeb    # 0.76953f
    .end array-data

    :array_6bc
    .array-data 4
        0x3ec00000    # 0.375f
        0x3db1fddf    # 0.08691f
        0x3f1f3ffb
        0x3ea7ff58    # 0.32812f
    .end array-data

    .line 48
    :array_6c8
    .array-data 4
        0x3ea97f63    # 0.33105f
        0x0
        0x3f13ffac    # 0.57812f
        0x3ef6ffc1    # 0.48242f
    .end array-data

    :array_6d4
    .array-data 4
        0x3eaaff6d    # 0.33398f
        0x3eb9003f    # 0.36133f
        0x3f29c044    # 0.66309f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 49
    :array_6e0
    .array-data 4
        0x0
        0x0
        0x3ea87fcc    # 0.3291f
        0x3f3cffeb    # 0.73828f
    .end array-data

    :array_6ec
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3f43c01a
        0x3f207fcc
        0x3f6d7fb7
    .end array-data

    .line 50
    :array_6f8
    .array-data 4
        0x3f14801f
        0x0
        0x3f587fcc    # 0.8457f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 51
    :array_704
    .array-data 4
        0x3e1e00d2    # 0.1543f
        0x3d1800a8    # 0.03711f
        0x3f587fcc    # 0.8457f
        0x3f73ffac    # 0.95312f
    .end array-data

    .line 53
    :array_710
    .array-data 4
        0x0
        0x0
        0x3f31003f    # 0.69141f
        0x3f6a8049
    .end array-data

    :array_71c
    .array-data 4
        0x3ecaff6d    # 0.39648f
        0x3cdff823    # 0.02734f
        0x3f19800a
        0x3ea00000    # 0.3125f
    .end array-data

    .line 55
    :array_728
    .array-data 4
        0x3f3cffeb    # 0.73828f
        0x0
        0x3f71003f    # 0.94141f
        0x3e92007e    # 0.28516f
    .end array-data

    :array_734
    .array-data 4
        0x3e07ff58    # 0.13281f
        0x3ea9003f    # 0.33008f
        0x3f5e002a    # 0.86719f
        0x3f780000    # 0.96875f
    .end array-data

    .line 56
    :array_740
    .array-data 4
        0x0
        0x0
        0x3f3c0054    # 0.73438f
        0x3f237fe1
    .end array-data

    .line 57
    :array_74c
    .array-data 4
        0x3e5cffeb    # 0.21582f
        0x3e19ffd6    # 0.15039f
        0x3f48c005
        0x3f59003f    # 0.84766f
    .end array-data

    .line 59
    :array_758
    .array-data 4
        0x0
        0x0
        0x3f11800a
        0x3f328049
    .end array-data

    :array_764
    .array-data 4
        0x3e66002a    # 0.22461f
        0x3df00150    # 0.11719f
        0x3f47bfc6
        0x3f19003f    # 0.59766f
    .end array-data

    .line 61
    :array_770
    .array-data 4
        0x0
        0x0
        0x3f0e3fbc    # 0.55566f
        0x3ef6002a    # 0.48047f
    .end array-data

    :array_77c
    .array-data 4
        0x3e56ffc1    # 0.20996f
        0x3f130015    # 0.57422f
        0x3f4a4010
        0x3f64ffeb    # 0.89453f
    .end array-data

    .line 62
    :array_788
    .array-data 4
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f14801f
        0x3f4d7fb7
    .end array-data

    .line 63
    :array_794
    .array-data 4
        0x3ea2007e    # 0.31641f
        0x3e12007e    # 0.14258f
        0x3f2ec02f
        0x3f5c0054    # 0.85938f
    .end array-data

    .line 65
    :array_7a0
    .array-data 4
        0x0
        0x0
        0x3ebb7fe1
        0x3f378034    # 0.7168f
    .end array-data

    :array_7ac
    .array-data 4
        0x3eb97f63    # 0.3623f
        0x3e150093    # 0.14551f
        0x3f263fbc    # 0.64941f
        0x3eccffeb    # 0.40039f
    .end array-data

    .line 67
    :array_7b8
    .array-data 4
        0x3ec30015    # 0.38086f
        0x0
        0x3f2b0015    # 0.66797f
        0x3e827fa2
    .end array-data

    :array_7c4
    .array-data 4
        0x3e9f0069    # 0.31055f
        0x3ec0ff97    # 0.37695f
        0x3f307fcc
        0x3f628049
    .end array-data

    .line 68
    :array_7d0
    .array-data 4
        0x0
        0x0
        0x3ec2007e    # 0.37891f
        0x3f01ffd6    # 0.50781f
    .end array-data

    .line 69
    :array_7dc
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f430015    # 0.76172f
        0x3f74ffeb    # 0.95703f
    .end array-data

    .line 71
    :array_7e8
    .array-data 4
        0x0
        0x0
        0x3f06002a    # 0.52344f
        0x3f6b0015    # 0.91797f
    .end array-data

    :array_7f4
    .array-data 4
        0x3e73ffac    # 0.23828f
        0x3d1ffd61    # 0.03906f
        0x3f428049
        0x3f730015    # 0.94922f
    .end array-data

    .line 73
    :array_800
    .array-data 4
        0x0
        0x0
        0x3f057fb7
        0x3f69003f    # 0.91016f
    .end array-data

    :array_80c
    .array-data 4
        0x3e200000    # 0.15625f
        0x3f26ffc1    # 0.65234f
        0x3ec3ffac    # 0.38281f
        0x3f757fb7
    .end array-data

    .line 74
    :array_818
    .array-data 4
        0x3f067ff6
        0x0
        0x3f407fcc
        0x3e9cffeb    # 0.30664f
    .end array-data

    .line 75
    :array_824
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3d280496    # 0.04102f
        0x3f3b0015    # 0.73047f
        0x3f74801f
    .end array-data

    .line 77
    :array_830
    .array-data 4
        0x0
        0x0
        0x3eecffeb    # 0.46289f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_83c
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3cf0068e    # 0.0293f
        0x3f3b7fe1
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 79
    :array_848
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f2a8049
    .end array-data

    :array_854
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f34801f
        0x3f280000    # 0.65625f
        0x3f778034    # 0.9668f
    .end array-data

    .line 80
    :array_860
    .array-data 4
        0x3ef2007e    # 0.47266f
        0x0
        0x3f4e002a    # 0.80469f
        0x3e86002a    # 0.26172f
    .end array-data

    .line 81
    :array_86c
    .array-data 4
        0x3e89ffd6    # 0.26953f
        0x3cf7f8cb    # 0.03027f
        0x3f2cffeb    # 0.67578f
        0x3eed805e
    .end array-data

    .line 83
    :array_878
    .array-data 4
        0x0
        0x0
        0x3ed00000    # 0.40625f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_884
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3eb57fb7
        0x3f40c005
        0x3f36ffc1    # 0.71484f
    .end array-data

    .line 84
    :array_890
    .array-data 4
        0x3ed0ff97    # 0.4082f
        0x0
        0x3f6cbfb1    # 0.9248f
        0x3eb87fcc
    .end array-data

    :array_89c
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3f23ffac    # 0.64062f
        0x3f43ffac    # 0.76562f
        0x3f7a4010
    .end array-data

    .line 85
    :array_8a8
    .array-data 4
        0x0
        0x3edf0069    # 0.43555f
        0x3f07bfc6
        0x3f45bff0
    .end array-data

    :array_8b4
    .array-data 4
        0x3ecb7fe1
        0x3cf0068e    # 0.0293f
        0x3f1a4010
        0x3e7cffeb    # 0.24707f
    .end array-data

    .line 87
    :array_8c0
    .array-data 4
        0x3f1effc1    # 0.62109f
        0x0
        0x3f537fe1
        0x3e5eff19    # 0.21777f
    .end array-data

    :array_8cc
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3e8a8049
        0x3f2e3fbc    # 0.68066f
        0x3f754025
    .end array-data

    .line 88
    :array_8d8
    .array-data 4
        0x0
        0x0
        0x3ee3ffac    # 0.44531f
        0x3f300000    # 0.6875f
    .end array-data

    :array_8e4
    .array-data 4
        0x3f193fd1
        0x3f21800a
        0x3f454025
        0x3f6e002a    # 0.92969f
    .end array-data

    .line 89
    :array_8f0
    .array-data 4
        0x3ee50093    # 0.44727f
        0x0
        0x3f1e7ff6
        0x3e99003f    # 0.29883f
    .end array-data

    :array_8fc
    .array-data 4
        0x3eaa8049
        0x3cf7f8cb    # 0.03027f
        0x3f28403a
        0x3ec08073
    .end array-data

    .line 91
    :array_908
    .array-data 4
        0x3f028049
        0x0
        0x3f557fb7
        0x3eb0ff97    # 0.3457f
    .end array-data

    :array_914
    .array-data 4
        0x3ecc7f78    # 0.39941f
        0x3eb6ffc1    # 0.35742f
        0x3f3f3ffb
        0x3f407fcc
    .end array-data

    .line 92
    :array_920
    .array-data 4
        0x0
        0x0
        0x3eb2007e    # 0.34766f
        0x3ec9ffd6    # 0.39453f
    .end array-data

    :array_92c
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x3ec9ffd6    # 0.39453f
        0x3ec38088    # 0.38184f
        0x3f43c01a
    .end array-data

    .line 93
    :array_938
    .array-data 4
        0x3eb30015    # 0.34961f
        0x0
        0x3f01ffd6    # 0.50781f
        0x3ebd805e
    .end array-data

    :array_944
    .array-data 4
        0x3e830015    # 0.25586f
        0x3f413fd1
        0x3f3b404f
        0x3f77bfc6
    .end array-data

    .line 94
    :array_950
    .array-data 4
        0x0
        0x3ecaff6d    # 0.39648f
        0x3ef38088    # 0.47559f
        0x3f1c0054    # 0.60938f
    .end array-data

    .line 95
    :array_95c
    .array-data 4
        0x3e8c0054    # 0.27344f
        0x3da7ff58    # 0.08203f
        0x3f2f8034
        0x3f6c3fe6
    .end array-data

    .line 97
    :array_968
    .array-data 4
        0x0
        0x0
        0x3ed30015    # 0.41211f
        0x3f573ffb
    .end array-data

    :array_974
    .array-data 4
        0x3ea7ff58    # 0.32812f
        0x3dd800a8    # 0.10547f
        0x3f2b7fe1
        0x3f48403a
    .end array-data

    .line 99
    :array_980
    .array-data 4
        0x0
        0x0
        0x3eaf0069    # 0.3418f
        0x3f2d4025
    .end array-data

    :array_98c
    .array-data 4
        0x3eaa8049
        0x3f48403a
        0x3f25bff0
        0x3f74801f
    .end array-data

    .line 100
    :array_998
    .array-data 4
        0x3eb00000    # 0.34375f
        0x0
        0x3f287fcc    # 0.6582f
        0x3e30ff97    # 0.17285f
    .end array-data

    .line 101
    :array_9a4
    .array-data 4
        0x3d8c0054    # 0.06836f
        0x3d1ffd61    # 0.03906f
        0x3f6e7ff6
        0x3f757fb7
    .end array-data

    .line 103
    :array_9b0
    .array-data 4
        0x0
        0x0
        0x3f5cffeb    # 0.86328f
        0x3f6b7fe1
    .end array-data

    :array_9bc
    .array-data 4
        0x3d8ffeb0    # 0.07031f
        0x3d280496    # 0.04102f
        0x3f278034    # 0.6543f
        0x3f74801f
    .end array-data

    .line 105
    :array_9c8
    .array-data 4
        0x0
        0x0
        0x3f157fb7
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_9d4
    .array-data 4
        0x3f26ffc1    # 0.65234f
        0x3eecffeb    # 0.46289f
        0x3f6d7fb7
        0x3f61003f    # 0.87891f
    .end array-data

    .line 106
    :array_9e0
    .array-data 4
        0x3f167ff6
        0x0
        0x3f5cffeb    # 0.86328f
        0x3ed50093    # 0.41602f
    .end array-data

    .line 107
    :array_9ec
    .array-data 4
        0x3d9bff04    # 0.07617f
        0x3df7fe09    # 0.12109f
        0x3f6b404f
        0x3f607fcc
    .end array-data

    .line 109
    :array_9f8
    .array-data 4
        0x0
        0x0
        0x3f57bfc6
        0x3f41800a
    .end array-data

    :array_a04
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3e0ffeb0    # 0.14062f
        0x3f6a8049
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 111
    :array_a10
    .array-data 4
        0x0
        0x0
        0x3f0e002a    # 0.55469f
        0x3f36ffc1    # 0.71484f
    .end array-data

    :array_a1c
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3ed4801f
        0x3eb3ffac    # 0.35156f
        0x3f51800a
    .end array-data

    .line 112
    :array_a28
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f61800a
        0x3ece7ff6
    .end array-data

    .line 113
    :array_a34
    .array-data 4
        0x3e93ffac    # 0.28906f
        0x3e0f0069    # 0.13965f
        0x3f354025
        0x3f5c3fe6
    .end array-data

    .line 115
    :array_a40
    .array-data 4
        0x0
        0x0
        0x3ed6809d    # 0.41895f
        0x3f387fcc    # 0.7207f
    .end array-data

    :array_a4c
    .array-data 4
        0x3f1d4025
        0x3e5cffeb    # 0.21582f
        0x3f52bfdb
        0x3f4fbfc6
    .end array-data

    .line 117
    :array_a58
    .array-data 4
        0x3eaf7f8d
        0x0
        0x3f0d4025
        0x3f187fcc    # 0.5957f
    .end array-data

    :array_a64
    .array-data 4
        0x3e950093    # 0.29102f
        0x3e0f0069    # 0.13965f
        0x3f21c044    # 0.63184f
        0x3f5d4025
    .end array-data

    .line 118
    :array_a70
    .array-data 4
        0x0
        0x0
        0x3eae7ff6
        0x3f39800a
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
