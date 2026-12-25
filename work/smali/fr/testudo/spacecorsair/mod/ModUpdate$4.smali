.class Lfr/testudo/spacecorsair/mod/ModUpdate$4;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModUpdate$Job;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate;->launchDownload(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 578
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$4;->val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 580
    :try_start_1
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$4;->val$shown:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    const/4 v2, 0x0

    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->execute(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$400(Landroid/content/Context;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;Z)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_13

    .line 581
    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    # setter for: Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$602(Z)Z

    .line 582
    return-void

    .line 581
    :catchall_13
    move-exception v0

    sput-boolean v3, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    # setter for: Lfr/testudo/spacecorsair/mod/ModUpdate;->launching:Z
    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$602(Z)Z

    throw v0
.end method
