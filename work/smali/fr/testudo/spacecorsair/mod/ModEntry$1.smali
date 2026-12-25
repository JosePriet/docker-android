.class Lfr/testudo/spacecorsair/mod/ModEntry$1;
.super Ljava/lang/Object;
.source "ModEntry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModEntry;->attach(Landroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 49
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$id:I

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 51
    # getter for: Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->access$000()I

    move-result v0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$id:I

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 62
    :cond_10
    :goto_10
    return-void

    .line 53
    :cond_11
    :try_start_11
    # getter for: Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->access$100()I

    move-result v0

    if-nez v0, :cond_27

    .line 54
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->begin()V
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_21} :catch_22

    goto :goto_10

    .line 61
    :catch_22
    move-exception v0

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->finish()V

    goto :goto_10

    .line 57
    :cond_27
    :try_start_27
    # getter for: Lfr/testudo/spacecorsair/mod/ModEntry;->test:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->access$200()Z

    move-result v0

    sget-boolean v1, Lfr/testudo/spacecorsair/mod/ModTestMode;->on:Z

    if-ne v0, v1, :cond_33

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModTestMode;->profileUncertain:Z

    if-eqz v0, :cond_37

    :cond_33
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->finish()V

    goto :goto_10

    .line 58
    :cond_37
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$a:Landroid/app/Activity;

    # getter for: Lfr/testudo/spacecorsair/mod/ModEntry;->recovery:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->access$100()I

    move-result v2

    new-instance v3, Lfr/testudo/spacecorsair/mod/ModEntry$1$1;

    invoke-direct {v3, p0}, Lfr/testudo/spacecorsair/mod/ModEntry$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModEntry$1;)V

    invoke-direct {v0, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModBriefing;-><init>(Landroid/app/Activity;ILjava/lang/Runnable;)V

    .line 60
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->begin()V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_4a} :catch_22

    goto :goto_10
.end method
