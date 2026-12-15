.class Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModIronclad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModIronclad$1;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 442
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;->this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;

    invoke-direct {p0, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method done(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 444
    if-eqz p1, :cond_e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;->this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 445
    :cond_e
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;->this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUi;->refreshBar(Landroid/app/Activity;)V

    .line 446
    return-void
.end method
