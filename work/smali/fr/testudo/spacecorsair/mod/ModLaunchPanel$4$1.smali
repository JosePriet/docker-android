.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;
.super Ljava/lang/Object;
.source "ModLaunchPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 141
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 142
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$request:I

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->artRequest:I

    if-ne v0, v1, :cond_25

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->image:Landroid/widget/ImageView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_25
    return-void
.end method
