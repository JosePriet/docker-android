.class Lfr/testudo/spacecorsair/mod/ModLaunch$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->splash()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 71
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 74
    :try_start_0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->emblem(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_18
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_18} :catch_19

    .line 79
    :goto_18
    return-void

    .line 78
    :catch_19
    move-exception v0

    goto :goto_18
.end method
