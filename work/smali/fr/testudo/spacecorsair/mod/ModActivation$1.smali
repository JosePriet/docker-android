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
    .line 113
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
    .line 113
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModActivation$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 115
    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModPrologue;->active:Z

    if-nez v1, :cond_a

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v1, :cond_b

    .line 127
    :cond_a
    :goto_a
    return-object v0

    .line 118
    :cond_b
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v4

    const-wide/32 v6, 0x400000

    cmp-long v1, v4, v6

    if-ltz v1, :cond_a

    .line 119
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->storageManager:Lfr/testudo/spacecorsair/storage/StorageManager;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/storage/StorageManager;->save()V

    .line 120
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "inventory"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModActivation;->whole(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_49

    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "playerinfo"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModActivation;->whole(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_54

    .line 121
    :cond_49
    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v1, v1, Lfr/testudo/spacecorsair/game/Game;->playerCurrentShipInventory:Lfr/testudo/spacecorsair/business/player/Inventory;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lfr/testudo/spacecorsair/business/player/Inventory;->setDirty(Z)V

    goto :goto_a

    .line 124
    :cond_54
    sget-object v3, Lfr/testudo/spacecorsair/mod/ModTestMode;->PREFS:[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_58
    if-ge v1, v4, :cond_79

    aget-object v5, v3, v1

    .line 125
    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModActivation$1;->val$app:Landroid/content/Context;

    invoke-virtual {v6, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "v96_flush"

    .line 126
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-interface {v5, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 124
    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    .line 127
    :cond_79
    const-string v0, "saved"

    goto :goto_a
.end method
