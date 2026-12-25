.class Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;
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

.field final synthetic val$art:Landroid/graphics/Bitmap;

.field final synthetic val$chosen:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

.field final synthetic val$done:I

.field final synthetic val$list:Lfr/testudo/spacecorsair/mod/ModCovers;

.field final synthetic val$warmed:Z

.field final synthetic val$wide:Z


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$11;ILfr/testudo/spacecorsair/mod/ModCovers;Lfr/testudo/spacecorsair/mod/ModCovers$Item;Landroid/graphics/Bitmap;ZZ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 514
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$done:I

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$list:Lfr/testudo/spacecorsair/mod/ModCovers;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$chosen:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$art:Landroid/graphics/Bitmap;

    iput-boolean p6, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$wide:Z

    iput-boolean p7, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$warmed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 516
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 523
    :goto_e
    return-void

    .line 517
    :cond_f
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$done:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_38

    .line 518
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$list:Lfr/testudo/spacecorsair/mod/ModCovers;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->catalog:Lfr/testudo/spacecorsair/mod/ModCovers;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$802(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModCovers;)Lfr/testudo/spacecorsair/mod/ModCovers;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$chosen:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->current:Lfr/testudo/spacecorsair/mod/ModCovers$Item;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$902(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$art:Landroid/graphics/Bitmap;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->cover:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$1002(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$wide:Z

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->panoramic:Z
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$1102(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z

    .line 520
    :cond_38
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$warmed:Z

    if-eqz v0, :cond_45

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x19

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->incrementProgressBy(I)V

    .line 521
    :cond_45
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$done:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_5e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$500(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->val$labels:[Ljava/lang/String;

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->val$done:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 522
    :cond_5e
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$11$2;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$11;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$11;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->title()V

    goto :goto_e
.end method
