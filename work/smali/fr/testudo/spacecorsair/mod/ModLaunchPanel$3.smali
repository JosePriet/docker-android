.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;
.super Ljava/lang/Object;
.source "ModLaunchPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->animate(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field elapsed:I

.field last:J

.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

.field final synthetic val$duration:I

.field final synthetic val$id:I

.field final synthetic val$next:Ljava/lang/String;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;IILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 119
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$id:I

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$duration:I

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$next:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const-wide/16 v6, 0x96

    const-wide/16 v4, 0x0

    .line 123
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 131
    :cond_e
    :goto_e
    return-void

    .line 124
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 125
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v2, v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v2

    if-nez v2, :cond_27

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->last:J

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0, v6, v7}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_e

    .line 126
    :cond_27
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->last:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_40

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->elapsed:I

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->last:J

    sub-long v4, v0, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v2, v3, v4}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->step(II)I

    move-result v2

    iput v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->elapsed:I

    .line 127
    :cond_40
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->last:J

    .line 128
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->elapsed:I

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$duration:I

    if-lt v0, v1, :cond_50

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$next:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->go(Ljava/lang/String;)V

    goto :goto_e

    .line 129
    :cond_50
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->elapsed:I

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$duration:I

    invoke-virtual {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->frame(II)V

    .line 130
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$3;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->root:Landroid/widget/FrameLayout;

    const-wide/16 v2, 0x20

    invoke-virtual {v0, p0, v2, v3}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_e
.end method
