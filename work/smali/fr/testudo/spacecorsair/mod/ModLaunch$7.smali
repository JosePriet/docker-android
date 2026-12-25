.class Lfr/testudo/spacecorsair/mod/ModLaunch$7;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->transfer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field tick:I

.field final synthetic val$id:I

.field final synthetic val$pause:Landroid/widget/TextView;

.field final synthetic val$tip:Landroid/widget/TextView;

.field final synthetic val$total:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 295
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$id:I

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$tip:Landroid/widget/TextView;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$pause:Landroid/widget/TextView;

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$total:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 298
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$id:I

    invoke-virtual {v0, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_d

    .line 321
    :goto_c
    return-void

    .line 299
    :cond_d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->downloading()Z

    move-result v0

    if-nez v0, :cond_51

    .line 300
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->installed()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->apply()V

    goto :goto_c

    .line 301
    :cond_1f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->last:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$302(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 302
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$202(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z

    .line 303
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$300(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    if-nez v0, :cond_39

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->retry()V

    goto :goto_c

    .line 304
    :cond_39
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$300(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->choice(Z)V

    goto :goto_c

    .line 305
    :cond_4b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_c

    .line 308
    :cond_51
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->tick:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->tick:I

    rem-int/lit8 v0, v0, 0x24

    if-nez v0, :cond_7a

    .line 309
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->tick:I

    rem-int/lit8 v0, v0, 0x48

    if-ne v0, v1, :cond_f7

    move v0, v1

    .line 310
    :goto_62
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    if-eqz v0, :cond_fa

    const-string v3, "crimson_throne"

    :goto_68
    invoke-virtual {v4, v3}, Lfr/testudo/spacecorsair/mod/ModLaunch;->art(Ljava/lang/String;)V

    .line 311
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$tip:Landroid/widget/TextView;

    if-eqz v0, :cond_fe

    const-string v0, "Reavers steal hull with every hit."

    const-string v4, "Los Reaver recuperan casco con cada impacto."

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_77
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    :cond_7a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$pause:Landroid/widget/TextView;

    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModUpdate;->transferring:Z

    if-eqz v3, :cond_108

    sget-boolean v3, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-nez v3, :cond_108

    :goto_84
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 315
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->progress:Landroid/widget/TextView;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$500(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/TextView;

    move-result-object v1

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModUpdate;->pauseDownload:Z

    if-eqz v0, :cond_10b

    const-string v0, "Pausing\u2026"

    const-string v2, "Pausando\u2026"

    invoke-static {v0, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_99
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 317
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->packBar:Landroid/widget/ProgressBar;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$600(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/ProgressBar;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packDone:J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->packTotal:J

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->percent(JJ)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 318
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->val$total:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Total   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->allDone:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->allTotal:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->totalBar:Landroid/widget/ProgressBar;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$700(Lfr/testudo/spacecorsair/mod/ModLaunch;)Landroid/widget/ProgressBar;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->allDone:J

    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModUpdate;->allTotal:J

    invoke-static {v2, v3, v4, v5}, Lfr/testudo/spacecorsair/mod/ModLaunch;->percent(JJ)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 320
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$7;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, p0, v2, v3}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_c

    :cond_f7
    move v0, v2

    .line 309
    goto/16 :goto_62

    .line 310
    :cond_fa
    const-string v3, "cap_spartan"

    goto/16 :goto_68

    .line 312
    :cond_fe
    const-string v0, "Circle the Aegis to avoid its frontal shield."

    const-string v4, "Rodea la Aegis para evitar su escudo frontal."

    invoke-static {v0, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_77

    :cond_108
    move v1, v2

    .line 314
    goto/16 :goto_84

    .line 316
    :cond_10b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->currentPack:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packDone:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lfr/testudo/spacecorsair/mod/ModUpdate;->packTotal:J

    invoke-static {v2, v3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_99
.end method
