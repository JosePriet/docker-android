.class final Lfr/testudo/spacecorsair/mod/ModSlides;
.super Ljava/lang/Object;
.source "ModSlides.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModSlides$Slide;,
        Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;,
        Lfr/testudo/spacecorsair/mod/ModSlides$Layer;
    }
.end annotation


# static fields
.field static final FADE_MS:I = 0x15e

.field static final MAX_BYTES:I = 0x10000

.field static final MAX_LORE:I = 0x12c

.field static final MAX_ROWS:I = 0x40

.field static final MAX_TITLE:I = 0x3c

.field static final PREF_FIRST:Ljava/lang/String; = "slidesFirstDone"

.field static final PREF_SEEN:Ljava/lang/String; = "slidesSeen"

.field static final SEQUENCE:Ljava/lang/String; = "loading/sequence.json"

.field static final TYPES:[Ljava/lang/String;

.field private static sessionFirst:Z

.field private static sessionSeen:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 20
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ship"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "scene"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "tip"

    aput-object v2, v0, v1

    sput-object v0, Lfr/testudo/spacecorsair/mod/ModSlides;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Set;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModSlides;->sessionSeen:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$002(Ljava/util/Set;)Ljava/util/Set;
    .registers 1

    .prologue
    .line 18
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModSlides;->sessionSeen:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100()Z
    .registers 1

    .prologue
    .line 18
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModSlides;->sessionFirst:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 18
    sput-boolean p0, Lfr/testudo/spacecorsair/mod/ModSlides;->sessionFirst:Z

    return p0
.end method

.method static artPath(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 48
    if-eqz p0, :cond_14

    const-string v0, "loading/[a-z0-9_]{1,64}\\.webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "covers/[a-z0-9_]{1,64}\\.webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static files(Landroid/content/Context;)Ljava/util/Set;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 179
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 180
    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/String;

    const-string v1, "loading/"

    aput-object v1, v3, v0

    const/4 v1, 0x1

    const-string v4, "covers/"

    aput-object v4, v3, v1

    array-length v4, v3

    move v1, v0

    :goto_14
    if-ge v1, v4, :cond_4b

    aget-object v5, v3, v1

    .line 181
    invoke-static {p0, v5}, Lfr/testudo/spacecorsair/mod/ModContent;->names(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_20
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ".webp"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 180
    :cond_47
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_14

    .line 182
    :cond_4b
    return-object v2
.end method

.method static join(Ljava/util/Set;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 156
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_25

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_25
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e

    .line 157
    :cond_29
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static known(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 52
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModSlides;->TYPES:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_5
    if-ge v1, v3, :cond_10

    aget-object v4, v2, v1

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 v0, 0x1

    .line 53
    :cond_10
    return v0

    .line 52
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method static lang(Lcom/google/gson/JsonObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 62
    invoke-virtual {p0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 63
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v1

    if-nez v1, :cond_e

    :cond_c
    const/4 v0, 0x0

    .line 64
    :goto_d
    return-object v0

    :cond_e
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    invoke-static {v0, p2}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d
.end method

.method static load(Landroid/content/Context;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;"
        }
    .end annotation

    .prologue
    .line 203
    :try_start_0
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 204
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSlides;->read(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModSlides;->files(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSlides;->parse(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;

    move-result-object v0

    .line 205
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 206
    :goto_15
    return-object v0

    .line 205
    :cond_16
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSlides;->pilot()Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModSlides;->visible(Ljava/util/List;Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;)Ljava/util/List;
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1d} :catch_1f

    move-result-object v0

    goto :goto_15

    .line 206
    :catch_1f
    move-exception v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_15
.end method

.method static next(Ljava/util/List;ZLjava/util/Set;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Ljava/util/Random;)Lfr/testudo/spacecorsair/mod/ModSlides$Slide;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;Z",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            "Ljava/util/Random;",
            ")",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;"
        }
    .end annotation

    .prologue
    .line 135
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    .line 145
    :goto_7
    return-object v0

    .line 136
    :cond_8
    if-eqz p1, :cond_2c

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->first:Z

    if-eqz v2, :cond_e

    iget-object v2, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 137
    :cond_2c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 138
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_35
    :goto_35
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v3, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_35

    .line 139
    :cond_4d
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 140
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_57
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_57

    .line 141
    :cond_69
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6d
    :goto_6d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    if-ne v0, p3, :cond_82

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_6d

    :cond_82
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    .line 143
    :cond_86
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p4, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    .line 144
    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7
.end method

.method static parse(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;"
        }
    .end annotation

    .prologue
    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 102
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_10

    .line 114
    :cond_f
    :goto_f
    return-object v0

    .line 104
    :cond_10
    :try_start_10
    new-instance v1, Lcom/google/gson/JsonParser;

    invoke-direct {v1}, Lcom/google/gson/JsonParser;-><init>()V

    invoke-virtual {v1, p0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    const-string v2, "slides"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v3

    .line 105
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 106
    const/4 v1, 0x0

    move v2, v1

    :goto_2e
    const/16 v1, 0x40

    invoke-virtual {v3}, Lcom/google/gson/JsonArray;->size()I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_37} :catch_63
    .catch Ljava/lang/StackOverflowError; {:try_start_10 .. :try_end_37} :catch_6a

    move-result v1

    if-ge v2, v1, :cond_f

    .line 108
    :try_start_3a
    invoke-virtual {v3, v2}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-virtual {v3, v2}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    invoke-static {v1, p1}, Lfr/testudo/spacecorsair/mod/ModSlides;->row(Lcom/google/gson/JsonObject;Ljava/util/Set;)Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    move-result-object v1

    .line 109
    :goto_50
    if-eqz v1, :cond_5d

    iget-object v5, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5d
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_5d} :catch_71
    .catch Ljava/lang/StackOverflowError; {:try_start_3a .. :try_end_5d} :catch_6a

    .line 106
    :cond_5d
    :goto_5d
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2e

    .line 108
    :cond_61
    const/4 v1, 0x0

    goto :goto_50

    .line 112
    :catch_63
    move-exception v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_f

    .line 113
    :catch_6a
    move-exception v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_f

    .line 110
    :catch_71
    move-exception v1

    goto :goto_5d
.end method

.method static pilot()Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 187
    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v0, :cond_9

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v0, :cond_b

    :cond_9
    move-object v0, v1

    .line 197
    :goto_a
    return-object v0

    .line 189
    :cond_b
    :try_start_b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 190
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->playerInfo:Lfr/testudo/spacecorsair/business/player/PlayerInfo;

    iget-object v0, v0, Lfr/testudo/spacecorsair/business/player/PlayerInfo;->availShips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1c
    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    .line 191
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v4

    .line 192
    if-eqz v4, :cond_1c

    iget-boolean v5, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->dev:Z

    if-nez v5, :cond_1c

    iget-object v4, v4, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->stage(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    .line 197
    :catch_44
    move-exception v0

    move-object v0, v1

    goto :goto_a

    .line 194
    :cond_47
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModSlides$1;

    invoke-direct {v0, v2}, Lfr/testudo/spacecorsair/mod/ModSlides$1;-><init>(Ljava/util/HashMap;)V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_4c} :catch_44

    goto :goto_a
.end method

.method static read(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 164
    :try_start_1
    const-string v1, "loading/sequence.json"

    invoke-static {p0, v1}, Lfr/testudo/spacecorsair/mod/ModContent;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_26

    move-result-object v2

    .line 165
    if-nez v2, :cond_a

    .line 175
    :goto_9
    return-object v0

    .line 167
    :cond_a
    :try_start_a
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 168
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 169
    :goto_13
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_32

    .line 170
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I
    :try_end_1c
    .catchall {:try_start_a .. :try_end_1c} :catchall_2d

    move-result v5

    add-int/2addr v5, v4

    const/high16 v6, 0x10000

    if-le v5, v6, :cond_28

    .line 174
    :try_start_22
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_25} :catch_26

    goto :goto_9

    .line 175
    :catch_26
    move-exception v1

    goto :goto_9

    .line 171
    :cond_28
    const/4 v5, 0x0

    :try_start_29
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_13

    .line 174
    :catchall_2d
    move-exception v1

    :try_start_2e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw v1
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_32} :catch_26

    .line 173
    :cond_32
    :try_start_32
    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_2d

    move-result-object v1

    .line 174
    :try_start_38
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_26

    move-object v0, v1

    .line 173
    goto :goto_9
.end method

.method static row(Lcom/google/gson/JsonObject;Ljava/util/Set;)Lfr/testudo/spacecorsair/mod/ModSlides$Slide;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/JsonObject;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;"
        }
    .end annotation

    .prologue
    .line 69
    const-string v0, "id"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "type"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 70
    if-eqz v1, :cond_1c

    const-string v0, "[a-z0-9_]{1,56}"

    invoke-virtual {v1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModSlides;->known(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    :cond_1c
    const/4 v0, 0x0

    .line 96
    :goto_1d
    return-object v0

    .line 71
    :cond_1e
    const-string v0, "faction"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 72
    if-nez v5, :cond_28

    const-string v5, ""

    .line 73
    :cond_28
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_36

    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModScene;->index(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_3e

    :cond_34
    const/4 v0, 0x0

    goto :goto_1d

    :cond_36
    const-string v0, "tip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 74
    :cond_3e
    const-string v0, "fg"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "bg"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 75
    const-string v0, "ship"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    if-nez v3, :cond_56

    const/4 v0, 0x0

    goto :goto_1d

    .line 76
    :cond_56
    const-string v0, "scene"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    if-nez v4, :cond_62

    const/4 v0, 0x0

    goto :goto_1d

    .line 77
    :cond_62
    const/4 v0, 0x2

    new-array v6, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v3, v6, v0

    const/4 v0, 0x1

    aput-object v4, v6, v0

    array-length v7, v6

    const/4 v0, 0x0

    :goto_6d
    if-ge v0, v7, :cond_84

    aget-object v8, v6, v0

    if-eqz v8, :cond_81

    invoke-static {v8}, Lfr/testudo/spacecorsair/mod/ModSlides;->artPath(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7f

    invoke-interface {p1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_81

    :cond_7f
    const/4 v0, 0x0

    goto :goto_1d

    :cond_81
    add-int/lit8 v0, v0, 0x1

    goto :goto_6d

    .line 78
    :cond_84
    const-string v0, "title"

    const-string v6, "en"

    invoke-static {p0, v0, v6}, Lfr/testudo/spacecorsair/mod/ModSlides;->lang(Lcom/google/gson/JsonObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v0, "title"

    const-string v6, "es"

    invoke-static {p0, v0, v6}, Lfr/testudo/spacecorsair/mod/ModSlides;->lang(Lcom/google/gson/JsonObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v0, "lore"

    const-string v6, "en"

    invoke-static {p0, v0, v6}, Lfr/testudo/spacecorsair/mod/ModSlides;->lang(Lcom/google/gson/JsonObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v0, "lore"

    const-string v6, "es"

    invoke-static {p0, v0, v6}, Lfr/testudo/spacecorsair/mod/ModSlides;->lang(Lcom/google/gson/JsonObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 79
    if-eqz v10, :cond_ac

    if-eqz v11, :cond_ac

    if-eqz v12, :cond_ac

    if-nez v13, :cond_af

    :cond_ac
    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 80
    :cond_af
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_cb

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_cb

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v6, 0x3c

    if-gt v0, v6, :cond_cb

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v6, 0x3c

    if-le v0, v6, :cond_ce

    :cond_cb
    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 81
    :cond_ce
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_ea

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_ea

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v6, 0x12c

    if-gt v0, v6, :cond_ea

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v6, 0x12c

    if-le v0, v6, :cond_ed

    :cond_ea
    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 82
    :cond_ed
    const-string v0, "unlock"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 83
    if-nez v8, :cond_f7

    const-string v8, "always"

    .line 84
    :cond_f7
    const-string v0, "ship"

    invoke-static {p0, v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 85
    const-string v0, "always"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_118

    const-string v0, "owned"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_118

    const-string v0, "stage5"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_118

    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 86
    :cond_118
    const-string v0, "always"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12d

    if-eqz v9, :cond_12a

    const-string v0, "[a-z0-9_]{1,56}"

    invoke-virtual {v9, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12d

    :cond_12a
    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 87
    :cond_12d
    const/4 v6, 0x6

    .line 88
    const-string v0, "seconds"

    invoke-virtual {p0, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 89
    if-eqz v0, :cond_148

    .line 90
    :try_start_136
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsInt()I
    :try_end_139
    .catch Ljava/lang/RuntimeException; {:try_start_136 .. :try_end_139} :catch_144

    move-result v6

    .line 91
    const/4 v0, 0x3

    if-lt v6, v0, :cond_141

    const/16 v0, 0xf

    if-le v6, v0, :cond_148

    :cond_141
    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 90
    :catch_144
    move-exception v0

    const/4 v0, 0x0

    goto/16 :goto_1d

    .line 93
    :cond_148
    const-string v0, "first"

    invoke-virtual {p0, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 94
    const/4 v7, 0x0

    .line 95
    if-eqz v0, :cond_155

    :try_start_151
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsBoolean()Z
    :try_end_154
    .catch Ljava/lang/RuntimeException; {:try_start_151 .. :try_end_154} :catch_15c

    move-result v7

    .line 96
    :cond_155
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    invoke-direct/range {v0 .. v13}, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1d

    .line 95
    :catch_15c
    move-exception v0

    const/4 v0, 0x0

    goto/16 :goto_1d
.end method

.method static split(Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 149
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 150
    if-eqz p0, :cond_1f

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_f
    if-ge v0, v3, :cond_1f

    aget-object v4, v2, v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1c

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 151
    :cond_1f
    return-object v1
.end method

.method static str(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 57
    invoke-virtual {p0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 58
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v1

    if-nez v1, :cond_14

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return-object v0

    :cond_14
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    goto :goto_13
.end method

.method static unlocked(Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 119
    const-string v2, "always"

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->unlock:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 123
    :cond_c
    :goto_c
    return v0

    .line 120
    :cond_d
    if-nez p1, :cond_11

    move v0, v1

    goto :goto_c

    .line 122
    :cond_11
    :try_start_11
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->ship:Ljava/lang/String;

    invoke-interface {p1, v2}, Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;->stage(Ljava/lang/String;)I
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_16} :catch_25

    move-result v2

    .line 123
    const-string v3, "owned"

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->unlock:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    if-gez v2, :cond_c

    move v0, v1

    goto :goto_c

    .line 122
    :catch_25
    move-exception v0

    move v0, v1

    goto :goto_c

    .line 123
    :cond_28
    const/4 v3, 0x5

    if-ge v2, v3, :cond_c

    move v0, v1

    goto :goto_c
.end method

.method static visible(Ljava/util/List;Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;",
            ")",
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModSlides$Slide;",
            ">;"
        }
    .end annotation

    .prologue
    .line 127
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 128
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModSlides;->unlocked(Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 129
    :cond_1f
    return-object v1
.end method
