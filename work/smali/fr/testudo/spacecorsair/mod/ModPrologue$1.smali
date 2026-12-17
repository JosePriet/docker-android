.class Lfr/testudo/spacecorsair/mod/ModPrologue$1;
.super Ljava/lang/Object;
.source "ModPrologue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModPrologue;->requestBegin()V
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
    .line 125
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 127
    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->pending:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$000()Z

    move-result v0

    if-eqz v0, :cond_3c

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$100()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    if-ne v0, v1, :cond_3c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    .line 128
    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->waitForUpdate()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 129
    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$200()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_3d

    # getter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$200()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    if-ne v0, v1, :cond_3d

    .line 146
    :cond_3c
    :goto_3c
    return-void

    .line 130
    :cond_3d
    const/4 v0, 0x0

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModDev;->noDialog(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_49

    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$102(Z)Z

    goto :goto_3c

    .line 132
    :cond_49
    :try_start_49
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v1

    .line 133
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 134
    if-eqz v1, :cond_93

    const-string v0, "Pr\u00f3logo  /  Se\u00f1al de auxilio"

    :goto_59
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 135
    if-eqz v1, :cond_96

    const-string v0, "La recompensa era una trampa. La Bloodforge bloquea la salida.\n\nMant\u00e9n la distancia y esquiva la embestida. Resiste dos minutos."

    :goto_61
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v2, 0x0

    .line 137
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 138
    if-eqz v1, :cond_99

    const-string v0, "Comenzar"

    :goto_6e
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModPrologue$1;)V

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 143
    new-instance v1, Ljava/lang/ref/WeakReference;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->cardOwner:Ljava/lang/ref/WeakReference;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$202(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 144
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const v1, -0x1747b6

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_3c

    .line 145
    :catch_91
    move-exception v0

    goto :goto_3c

    .line 134
    :cond_93
    const-string v0, "Prologue  /  Distress signal"

    goto :goto_59

    .line 136
    :cond_96
    const-string v0, "The bounty was a trap. The Bloodforge blocks your escape.\n\nKeep your distance and dodge the ram. Hold out for two minutes."

    goto :goto_61

    .line 138
    :cond_99
    const-string v0, "Begin"
    :try_end_9b
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_49 .. :try_end_9b} :catch_91

    goto :goto_6e
.end method
