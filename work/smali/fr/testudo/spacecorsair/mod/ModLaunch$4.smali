.class Lfr/testudo/spacecorsair/mod/ModLaunch$4;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$id:I

.field final synthetic val$scene:Lfr/testudo/spacecorsair/mod/ModScene;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModScene;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 174
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 176
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModScene;->file()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x960

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 177
    if-eqz v0, :cond_20

    const/4 v1, 0x1

    .line 178
    :goto_11
    if-eqz v1, :cond_22

    .line 179
    :goto_13
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;

    invoke-direct {v3, p0, v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$4;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 182
    return-void

    .line 177
    :cond_20
    const/4 v1, 0x0

    goto :goto_11

    .line 178
    :cond_22
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_13
.end method
