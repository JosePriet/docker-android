.class public final Lfr/testudo/spacecorsair/mod/ModContent;
.super Ljava/lang/Object;
.source "ModContent.java"


# static fields
.field static final ANY_BUILD:I = 0x0

.field static final API:I = 0x1

.field static final CONFIRM_MS:J = 0xafc8L

.field static final EXTS:[Ljava/lang/String;

.field static final FOLDERS:[Ljava/lang/String;

.field static final GUARD_CRASHES:I = 0x2

.field static final MAX_UNPACKED:J = 0x12c00000L

.field static final STALE_MS:J = 0x240c8400L

.field private static buildNow:I

.field private static final chainIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static chainKey:Ljava/lang/String;

.field private static dir:Ljava/io/File;

.field private static guardCrashes:I

.field private static guardKey:Ljava/lang/String;

.field private static guardOk:Z

.field private static guardState:Ljava/lang/String;

.field private static final index:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/zip/ZipFile;",
            ">;"
        }
    .end annotation
.end field

.field static volatile notice:Ljava/lang/String;

.field private static ready:Z

.field private static final removed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final zips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/zip/ZipFile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 43
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "modart/"

    aput-object v1, v0, v2

    const-string v1, "modsfx/"

    aput-object v1, v0, v3

    const-string v1, "lang/"

    aput-object v1, v0, v4

    const-string v1, "music/"

    aput-object v1, v0, v5

    const-string v1, "data/"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->FOLDERS:[Ljava/lang/String;

    .line 44
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ".webp"

    aput-object v1, v0, v2

    const-string v1, ".png"

    aput-object v1, v0, v3

    const-string v1, ".ogg"

    aput-object v1, v0, v4

    const-string v1, ".json"

    aput-object v1, v0, v5

    const-string v1, ".txt"

    aput-object v1, v0, v6

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->EXTS:[Ljava/lang/String;

    .line 50
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardState:Ljava/lang/String;

    .line 51
    const/4 v0, -0x1

    sput v0, Lfr/testudo/spacecorsair/mod/ModContent;->buildNow:I

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    .line 71
    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .prologue
    .line 32
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModContent;->guardOk:Z

    return p0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .prologue
    .line 32
    sput p0, Lfr/testudo/spacecorsair/mod/ModContent;->guardCrashes:I

    return p0
.end method

.method static synthetic access$200(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 32
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->guard(Ljava/lang/String;)V

    return-void
.end method

.method private static allowedFolder(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 419
    if-eqz p0, :cond_b

    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 421
    :cond_b
    :goto_b
    return v0

    .line 420
    :cond_c
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModContent;->FOLDERS:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_10
    if-ge v1, v3, :cond_b

    aget-object v4, v2, v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v5, v4, :cond_26

    const/4 v0, 0x1

    goto :goto_b

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_10
.end method

.method static base(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 426
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 427
    if-le v1, v0, :cond_13

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_13
    return-object p0
.end method

.method static chainIds(Landroid/content/Context;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 296
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method static chainKey(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 294
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;

    return-object v0
.end method

.method static dir(Landroid/content/Context;)Ljava/io/File;
    .registers 2

    .prologue
    .line 306
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    return-object v0
.end method

.method public static declared-synchronized ensure(Landroid/content/Context;)V
    .registers 13

    .prologue
    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 77
    const-class v8, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v8

    :try_start_7
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->ready:Z
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_9a

    if-nez v0, :cond_d

    if-nez p0, :cond_f

    .line 142
    :cond_d
    :goto_d
    monitor-exit v8

    return-void

    .line 78
    :cond_f
    const/4 v0, 0x1

    :try_start_10
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->ready:Z
    :try_end_12
    .catchall {:try_start_10 .. :try_end_12} :catchall_9a

    .line 80
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 81
    if-eqz v1, :cond_7b

    move-object v0, v1

    :goto_19
    const-string v3, "content"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    .line 82
    new-instance v0, Ljava/io/File;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v4, "packs"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_2e} :catch_61
    .catchall {:try_start_12 .. :try_end_2e} :catchall_9a

    .line 84
    :try_start_2e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_3d} :catch_7d
    .catchall {:try_start_2e .. :try_end_3d} :catchall_9a

    add-int/lit16 v0, v0, -0x3e8

    .line 85
    :goto_3f
    :try_start_3f
    sput v0, Lfr/testudo/spacecorsair/mod/ModContent;->buildNow:I
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_41} :catch_61
    .catchall {:try_start_3f .. :try_end_41} :catchall_9a

    .line 86
    :try_start_41
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v3, v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModContent;->prune(Ljava/io/File;IJ)I
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_4a} :catch_80
    .catchall {:try_start_41 .. :try_end_4a} :catchall_9a

    .line 87
    :goto_4a
    :try_start_4a
    new-instance v0, Ljava/io/File;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v4, "safe"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9d

    const-string v0, "content"

    const-string v1, "safe mode: built-in content only"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_4a .. :try_end_60} :catch_61
    .catchall {:try_start_4a .. :try_end_60} :catchall_9a

    goto :goto_d

    .line 137
    :catch_61
    move-exception v0

    move-object v1, v0

    .line 138
    :try_start_63
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_69
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1fa

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipFile;
    :try_end_75
    .catchall {:try_start_63 .. :try_end_75} :catchall_9a

    :try_start_75
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_75 .. :try_end_78} :catch_79
    .catchall {:try_start_75 .. :try_end_78} :catchall_9a

    goto :goto_69

    :catch_79
    move-exception v0

    goto :goto_69

    :cond_7b
    move-object v0, p0

    .line 81
    goto :goto_19

    .line 84
    :catch_7d
    move-exception v0

    const/4 v0, -0x1

    goto :goto_3f

    .line 86
    :catch_80
    move-exception v0

    :try_start_81
    const-string v3, "content"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prune: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_99
    .catch Ljava/lang/Throwable; {:try_start_81 .. :try_end_99} :catch_61
    .catchall {:try_start_81 .. :try_end_99} :catchall_9a

    goto :goto_4a

    .line 77
    :catchall_9a
    move-exception v0

    monitor-exit v8

    throw v0

    .line 88
    :cond_9d
    :try_start_9d
    new-instance v0, Ljava/io/File;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v4, "active.txt"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v5

    .line 89
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 90
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 94
    new-instance v0, Ljava/io/File;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v7, "boot.txt"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readLines(Ljava/io/File;)[Ljava/lang/String;

    move-result-object v9

    .line 95
    array-length v0, v9

    if-lt v0, v10, :cond_166

    const/4 v0, 0x0

    aget-object v0, v9, v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_166

    move v7, v6

    .line 96
    :goto_ce
    if-eqz v7, :cond_169

    const/4 v0, 0x1

    aget-object v0, v9, v0

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 97
    :goto_d8
    if-eqz v7, :cond_16c

    array-length v0, v9

    const/4 v10, 0x4

    if-lt v0, v10, :cond_16c

    const-string v0, "ok"

    const/4 v10, 0x3

    aget-object v10, v9, v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16c

    move v0, v6

    .line 98
    :goto_ea
    if-nez v0, :cond_fb

    if-eqz v7, :cond_fb

    const-string v6, "run"

    const/4 v7, 0x2

    aget-object v7, v9, v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_fb

    add-int/lit8 v3, v3, 0x1

    .line 99
    :cond_fb
    if-nez v0, :cond_171

    if-lt v3, v11, :cond_171

    .line 100
    const-string v0, "content"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "crash guard: chain "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " off after "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " crashes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    new-instance v0, Ljava/io/File;

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v4, "previous.txt"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v5

    .line 103
    new-instance v3, Ljava/io/File;

    sget-object v4, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v6, "active.txt"

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v5}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V

    .line 104
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V

    .line 105
    const-string v0, "The last update was turned off after it failed to start."

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    .line 107
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 109
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16f

    new-instance v0, Ljava/io/File;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v2, "boot.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, ""

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModContent;->writeText(Ljava/io/File;Ljava/lang/String;)V

    goto/16 :goto_d

    :cond_166
    move v7, v2

    .line 95
    goto/16 :goto_ce

    :cond_169
    move v3, v2

    .line 96
    goto/16 :goto_d8

    :cond_16c
    move v0, v2

    .line 97
    goto/16 :goto_ea

    :cond_16f
    move v0, v2

    move v3, v2

    .line 111
    :cond_171
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModContent;->guardKey:Ljava/lang/String;

    sput v3, Lfr/testudo/spacecorsair/mod/ModContent;->guardCrashes:I

    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardOk:Z

    .line 112
    const-string v2, "run"

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModContent;->guard(Ljava/lang/String;)V

    .line 113
    if-nez v0, :cond_191

    .line 114
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModContent$1;

    invoke-direct {v2}, Lfr/testudo/spacecorsair/mod/ModContent$1;-><init>()V

    const-string v3, "content-guard"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 119
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 120
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_191
    .catch Ljava/lang/Throwable; {:try_start_9d .. :try_end_191} :catch_61
    .catchall {:try_start_9d .. :try_end_191} :catchall_9a

    .line 123
    :cond_191
    if-eqz v1, :cond_1f1

    move-object v0, v1

    :goto_194
    :try_start_194
    check-cast v0, Landroid/app/Application;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModContent$2;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModContent$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_19e
    .catch Ljava/lang/Throwable; {:try_start_194 .. :try_end_19e} :catch_1f3
    .catchall {:try_start_194 .. :try_end_19e} :catchall_9a

    .line 133
    :goto_19e
    :try_start_19e
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModContent;->load(Ljava/util/List;)V

    .line 134
    sput-object v4, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;

    .line 135
    const-string v0, "content"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chain "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " files)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d1
    .catch Ljava/lang/Throwable; {:try_start_19e .. :try_end_1d1} :catch_61
    .catchall {:try_start_19e .. :try_end_1d1} :catchall_9a

    .line 136
    :try_start_1d1
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTables;->apply()V
    :try_end_1d4
    .catch Ljava/lang/Throwable; {:try_start_1d1 .. :try_end_1d4} :catch_1d6
    .catchall {:try_start_1d1 .. :try_end_1d4} :catchall_9a

    goto/16 :goto_d

    :catch_1d6
    move-exception v0

    :try_start_1d7
    const-string v1, "content"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tables: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_d

    :cond_1f1
    move-object v0, p0

    .line 123
    goto :goto_194

    .line 132
    :catch_1f3
    move-exception v0

    const-string v0, "paused"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->guard(Ljava/lang/String;)V
    :try_end_1f9
    .catch Ljava/lang/Throwable; {:try_start_1d7 .. :try_end_1f9} :catch_61
    .catchall {:try_start_1d7 .. :try_end_1f9} :catchall_9a

    goto :goto_19e

    .line 139
    :cond_1fa
    :try_start_1fa
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;

    .line 140
    const-string v0, "content"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "chain not loaded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_22a
    .catchall {:try_start_1fa .. :try_end_22a} :catchall_9a

    goto/16 :goto_d
.end method

.method private static declared-synchronized guard(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 56
    const-class v1, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardKey:Ljava/lang/String;

    if-eqz v0, :cond_b

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_9} :catch_6a
    .catchall {:try_start_3 .. :try_end_9} :catchall_6f

    if-nez v0, :cond_d

    .line 61
    :cond_b
    :goto_b
    monitor-exit v1

    return-void

    .line 57
    :cond_d
    if-eqz p0, :cond_1d

    :try_start_f
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardState:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardOk:Z

    if-eqz v0, :cond_b

    :cond_1b
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModContent;->guardState:Ljava/lang/String;

    .line 58
    :cond_1d
    new-instance v2, Ljava/io/File;

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v3, "boot.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->guardKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lfr/testudo/spacecorsair/mod/ModContent;->guardCrashes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lfr/testudo/spacecorsair/mod/ModContent;->guardState:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardOk:Z

    if-eqz v0, :cond_6c

    const-string v0, "ok\n"

    :goto_55
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardOk:Z

    if-eqz v0, :cond_b

    if-eqz p0, :cond_b

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->guardKey:Ljava/lang/String;

    goto :goto_b

    .line 60
    :catch_6a
    move-exception v0

    goto :goto_b

    .line 58
    :cond_6c
    const-string v0, ""
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_6e} :catch_6a
    .catchall {:try_start_f .. :try_end_6e} :catchall_6f

    goto :goto_55

    .line 56
    :catchall_6f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static hasAtlas(Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 249
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modart/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".webp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static hex([B)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 494
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 495
    array-length v3, p0

    move v0, v1

    :goto_8
    if-ge v0, v3, :cond_23

    aget-byte v4, p0, v0

    const-string v5, "%02x"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v1

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 496
    :cond_23
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static installedChain(Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 312
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "active.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_e} :catch_10

    move-result-object v0

    :goto_f
    return-object v0

    :catch_10
    move-exception v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_f
.end method

.method static declared-synchronized isReady()Z
    .registers 2

    .prologue
    .line 244
    const-class v1, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->ready:Z

    if-eqz v0, :cond_e

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_10

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_c
    monitor-exit v1

    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_c

    :catchall_10
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static keyOf(Ljava/util/List;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/16 v7, 0x10

    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 438
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 439
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 440
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_24

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 441
    :cond_24
    aget-object v3, v0, v6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v4, v0

    if-le v4, v5, :cond_45

    aget-object v4, v0, v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v7, :cond_45

    aget-object v0, v0, v5

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_41
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    :cond_45
    array-length v4, v0

    if-le v4, v5, :cond_4b

    aget-object v0, v0, v5

    goto :goto_41

    :cond_4b
    const-string v0, ""

    goto :goto_41

    .line 443
    :cond_4e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static label(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 300
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 301
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    if-eqz v0, :cond_19

    new-instance v0, Ljava/io/File;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v2, "safe"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "built-in (safe mode)"

    .line 302
    :goto_18
    return-object v0

    :cond_19
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "built-in"

    goto :goto_18

    :cond_24
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_18
.end method

.method static layers(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .prologue
    .line 285
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 286
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 287
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipFile;

    .line 288
    :try_start_1a
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-virtual {v0, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_27} :catch_28

    goto :goto_e

    :catch_28
    move-exception v0

    goto :goto_e

    .line 290
    :cond_2a
    return-object v1
.end method

.method private static load(Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 145
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 146
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    sget-object v5, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v6, "packs"

    invoke-direct {v2, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v6, v0, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".zip"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 147
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_55

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "missing pack "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 148
    :cond_55
    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-direct {v5, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 149
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModContent;->packInfo(Ljava/util/zip/ZipFile;)[Ljava/lang/String;

    move-result-object v6

    .line 151
    sget v1, Lfr/testudo/spacecorsair/mod/ModContent;->buildNow:I

    if-ltz v1, :cond_b8

    .line 153
    array-length v7, v6

    move v2, v3

    move v1, v3

    :goto_6a
    if-ge v2, v7, :cond_95

    aget-object v8, v6, v2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "build="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lfr/testudo/spacecorsair/mod/ModContent;->buildNow:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_91

    const-string v9, "build=0"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_92

    :cond_91
    const/4 v1, 0x1

    :cond_92
    add-int/lit8 v2, v2, 0x1

    goto :goto_6a

    .line 154
    :cond_95
    if-nez v1, :cond_b8

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pack "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is for another game build"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 156
    :cond_b8
    array-length v7, v6

    move v2, v3

    :goto_ba
    if-ge v2, v7, :cond_11d

    aget-object v1, v6, v2

    .line 157
    const-string v8, "remove="

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_ca

    .line 156
    :cond_c6
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_ba

    .line 158
    :cond_ca
    const/4 v8, 0x7

    invoke-virtual {v1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 159
    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModContent;->allowedFolder(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c6

    .line 160
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 161
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 162
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_ed
    :goto_ed
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_107

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ed

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ed

    .line 163
    :cond_107
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_10b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v9, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v9, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10b

    .line 165
    :cond_11d
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 166
    :cond_121
    :goto_121
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_154

    .line 167
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    .line 168
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 169
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_121

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModContent;->safeName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_121

    const-string v1, "pack.txt"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_121

    .line 170
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModContent;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_121

    .line 173
    :cond_154
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    aget-object v0, v0, v3

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 175
    :cond_15d
    return-void
.end method

.method static names(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 269
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 270
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 271
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/16 v3, 0x2f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v3, :cond_12

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 272
    :cond_40
    return-object v1
.end method

.method public static open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 254
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 255
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipFile;

    .line 256
    if-nez v0, :cond_f

    .line 258
    :goto_e
    return-object v1

    .line 257
    :cond_f
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    .line 258
    if-nez v2, :cond_18

    move-object v0, v1

    :goto_16
    move-object v1, v0

    goto :goto_e

    :cond_18
    invoke-virtual {v0, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_16
.end method

.method static packBuild(Ljava/io/File;)I
    .registers 8

    .prologue
    const/4 v0, -0x1

    .line 227
    const/4 v2, 0x0

    .line 229
    :try_start_2
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_7} :catch_34
    .catchall {:try_start_2 .. :try_end_7} :catchall_3e

    .line 230
    :try_start_7
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->packInfo(Ljava/util/zip/ZipFile;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v4, :cond_2c

    aget-object v5, v3, v2

    const-string v6, "build="

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_29

    const/4 v2, 0x6

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_22} :catch_4c
    .catchall {:try_start_7 .. :try_end_22} :catchall_4a

    move-result v0

    .line 235
    if-eqz v1, :cond_28

    :try_start_25
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_28} :catch_46

    .line 233
    :cond_28
    :goto_28
    return v0

    .line 230
    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 235
    :cond_2c
    if-eqz v1, :cond_28

    :try_start_2e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_28

    :catch_32
    move-exception v1

    goto :goto_28

    .line 232
    :catch_34
    move-exception v1

    move-object v1, v2

    .line 235
    :goto_36
    if-eqz v1, :cond_28

    :try_start_38
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_28

    :catch_3c
    move-exception v1

    goto :goto_28

    :catchall_3e
    move-exception v0

    move-object v1, v2

    :goto_40
    if-eqz v1, :cond_45

    :try_start_42
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_45} :catch_48

    .line 236
    :cond_45
    :goto_45
    throw v0

    .line 235
    :catch_46
    move-exception v1

    goto :goto_28

    :catch_48
    move-exception v1

    goto :goto_45

    :catchall_4a
    move-exception v0

    goto :goto_40

    .line 232
    :catch_4c
    move-exception v2

    goto :goto_36
.end method

.method static packFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 6

    .prologue
    .line 308
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const-string v3, "packs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static packInfo(Ljava/util/zip/ZipFile;)[Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 431
    const-string v0, "pack.txt"

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 432
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    const-wide/32 v4, 0x10000

    cmp-long v1, v2, v4

    if-lez v1, :cond_17

    :cond_13
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 434
    :goto_16
    return-object v0

    .line 433
    :cond_17
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    .line 434
    :try_start_1b
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->readLines(Ljava/io/InputStream;)[Ljava/lang/String;
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_23

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_16

    :catchall_23
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0
.end method

.method static parseInt(Ljava/lang/String;I)I
    .registers 3

    .prologue
    .line 483
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_9

    move-result p1

    :goto_8
    return p1

    :catch_9
    move-exception v0

    goto :goto_8
.end method

.method static prune(Ljava/io/File;IJ)I
    .registers 18

    .prologue
    .line 187
    const/4 v1, 0x0

    .line 188
    new-instance v0, Ljava/io/File;

    const-string v2, "apk"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 189
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 190
    if-eqz v3, :cond_4f

    .line 191
    new-instance v2, Ljava/io/File;

    const-string v4, "build.txt"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModContent;->readLinesQuiet(Ljava/io/File;)[Ljava/lang/String;

    move-result-object v0

    .line 192
    array-length v2, v0

    if-lez v2, :cond_4b

    const/4 v2, 0x0

    aget-object v0, v0, v2

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 193
    :goto_24
    if-ltz p1, :cond_4d

    if-ltz v0, :cond_4d

    if-lt p1, v0, :cond_4d

    const/4 v0, 0x1

    .line 194
    :goto_2b
    array-length v4, v3

    const/4 v2, 0x0

    :goto_2d
    if-ge v2, v4, :cond_4f

    aget-object v5, v3, v2

    if-nez v0, :cond_40

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v6, p2, v6

    const-wide/32 v8, 0x240c8400

    cmp-long v6, v6, v8

    if-lez v6, :cond_48

    :cond_40
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_48

    add-int/lit8 v1, v1, 0x1

    :cond_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 192
    :cond_4b
    const/4 v0, -0x1

    goto :goto_24

    .line 193
    :cond_4d
    const/4 v0, 0x0

    goto :goto_2b

    .line 196
    :cond_4f
    new-instance v0, Ljava/io/File;

    const-string v2, "packs"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 197
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 198
    if-eqz v3, :cond_b7

    array-length v5, v3

    const/4 v2, 0x0

    move v0, v1

    :goto_64
    if-ge v2, v5, :cond_b6

    aget-object v1, v3, v2

    .line 199
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 200
    const-string v7, ".part"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8d

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v6, p2, v6

    const-wide/32 v8, 0x240c8400

    cmp-long v6, v6, v8

    if-lez v6, :cond_89

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_89

    add-int/lit8 v0, v0, 0x1

    .line 198
    :cond_89
    :goto_89
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_64

    .line 201
    :cond_8d
    if-ltz p1, :cond_89

    const-string v7, ".zip"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_89

    .line 202
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->packBuild(Ljava/io/File;)I

    move-result v7

    .line 203
    if-eq v7, p1, :cond_89

    if-eqz v7, :cond_89

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_89

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x4

    invoke-virtual {v6, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_89

    :cond_b6
    move v1, v0

    .line 205
    :cond_b7
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14a

    .line 206
    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v2, "active.txt"

    aput-object v2, v5, v0

    const/4 v0, 0x1

    const-string v2, "previous.txt"

    aput-object v2, v5, v0

    array-length v6, v5

    const/4 v0, 0x0

    move v3, v0

    :goto_cd
    if-ge v3, v6, :cond_132

    aget-object v0, v5, v3

    .line 207
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 209
    const/4 v2, 0x0

    .line 210
    :try_start_d7
    invoke-static {v7}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 211
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_e4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_129

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 212
    const/4 v10, 0x0

    aget-object v10, v0, v10

    invoke-interface {v4, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_fc

    const/4 v0, 0x1

    :goto_fa
    move v2, v0

    .line 214
    goto :goto_e4

    .line 213
    :cond_fc
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/io/File;

    const-string v12, "packs"

    invoke-direct {v11, p0, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x0

    aget-object v13, v0, v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".zip"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v10}, Lfr/testudo/spacecorsair/mod/ModContent;->packBuild(Ljava/io/File;)I

    move-result v10

    if-nez v10, :cond_127

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_127
    move v0, v2

    goto :goto_fa

    .line 217
    :cond_129
    if-eqz v2, :cond_12e

    invoke-static {v7, v8}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V
    :try_end_12e
    .catch Ljava/lang/Throwable; {:try_start_d7 .. :try_end_12e} :catch_14b

    .line 206
    :cond_12e
    :goto_12e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_cd

    .line 220
    :cond_132
    const-string v0, "content"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pruned packs for another game build: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    :cond_14a
    return v1

    .line 218
    :catch_14b
    move-exception v0

    goto :goto_12e
.end method

.method static readChain(Ljava/io/File;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v1, 0x0

    .line 447
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 448
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->readLines(Ljava/io/File;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_e
    if-ge v0, v4, :cond_37

    aget-object v5, v3, v0

    .line 449
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 450
    array-length v6, v5

    if-lt v6, v9, :cond_34

    aget-object v6, v5, v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_34

    new-array v6, v9, [Ljava/lang/String;

    aget-object v7, v5, v1

    aput-object v7, v6, v1

    aget-object v5, v5, v8

    aput-object v5, v6, v8

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 448
    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 452
    :cond_37
    return-object v2
.end method

.method static readLines(Ljava/io/File;)[Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 462
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 464
    :goto_9
    return-object v0

    .line 463
    :cond_a
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 464
    :try_start_f
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->readLines(Ljava/io/InputStream;)[Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_17

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_9

    :catchall_17
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0
.end method

.method static readLines(Ljava/io/InputStream;)[Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 468
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 469
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 470
    :cond_11
    :goto_11
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_29

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_11

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 471
    :cond_29
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static readLinesQuiet(Ljava/io/File;)[Ljava/lang/String;
    .registers 2

    .prologue
    .line 240
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->readLines(Ljava/io/File;)[Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    :goto_4
    return-object v0

    :catch_5
    move-exception v0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    goto :goto_4
.end method

.method public static removed(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 263
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 264
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static removedNames(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 277
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 278
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 279
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 280
    :cond_2c
    return-object v1
.end method

.method private static safeDir(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 413
    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_19

    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1a

    .line 415
    :cond_19
    :goto_19
    return v0

    .line 414
    :cond_1a
    sget-object v1, Lfr/testudo/spacecorsair/mod/ModContent;->FOLDERS:[Ljava/lang/String;

    array-length v2, v1

    :goto_1d
    if-ge v0, v2, :cond_32

    aget-object v3, v1, v0

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    invoke-virtual {v3, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2f

    :cond_2d
    const/4 v0, 0x1

    goto :goto_19

    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 415
    :cond_32
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->allowedFolder(Ljava/lang/String;)Z

    move-result v0

    goto :goto_19
.end method

.method static safeMode(Landroid/content/Context;)Z
    .registers 4

    .prologue
    .line 340
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "safe"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method static safeName(Ljava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 404
    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xc8

    if-gt v2, v3, :cond_2c

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2c

    const/16 v2, 0x5c

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_2c

    const-string v2, ".."

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2c

    const/16 v2, 0x3a

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_2e

    :cond_2c
    move v0, v1

    .line 409
    :cond_2d
    :goto_2d
    return v0

    .line 405
    :cond_2e
    const-string v2, "pack.txt"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 406
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->allowedFolder(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3e

    move v0, v1

    goto :goto_2d

    .line 407
    :cond_3e
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 408
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModContent;->EXTS:[Ljava/lang/String;

    array-length v5, v4

    move v2, v1

    :goto_48
    if-ge v2, v5, :cond_55

    aget-object v6, v4, v2

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2d

    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    :cond_55
    move v0, v1

    .line 409
    goto :goto_2d
.end method

.method static declared-synchronized setChain(Landroid/content/Context;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 317
    const-class v2, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v2

    :try_start_4
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    .line 318
    new-instance v0, Ljava/io/File;

    const-string v4, "active.txt"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 319
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    new-instance v4, Ljava/io/File;

    const-string v5, "previous.txt"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V

    .line 320
    :cond_2b
    new-instance v0, Ljava/io/File;

    const-string v4, "active.txt"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V

    .line 321
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 322
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    aget-object v0, v0, v7

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".zip"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_63
    .catchall {:try_start_4 .. :try_end_63} :catchall_64

    goto :goto_3e

    .line 317
    :catchall_64
    move-exception v0

    monitor-exit v2

    throw v0

    .line 323
    :cond_67
    :try_start_67
    new-instance v0, Ljava/io/File;

    const-string v5, "previous.txt"

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_76
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    aget-object v0, v0, v7

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".zip"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 324
    :cond_9c
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_a2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".zip"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 325
    :cond_c5
    new-instance v0, Ljava/io/File;

    const-string v5, "packs"

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 326
    if-eqz v3, :cond_f4

    array-length v5, v3

    move v0, v1

    :goto_d4
    if-ge v0, v5, :cond_f4

    aget-object v1, v3, v0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".part"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_f1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_f1
    .catchall {:try_start_67 .. :try_end_f1} :catchall_64

    :cond_f1
    add-int/lit8 v0, v0, 0x1

    goto :goto_d4

    .line 327
    :cond_f4
    monitor-exit v2

    return-void
.end method

.method static setSafeMode(Landroid/content/Context;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 343
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "safe"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 344
    if-eqz p1, :cond_13

    const-string v1, "1"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModContent;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 345
    :goto_12
    return-void

    .line 344
    :cond_13
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_12
.end method

.method static sha256(Ljava/io/File;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 487
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 488
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 489
    const/high16 v2, 0x10000

    :try_start_d
    new-array v2, v2, [B

    :goto_f
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1f

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1a

    goto :goto_f

    :catchall_1a
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0

    :cond_1f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 490
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->hex([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static declared-synchronized testLoad()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 508
    const-class v1, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v1

    :try_start_3
    new-instance v0, Ljava/io/File;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v3, "safe"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_2b

    move-result v0

    if-eqz v0, :cond_14

    .line 512
    :goto_12
    monitor-exit v1

    return-void

    .line 509
    :cond_14
    :try_start_14
    new-instance v0, Ljava/io/File;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    const-string v3, "active.txt"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 510
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->load(Ljava/util/List;)V

    .line 511
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_2b

    goto :goto_12

    .line 508
    :catchall_2b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static declared-synchronized testReset(Ljava/io/File;)V
    .registers 4

    .prologue
    .line 501
    const-class v1, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipFile;
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_41

    :try_start_15
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_19
    .catchall {:try_start_15 .. :try_end_18} :catchall_41

    goto :goto_9

    :catch_19
    move-exception v0

    goto :goto_9

    .line 502
    :cond_1b
    :try_start_1b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->zips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->index:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->removed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-string v0, ""

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->chainKey:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    .line 503
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModContent;->dir:Ljava/io/File;

    if-eqz p0, :cond_3f

    const/4 v0, 0x1

    :goto_3b
    sput-boolean v0, Lfr/testudo/spacecorsair/mod/ModContent;->ready:Z
    :try_end_3d
    .catchall {:try_start_1b .. :try_end_3d} :catchall_41

    .line 504
    monitor-exit v1

    return-void

    .line 503
    :cond_3f
    const/4 v0, 0x0

    goto :goto_3b

    .line 501
    :catchall_41
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static declared-synchronized undo(Landroid/content/Context;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 331
    const-class v1, Lfr/testudo/spacecorsair/mod/ModContent;

    monitor-enter v1

    :try_start_3
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 332
    new-instance v2, Ljava/io/File;

    const-string v3, "previous.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 333
    new-instance v3, Ljava/io/File;

    const-string v4, "active.txt"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    .line 334
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModContent;->keyOf(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_44

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v0, 0x0

    .line 337
    :goto_2c
    monitor-exit v1

    return v0

    .line 335
    :cond_2e
    :try_start_2e
    new-instance v4, Ljava/io/File;

    const-string v5, "active.txt"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V

    .line 336
    new-instance v2, Ljava/io/File;

    const-string v4, "previous.txt"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModContent;->writeChain(Ljava/io/File;Ljava/util/List;)V
    :try_end_42
    .catchall {:try_start_2e .. :try_end_42} :catchall_44

    .line 337
    const/4 v0, 0x1

    goto :goto_2c

    .line 331
    :catchall_44
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static validate(Ljava/io/File;Ljava/lang/String;II)Ljava/lang/String;
    .registers 16

    .prologue
    .line 352
    const/4 v2, 0x0

    .line 354
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_280
    .catchall {:try_start_1 .. :try_end_6} :catchall_271

    .line 355
    const-wide/16 v4, 0x0

    .line 356
    const/4 v0, 0x0

    .line 357
    :try_start_9
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    move v2, v0

    .line 358
    :cond_e
    :goto_e
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 359
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 360
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 361
    const-string v7, "pack.txt"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_29

    const/4 v0, 0x1

    move v2, v0

    goto :goto_e

    .line 362
    :cond_29
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_4e

    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModContent;->safeDir(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad folder "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_47} :catch_244
    .catchall {:try_start_9 .. :try_end_47} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_4a
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_4a .. :try_end_4d} :catch_279

    .line 397
    :cond_4d
    :goto_4d
    return-object v0

    .line 363
    :cond_4e
    :try_start_4e
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModContent;->safeName(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file not allowed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_66
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_66} :catch_244
    .catchall {:try_start_4e .. :try_end_66} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_69
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6c
    .catch Ljava/lang/Throwable; {:try_start_69 .. :try_end_6c} :catch_6d

    goto :goto_4d

    :catch_6d
    move-exception v1

    goto :goto_4d

    .line 364
    :cond_6f
    :try_start_6f
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v8

    .line 365
    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-gez v0, :cond_94

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown size: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_6f .. :try_end_8b} :catch_244
    .catchall {:try_start_6f .. :try_end_8b} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_8e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_91} :catch_92

    goto :goto_4d

    :catch_92
    move-exception v1

    goto :goto_4d

    .line 366
    :cond_94
    add-long/2addr v4, v8

    .line 367
    const-wide/32 v6, 0x12c00000

    cmp-long v0, v4, v6

    if-lez v0, :cond_e

    :try_start_9c
    const-string v0, "pack too large"
    :try_end_9e
    .catch Ljava/lang/Throwable; {:try_start_9c .. :try_end_9e} :catch_244
    .catchall {:try_start_9c .. :try_end_9e} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_a0
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a3
    .catch Ljava/lang/Throwable; {:try_start_a0 .. :try_end_a3} :catch_a4

    goto :goto_4d

    :catch_a4
    move-exception v1

    goto :goto_4d

    .line 369
    :cond_a6
    if-nez v2, :cond_b2

    :try_start_a8
    const-string v0, "no pack.txt"
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_a8 .. :try_end_aa} :catch_244
    .catchall {:try_start_a8 .. :try_end_aa} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_ac
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_af
    .catch Ljava/lang/Throwable; {:try_start_ac .. :try_end_af} :catch_b0

    goto :goto_4d

    :catch_b0
    move-exception v1

    goto :goto_4d

    .line 370
    :cond_b2
    :try_start_b2
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 371
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->packInfo(Ljava/util/zip/ZipFile;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    :goto_bd
    if-ge v0, v4, :cond_e6

    aget-object v5, v3, v0

    const/16 v6, 0x3d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_e3

    const-string v7, "remove="

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_e3

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e3
    add-int/lit8 v0, v0, 0x1

    goto :goto_bd

    .line 372
    :cond_e6
    const-string v0, "id"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fe

    const-string v0, "pack id differs"
    :try_end_f4
    .catch Ljava/lang/Throwable; {:try_start_b2 .. :try_end_f4} :catch_244
    .catchall {:try_start_b2 .. :try_end_f4} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_f6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_f9
    .catch Ljava/lang/Throwable; {:try_start_f6 .. :try_end_f9} :catch_fb

    goto/16 :goto_4d

    :catch_fb
    move-exception v1

    goto/16 :goto_4d

    .line 373
    :cond_fe
    :try_start_fe
    const-string v0, "build"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v3, -0x1

    invoke-static {v0, v3}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 374
    if-eq v0, p2, :cond_11b

    if-eqz v0, :cond_11b

    const-string v0, "pack is for another game build"
    :try_end_111
    .catch Ljava/lang/Throwable; {:try_start_fe .. :try_end_111} :catch_244
    .catchall {:try_start_fe .. :try_end_111} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_113
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_116
    .catch Ljava/lang/Throwable; {:try_start_113 .. :try_end_116} :catch_118

    goto/16 :goto_4d

    :catch_118
    move-exception v1

    goto/16 :goto_4d

    .line 375
    :cond_11b
    if-nez v0, :cond_1a3

    .line 376
    :try_start_11d
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModContent;->packInfo(Ljava/util/zip/ZipFile;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    :goto_123
    if-ge v0, v4, :cond_154

    aget-object v5, v3, v0

    const-string v6, "remove="

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_151

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "asset pack removes "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x7

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_146
    .catch Ljava/lang/Throwable; {:try_start_11d .. :try_end_146} :catch_244
    .catchall {:try_start_11d .. :try_end_146} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_149
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_14c
    .catch Ljava/lang/Throwable; {:try_start_149 .. :try_end_14c} :catch_14e

    goto/16 :goto_4d

    :catch_14e
    move-exception v1

    goto/16 :goto_4d

    .line 376
    :cond_151
    add-int/lit8 v0, v0, 0x1

    goto :goto_123

    .line 377
    :cond_154
    :try_start_154
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    .line 378
    :cond_158
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_1a3

    .line 379
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 380
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_158

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "pack.txt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_158

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "modart/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_158

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "asset pack holds "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_198
    .catch Ljava/lang/Throwable; {:try_start_154 .. :try_end_198} :catch_244
    .catchall {:try_start_154 .. :try_end_198} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_19b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_19e
    .catch Ljava/lang/Throwable; {:try_start_19b .. :try_end_19e} :catch_1a0

    goto/16 :goto_4d

    :catch_1a0
    move-exception v1

    goto/16 :goto_4d

    .line 383
    :cond_1a3
    :try_start_1a3
    const-string v0, "api"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModContent;->parseInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, p3, :cond_1be

    const-string v0, "pack is for another content version"
    :try_end_1b4
    .catch Ljava/lang/Throwable; {:try_start_1a3 .. :try_end_1b4} :catch_244
    .catchall {:try_start_1a3 .. :try_end_1b4} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_1b6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1b9
    .catch Ljava/lang/Throwable; {:try_start_1b6 .. :try_end_1b9} :catch_1bb

    goto/16 :goto_4d

    :catch_1bb
    move-exception v1

    goto/16 :goto_4d

    .line 385
    :cond_1be
    :try_start_1be
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    .line 386
    const v0, 0x8000

    new-array v5, v0, [B

    .line 387
    :cond_1c7
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_266

    .line 388
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 389
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1c7

    .line 390
    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    :try_end_1dc
    .catch Ljava/lang/Throwable; {:try_start_1be .. :try_end_1dc} :catch_244
    .catchall {:try_start_1be .. :try_end_1dc} :catchall_27e

    move-result-object v6

    .line 391
    const-wide/16 v2, 0x0

    .line 392
    :cond_1df
    :try_start_1df
    invoke-virtual {v6, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_213

    int-to-long v8, v7

    add-long/2addr v2, v8

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v8

    cmp-long v7, v2, v8

    if-lez v7, :cond_1df

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "size mismatch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_205
    .catchall {:try_start_1df .. :try_end_205} :catchall_23f

    move-result-object v0

    :try_start_206
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_209
    .catch Ljava/lang/Throwable; {:try_start_206 .. :try_end_209} :catch_244
    .catchall {:try_start_206 .. :try_end_209} :catchall_27e

    .line 399
    if-eqz v1, :cond_4d

    :try_start_20b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_20e
    .catch Ljava/lang/Throwable; {:try_start_20b .. :try_end_20e} :catch_210

    goto/16 :goto_4d

    :catch_210
    move-exception v1

    goto/16 :goto_4d

    .line 392
    :cond_213
    :try_start_213
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 393
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v6

    cmp-long v2, v2, v6

    if-eqz v2, :cond_1c7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "size mismatch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_234
    .catch Ljava/lang/Throwable; {:try_start_213 .. :try_end_234} :catch_244
    .catchall {:try_start_213 .. :try_end_234} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_237
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_23a
    .catch Ljava/lang/Throwable; {:try_start_237 .. :try_end_23a} :catch_23c

    goto/16 :goto_4d

    :catch_23c
    move-exception v1

    goto/16 :goto_4d

    .line 392
    :catchall_23f
    move-exception v0

    :try_start_240
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    throw v0
    :try_end_244
    .catch Ljava/lang/Throwable; {:try_start_240 .. :try_end_244} :catch_244
    .catchall {:try_start_240 .. :try_end_244} :catchall_27e

    .line 396
    :catch_244
    move-exception v0

    .line 397
    :goto_245
    :try_start_245
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "not a valid pack: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_25b
    .catchall {:try_start_245 .. :try_end_25b} :catchall_27e

    move-result-object v0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_25e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_261
    .catch Ljava/lang/Throwable; {:try_start_25e .. :try_end_261} :catch_263

    goto/16 :goto_4d

    :catch_263
    move-exception v1

    goto/16 :goto_4d

    .line 395
    :cond_266
    const/4 v0, 0x0

    .line 399
    if-eqz v1, :cond_4d

    :try_start_269
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_26c
    .catch Ljava/lang/Throwable; {:try_start_269 .. :try_end_26c} :catch_26e

    goto/16 :goto_4d

    :catch_26e
    move-exception v1

    goto/16 :goto_4d

    :catchall_271
    move-exception v0

    move-object v1, v2

    :goto_273
    if-eqz v1, :cond_278

    :try_start_275
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_278
    .catch Ljava/lang/Throwable; {:try_start_275 .. :try_end_278} :catch_27c

    .line 400
    :cond_278
    :goto_278
    throw v0

    .line 399
    :catch_279
    move-exception v1

    goto/16 :goto_4d

    :catch_27c
    move-exception v1

    goto :goto_278

    :catchall_27e
    move-exception v0

    goto :goto_273

    .line 396
    :catch_280
    move-exception v0

    move-object v1, v2

    goto :goto_245
.end method

.method static writeChain(Ljava/io/File;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 456
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 457
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v3, v0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 458
    :cond_2f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 459
    return-void
.end method

.method static writeText(Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 476
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 477
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 478
    :try_start_21
    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_5c

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 479
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_61

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_61

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rename "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 478
    :catchall_5c
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0

    .line 480
    :cond_61
    return-void
.end method
