.class Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;
.super Ljava/lang/Object;
.source "ModPrologue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModPrologue$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModPrologue$1;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 176
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 178
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$ticket:I

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->watch:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$000()I

    move-result v1

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->val$a:Landroid/app/Activity;

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 179
    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$202(Z)Z

    .line 180
    :cond_1e
    return-void
.end method
