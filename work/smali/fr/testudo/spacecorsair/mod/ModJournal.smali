.class final Lfr/testudo/spacecorsair/mod/ModJournal;
.super Ljava/lang/Object;
.source "ModJournal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;
    }
.end annotation


# static fields
.field static final AWARD:Ljava/lang/String; = "ccef_award_v87"

.field static final POINTER:Ljava/lang/String; = "wallet_image_v87"


# instance fields
.field final alien:Ljava/lang/reflect/Field;

.field checkpoint:Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;

.field final credit:Ljava/lang/reflect/Field;

.field final gson:Lcom/google/gson/Gson;

.field final live:Lfr/testudo/spacecorsair/business/player/Inventory;

.field final prefs:Landroid/content/SharedPreferences;

.field final stock:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Lfr/testudo/spacecorsair/business/player/Inventory;Lcom/google/gson/Gson;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    .line 28
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 29
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    .line 30
    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    .line 31
    const-class v0, Lfr/testudo/spacecorsair/business/player/Inventory;

    const-string v1, "credit"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    .line 32
    const-class v0, Lfr/testudo/spacecorsair/business/player/Inventory;

    const-string v1, "inapCredit"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    .line 33
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 34
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 35
    return-void
.end method

.method private at(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 96
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->checkpoint:Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->checkpoint:Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;

    invoke-interface {v0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;->at(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method private commit(Ljava/util/Map;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 83
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 84
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 85
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v0, v4}, Lfr/testudo/spacecorsair/mod/ModJournal;->put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_14

    .line 86
    :cond_28
    :try_start_28
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2b} :catch_30

    move-result v0

    if-eqz v0, :cond_36

    const/4 v0, 0x1

    .line 91
    :goto_2f
    return v0

    .line 87
    :catch_30
    move-exception v0

    const-string v2, "ModJournal.commit"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    :cond_36
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 89
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_44
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v0, v4}, Lfr/testudo/spacecorsair/mod/ModJournal;->put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_44

    .line 90
    :cond_58
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "wallet"

    const-string v1, "rollback pending, retain image for restore"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_65
    const/4 v0, 0x0

    goto :goto_2f
.end method

.method static current()Lfr/testudo/spacecorsair/mod/ModJournal;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 38
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    .line 39
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModJournal;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    iget-object v3, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    iget-object v4, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->gson:Lcom/google/gson/Gson;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->context:Landroid/content/Context;

    const-string v5, "inventory"

    .line 40
    invoke-virtual {v0, v5}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, v2, v3, v4, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;-><init>(Landroid/content/SharedPreferences;Lfr/testudo/spacecorsair/business/player/Inventory;Lcom/google/gson/Gson;Ljava/io/File;)V

    .line 39
    return-object v1
.end method

.method private gain(Ljava/util/Map;Ljava/lang/String;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "I)Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_core_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 193
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 194
    if-ltz v2, :cond_22

    const v3, 0x7fffffff

    sub-int/2addr v3, p3

    if-le v2, v3, :cond_23

    .line 196
    :cond_22
    :goto_22
    return v0

    .line 195
    :cond_23
    add-int v0, v2, p3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    const/4 v0, 0x1

    goto :goto_22
.end method

.method private image(Ljava/lang/String;)Ljava/io/File;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 44
    const-string v0, "[a-f0-9-]{36}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid wallet transaction"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    :cond_10
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inventory.v87."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private pending()Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 49
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "wallet_image_v87"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 50
    if-nez v1, :cond_c

    :goto_b
    return-object v0

    :cond_c
    invoke-direct {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->image(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_b
.end method

.method private static put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .prologue
    .line 75
    if-nez p2, :cond_6

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 78
    :goto_5
    return-void

    .line 76
    :cond_6
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_14

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_5

    .line 77
    :cond_14
    check-cast p2, Ljava/lang/String;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_5
.end method

.method static receipt(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 11

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    .line 160
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 161
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%,d"

    new-array v3, v5, [Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v5, v0, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 162
    if-eqz p1, :cond_61

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Consejo Intergal\u00e1ctico Humano: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cr\u00e9ditos, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v0, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " n\u00facleos neutrales, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v0, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " n\u00facleos por facci\u00f3n y "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v0, v0, v8

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cr\u00e9ditos alien\u00edgenas. La pr\u00f3xima vez no escapar\u00e1s."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 162
    :goto_60
    return-object v0

    .line 167
    :cond_61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Human Intergalactic Council: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " credits, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v0, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " neutral cores, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v0, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cores per faction and "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v0, v0, v8

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " alien credits. You will not escape next time."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_60
.end method

.method private transact(JJLjava/util/Map;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 99
    cmp-long v2, p1, v4

    if-ltz v2, :cond_c

    cmp-long v2, p3, v4

    if-gez v2, :cond_d

    .line 127
    :cond_c
    :goto_c
    return v0

    .line 100
    :cond_d
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->pending()Ljava/io/File;

    move-result-object v2

    .line 101
    if-eqz v2, :cond_21

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_21

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 102
    :cond_21
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 103
    invoke-direct {p0, v2}, Lfr/testudo/spacecorsair/mod/ModJournal;->image(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 104
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v4, v5}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v4

    .line 105
    const-string v5, "credit"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 106
    const-string v5, "inapCredit"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 107
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 109
    :try_start_50
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v6, v4}, Lcom/google/gson/Gson;->toJson(Lcom/google/gson/JsonElement;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "UTF-8"

    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 110
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V
    :try_end_66
    .catchall {:try_start_50 .. :try_end_66} :catchall_85

    .line 111
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 112
    invoke-virtual {p0, v3}, Lfr/testudo/spacecorsair/mod/ModJournal;->load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;

    move-result-object v4

    .line 113
    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v6

    cmp-long v5, v6, p1

    if-nez v5, :cond_7d

    invoke-virtual {v4}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v4

    cmp-long v4, v4, p3

    if-eqz v4, :cond_8a

    .line 114
    :cond_7d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "wallet round trip failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 111
    :catchall_85
    move-exception v0

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    throw v0

    .line 115
    :cond_8a
    const-string v4, "synced"

    invoke-direct {p0, v4}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 116
    const-string v4, "wallet_image_v87"

    invoke-interface {p5, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    invoke-direct {p0, p5}, Lfr/testudo/spacecorsair/mod/ModJournal;->commit(Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 118
    const-string v0, "committed"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v2, p1, p2}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 122
    const-string v0, "credits"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v2, p3, p4}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 124
    const-string v0, "aliens"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 125
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_c4

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    .line 126
    :cond_c4
    const-string v0, "installed"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    move v0, v1

    .line 127
    goto/16 :goto_c
.end method


# virtual methods
.method grant(Ljava/lang/String;[Ljava/lang/String;Z)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/16 v11, 0xa

    const/4 v2, 0x0

    .line 171
    if-eqz p1, :cond_14

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ccef_award_v87"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_14
    move v0, v2

    .line 188
    :goto_15
    return v0

    .line 172
    :cond_16
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 173
    aget-object v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 174
    const/4 v4, 0x2

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x3

    aget-object v5, v0, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x4

    aget-object v0, v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 175
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "ccef_clears"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v1, v0, :cond_5c

    if-ltz v1, :cond_5c

    const v0, 0x7fffffff

    if-eq v1, v0, :cond_5c

    if-ltz v3, :cond_5c

    const v0, 0x5f5e100

    if-gt v3, v0, :cond_5c

    if-ltz v4, :cond_5c

    if-ltz v5, :cond_5c

    if-gez v7, :cond_5e

    :cond_5c
    move v0, v2

    .line 176
    goto :goto_15

    .line 177
    :cond_5e
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 178
    const-string v0, "ccef_award_v87"

    invoke-interface {v6, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    const-string v0, "ccef_clears"

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "inbox"

    const-string v8, ""

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 181
    array-length v0, v8

    add-int/lit8 v0, v0, -0x27

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 182
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v1

    .line 183
    :goto_90
    array-length v10, v8

    if-ge v0, v10, :cond_a7

    aget-object v10, v8, v0

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a4

    aget-object v10, v8, v0

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_a4
    add-int/lit8 v0, v0, 0x1

    goto :goto_90

    .line 184
    :cond_a7
    const-string v0, "inbox"

    invoke-static {p1, p3}, Lfr/testudo/spacecorsair/mod/ModJournal;->receipt(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    const-string v0, "inboxRead"

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "inboxRead"

    invoke-interface {v8, v9, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    sub-int v1, v8, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    const-string v0, "neutral"

    invoke-direct {p0, v6, v0, v4}, Lfr/testudo/spacecorsair/mod/ModJournal;->gain(Ljava/util/Map;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_de

    move v0, v2

    goto/16 :goto_15

    .line 187
    :cond_de
    array-length v1, p2

    move v0, v2

    :goto_e0
    if-ge v0, v1, :cond_f0

    aget-object v4, p2, v0

    invoke-direct {p0, v6, v4, v5}, Lfr/testudo/spacecorsair/mod/ModJournal;->gain(Ljava/util/Map;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_ed

    move v0, v2

    goto/16 :goto_15

    :cond_ed
    add-int/lit8 v0, v0, 0x1

    goto :goto_e0

    .line 188
    :cond_f0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    int-to-long v2, v3

    add-long/2addr v2, v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v0

    int-to-long v4, v7

    add-long/2addr v4, v0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModJournal;->transact(JJLjava/util/Map;)Z

    move-result v0

    goto/16 :goto_15
.end method

.method load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 54
    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 55
    :try_start_c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    const-class v2, Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/Inventory;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_1a

    .line 56
    invoke-virtual {v1}, Ljava/io/Reader;->close()V

    .line 55
    return-object v0

    .line 56
    :catchall_1a
    move-exception v0

    invoke-virtual {v1}, Ljava/io/Reader;->close()V

    throw v0
.end method

.method recover()Lfr/testudo/spacecorsair/business/player/Inventory;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 61
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->pending()Ljava/io/File;

    move-result-object v1

    .line 62
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 63
    if-eqz v2, :cond_2e

    array-length v3, v2

    const/4 v0, 0x0

    :goto_12
    if-ge v0, v3, :cond_2e

    aget-object v4, v2, v0

    .line 64
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "inventory[.]v87[.][a-f0-9-]{36}"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-virtual {v4, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 63
    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 66
    :cond_2e
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_39

    :cond_36
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 71
    :cond_38
    :goto_38
    return-object v0

    .line 67
    :cond_39
    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->validate()V

    .line 69
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->setAsPlayerInventory()V

    .line 70
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_38

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    goto :goto_38
.end method

.method refit(Ljava/lang/String;IIILjava/lang/String;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_refit_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 132
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "v35_parts"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 133
    if-ltz p2, :cond_3b

    const/16 v3, 0xa

    if-ge p2, v3, :cond_3b

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, p2, :cond_3b

    if-ltz p3, :cond_3b

    if-ltz p4, :cond_3b

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 134
    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v4

    int-to-long v6, p3

    cmp-long v3, v4, v6

    if-ltz v3, :cond_3b

    if-ge v2, p4, :cond_3c

    .line 144
    :cond_3b
    :goto_3b
    return v0

    .line 135
    :cond_3c
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 136
    add-int/lit8 v3, p2, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    const-string v1, "v35_parts"

    sub-int/2addr v2, p4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    if-eqz p5, :cond_7b

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_core_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 140
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 141
    const/4 v3, 0x1

    if-lt v2, v3, :cond_3b

    .line 142
    add-int/lit8 v0, v2, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    :cond_7b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    int-to-long v2, p3

    sub-long v2, v0, v2

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModJournal;->transact(JJLjava/util/Map;)Z

    move-result v0

    goto :goto_3b
.end method

.method victory(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v0, 0x0

    .line 150
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "ccef_award_v87"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 151
    if-eqz v1, :cond_11

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 156
    :cond_10
    :goto_10
    return v0

    .line 152
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "ccef_clears"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 153
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 154
    const-string v1, "ccef_award_v87"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    const-string v1, "ccef_pending"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->commit(Ljava/util/Map;)Z

    move-result v0

    goto :goto_10
.end method
