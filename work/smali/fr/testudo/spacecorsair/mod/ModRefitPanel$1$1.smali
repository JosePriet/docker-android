.class Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModRefitPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 50
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;

    invoke-direct {p0, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method done(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 52
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    if-eqz p1, :cond_27

    :goto_6
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 53
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lfr/testudo/spacecorsair/activity/StationActivity;

    if-eqz v0, :cond_1f

    .line 54
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    check-cast v0, Lfr/testudo/spacecorsair/activity/StationActivity;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/activity/StationActivity;->updateTexts()V

    .line 55
    :cond_1f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModRefitPanel;->show(Landroid/app/Activity;)V

    .line 56
    return-void

    .line 52
    :cond_27
    const-string v1, "Refit failed."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6
.end method
