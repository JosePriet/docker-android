.class Lfr/testudo/spacecorsair/mod/ModLogin$1;
.super Ljava/lang/Object;
.source "ModLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLogin;->repause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 242
    :try_start_0
    # getter for: Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->access$000()Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_17

    # getter for: Lfr/testudo/spacecorsair/mod/ModLogin;->dlg:Landroid/app/AlertDialog;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLogin;->access$000()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/game/Game;->pause()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_17} :catch_18

    .line 243
    :cond_17
    :goto_17
    return-void

    .line 242
    :catch_18
    move-exception v0

    goto :goto_17
.end method
