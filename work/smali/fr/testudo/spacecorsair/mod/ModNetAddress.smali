.class final Lfr/testudo/spacecorsair/mod/ModNetAddress;
.super Ljava/lang/Object;
.source "ModNetAddress.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static localCandidates(I)Ljava/util/List;
    .registers 7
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
    .line 36
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 38
    :try_start_5
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v2

    .line 39
    :cond_9
    :goto_9
    if-eqz v2, :cond_7e

    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 40
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/NetworkInterface;
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_17} :catch_78

    .line 41
    :try_start_17
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0}, Ljava/net/NetworkInterface;->isLoopback()Z
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_20} :catch_71

    move-result v3

    if-nez v3, :cond_9

    .line 42
    :try_start_23
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v3

    .line 43
    :cond_27
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 44
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    .line 45
    invoke-virtual {v0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v4

    if-nez v4, :cond_27

    invoke-virtual {v0}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v4

    if-nez v4, :cond_27

    invoke-virtual {v0}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v4

    if-nez v4, :cond_27

    invoke-virtual {v0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v4

    if-nez v4, :cond_27

    .line 46
    instance-of v4, v0, Ljava/net/Inet6Address;

    if-eqz v4, :cond_80

    .line 47
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 48
    const/4 v4, 0x0

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xe0

    const/16 v5, 0x20

    if-ne v4, v5, :cond_27

    .line 49
    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    invoke-direct {v4, v0, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_68
    :goto_68
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x6

    if-lt v0, v4, :cond_27

    move-object v0, v1

    .line 58
    :goto_70
    return-object v0

    .line 41
    :catch_71
    move-exception v0

    const-string v3, "ModNetAddress.localCandidates"

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_77} :catch_78

    goto :goto_9

    .line 54
    :catch_78
    move-exception v0

    .line 55
    const-string v2, "ModNetAddress.localCandidates.2"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7e
    move-object v0, v1

    .line 58
    goto :goto_70

    .line 50
    :cond_80
    :try_start_80
    instance-of v4, v0, Ljava/net/Inet4Address;

    if-eqz v4, :cond_68

    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, v0, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_8c} :catch_78

    goto :goto_68
.end method

.method static parse(Ljava/lang/String;)Ljava/net/InetSocketAddress;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 77
    if-eqz p0, :cond_b

    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_c

    .line 97
    :cond_b
    :goto_b
    return-object v0

    .line 78
    :cond_c
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 79
    if-lez v2, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v2, v1, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    const/4 v3, 0x6

    if-gt v1, v3, :cond_b

    .line 80
    add-int/lit8 v1, v2, 0x1

    :goto_26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_3f

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_b

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x39

    if-gt v3, v4, :cond_b

    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 81
    :cond_3f
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 82
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 83
    const/16 v3, 0x400

    if-lt v2, v3, :cond_b

    const v3, 0xffff

    if-gt v2, v3, :cond_b

    .line 85
    const-string v3, "["

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->v6(Ljava/lang/String;)[B

    move-result-object v1

    .line 87
    :goto_76
    if-eqz v1, :cond_b

    .line 88
    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v3

    .line 89
    invoke-virtual {v3}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v1

    .line 90
    if-eqz v1, :cond_86

    sget-boolean v4, Lfr/testudo/spacecorsair/mod/ModNet;->testLoopback:Z

    if-eqz v4, :cond_b

    .line 91
    :cond_86
    invoke-virtual {v3}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v3}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v3}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v4

    if-nez v4, :cond_b

    .line 92
    invoke-virtual {v3}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    .line 93
    array-length v5, v4

    const/4 v6, 0x4

    if-ne v5, v6, :cond_bb

    const/4 v5, 0x0

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    if-eqz v5, :cond_b

    const/4 v5, 0x0

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xe0

    if-ge v5, v6, :cond_b

    const/4 v5, 0x0

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x7f

    if-ne v4, v5, :cond_bb

    if-eqz v1, :cond_b

    .line 94
    :cond_bb
    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, v3, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    move-object v0, v1

    goto/16 :goto_b

    .line 86
    :cond_c3
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->v4(Ljava/lang/String;)[B
    :try_end_c6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_c6} :catch_c8

    move-result-object v1

    goto :goto_76

    .line 95
    :catch_c8
    move-exception v1

    .line 96
    const-string v2, "ModNetAddress.parse"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_b
.end method

.method static plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;
    .registers 8

    .prologue
    const/16 v6, 0xff

    const/16 v5, 0xa

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 24
    :try_start_6
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v3

    .line 25
    array-length v2, v3

    const/16 v4, 0x10

    if-ne v2, v4, :cond_53

    .line 26
    const/16 v2, 0xa

    aget-byte v2, v3, v2

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v6, :cond_2c

    const/16 v2, 0xb

    aget-byte v2, v3, v2

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v6, :cond_2c

    :goto_1f
    move v2, v1

    .line 27
    :goto_20
    if-ge v2, v5, :cond_2e

    if-eqz v0, :cond_2e

    aget-byte v4, v3, v2

    if-eqz v4, :cond_29

    move v0, v1

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_2c
    move v0, v1

    .line 26
    goto :goto_1f

    .line 28
    :cond_2e
    if-eqz v0, :cond_53

    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v2, 0xc

    aget-byte v2, v3, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    const/16 v2, 0xd

    aget-byte v2, v3, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    const/16 v2, 0xe

    aget-byte v2, v3, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    const/16 v2, 0xf

    aget-byte v2, v3, v2

    aput-byte v2, v0, v1

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;
    :try_end_52
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_52} :catch_54

    move-result-object p0

    .line 31
    :cond_53
    :goto_53
    return-object p0

    .line 30
    :catch_54
    move-exception v0

    const-string v1, "ModNetAddress.plain"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_53
