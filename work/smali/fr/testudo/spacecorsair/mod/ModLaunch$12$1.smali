.class Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$12;)V
    .registers 2

    .prologue
    .line 601
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 603
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->render(Lfr/testudo/spacecorsair/mod/ModCovers$Item;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 604
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$12;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 615
    return-void
.end method
