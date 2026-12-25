.class Lfr/testudo/spacecorsair/mod/ModUpdate$3;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModUpdate$Job;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate;->launchGame(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;


# direct methods
.method constructor <init>(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 567
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$3;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$3;->val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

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
    .line 567
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$3;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$3;->val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    const/4 v2, 0x1

    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->execute(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$400(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V

    return-void
.end method
