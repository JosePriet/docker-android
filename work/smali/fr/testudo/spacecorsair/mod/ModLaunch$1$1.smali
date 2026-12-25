.class Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$1;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$1;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 75
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 76
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$1;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->image:Landroid/widget/ImageView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_19
    return-void
.end method
