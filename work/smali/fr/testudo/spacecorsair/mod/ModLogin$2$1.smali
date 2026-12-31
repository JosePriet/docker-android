.class Lfr/testudo/spacecorsair/mod/ModLogin$2$1;
.super Ljava/lang/Object;
.source "ModLogin.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLogin$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLogin$2;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLogin$2;)V
    .registers 2

    .prologue
    .line 240
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLogin$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .prologue
    .line 242
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLogin$2$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLogin$2;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLogin$2;->val$claim:Ljava/lang/String;

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    # setter for: Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->access$002(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModLogin;->claimNow:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLogin;->access$102(Z)Z

    .line 243
    :cond_e
    invoke-static {}, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->resume()V

    .line 244
    return-void
.end method
