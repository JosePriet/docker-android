.class Lfr/testudo/spacecorsair/mod/ModLaunch$3;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->slides()V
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
    .line 145
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->val$app:Landroid/content/Context;

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 147
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModSlides;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 148
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 162
    :goto_c
    return-void

    .line 149
    :cond_d
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunch$3$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$3;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_c
.end method
