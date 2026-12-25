.class Lfr/testudo/spacecorsair/mod/ModActivation$1;
.super Ljava/lang/Object;
.source "ModActivation.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModActivation;->activate(Lfr/testudo/spacecorsair/mod/ModLaunch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 119
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 119
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModActivation$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 13

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 121
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v1, :cond_b

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v1, :cond_c

    .line 143
    :cond_b
    :goto_b
    return-object v0

    .line 124
    :cond_c
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v4

    const-wide/32 v6, 0x400000

    cmp-long v1, v4, v6

    if-ltz v1, :cond_b

    .line 125
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModJournal;->open()Z

    move-result v1

    if-nez v1, :cond_b

    .line 126
    new-instance v4, Ljava/io/File;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v5, "inventory"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    new-instance v5, Ljava/io/File;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v6, "playerinfo"

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/business/player/Inventory;->isDirty()Z

    move-result v1

    if-nez v1, :cond_4f

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModActivation;->whole(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_71

    :cond_4f
    move v1, v3

    .line 130
    :goto_50
    if-eqz v1, :cond_5b

    sget-object v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v6, v6, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v6, v6, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v6, v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    .line 131
    :cond_5b
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    .line 132
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModActivation;->age(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 133
    if-eqz v1, :cond_73

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModActivation;->age(Ljava/io/File;)Z

    move-result v8

    if-nez v8, :cond_73

    invoke-virtual {v4, v6, v7}, Ljava/io/File;->setLastModified(J)Z

    goto :goto_b

    :cond_71
    move v1, v2

    .line 129
    goto :goto_50

    .line 134
    :cond_73
    sget-object v8, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v8, v8, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->storageManager:Lfr/testudo/spacecorsair/storage/StorageManager;

    invoke-virtual {v8}, Lfr/testudo/spacecorsair/storage/StorageManager;->save()V

    .line 135
    if-eqz v1, :cond_82

    invoke-static {v4}, Lfr/testudo/spacecorsair/mod/ModActivation;->written(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_88

    :cond_82
    invoke-static {v5}, Lfr/testudo/spacecorsair/mod/ModActivation;->written(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_a5

    .line 136
    :cond_88
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    const-wide v10, 0xe8d4a51000L

    cmp-long v2, v8, v10

    if-nez v2, :cond_98

    invoke-virtual {v4, v6, v7}, Ljava/io/File;->setLastModified(J)Z

    .line 137
    :cond_98
    if-eqz v1, :cond_b

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    invoke-virtual {v1, v3}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    goto/16 :goto_b

    .line 140
    :cond_a5
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestMode;->PREFS:[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_a9
    if-ge v1, v4, :cond_ca

    aget-object v5, v3, v1

    .line 141
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v6, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "v96_flush"

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-interface {v5, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 140
    add-int/lit8 v1, v1, 0x1

    goto :goto_a9

    .line 143
    :cond_ca
    const-string v0, "saved"

    goto/16 :goto_b
.end method
