.class Lfr/testudo/spacecorsair/mod/ModRefitPanel$2$1;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModRefitPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 77
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;

    invoke-direct {p0, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method done(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 79
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2$1;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->val$a:Landroid/app/Activity;

    if-eqz p1, :cond_f

    :goto_6
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 80
    return-void

    .line 79
    :cond_f
    const-string v1, "Refit failed."

    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6
.end method
