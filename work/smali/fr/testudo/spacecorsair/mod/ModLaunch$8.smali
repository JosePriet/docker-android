.class Lfr/testudo/spacecorsair/mod/ModLaunch$8;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch;->notices(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field attempts:I

.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

.field final synthetic val$id:I

.field final synthetic val$local:Landroid/widget/TextView;

.field final synthetic val$note:Lfr/testudo/spacecorsair/mod/ModNotice;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch;ILfr/testudo/spacecorsair/mod/ModNotice;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 428
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$id:I

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$note:Lfr/testudo/spacecorsair/mod/ModNotice;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$local:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 431
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 435
    :goto_a
    return-void

    .line 432
    :cond_b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$note:Lfr/testudo/spacecorsair/mod/ModNotice;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModNotice;->text:Ljava/lang/String;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$local:Landroid/widget/TextView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$note:Lfr/testudo/spacecorsair/mod/ModNotice;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModNotice;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 433
    :cond_1b
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->attempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->attempts:I

    const/16 v1, 0xc

    if-ge v0, v1, :cond_2f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch;->root:Landroid/widget/FrameLayout;

    const-wide/16 v2, 0x50

    invoke-virtual {v0, p0, v2, v3}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a

    .line 434
    :cond_2f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$8;->val$local:Landroid/widget/TextView;

    const-string v1, "Local feed unavailable."

    const-string v2, "Bolet\u00edn local no disponible."

    invoke-static {v1, v2}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a
.end method
