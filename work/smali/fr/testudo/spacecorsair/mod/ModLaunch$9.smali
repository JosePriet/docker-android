.class Lfr/testudo/spacecorsair/mod/ModLaunch$9;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->onWindowFocusChanged(Z)V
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
    .line 428
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$9;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$9;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 429
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$9;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$9;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$9;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->activate(Lfr/testudo/spacecorsair/mod/ModLaunch;)V

    :cond_f
    return-void
.end method
