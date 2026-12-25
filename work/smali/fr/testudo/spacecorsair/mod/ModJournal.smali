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

.field private static final PRIOR:Ljava/lang/String; = "wallet_prior_v90"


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

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    .line 31
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 32
    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    .line 33
    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    .line 34
    const-class v0, Lfr/testudo/spacecorsair/business/player/Inventory;

    const-string v1, "credit"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    .line 35
    const-class v0, Lfr/testudo/spacecorsair/business/player/Inventory;

    const-string v1, "inapCredit"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    .line 36
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 37
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 38
    return-void
.end method

.method private at(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 153
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->checkpoint:Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->checkpoint:Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;

    invoke-interface {v0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal$Checkpoint;->at(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method static award(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 213
    :try_start_1
    const-string v1, "ccef_award_v87"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_7} :catch_9

    move-result-object v0

    .line 216
    :goto_8
    return-object v0

    .line 214
    :catch_9
    move-exception v1

    .line 215
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ccef_award_v87"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_8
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
    .line 140
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 141
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 142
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

    .line 143
    :cond_28
    :try_start_28
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2b} :catch_30

    move-result v0

    if-eqz v0, :cond_36

    const/4 v0, 0x1

    .line 148
    :goto_2f
    return v0

    .line 144
    :catch_30
    move-exception v0

    const-string v2, "ModJournal.commit"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    :cond_36
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 146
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

    .line 147
    :cond_58
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "wallet"

    const-string v1, "rollback pending, retain image for restore"

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModDev;->ev(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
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
    .line 44
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    .line 45
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModJournal;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    iget-object v3, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v3, v3, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    iget-object v4, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->gson:Lcom/google/gson/Gson;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->context:Landroid/content/Context;

    const-string v5, "inventory"

    .line 46
    invoke-virtual {v0, v5}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, v2, v3, v4, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;-><init>(Landroid/content/SharedPreferences;Lfr/testudo/spacecorsair/business/player/Inventory;Lcom/google/gson/Gson;Ljava/io/File;)V

    .line 45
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

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_core_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 291
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 292
    if-ltz v2, :cond_22

    const v3, 0x7fffffff

    sub-int/2addr v3, p3

    if-le v2, v3, :cond_23

    .line 294
    :cond_22
    :goto_22
    return v0

    .line 293
    :cond_23
    add-int v0, v2, p3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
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
    .line 50
    const-string v0, "[a-f0-9-]{36}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid wallet transaction"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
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

.method private install(Ljava/io/File;Lfr/testudo/spacecorsair/business/player/Inventory;)V
    .registers 6

    .prologue
    .line 97
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {p1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 98
    const-string v0, "renamed"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 99
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->retire(Ljava/io/File;)V

    .line 108
    :cond_10
    :goto_10
    return-void

    .line 101
    :cond_11
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    .line 103
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "wallet_prior_v90"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    .line 104
    :try_start_20
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wallet_prior_v90"

    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->version()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_33} :catch_34

    goto :goto_10

    .line 105
    :catch_34
    move-exception v0

    goto :goto_10
.end method

.method static open()Z
    .registers 2

    .prologue
    .line 41
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModQol;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_e

    const-string v1, "wallet_image_v87"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private payTicket(Ljava/lang/String;[Ljava/lang/String;Z)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 260
    const-string v0, ","

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 261
    array-length v1, v0

    const/4 v2, 0x5

    if-eq v1, v2, :cond_10

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    .line 286
    :goto_f
    return v0

    .line 264
    :cond_10
    const/4 v1, 0x0

    :try_start_11
    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 265
    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 266
    const/4 v3, 0x2

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 267
    const/4 v4, 0x3

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 268
    const/4 v5, 0x4

    aget-object v0, v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_32
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_32} :catch_92

    move-result v5

    .line 270
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "ccef_clears"

    const/4 v7, 0x0

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v1, v0, :cond_8c

    if-ltz v1, :cond_8c

    const v0, 0x7fffffff

    if-eq v1, v0, :cond_8c

    if-ltz v2, :cond_8c

    const v0, 0x5f5e100

    if-gt v2, v0, :cond_8c

    if-ltz v3, :cond_8c

    if-ltz v4, :cond_8c

    if-ltz v5, :cond_8c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 272
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_8c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v6

    const-wide v8, 0x7fffffffffffffffL

    int-to-long v10, v2

    sub-long/2addr v8, v10

    cmp-long v0, v6, v8

    if-gtz v0, :cond_8c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 273
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_8c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v6

    const-wide v8, 0x7fffffffffffffffL

    int-to-long v10, v5

    sub-long/2addr v8, v10

    cmp-long v0, v6, v8

    if-lez v0, :cond_99

    .line 274
    :cond_8c
    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_f

    .line 269
    :catch_92
    move-exception v0

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_f

    .line 275
    :cond_99
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 276
    const-string v0, "ccef_award_v87"

    const/4 v7, 0x0

    invoke-interface {v6, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    const-string v0, "ccef_clears"

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "inbox"

    const-string v7, ""

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 279
    const/4 v0, 0x0

    array-length v1, v7

    add-int/lit8 v1, v1, -0x27

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 280
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v1

    .line 281
    :goto_cd
    array-length v9, v7

    if-ge v0, v9, :cond_e6

    aget-object v9, v7, v0

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_e3

    aget-object v9, v7, v0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0xa

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_e3
    add-int/lit8 v0, v0, 0x1

    goto :goto_cd

    .line 282
    :cond_e6
    const-string v0, "inbox"

    invoke-static {p1, p3}, Lfr/testudo/spacecorsair/mod/ModJournal;->receipt(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    const-string v0, "inboxRead"

    const/4 v7, 0x0

    iget-object v8, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "inboxRead"

    const/4 v10, 0x0

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    sub-int v1, v8, v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    const-string v0, "neutral"

    invoke-direct {p0, v6, v0, v3}, Lfr/testudo/spacecorsair/mod/ModJournal;->gain(Ljava/util/Map;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_124

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_f

    .line 285
    :cond_124
    array-length v1, p2

    const/4 v0, 0x0

    :goto_126
    if-ge v0, v1, :cond_139

    aget-object v3, p2, v0

    invoke-direct {p0, v6, v3, v4}, Lfr/testudo/spacecorsair/mod/ModJournal;->gain(Ljava/util/Map;Ljava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_136

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_f

    :cond_136
    add-int/lit8 v0, v0, 0x1

    goto :goto_126

    .line 286
    :cond_139
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    int-to-long v2, v2

    add-long/2addr v2, v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v0

    int-to-long v4, v5

    add-long/2addr v4, v0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModJournal;->transact(JJLjava/util/Map;)Z

    move-result v0

    goto/16 :goto_f
.end method

.method private pending()Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 79
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "wallet_image_v87"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 80
    if-nez v1, :cond_c

    .line 93
    :goto_b
    return-object v0

    .line 81
    :cond_c
    invoke-direct {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->image(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 82
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-direct {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->retire(Ljava/io/File;)V

    goto :goto_b

    .line 83
    :cond_1a
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "wallet_prior_v90"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 84
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_44

    if-eqz v2, :cond_44

    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->version()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_44

    .line 87
    :try_start_36
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModJournal;->load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;

    move-result-object v2

    .line 88
    invoke-virtual {v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->validate()V

    .line 89
    invoke-direct {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->retire(Ljava/io/File;)V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_42} :catch_43

    goto :goto_b

    .line 91
    :catch_43
    move-exception v0

    :cond_44
    move-object v0, v1

    .line 93
    goto :goto_b
.end method

.method private static put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .prologue
    .line 132
    if-nez p2, :cond_6

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 135
    :goto_5
    return-void

    .line 133
    :cond_6
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_14

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_5

    .line 134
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

    .line 233
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 234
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

    .line 235
    if-eqz p1, :cond_61

    .line 237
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

    .line 235
    :goto_60
    return-object v0

    .line 240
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

.method private reject(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 246
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 247
    const-string v1, "ccef_rejected_v90"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    const-string v1, "ccef_award_v87"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->commit(Ljava/util/Map;)Z

    .line 250
    const/4 v0, 0x0

    return v0
.end method

.method private retire(Ljava/io/File;)V
    .registers 4

    .prologue
    .line 73
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_d

    .line 76
    :goto_c
    return-void

    .line 74
    :cond_d
    :try_start_d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wallet_image_v87"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wallet_prior_v90"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_22} :catch_23

    goto :goto_c

    .line 75
    :catch_23
    move-exception v0

    goto :goto_c
.end method

.method private transact(JJLjava/util/Map;)Z
    .registers 13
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
    const-wide/16 v2, 0x0

    const/4 v0, 0x0

    .line 156
    cmp-long v1, p1, v2

    if-ltz v1, :cond_b

    cmp-long v1, p3, v2

    if-gez v1, :cond_c

    .line 185
    :cond_b
    :goto_b
    return v0

    .line 157
    :cond_c
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->pending()Ljava/io/File;

    move-result-object v1

    .line 158
    if-eqz v1, :cond_1a

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 159
    :cond_1a
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 160
    invoke-direct {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->image(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 161
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v3, v4}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v3

    .line 162
    const-string v4, "credit"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 163
    const-string v4, "inapCredit"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 164
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 166
    :try_start_49
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v5, v3}, Lcom/google/gson/Gson;->toJson(Lcom/google/gson/JsonElement;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 167
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5f
    .catchall {:try_start_49 .. :try_end_5f} :catchall_7e

    .line 168
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 169
    invoke-virtual {p0, v2}, Lfr/testudo/spacecorsair/mod/ModJournal;->load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;

    move-result-object v3

    .line 170
    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-nez v4, :cond_76

    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v4

    cmp-long v3, v4, p3

    if-eqz v3, :cond_83

    .line 171
    :cond_76
    new-instance v0, Ljava/io/IOException;

    const-string v1, "wallet round trip failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :catchall_7e
    move-exception v0

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    throw v0

    .line 172
    :cond_83
    const-string v3, "synced"

    invoke-direct {p0, v3}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 173
    const-string v3, "wallet_image_v87"

    invoke-interface {p5, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    const-string v1, "wallet_prior_v90"

    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->version()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    invoke-direct {p0, p5}, Lfr/testudo/spacecorsair/mod/ModJournal;->commit(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 176
    const-string v0, "committed"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 179
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->credit:Ljava/lang/reflect/Field;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v1, p1, p2}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 180
    const-string v0, "credits"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 181
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->alien:Ljava/lang/reflect/Field;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v1, p3, p4}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 182
    const-string v0, "aliens"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-direct {p0, v2, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->install(Ljava/io/File;Lfr/testudo/spacecorsair/business/player/Inventory;)V

    .line 184
    const-string v0, "installed"

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->at(Ljava/lang/String;)V

    .line 185
    const/4 v0, 0x1

    goto/16 :goto_b
.end method

.method private version()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 58
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "absent"

    .line 68
    :goto_a
    return-object v0

    .line 60
    :cond_b
    :try_start_b
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    :try_end_10
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_b .. :try_end_10} :catch_2d

    move-result-object v0

    .line 62
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 64
    const/16 v2, 0x2000

    :try_start_1a
    new-array v2, v2, [B

    .line 66
    :goto_1c
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_34

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_28

    goto :goto_1c

    .line 67
    :catchall_28
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0

    .line 61
    :catch_2d
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 67
    :cond_34
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method


# virtual methods
.method grant(Ljava/lang/String;[Ljava/lang/String;Z)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 254
    if-eqz p1, :cond_e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->award(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    :cond_e
    const/4 v0, 0x0

    .line 256
    :goto_f
    return v0

    .line 255
    :cond_10
    :try_start_10
    invoke-direct {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModJournal;->payTicket(Ljava/lang/String;[Ljava/lang/String;Z)Z
    :try_end_13
    .catch Ljava/lang/ClassCastException; {:try_start_10 .. :try_end_13} :catch_15

    move-result v0

    goto :goto_f

    .line 256
    :catch_15
    move-exception v0

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModJournal;->reject(Ljava/lang/String;)Z

    move-result v0

    goto :goto_f
.end method

.method load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 111
    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 112
    :try_start_c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->gson:Lcom/google/gson/Gson;

    const-class v2, Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/business/player/Inventory;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_1a

    .line 113
    invoke-virtual {v1}, Ljava/io/Reader;->close()V

    .line 112
    return-object v0

    .line 113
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
    .line 118
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModJournal;->pending()Ljava/io/File;

    move-result-object v1

    .line 119
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->stock:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 120
    if-eqz v2, :cond_2e

    array-length v3, v2

    const/4 v0, 0x0

    :goto_12
    if-ge v0, v3, :cond_2e

    aget-object v4, v2, v0

    .line 121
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

    .line 120
    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 123
    :cond_2e
    if-nez v1, :cond_33

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    .line 128
    :goto_32
    return-object v0

    .line 124
    :cond_33
    invoke-virtual {p0, v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->load(Ljava/io/File;)Lfr/testudo/spacecorsair/business/player/Inventory;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->validate()V

    .line 126
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->setAsPlayerInventory()V

    .line 127
    invoke-direct {p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->install(Ljava/io/File;Lfr/testudo/spacecorsair/business/player/Inventory;)V

    goto :goto_32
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

    .line 196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_refit_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 197
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "v35_parts"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 198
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

    .line 199
    invoke-virtual {v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v4

    int-to-long v6, p3

    cmp-long v3, v4, v6

    if-ltz v3, :cond_3b

    if-ge v2, p4, :cond_3c

    .line 209
    :cond_3b
    :goto_3b
    return v0

    .line 200
    :cond_3c
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 201
    add-int/lit8 v3, p2, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    const-string v1, "v35_parts"

    sub-int/2addr v2, p4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    if-eqz p5, :cond_7b

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v35_core_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 205
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 206
    const/4 v3, 0x1

    if-lt v2, v3, :cond_3b

    .line 207
    add-int/lit8 v0, v2, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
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

.method repair(Ljava/lang/String;I)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 189
    if-eqz p1, :cond_f

    if-lez p2, :cond_f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    int-to-long v2, p2

    cmp-long v0, v0, v2

    if-gez v0, :cond_11

    :cond_f
    const/4 v0, 0x0

    .line 192
    :goto_10
    return v0

    .line 190
    :cond_11
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 191
    const/16 v0, 0x3e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCredit()J

    move-result-wide v0

    int-to-long v2, p2

    sub-long v2, v0, v2

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->live:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/business/player/Inventory;->getCreditInApp()J

    move-result-wide v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lfr/testudo/spacecorsair/mod/ModJournal;->transact(JJLjava/util/Map;)Z

    move-result v0

    goto :goto_10
.end method

.method victory(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 223
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModJournal;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModJournal;->award(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    .line 224
    if-eqz v1, :cond_e

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 229
    :cond_d
    :goto_d
    return v0

    .line 225
    :cond_e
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

    if-eqz v1, :cond_d

    .line 226
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 227
    const-string v1, "ccef_award_v87"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    const-string v1, "ccef_pending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModJournal;->commit(Ljava/util/Map;)Z

    move-result v0

    goto :goto_d
.end method
