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

    fill-array-data v6, :array_3aa

    .line 42
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3b6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000003c03fe7ffe7ffe7ffe7ffe7ffe7ffe3ffc1ff80ff00ff007e007e00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3c2

    .line 43
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3ce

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

    fill-array-data v6, :array_3da

    .line 45
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3e6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007c007f727ffc7ff83ff83ffc1ff80fe00fe00ff00fe007e007e002400000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_3f2

    .line 46
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_3fe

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

    fill-array-data v6, :array_40a

    .line 48
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_416

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000077b67ffe3ffc0ff83fe83ff83ff81ff81ff01ff00ff00ff00d2004000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_422

    .line 49
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_42e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ff81ff87ff27ff27ff647fe47fe7ffe7ffe7ffe7ffe7ffe7ffc3ffc0000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_43a

    .line 50
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_446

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

    const-string v1, "bastion"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_452

    .line 53
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_45e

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

    fill-array-data v6, :array_46a

    .line 55
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_476

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000018019e07bf77ff27fe23ff03ff03ffc1ff80ff00ff007e003c000c00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_482

    .line 56
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_48e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00001818381c3e7c7e7efe7efffe73fe63fe61fe707e723e243c040c00080000"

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

    const-string v1, "hornet"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_49a

    .line 59
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4a6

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

    fill-array-data v6, :array_4b2

    .line 61
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4be

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000471c27fe27ffe7ffe3ffc3ffc11f809f007e003c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4ca

    .line 62
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4d6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000ee00ff01ff03ff83ffc7ffc7ffc7ffc7ffe3ffe7cfe783e583018200000"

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

    const-string v1, "monolith"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v13, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v13, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4e2

    .line 65
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_4ee

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006007e03fc1fe87ff87ff03ff01fe00fc00fc00fc00780078003000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_4fa

    .line 66
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_506

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000000e007e03fe3ffefffe7ffe7ffe7ffe7ffc7ff07fc07f00380030000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_512

    .line 67
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_51e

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

    fill-array-data v6, :array_52a

    .line 69
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_536

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00007ede7ffe7ffe7ffc3ffc1ff81ff81ff80ff00ff007e007e003c000000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_542

    .line 70
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_54e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000007f807fe07fa07fa07fe0ffe1ffe7ffe7ffc7ffe7ffc7ffc3fc81fd00300"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_55a

    .line 71
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_566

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

    fill-array-data v6, :array_572

    .line 73
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_57e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0000037e1fe47fe467fc3ffc1ff017f00fd00fe007e007c003c0038001800000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_58a

    .line 74
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_596

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000078fc7ffe7ffe0ffe0ffe5ffe7ffe7ffc3ffe0ffe7ffe3ffe1ff81f000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_5a2

    .line 75
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_5ae

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000fde1e7e3e3e3ffe1ffc1ffc3ffc7ffc7ff83ff03ff83ff03fe00bc00000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v12

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_5ba

    .line 76
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_5c6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "000005401ff01ffc3ffc7ffc7ffe7ffeffceffcfffde7ffe7ffe3fb81d100000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v13

    aput-object v4, v3, v12

    invoke-direct {v2, v3, v11}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 63
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModWreckData;->HULLS:Ljava/util/HashMap;

    const-string v1, "seraph"

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;

    new-array v3, v12, [[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v4, v11, [Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_5d2

    .line 79
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_5de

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

    fill-array-data v6, :array_5ea

    .line 81
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_5f6

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "0024003c203c1c7e0ffe07fe03fe01fe00de005e003c003c0018001800000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v10

    new-instance v5, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    new-array v6, v9, [F

    fill-array-data v6, :array_602

    .line 82
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v6

    new-array v7, v9, [F

    fill-array-data v7, :array_60e

    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModWreckData;->f([F)[F

    move-result-object v7

    const-string v8, "00000006001c007801f007f00fe03fc03f803f003e007c003c00380020000000"

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModWreckData;->m(Ljava/lang/String;)[J

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;-><init>([F[F[J)V

    aput-object v5, v4, v11

    aput-object v4, v3, v11

    invoke-direct {v2, v3, v10}, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;-><init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V

    .line 77
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    return-void

    .line 40
    nop

    :array_3aa
    .array-data 4
        0x3eadff82    # 0.33984f
        0x3dd4024b    # 0.10352f
        0x3f287fcc    # 0.6582f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 42
    :array_3b6
    .array-data 4
        0x0
        0x0
        0x3ea30015    # 0.31836f
        0x3f207fcc
    .end array-data

    :array_3c2
    .array-data 4
        0x3ebf7f8d
        0x3f26002a    # 0.64844f
        0x3f24ffeb    # 0.64453f
        0x3f69c044    # 0.91309f
    .end array-data

    .line 43
    :array_3ce
    .array-data 4
        0x3ea3ffac    # 0.32031f
        0x0
        0x3f173ffb
        0x3e878034
    .end array-data

    :array_3da
    .array-data 4
        0x3ea87fcc    # 0.3291f
        0x3dd4024b    # 0.10352f
        0x3f29800a
        0x3f01c044    # 0.50684f
    .end array-data

    .line 45
    :array_3e6
    .array-data 4
        0x0
        0x0
        0x3eaa8049
        0x3f4e7ff6
    .end array-data

    :array_3f2
    .array-data 4
        0x3eac0054    # 0.33594f
        0x3f07bfc6
        0x3f2a4010
        0x3f6a4010
    .end array-data

    .line 46
    :array_3fe
    .array-data 4
        0x3eab7fe1
        0x0
        0x3f29ffd6    # 0.66406f
        0x3f44ffeb    # 0.76953f
    .end array-data

    :array_40a
    .array-data 4
        0x3ec00000    # 0.375f
        0x3db1fddf    # 0.08691f
        0x3f1f3ffb
        0x3ea7ff58    # 0.32812f
    .end array-data

    .line 48
    :array_416
    .array-data 4
        0x3ea97f63    # 0.33105f
        0x0
        0x3f13ffac    # 0.57812f
        0x3ef6ffc1    # 0.48242f
    .end array-data

    :array_422
    .array-data 4
        0x3eaaff6d    # 0.33398f
        0x3eb9003f    # 0.36133f
        0x3f29c044    # 0.66309f
        0x3f3b0015    # 0.73047f
    .end array-data

    .line 49
    :array_42e
    .array-data 4
        0x0
        0x0
        0x3ea87fcc    # 0.3291f
        0x3f3cffeb    # 0.73828f
    .end array-data

    :array_43a
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3f43c01a
        0x3f207fcc
        0x3f6d7fb7
    .end array-data

    .line 50
    :array_446
    .array-data 4
        0x3f14801f
        0x0
        0x3f587fcc    # 0.8457f
        0x3ea6ffc1    # 0.32617f
    .end array-data

    .line 51
    :array_452
    .array-data 4
        0x3e5cffeb    # 0.21582f
        0x3e19ffd6    # 0.15039f
        0x3f48c005
        0x3f59003f    # 0.84766f
    .end array-data

    .line 53
    :array_45e
    .array-data 4
        0x0
        0x0
        0x3f11800a
        0x3f328049
    .end array-data

    :array_46a
    .array-data 4
        0x3e66002a    # 0.22461f
        0x3df00150    # 0.11719f
        0x3f47bfc6
        0x3f19003f    # 0.59766f
    .end array-data

    .line 55
    :array_476
    .array-data 4
        0x0
        0x0
        0x3f0e3fbc    # 0.55566f
        0x3ef6002a    # 0.48047f
    .end array-data

    :array_482
    .array-data 4
        0x3e56ffc1    # 0.20996f
        0x3f130015    # 0.57422f
        0x3f4a4010
        0x3f64ffeb    # 0.89453f
    .end array-data

    .line 56
    :array_48e
    .array-data 4
        0x0
        0x3ef6ffc1    # 0.48242f
        0x3f14801f
        0x3f4d7fb7
    .end array-data

    .line 57
    :array_49a
    .array-data 4
        0x3e89003f    # 0.26758f
        0x3d280496    # 0.04102f
        0x3f3b0015    # 0.73047f
        0x3f74801f
    .end array-data

    .line 59
    :array_4a6
    .array-data 4
        0x0
        0x0
        0x3eecffeb    # 0.46289f
        0x3f69ffd6    # 0.91406f
    .end array-data

    :array_4b2
    .array-data 4
        0x3e86ffc1    # 0.26367f
        0x3cf0068e    # 0.0293f
        0x3f3b7fe1
        0x3f31ffd6    # 0.69531f
    .end array-data

    .line 61
    :array_4be
    .array-data 4
        0x0
        0x0
        0x3ef00000    # 0.46875f
        0x3f2a8049
    .end array-data

    :array_4ca
    .array-data 4
        0x3ea6002a    # 0.32422f
        0x3f34801f
        0x3f280000    # 0.65625f
        0x3f778034    # 0.9668f
    .end array-data

    .line 62
    :array_4d6
    .array-data 4
        0x3ef2007e    # 0.47266f
        0x0
        0x3f4e002a    # 0.80469f
        0x3e86002a    # 0.26172f
    .end array-data

    .line 63
    :array_4e2
    .array-data 4
        0x3e89ffd6    # 0.26953f
        0x3cf7f8cb    # 0.03027f
        0x3f2cffeb    # 0.67578f
        0x3eed805e
    .end array-data

    .line 65
    :array_4ee
    .array-data 4
        0x0
        0x0
        0x3ed00000    # 0.40625f
        0x3eddff82    # 0.43359f
    .end array-data

    :array_4fa
    .array-data 4
        0x3e72007e    # 0.23633f
        0x3eb57fb7
        0x3f40c005
        0x3f36ffc1    # 0.71484f
    .end array-data

    .line 66
    :array_506
    .array-data 4
        0x3ed0ff97    # 0.4082f
        0x0
        0x3f6cbfb1    # 0.9248f
        0x3eb87fcc
    .end array-data

    :array_512
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3f23ffac    # 0.64062f
        0x3f43ffac    # 0.76562f
        0x3f7a4010
    .end array-data

    .line 67
    :array_51e
    .array-data 4
        0x0
        0x3edf0069    # 0.43555f
        0x3f07bfc6
        0x3f45bff0
    .end array-data

    :array_52a
    .array-data 4
        0x3ecb7fe1
        0x3cf0068e    # 0.0293f
        0x3f1a4010
        0x3e7cffeb    # 0.24707f
    .end array-data

    .line 69
    :array_536
    .array-data 4
        0x3f1effc1    # 0.62109f
        0x0
        0x3f537fe1
        0x3e5eff19    # 0.21777f
    .end array-data

    :array_542
    .array-data 4
        0x3e70ff97    # 0.23535f
        0x3e8a8049
        0x3f2e3fbc    # 0.68066f
        0x3f754025
    .end array-data

    .line 70
    :array_54e
    .array-data 4
        0x0
        0x0
        0x3ee3ffac    # 0.44531f
        0x3f300000    # 0.6875f
    .end array-data

    :array_55a
    .array-data 4
        0x3f193fd1
        0x3f21800a
        0x3f454025
        0x3f6e002a    # 0.92969f
    .end array-data

    .line 71
    :array_566
    .array-data 4
        0x3ee50093    # 0.44727f
        0x0
        0x3f1e7ff6
        0x3e99003f    # 0.29883f
    .end array-data

    :array_572
    .array-data 4
        0x3eaa8049
        0x3cf7f8cb    # 0.03027f
        0x3f28403a
        0x3ec08073
    .end array-data

    .line 73
    :array_57e
    .array-data 4
        0x3f028049
        0x0
        0x3f557fb7
        0x3eb0ff97    # 0.3457f
    .end array-data

    :array_58a
    .array-data 4
        0x3ecc7f78    # 0.39941f
        0x3eb6ffc1    # 0.35742f
        0x3f3f3ffb
        0x3f407fcc
    .end array-data

    .line 74
    :array_596
    .array-data 4
        0x0
        0x0
        0x3eb2007e    # 0.34766f
        0x3ec9ffd6    # 0.39453f
    .end array-data

    :array_5a2
    .array-data 4
        0x3e64ff43    # 0.22363f
        0x3ec9ffd6    # 0.39453f
        0x3ec38088    # 0.38184f
        0x3f43c01a
    .end array-data

    .line 75
    :array_5ae
    .array-data 4
        0x3eb30015    # 0.34961f
        0x0
        0x3f01ffd6    # 0.50781f
        0x3ebd805e
    .end array-data

    :array_5ba
    .array-data 4
        0x3e830015    # 0.25586f
        0x3f413fd1
        0x3f3b404f
        0x3f77bfc6
    .end array-data

    .line 76
    :array_5c6
    .array-data 4
        0x0
        0x3ecaff6d    # 0.39648f
        0x3ef38088    # 0.47559f
        0x3f1c0054    # 0.60938f
    .end array-data

    .line 77
    :array_5d2
    .array-data 4
        0x3d9bff04    # 0.07617f
        0x3df7fe09    # 0.12109f
        0x3f6b404f
        0x3f607fcc
    .end array-data

    .line 79
    :array_5de
    .array-data 4
        0x0
        0x0
        0x3f57bfc6
        0x3f41800a
    .end array-data

    :array_5ea
    .array-data 4
        0x3eb9003f    # 0.36133f
        0x3e0ffeb0    # 0.14062f
        0x3f6a8049
        0x3f5b0015    # 0.85547f
    .end array-data

    .line 81
    :array_5f6
    .array-data 4
        0x0
        0x0
        0x3f0e002a    # 0.55469f
        0x3f36ffc1    # 0.71484f
    .end array-data

    :array_602
    .array-data 4
        0x3cdff823    # 0.02734f
        0x3ed4801f
        0x3eb3ffac    # 0.35156f
        0x3f51800a
    .end array-data

    .line 82
    :array_60e
    .array-data 4
        0x3f0e7ff6
        0x0
        0x3f61800a
        0x3ece7ff6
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
