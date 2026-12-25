.class Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$3;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 149
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 151
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 160
    :cond_e
    :goto_e
    return-void

    .line 153
    :cond_f
    :try_start_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 154
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v3, v3, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$list:Ljava/util/List;

    invoke-direct {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Ljava/util/List;)V

    if-gez v0, :cond_3c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    :cond_3c
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 157
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->caption:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$000(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->caption:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$000(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 158
    :cond_67
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->captionLore:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$100(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->captionLore:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$100(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_7e
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_7e} :catch_7f

    goto :goto_e

    .line 159
    :catch_7f
    move-exception v0

    const-string v1, "ModLaunch.slides"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e
.end method
