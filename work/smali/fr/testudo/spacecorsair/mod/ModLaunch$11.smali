.class Lfr/testudo/spacecorsair/mod/ModLaunch$11;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$id:I

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$scene:Lfr/testudo/spacecorsair/mod/ModScene;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;ILandroid/widget/ProgressBar;[Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 441
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$id:I

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$labels:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .prologue
    const/4 v11, 0x4

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v8, 0x1

    .line 443
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModCovers;->load(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModCovers;

    move-result-object v3

    .line 444
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$app:Landroid/content/Context;

    invoke-virtual {v3, v0}, Lfr/testudo/spacecorsair/mod/ModCovers;->selected(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    move-result-object v4

    .line 445
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    invoke-virtual {v3, v0}, Lfr/testudo/spacecorsair/mod/ModCovers;->loading(Lfr/testudo/spacecorsair/mod/ModScene;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    move-result-object v2

    .line 446
    if-nez v2, :cond_58

    move-object v0, v1

    .line 447
    :goto_19
    iget-object v5, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v5, v5, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v6, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;

    invoke-direct {v6, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$11;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 454
    if-ne v4, v2, :cond_5f

    move-object v5, v0

    .line 455
    :goto_28
    if-eqz v5, :cond_6a

    iget-boolean v0, v4, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    if-eqz v0, :cond_6a

    move v6, v8

    .line 456
    :goto_2f
    if-nez v5, :cond_32

    move-object v4, v1

    .line 457
    :cond_32
    if-eqz v5, :cond_6c

    :goto_34
    move v2, v8

    .line 458
    :goto_35
    if-gt v2, v11, :cond_9d

    .line 459
    if-ne v2, v8, :cond_77

    if-eqz v5, :cond_77

    move v0, v8

    .line 461
    :goto_3c
    const/4 v1, 0x2

    if-ne v2, v1, :cond_79

    .line 462
    :try_start_3f
    const-string v1, "map_border"

    const-string v7, "emblem_spartan"

    invoke-static {v1, v7}, Lfr/testudo/spacecorsair/mod/ModArt;->warmPair(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_46
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_46} :catch_9a

    move-result v0

    :cond_47
    :goto_47
    move v7, v0

    .line 472
    :goto_48
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v10, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$11;ILfr/testudo/spacecorsair/mod/ModCovers;Lfr/testudo/spacecorsair/mod/ModCovers$Item;Landroid/graphics/Bitmap;ZZ)V

    invoke-virtual {v10, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 458
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 446
    :cond_58
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->render(Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_19

    .line 454
    :cond_5f
    if-nez v4, :cond_63

    move-object v5, v1

    goto :goto_28

    :cond_63
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunch;->render(Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Landroid/graphics/Bitmap;

    move-result-object v5

    goto :goto_28

    :cond_6a
    move v6, v9

    .line 455
    goto :goto_2f

    .line 457
    :cond_6c
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$app:Landroid/content/Context;

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->waiting()Z

    move-result v1

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->formation(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    goto :goto_34

    :cond_77
    move v0, v9

    .line 459
    goto :goto_3c

    .line 463
    :cond_79
    const/4 v1, 0x3

    if-ne v2, v1, :cond_8f

    .line 464
    :try_start_7c
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v1

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModShips;->hull(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Lfr/testudo/spacecorsair/mod/ModShips$Hull;

    move-result-object v1

    .line 465
    if-eqz v1, :cond_47

    iget-object v7, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->art:Ljava/lang/String;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModShips$Hull;->hwTurret:Ljava/lang/String;

    invoke-static {v7, v1}, Lfr/testudo/spacecorsair/mod/ModArt;->warmPair(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_47

    .line 466
    :cond_8f
    if-ne v2, v11, :cond_47

    .line 467
    const-string v1, "cap_reaver"

    const-string v7, "hw_turret_cap_reaver"

    invoke-static {v1, v7}, Lfr/testudo/spacecorsair/mod/ModArt;->warmPair(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_7c .. :try_end_98} :catch_9a

    move-result v0

    goto :goto_47

    .line 469
    :catch_9a
    move-exception v1

    move v7, v0

    goto :goto_48

    .line 484
    :cond_9d
    return-void
.end method
