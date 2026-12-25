.class Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;
.super Ljava/lang/Object;
.source "ModSlides.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$f:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 262
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->val$f:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 264
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$request:I

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->loading:I

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->pageId:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 266
    :cond_1e
    :goto_1e
    return-void

    .line 265
    :cond_1f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->val$f:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->show(Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    goto :goto_1e
.end method
