.class Lfr/testudo/spacecorsair/mod/ModLaunch$6;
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
    .line 204
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 206
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$200(Lfr/testudo/spacecorsair/mod/ModLaunch;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$6;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    const-string v1, "offline"

    const-string v2, "Play offline"

    const-string v3, "Jugar sin conexi\u00f3n"

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->action(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    .line 207
    :cond_22
    return-void
.end method
