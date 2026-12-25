.class Lfr/testudo/spacecorsair/mod/ModLaunch$12;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->browse(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$id:I

.field final synthetic val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

.field final synthetic val$use:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILfr/testudo/spacecorsair/mod/ModCovers$Item;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 572
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$id:I

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$item:Lfr/testudo/spacecorsair/mod/ModCovers$Item;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$use:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 574
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$12;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 591
    :goto_a
    return-void

    .line 575
    :cond_b
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModLaunch$12$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunch$12;)V

    const-string v2, "launch-preview"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 590
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_a
.end method
