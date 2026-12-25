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

.field final synthetic val$art:Landroid/graphics/Bitmap;

.field final synthetic val$wide:Z


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$3;Landroid/graphics/Bitmap;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 150
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$art:Landroid/graphics/Bitmap;

    iput-boolean p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$wide:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 151
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$3;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$art:Landroid/graphics/Bitmap;

    iget-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;->val$wide:Z

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->picture(Landroid/graphics/Bitmap;Z)V

    :cond_19
    return-void
.end method
