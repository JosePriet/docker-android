.class Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;
.super Ljava/lang/Object;
.source "ModSlides.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->show(Lfr/testudo/spacecorsair/mod/ModSlides$Slide;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModSlides$Layer;)V
    .registers 2

    .prologue
    .line 289
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 291
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->live()Z

    move-result v0

    if-nez v0, :cond_9

    .line 294
    :goto_8
    return-void

    .line 292
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, p0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    .line 293
    :cond_19
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$Layer$2;->this$0:Lfr/testudo/spacecorsair/mod/ModSlides$Layer;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModSlides$Layer;->advance()V

    goto :goto_8
.end method
