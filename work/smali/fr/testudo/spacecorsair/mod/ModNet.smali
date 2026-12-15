.class final Lfr/testudo/spacecorsair/mod/ModNet;
.super Ljava/lang/Object;
.source "ModNet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModNet$Wire;,
        Lfr/testudo/spacecorsair/mod/ModNet$Link;,
        Lfr/testudo/spacecorsair/mod/ModNet$Seg;,
        Lfr/testudo/spacecorsair/mod/ModNet$Turn;,
        Lfr/testudo/spacecorsair/mod/ModNet$PeerHandler;
    }
.end annotation


# static fields
.field static final DEAD_MS:I = 0x2710

.field static final FRAG:I = 0x47e

.field static final HDR:I = 0x6

.field static final K_ACK:I = 0x4

.field static final K_DATA:I = 0x3

.field static final K_FIN:I = 0x8

.field static final K_LATEST:I = 0x5

.field static final K_PING:I = 0x6

.field static final K_PONG:I = 0x7

.field static final K_PUNCH:I = 0x1

.field static final K_PUNCH_ACK:I = 0x2

.field static final MAGIC:I = 0xc5

.field static final MAX_LATEST:I = 0x40000

.field static final PING_MS:I = 0x3e8

.field static final SEG:I = 0x44c

.field static volatile testLoopback:Z

.field private static final txRnd:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 184
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModNet;->txRnd:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$200([B)[B
    .registers 2

    .prologue
    .line 33
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNet;->txOf([B)[B

    move-result-object v0

    return-object v0
.end method

.method static addrOf([B[BZ)Ljava/net/InetSocketAddress;
    .registers 4

    .prologue
    .line 191
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModStun;->addrOf([B[BZ)Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method static attr(I[B)[B
    .registers 3

    .prologue
    .line 187
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModStun;->attr(I[B)[B

    move-result-object v0

    return-object v0
.end method

.method static attrs([BI)Ljava/util/HashMap;
    .registers 3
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
    .line 189
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModStun;->attrs([BI)Ljava/util/HashMap;

    move-result-object v0

    return-object v0
.end method

.method static hex([BII)Ljava/lang/String;
    .registers 8

    .prologue
    const/16 v4, 0x10

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    mul-int/lit8 v0, p2, 0x2

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 180
    const/4 v0, 0x0

    :goto_a
    if-ge v0, p2, :cond_28

    add-int v2, p1, v0

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, v2, 0x4

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 181
    :cond_28
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static localCandidates(I)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Ljava/net/InetSocketAddress;",
            ">;"
        }
    .end annotation

    .prologue
    .line 174
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->localCandidates(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static parse(Ljava/lang/String;)Ljava/net/InetSocketAddress;
    .registers 2

    .prologue
    .line 176
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->parse(Ljava/lang/String;)Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method static plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;
    .registers 2

    .prologue
    .line 173
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v0

    return-object v0
.end method

.method static sameHost(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)Z
    .registers 3

    .prologue
    .line 172
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->sameHost(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)Z

    move-result v0

    return v0
.end method

.method static show(Ljava/net/InetSocketAddress;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 175
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->show(Ljava/net/InetSocketAddress;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static stun(Lfr/testudo/spacecorsair/mod/ModNet$Wire;Ljava/lang/String;II)Ljava/net/InetSocketAddress;
    .registers 5

    .prologue
    .line 193
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModStun;->stun(Lfr/testudo/spacecorsair/mod/ModNet$Wire;Ljava/lang/String;II)Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method static varargs stunMsg(I[B[[B)[B
    .registers 4

    .prologue
    .line 188
    invoke-static {p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModStun;->stunMsg(I[B[[B)[B

    move-result-object v0

    return-object v0
.end method

.method private static txOf([B)[B
    .registers 2

    .prologue
    .line 192
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModStun;->txOf([B)[B

    move-result-object v0

    return-object v0
.end method

.method static txid()[B
    .registers 2

    .prologue
    .line 186
    const/16 v0, 0xc

    new-array v0, v0, [B

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModNet;->txRnd:Ljava/util/Random;

    invoke-virtual {v1, v0}, Ljava/util/Random;->nextBytes([B)V

    return-object v0
.end method

.method static withIntegrity([B[B)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 194
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModStun;->withIntegrity([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method static xorAddr(Ljava/net/InetSocketAddress;[B)[B
    .registers 3

    .prologue
    .line 190
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModStun;->xorAddr(Ljava/net/InetSocketAddress;[B)[B

    move-result-object v0

    return-object v0
.end method
