.class Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;
.super Ljava/lang/Object;
.source "ModSlides.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->advance()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$request:I

.field final synthetic val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/content/Context;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 258
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$app:Landroid/content/Context;

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$request:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 260
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->bg:Ljava/lang/String;

    if-nez v0, :cond_1d

    move-object v0, v1

    .line 261
    :goto_8
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->fg:Ljava/lang/String;

    if-nez v2, :cond_2a

    .line 262
    :goto_e
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->page:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;

    invoke-direct {v3, p0, v1, v0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 268
    return-void

    .line 260
    :cond_1d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->bg:Ljava/lang/String;

    const/16 v3, 0x960

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_8

    .line 261
    :cond_2a
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$1;->val$s:Lfr/testudo/spacecorsair/mod/ModSlides$Slide;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModSlides$Slide;->fg:Ljava/lang/String;

    const/16 v3, 0x600

    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->slot(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_e
.end method
