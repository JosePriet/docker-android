.class Lfr/testudo/spacecorsair/mod/ModUpdate$13$1;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$13;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModUpdate$13;)V
    .registers 2

    .prologue
    .line 784
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$13$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 785
    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$1200()V

    .line 786
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshLabel()V

    .line 787
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$13$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$13;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$13;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->deliver(Landroid/app/Activity;)V

    .line 788
    return-void
.end method
