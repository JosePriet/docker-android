.class Lfr/testudo/spacecorsair/mod/ModSkill$2;
.super Ljava/lang/Object;
.source "ModSkill.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSkill;->attachUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

.field final synthetic val$h:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;Landroid/os/Handler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 696
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 698
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_1c

    # getter for: Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-eqz v2, :cond_1c

    # getter for: Lfr/testudo/spacecorsair/mod/ModSkill;->btn:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModSkill;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    if-eq v2, v3, :cond_1d

    .line 707
    :cond_1c
    :goto_1c
    return-void

    .line 700
    :cond_1d
    :try_start_1d
    sget-boolean v2, Lfr/testudo/spacecorsair/mod/ModSkill;->show:Z

    if-eqz v2, :cond_5d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModSkill;->lastTick:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2bc

    cmp-long v2, v2, v4

    if-gez v2, :cond_5d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->inGame()Z

    move-result v2

    if-eqz v2, :cond_5d

    move v2, v1

    .line 701
    :goto_35
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    invoke-virtual {v3}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5f

    :goto_3d
    if-eq v1, v2, :cond_46

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    if-eqz v2, :cond_61

    :goto_43
    invoke-virtual {v1, v0}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->setVisibility(I)V

    .line 702
    :cond_46
    if-eqz v2, :cond_55

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$bt:Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;

    sget v1, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSkill:I

    sget v2, Lfr/testudo/spacecorsair/mod/ModSkill;->uiState:I

    sget v3, Lfr/testudo/spacecorsair/mod/ModSkill;->uiFrac:F

    sget v4, Lfr/testudo/spacecorsair/mod/ModSkill;->uiSec:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModSkill$SkillButton;->update(IIFI)V
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_55} :catch_64

    .line 706
    :cond_55
    :goto_55
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSkill$2;->val$h:Landroid/os/Handler;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1c

    :cond_5d
    move v2, v0

    .line 700
    goto :goto_35

    :cond_5f
    move v1, v0

    .line 701
    goto :goto_3d

    :cond_61
    const/16 v0, 0x8

    goto :goto_43

    .line 703
    :catch_64
    move-exception v0

    goto :goto_55
.end method
