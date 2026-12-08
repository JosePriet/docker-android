.class Lfr/testudo/spacecorsair/mod/ModIronclad$1;
.super Ljava/lang/Object;
.source "ModIronclad.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad;->repairAsk(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 425
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 429
    :try_start_0
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModIronclad$1;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->run(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_1d

    .line 433
    :goto_b
    if-eqz v0, :cond_17

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 434
    :cond_17
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUi;->refreshBar(Landroid/app/Activity;)V

    .line 435
    return-void

    .line 430
    :catch_1d
    move-exception v0

    .line 431
    const/4 v0, 0x0

    goto :goto_b
.end method
