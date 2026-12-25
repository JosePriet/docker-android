.class Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

.field final synthetic val$background:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$11;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 473
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->val$background:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 475
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 478
    :goto_e
    return-void

    .line 476
    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->val$background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->val$background:Landroid/graphics/Bitmap;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->picture(Landroid/graphics/Bitmap;Z)V

    goto :goto_e

    .line 477
    :cond_1e
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$scene:Lfr/testudo/spacecorsair/mod/ModScene;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModScene;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    goto :goto_e
.end method
