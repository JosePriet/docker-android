.class final Lfr/testudo/spacecorsair/mod/ModStun;
.super Ljava/lang/Object;
.source "ModStun.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addrOf([B[BZ)Ljava/net/InetSocketAddress;
    .registers 11

    .prologue
    const/4 v0, 0x4

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 71
    if-eqz p0, :cond_c

    :try_start_7
    array-length v3, p0

    const/16 v4, 0x8

    if-ge v3, v4, :cond_e

    :cond_c
    move-object v0, v1

    .line 85
    :goto_d
    return-object v0

    .line 72
    :cond_e
    const/4 v3, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    if-ne v3, v5, :cond_1f

    move v3, v0

    .line 73
    :goto_16
    if-eqz v3, :cond_1d

    array-length v0, p0

    add-int/lit8 v4, v3, 0x4

    if-ge v0, v4, :cond_27

    :cond_1d
    move-object v0, v1

    goto :goto_d

    .line 72
    :cond_1f
    if-ne v3, v6, :cond_25

    const/16 v0, 0x10

    move v3, v0

    goto :goto_16

    :cond_25
    move v3, v2

    goto :goto_16

    .line 74
    :cond_27
    const/4 v0, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v0, v4

    .line 75
    new-array v4, v3, [B

    .line 76
    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-static {p0, v5, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 77
    if-eqz p2, :cond_50

    .line 78
    xor-int/lit16 v0, v0, 0x2112

    .line 79
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStun;->mask([B)[B

    move-result-object v5

    .line 80
    :goto_43
    if-ge v2, v3, :cond_50

    aget-byte v6, v4, v2

    aget-byte v7, v5, v2

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    :cond_50
    move v2, v0

    .line 82
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-static {v4}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_5a} :catch_5b

    goto :goto_d

    .line 83
    :catch_5b
    move-exception v0

    .line 84
    const-string v2, "ModStun.addrOf"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 85
    goto :goto_d
.end method

.method static attr(I[B)[B
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 17
    array-length v0, p1

    rem-int/lit8 v0, v0, 0x4

    rsub-int/lit8 v0, v0, 0x4

    rem-int/lit8 v0, v0, 0x4

    .line 18
    array-length v1, p1

    add-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 19
    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    array-length v2, p1

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    array-length v2, p1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 20
    const/4 v1, 0x4

    array-length v2, p1

    invoke-static {p1, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 21
    return-object v0
.end method

.method static attrs([BI)Ljava/util/HashMap;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation

    .prologue
    const/16 v1, 0x14

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 39
    if-eqz p0, :cond_e

    if-lt p1, v1, :cond_e

    array-length v2, p0

    if-ge v2, v1, :cond_f

    .line 48
    :cond_e
    return-object v0

    .line 40
    :cond_f
    array-length v2, p0

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x14

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 42
    :goto_27
    add-int/lit8 v3, v1, 0x4

    if-gt v3, v2, :cond_e

    .line 43
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    add-int/lit8 v4, v1, 0x2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v5, v1, 0x3

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    .line 44
    add-int/lit8 v5, v1, 0x4

    add-int/2addr v5, v4

    if-gt v5, v2, :cond_e

    .line 45
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_65

    new-array v5, v4, [B

    add-int/lit8 v6, v1, 0x4

    const/4 v7, 0x0

    invoke-static {p0, v6, v5, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    :cond_65
    add-int/lit8 v3, v4, 0x4

    rem-int/lit8 v4, v4, 0x4

    rsub-int/lit8 v4, v4, 0x4

    rem-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    add-int/2addr v1, v3

    .line 47
    goto :goto_27
.end method

.method private static mask([B)[B
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 63
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 64
    const/16 v1, 0x21

    aput-byte v1, v0, v3

    const/4 v1, 0x1

    const/16 v2, 0x12

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    const/16 v2, -0x5c

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    const/16 v2, 0x42

    aput-byte v2, v0, v1

    .line 65
    const/4 v1, 0x4

    const/16 v2, 0xc

    invoke-static {p0, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 66
    return-object v0
.end method

.method static stun(Lfr/testudo/spacecorsair/mod/ModNet$Wire;Ljava/lang/String;II)Ljava/net/InetSocketAddress;
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 94
    :try_start_1
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    invoke-direct {v0, v2, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 95
    const/4 v2, 0x1

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModNet;->txid()[B

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [[B

    invoke-static {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModStun;->stunMsg(I[B[[B)[B

    move-result-object v2

    .line 96
    const/4 v3, 0x2

    invoke-virtual {p0, v0, v2, v3, p3}, Lfr/testudo/spacecorsair/mod/ModNet$Wire;->transact(Ljava/net/SocketAddress;[BII)[B

    move-result-object v2

    .line 97
    if-eqz v2, :cond_2e

    const/4 v0, 0x0

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v0, v3

    const/16 v3, 0x101

    if-eq v0, v3, :cond_2f

    .line 104
    :cond_2e
    :goto_2e
    return-object v1

    .line 98
    :cond_2f
    array-length v0, v2

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModStun;->attrs([BI)Ljava/util/HashMap;

    move-result-object v3

    .line 99
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModStun;->txOf([B)[B

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModStun;->addrOf([B[BZ)Ljava/net/InetSocketAddress;

    move-result-object v0

    .line 100
    if-nez v0, :cond_7e

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModStun;->txOf([B)[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModStun;->addrOf([B[BZ)Ljava/net/InetSocketAddress;

    move-result-object v0

    move-object v2, v0

    .line 101
    :goto_60
    if-nez v2, :cond_65

    move-object v0, v1

    :goto_63
    move-object v1, v0

    goto :goto_2e

    :cond_65
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModNet;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v2

    invoke-direct {v0, v3, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_76} :catch_77

    goto :goto_63

    .line 102
    :catch_77
    move-exception v0

    .line 103
    const-string v2, "ModStun.stun"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2e

    :cond_7e
    move-object v2, v0

    goto :goto_60
.end method

.method static varargs stunMsg(I[B[[B)[B
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 25
    .line 26
    array-length v3, p2

    move v0, v1

    move v2, v1

    :goto_4
    if-ge v0, v3, :cond_d

    aget-object v4, p2, v0

    array-length v4, v4

    add-int/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 27
    :cond_d
    add-int/lit8 v0, v2, 0x14

    new-array v3, v0, [B

    .line 28
    shr-int/lit8 v0, p0, 0x8

    int-to-byte v0, v0

    aput-byte v0, v3, v1

    const/4 v0, 0x1

    int-to-byte v4, p0

    aput-byte v4, v3, v0

    const/4 v0, 0x2

    shr-int/lit8 v4, v2, 0x8

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    const/4 v0, 0x3

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    .line 29
    const/4 v0, 0x4

    const/16 v2, 0x21

    aput-byte v2, v3, v0

    const/4 v0, 0x5

    const/16 v2, 0x12

    aput-byte v2, v3, v0

    const/4 v0, 0x6

    const/16 v2, -0x5c

    aput-byte v2, v3, v0

    const/4 v0, 0x7

    const/16 v2, 0x42

    aput-byte v2, v3, v0

    .line 30
    const/16 v0, 0x8

    const/16 v2, 0xc

    invoke-static {p1, v1, v3, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    const/16 v2, 0x14

    .line 32
    array-length v4, p2

    move v0, v1

    :goto_43
    if-ge v0, v4, :cond_50

    aget-object v5, p2, v0

    array-length v6, v5

    invoke-static {v5, v1, v3, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5

    add-int/2addr v2, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_43

    .line 33
    :cond_50
    return-object v3
.end method

.method static txOf([B)[B
    .registers 5

    .prologue
    const/16 v3, 0xc

    .line 89
    new-array v0, v3, [B

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method static withIntegrity([B[B)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 111
    :try_start_0
    array-length v0, p0

    add-int/lit8 v0, v0, 0x18

    new-array v0, v0, [B

    .line 112
    const/4 v1, 0x0

    const/4 v2, 0x0

    array-length v3, p0

    invoke-static {p0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    array-length v1, v0

    add-int/lit8 v1, v1, -0x14

    .line 114
    const/4 v2, 0x2

    shr-int/lit8 v3, v1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x3

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 115
    const-string v1, "HmacSHA1"

    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 116
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "HmacSHA1"

    invoke-direct {v2, p1, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 117
    const/4 v2, 0x0

    array-length v3, p0

    invoke-virtual {v1, v0, v2, v3}, Ljavax/crypto/Mac;->update([BII)V

    .line 118
    invoke-virtual {v1}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v1

    .line 119
    array-length v2, p0

    const/4 v3, 0x0

    aput-byte v3, v0, v2

    array-length v2, p0

    add-int/lit8 v2, v2, 0x1

    const/16 v3, 0x8

    aput-byte v3, v0, v2

    array-length v2, p0

    add-int/lit8 v2, v2, 0x2

    const/4 v3, 0x0

    aput-byte v3, v0, v2

    array-length v2, p0

    add-int/lit8 v2, v2, 0x3

    const/16 v3, 0x14

    aput-byte v3, v0, v2

    .line 120
    const/4 v2, 0x0

    array-length v3, p0

    add-int/lit8 v3, v3, 0x4

    const/16 v4, 0x14

    invoke-static {v1, v2, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_52
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_52} :catch_53

    .line 121
    return-object v0

    .line 122
    :catch_53
    move-exception v0

    .line 123
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no HMAC"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static xorAddr(Ljava/net/InetSocketAddress;[B)[B
    .registers 9

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x1

    .line 52
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNet;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v3

    .line 53
    array-length v0, v3

    add-int/lit8 v0, v0, 0x4

    new-array v4, v0, [B

    .line 54
    array-length v0, v3

    const/4 v5, 0x4

    if-ne v0, v5, :cond_3f

    move v0, v1

    :goto_18
    int-to-byte v0, v0

    aput-byte v0, v4, v1

    .line 55
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    xor-int/lit16 v0, v0, 0x2112

    .line 56
    shr-int/lit8 v1, v0, 0x8

    int-to-byte v1, v1

    aput-byte v1, v4, v2

    const/4 v1, 0x3

    int-to-byte v0, v0

    aput-byte v0, v4, v1

    .line 57
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModStun;->mask([B)[B

    move-result-object v1

    .line 58
    const/4 v0, 0x0

    :goto_2f
    array-length v2, v3

    if-ge v0, v2, :cond_41

    add-int/lit8 v2, v0, 0x4

    aget-byte v5, v3, v0

    aget-byte v6, v1, v0

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v4, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_3f
    move v0, v2

    .line 54
    goto :goto_18

    .line 59
    :cond_41
    return-object v4
.end method
