.class Lfr/testudo/spacecorsair/mod/ModLaunch$4;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 155
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 157
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->ensure(Landroid/content/Context;)V

    .line 158
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->online(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->fetch(Landroid/content/Context;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    .line 159
    :goto_13
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$4;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 174
    return-void

    .line 158
    :cond_20
    const/4 v0, 0x0

    goto :goto_13
.end method
