.class Lfr/testudo/spacecorsair/mod/ModUpdate$12$1;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$12;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModUpdate$12;)V
    .registers 2

    .prologue
    .line 776
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$12$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 777
    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$1200()V

    .line 778
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshLabel()V

    .line 779
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$12$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$12;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$12;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->deliver(Landroid/app/Activity;)V

    .line 780
    return-void
.end method
