.class Lfr/testudo/spacecorsair/mod/ModPrologue$1;
.super Ljava/lang/Object;
.source "ModPrologue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModPrologue;->watchBegin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field retried:Z

.field since:J

.field final synthetic val$ticket:I

.field final synthetic val$ui:Landroid/os/Handler;


# direct methods
.method constructor <init>(ILandroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 151
    iput p1, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$ticket:I

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$ui:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const-wide/16 v8, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 155
    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$ticket:I

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->watch:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$000()I

    move-result v4

    if-ne v3, v4, :cond_19

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$100()Z

    move-result v3

    if-eqz v3, :cond_19

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$200()Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 190
    :cond_19
    :goto_19
    return-void

    .line 156
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 157
    sget-object v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v3, v3, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    .line 158
    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$300()Lfr/testudo/spacecorsair/mod/ModBriefing;

    move-result-object v6

    .line 159
    if-eqz v6, :cond_3e

    iget-object v7, v6, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    if-ne v7, v3, :cond_38

    invoke-virtual {v6}, Lfr/testudo/spacecorsair/mod/ModBriefing;->gone()Z

    move-result v7

    if-nez v7, :cond_38

    invoke-virtual {v6}, Lfr/testudo/spacecorsair/mod/ModBriefing;->isShowing()Z

    move-result v7

    if-nez v7, :cond_3e

    .line 160
    :cond_38
    invoke-static {v6}, Lfr/testudo/spacecorsair/mod/ModPrologue;->dismissed(Lfr/testudo/spacecorsair/mod/ModBriefing;)V

    .line 161
    :try_start_3b
    invoke-virtual {v6}, Lfr/testudo/spacecorsair/mod/ModBriefing;->leave()V
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_3e} :catch_b7

    .line 163
    :cond_3e
    :goto_3e
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->visible()Z

    move-result v6

    if-nez v6, :cond_4e

    sget-boolean v6, Lfr/testudo/spacecorsair/mod/ModEntry;->hold:Z

    if-nez v6, :cond_4e

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->waitForUpdate()Z

    move-result v6

    if-eqz v6, :cond_5a

    .line 164
    :cond_4e
    iput-wide v8, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->since:J

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->retried:Z

    .line 189
    :cond_52
    :goto_52
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$ui:Landroid/os/Handler;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_19

    .line 166
    :cond_5a
    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->since:J

    cmp-long v6, v6, v8

    if-nez v6, :cond_62

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->since:J

    .line 167
    :cond_62
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModDev;->noDialog(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_76

    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->retried:Z

    if-eqz v6, :cond_7a

    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->since:J

    sub-long v6, v4, v6

    invoke-static {v6, v7, v2}, Lfr/testudo/spacecorsair/mod/ModPrologue;->expired(JZ)Z

    move-result v6

    if-eqz v6, :cond_7a

    .line 168
    :cond_76
    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$202(Z)Z

    goto :goto_19

    .line 171
    :cond_7a
    iget-boolean v6, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->retried:Z

    if-nez v6, :cond_88

    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->since:J

    sub-long/2addr v4, v6

    invoke-static {v4, v5, v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->expired(JZ)Z

    move-result v4

    if-eqz v4, :cond_88

    move v0, v2

    .line 172
    :cond_88
    if-eqz v0, :cond_8c

    iput-boolean v2, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->retried:Z

    .line 173
    :cond_8c
    if-eqz v3, :cond_52

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_52

    if-nez v0, :cond_9c

    invoke-virtual {v3}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_52

    .line 176
    :cond_9c
    :try_start_9c
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModBriefing;

    const/4 v2, 0x0

    new-instance v4, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;

    invoke-direct {v4, p0, v3}, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModPrologue$1;Landroid/app/Activity;)V

    invoke-direct {v0, v3, v2, v4}, Lfr/testudo/spacecorsair/mod/ModBriefing;-><init>(Landroid/app/Activity;ILjava/lang/Runnable;)V
    :try_end_a7
    .catch Ljava/lang/RuntimeException; {:try_start_9c .. :try_end_a7} :catch_b9

    .line 182
    :try_start_a7
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->begin()V

    .line 183
    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Lfr/testudo/spacecorsair/mod/ModBriefing;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$302(Lfr/testudo/spacecorsair/mod/ModBriefing;)Lfr/testudo/spacecorsair/mod/ModBriefing;
    :try_end_ad
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_ad} :catch_ae

    goto :goto_52

    .line 184
    :catch_ae
    move-exception v1

    .line 185
    :goto_af
    if-eqz v0, :cond_52

    :try_start_b1
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->leave()V
    :try_end_b4
    .catch Ljava/lang/RuntimeException; {:try_start_b1 .. :try_end_b4} :catch_b5

    goto :goto_52

    :catch_b5
    move-exception v0

    goto :goto_52

    .line 161
    :catch_b7
    move-exception v6

    goto :goto_3e

    .line 184
    :catch_b9
    move-exception v0

    move-object v0, v1

    goto :goto_af
.end method