.end method

.method static sameHost(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)Z
    .registers 4

    .prologue
    .line 18
    if-eqz p0, :cond_26

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    if-ne v0, v1, :cond_26

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    :goto_25
    return v0

    :cond_26
    const/4 v0, 0x0

    goto :goto_25
.end method

.method static show(Ljava/net/InetSocketAddress;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 63
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNetAddress;->plain(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object v1

    .line 64
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 65
    const/16 v2, 0x25

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 66
    if-ltz v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 67
    :cond_19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    instance-of v1, v1, Ljava/net/Inet6Address;

    if-eqz v1, :cond_3b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static v4(Ljava/lang/String;)[B
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v8, 0x4

    const/4 v2, 0x0

    .line 102
    const-string v0, "\\."

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 103
    array-length v0, v5

    if-eq v0, v8, :cond_f

    move-object v0, v2

    .line 112
    :goto_e
    return-object v0

    .line 104
    :cond_f
    new-array v3, v8, [B

    move v4, v1

    .line 105
    :goto_12
    if-ge v4, v8, :cond_5d

    .line 106
    aget-object v0, v5, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v6, 0x1

    if-lt v0, v6, :cond_26

    aget-object v0, v5, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v6, 0x3

    if-le v0, v6, :cond_28

    :cond_26
    move-object v0, v2

    goto :goto_e

    :cond_28
    move v0, v1

    .line 107
    :goto_29
    aget-object v6, v5, v4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_4a

    aget-object v6, v5, v4

    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-lt v6, v7, :cond_45

    aget-object v6, v5, v4

    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x39

    if-le v6, v7, :cond_47

    :cond_45
    move-object v0, v2

    goto :goto_e

    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    .line 108
    :cond_4a
    aget-object v0, v5, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 109
    const/16 v6, 0xff

    if-le v0, v6, :cond_56

    move-object v0, v2

    goto :goto_e

    .line 110
    :cond_56
    int-to-byte v0, v0

    aput-byte v0, v3, v4

    .line 105
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_12

    :cond_5d
    move-object v0, v3

    .line 112
    goto :goto_e
.end method

.method private static v6(Ljava/lang/String;)[B
    .registers 15

    .prologue
    const/16 v13, 0x10

    const/4 v4, -0x1

    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 117
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x27

    if-le v0, v1, :cond_16

    :cond_14
    move-object v0, v6

    .line 138
    :goto_15
    return-object v0

    .line 118
    :cond_16
    const-string v0, "::"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 119
    if-ltz v1, :cond_2a

    const-string v0, "::"

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_2a

    move-object v0, v6

    goto :goto_15

    .line 120
    :cond_2a
    if-gez v1, :cond_4b

    const-string v0, ":"

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .line 121
    :goto_33
    if-ltz v1, :cond_3d

    add-int/lit8 v0, v1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_5d

    :cond_3d
    new-array v0, v3, [Ljava/lang/String;

    .line 122
    :goto_3f
    array-length v2, v8

    array-length v4, v0

    add-int v9, v2, v4

    .line 123
    if-gez v1, :cond_6a

    const/16 v1, 0x8

    if-eq v9, v1, :cond_6d

    :cond_49
    move-object v0, v6

    goto :goto_15

    .line 120
    :cond_4b
    if-nez v1, :cond_51

    new-array v0, v3, [Ljava/lang/String;

    move-object v8, v0

    goto :goto_33

    :cond_51
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_33

    .line 121
    :cond_5d
    add-int/lit8 v0, v1, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    goto :goto_3f

    .line 123
    :cond_6a
    const/4 v1, 0x7

    if-gt v9, v1, :cond_49

    .line 124
    :cond_6d
    new-array v7, v13, [B

    move v5, v3

    .line 125
    :goto_70
    if-ge v5, v9, :cond_c9

    .line 126
    array-length v1, v8

    if-ge v5, v1, :cond_87

    aget-object v1, v8, v5

    .line 127
    :goto_77
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x1

    if-lt v2, v4, :cond_85

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x4

    if-le v2, v4, :cond_8d

    :cond_85
    move-object v0, v6

    goto :goto_15

    .line 126
    :cond_87
    array-length v1, v8

    sub-int v1, v5, v1

    aget-object v1, v0, v1

    goto :goto_77

    :cond_8d
    move v2, v3

    move v4, v3

    .line 129
    :goto_8f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v2, v10, :cond_b0

    .line 130
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10, v13}, Ljava/lang/Character;->digit(CI)I

    move-result v10

    .line 131
    if-ltz v10, :cond_a7

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v12, 0x66

    if-le v11, v12, :cond_aa

    :cond_a7
    move-object v0, v6

    goto/16 :goto_15

    .line 132
    :cond_aa
    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v4, v10

    .line 129
    add-int/lit8 v2, v2, 0x1

    goto :goto_8f

    .line 134
    :cond_b0
    array-length v1, v8

    if-ge v5, v1, :cond_c5

    move v1, v5

    .line 135
    :goto_b4
    mul-int/lit8 v2, v1, 0x2

    shr-int/lit8 v10, v4, 0x8

    int-to-byte v10, v10

    aput-byte v10, v7, v2

    .line 136
    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    int-to-byte v2, v4

    aput-byte v2, v7, v1

    .line 125
    add-int/lit8 v5, v5, 0x1

    goto :goto_70

    .line 134
    :cond_c5
    rsub-int/lit8 v1, v9, 0x8

    add-int/2addr v1, v5

    goto :goto_b4

    :cond_c9
    move-object v0, v7

    .line 138
    goto/16 :goto_15
.end method
