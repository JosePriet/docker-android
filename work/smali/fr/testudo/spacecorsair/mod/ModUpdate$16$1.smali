.class Lfr/testudo/spacecorsair/mod/ModUpdate$16$1;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModUpdate$Job;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$16;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModUpdate$16;)V
    .registers 2

    .prologue
    .line 829
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$16$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 829
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$16$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$16;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$16;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$16$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$16;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$16;->val$plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    const/4 v2, 0x1

    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->execute(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$400(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V

    return-void
.end method
