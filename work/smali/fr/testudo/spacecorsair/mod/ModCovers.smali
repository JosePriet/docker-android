.class final Lfr/testudo/spacecorsair/mod/ModCovers;
.super Ljava/lang/Object;
.source "ModCovers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    }
.end annotation


# static fields
.field static final INDEX:Ljava/lang/String; = "covers/index.json"


# instance fields
.field final counts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final ids:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final indexed:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModCovers$Item;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    .line 23
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->ids:Ljava/util/HashSet;

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->indexed:Ljava/util/HashSet;

    return-void
.end method

.method static allowed(ZZZILjava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 38
    if-eqz p0, :cond_15

    if-nez p1, :cond_15

    const-string v1, "2d"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "3d"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    .line 40
    :cond_15
    :goto_15
    return v0

    .line 39
    :cond_16
    const-string v1, "owned"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "owned_s5"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 40
    :cond_26
    const/4 v1, 0x5

    if-ge p3, v1, :cond_3b

    const-string v1, "owned_s5"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    if-eqz p2, :cond_3b

    const-string v1, "3d"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    :cond_3b
    const/4 v0, 0x1

    goto :goto_15
.end method

.method static available(Ljava/util/Set;Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 130
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModCovers;->slot(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method static key()Ljava/lang/String;
    .registers 1

    .prologue
    .line 26
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-eqz v0, :cond_7

    const-string v0, "testCover"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "pilotCover"

    goto :goto_6
.end method

.method static load(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModCovers;
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 64
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModCovers;

    invoke-direct {v1}, Lfr/testudo/spacecorsair/mod/ModCovers;-><init>()V

    .line 65
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_e

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v0, :cond_10

    :cond_e
    move-object v0, v1

    .line 86
    :goto_f
    return-object v0

    .line 67
    :cond_10
    :try_start_10
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 68
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_21
    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 69
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v5

    .line 70
    if-eqz v5, :cond_21

    iget-boolean v6, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    if-nez v6, :cond_21

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-virtual {v3, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_3c} :catch_3d

    goto :goto_21

    .line 85
    :catch_3d
    move-exception v0

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModCovers;

    invoke-direct {v0}, Lfr/testudo/spacecorsair/mod/ModCovers;-><init>()V

    goto :goto_f

    .line 72
    :cond_44
    :try_start_44
    const-string v0, "covers/"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->names(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_49} :catch_3d

    move-result-object v4

    .line 74
    :try_start_4a
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModCovers;->read(Landroid/content/Context;)Lcom/google/gson/JsonArray;

    move-result-object v5

    move v0, v2

    .line 75
    :goto_4f
    const/16 v6, 0x80

    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I
    :try_end_58
    .catch Ljava/lang/StackOverflowError; {:try_start_4a .. :try_end_58} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_58} :catch_69
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_58} :catch_3d

    move-result v6

    if-ge v0, v6, :cond_6a

    .line 76
    :try_start_5b
    invoke-virtual {v5, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v6

    invoke-virtual {v1, v6, v3, v4}, Lfr/testudo/spacecorsair/mod/ModCovers;->add(Lcom/google/gson/JsonObject;Ljava/util/Map;Ljava/util/Set;)V
    :try_end_66
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_66} :catch_8e
    .catch Ljava/lang/StackOverflowError; {:try_start_5b .. :try_end_66} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_66} :catch_69

    .line 75
    :goto_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_4f

    .line 80
    :catch_69
    move-exception v0

    .line 81
    :cond_6a
    :goto_6a
    :try_start_6a
    sget-object v4, Lfr/testudo/spacecorsair/mod/ModScene;->ALL:[Lfr/testudo/spacecorsair/mod/ModScene;

    array-length v5, v4

    move v0, v2

    :goto_6e
    if-ge v0, v5, :cond_8a

    aget-object v2, v4, v0

    .line 82
    iget-object v6, v2, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_87

    iget-object v6, v1, Lfr/testudo/spacecorsair/mod/ModCovers;->indexed:Ljava/util/HashSet;

    iget-object v7, v2, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_87

    .line 83
    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/mod/ModCovers;->model(Lfr/testudo/spacecorsair/mod/ModScene;)V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_6a .. :try_end_87} :catch_3d

    .line 81
    :cond_87
    add-int/lit8 v0, v0, 0x1

    goto :goto_6e

    :cond_8a
    move-object v0, v1

    .line 86
    goto :goto_f

    .line 79
    :catch_8c
    move-exception v0

    goto :goto_6a

    .line 77
    :catch_8e
    move-exception v6

    goto :goto_66
.end method

.method static parse(Ljava/lang/String;)Lcom/google/gson/JsonArray;
    .registers 3

    .prologue
    .line 60
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    const-string v1, "covers"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0

    return-object v0
.end method

.method static read(Landroid/content/Context;)Lcom/google/gson/JsonArray;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 46
    const-string v0, "covers/index.json"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 47
    if-nez v1, :cond_e

    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 55
    :goto_d
    return-object v0

    .line 49
    :cond_e
    :try_start_e
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 50
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 51
    :goto_17
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_39

    .line 52
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    const/high16 v5, 0x10000

    if-le v4, v5, :cond_2f

    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_34

    .line 56
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_d

    .line 53
    :cond_2f
    const/4 v4, 0x0

    :try_start_30
    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_17

    .line 56
    :catchall_34
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0

    .line 55
    :cond_39
    :try_start_39
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCovers;->parse(Ljava/lang/String;)Lcom/google/gson/JsonArray;
    :try_end_42
    .catchall {:try_start_39 .. :try_end_42} :catchall_34

    move-result-object v0

    .line 56
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_d
.end method

.method static slot(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 43
    if-eqz p0, :cond_1a

    const-string v0, "covers/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, ".webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->safeName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method


# virtual methods
.method add(Lcom/google/gson/JsonObject;Ljava/util/Map;Ljava/util/Set;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/JsonObject;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;",
            ">;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 96
    const-string v0, "ship"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v6

    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    .line 97
    const-string v0, "2d"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->indexed:Ljava/util/HashSet;

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 98
    :cond_2b
    invoke-interface {p2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 99
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v9

    .line 100
    if-eqz v9, :cond_59

    const/4 v0, 0x1

    iget-boolean v1, v9, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    iget v2, v9, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->cls:I

    const/4 v5, 0x6

    if-ne v2, v5, :cond_5a

    const/4 v2, 0x1

    :goto_41
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v3

    const-string v5, "unlock"

    invoke-virtual {p1, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lfr/testudo/spacecorsair/mod/ModCovers;->allowed(ZZZILjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5c

    .line 127
    :cond_59
    :goto_59
    return-void

    .line 100
    :cond_5a
    const/4 v2, 0x0

    goto :goto_41

    .line 101
    :cond_5c
    const-string v0, "faction"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    .line 102
    const-string v0, "[a-z0-9_]{1,56}"

    invoke-virtual {v6, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-static {v9}, Lfr/testudo/spacecorsair/mod/ModShips;->factionKey(Lfr/testudo/spacecorsair/mod/ModShips$Hull;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_59

    .line 103
    const-string v0, "lore"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 104
    const-string v1, "en"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v10

    const-string v1, "es"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v11

    .line 105
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_59

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_59

    .line 106
    new-instance v5, Lfr/testudo/spacecorsair/mod/ModScene;

    iget-object v9, v9, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->name:Ljava/lang/String;

    invoke-direct/range {v5 .. v11}, Lfr/testudo/spacecorsair/mod/ModScene;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string v0, "3d"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 108
    if-eqz v0, :cond_124

    .line 109
    const-string v0, "file"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {p3, v0}, Lfr/testudo/spacecorsair/mod/ModCovers;->available(Ljava/util/Set;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_59

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/3d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->ids:Ljava/util/HashSet;

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 111
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/3d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    const/4 v3, 0x1

    invoke-direct {v2, v5, v6, v0, v3}, Lfr/testudo/spacecorsair/mod/ModCovers$Item;-><init>(Lfr/testudo/spacecorsair/mod/ModScene;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_59

    .line 117
    :cond_124
    const-string v0, "file"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modart/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_stage5.webp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 118
    invoke-virtual {p0, v5}, Lfr/testudo/spacecorsair/mod/ModCovers;->model(Lfr/testudo/spacecorsair/mod/ModScene;)V

    .line 119
    const-string v0, "angles"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1ba

    const-string v0, "angles"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0

    move-object v1, v0

    .line 120
    :goto_163
    const/4 v0, 0x0

    move v2, v0

    :goto_165
    if-eqz v1, :cond_59

    const/4 v0, 0x3

    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v2, v0, :cond_59

    .line 121
    invoke-virtual {v1, v2}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    .line 122
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bd

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 123
    :goto_18e
    const/4 v4, 0x3

    if-ge v0, v4, :cond_1b6

    invoke-static {p3, v3}, Lfr/testudo/spacecorsair/mod/ModCovers;->available(Ljava/util/Set;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b6

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->ids:Ljava/util/HashSet;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1bf

    .line 120
    :cond_1b6
    :goto_1b6
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_165

    .line 119
    :cond_1ba
    const/4 v0, 0x0

    move-object v1, v0

    goto :goto_163

    .line 122
    :cond_1bd
    const/4 v0, 0x0

    goto :goto_18e

    .line 124
    :cond_1bf
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->counts:Ljava/util/HashMap;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v4, v5, v8, v3, v9}, Lfr/testudo/spacecorsair/mod/ModCovers$Item;-><init>(Lfr/testudo/spacecorsair/mod/ModScene;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b6
.end method

.method loading(Lfr/testudo/spacecorsair/mod/ModScene;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    .registers 6

    .prologue
    .line 29
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    if-eqz v2, :cond_6

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    iget-object v3, p1, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 30
    :goto_22
    return-object v0

    :cond_23
    const/4 v0, 0x0

    goto :goto_22
.end method

.method model(Lfr/testudo/spacecorsair/mod/ModScene;)V
    .registers 7

    .prologue
    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_stage5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->hasAtlas(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_37

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_stage5_armoured"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->hasAtlas(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 93
    :cond_36
    :goto_36
    return-void

    .line 91
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "model_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->ids:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v2, p1, v0, v3, v4}, Lfr/testudo/spacecorsair/mod/ModCovers$Item;-><init>(Lfr/testudo/spacecorsair/mod/ModScene;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36
.end method

.method selected(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    .registers 6

    .prologue
    .line 33
    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModEntry;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModCovers;->key()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 34
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModCovers;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 35
    :goto_28
    return-object v0

    :cond_29
    const/4 v0, 0x0

    goto :goto_28
.end method
