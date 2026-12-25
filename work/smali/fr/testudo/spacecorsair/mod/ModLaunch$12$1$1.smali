.class Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 578
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 580
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_13

    .line 587
    :goto_12
    return-void

    .line 581
    :cond_13
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->previewArt:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$1102(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-boolean v1, v1, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->previewWide:Z
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$1202(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z

    .line 582
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->val$b:Landroid/graphics/Bitmap;

    if-nez v0, :cond_45

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$use:Landroid/widget/TextView;

    const-string v1, "Unavailable"

    const-string v2, "No disponible"

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12

    .line 583
    :cond_45
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->val$b:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-boolean v2, v2, Lfr/testudo/spacecorsair/mod/ModCovers$Item;->wide:Z

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->picture(Landroid/graphics/Bitmap;Z)V

    .line 584
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 585
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 586
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v1, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$use:Landroid/widget/TextView;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;->this$2:Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$800(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    move-result-object v2

    if-eq v0, v2, :cond_99

    const/4 v0, 0x1

    :goto_94
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    goto/16 :goto_12

    :cond_99
    const/4 v0, 0x0

    goto :goto_94
.end method
