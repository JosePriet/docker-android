.class Lfr/testudo/spacecorsair/mod/ModLogin$2;
.super Ljava/lang/Object;
.source "ModLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLogin;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lfr/testudo/spacecorsair/activity/Main;

.field final synthetic val$claim:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/activity/Main;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 254
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$a:Lfr/testudo/spacecorsair/activity/Main;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$text:Ljava/lang/String;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$claim:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 257
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/game/Game;->pause()V

    .line 258
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$a:Lfr/testudo/spacecorsair/activity/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 259
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$claim:Ljava/lang/String;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$claim:Ljava/lang/String;

    :goto_25
    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLogin$2$1;

    invoke-direct {v2, p0}, Lfr/testudo/spacecorsair/mod/ModLogin$2$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLogin$2;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 265
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$claim:Ljava/lang/String;

    if-eqz v1, :cond_39

    # setter for: Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->access$002(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 269
    :cond_39
    :goto_39
    return-void

    .line 259
    :cond_3a
    const-string v0, "OK"

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLang;->tr(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3f} :catch_41

    move-result-object v0

    goto :goto_25

    .line 266
    :catch_41
    move-exception v0

    .line 267
    :try_start_42
    invoke-static {}, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->resume()V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_45} :catch_46

    goto :goto_39

    :catch_46
    move-exception v0

    goto :goto_39
.end method
