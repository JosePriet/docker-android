.class Lfr/testudo/spacecorsair/mod/ModDev$3;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModDev.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModDev;->redeemAsync(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 185
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModDev$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0, p1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method done(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 187
    if-nez p1, :cond_3

    .line 190
    :goto_2
    return-void

    .line 188
    :cond_3
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDev$3;->val$a:Landroid/app/Activity;

    if-nez v0, :cond_b

    invoke-static {p1}, Lfr/testudo/spacecorsair/mod/ModQol;->post(Ljava/lang/String;)V

    goto :goto_2

    .line 189
    :cond_b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModDev$3;->val$a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_2
.end method
