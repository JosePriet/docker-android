.class abstract Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.super Ljava/lang/Object;
.source "ModGameQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Reply"
.end annotation


# instance fields
.field final activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method abstract done(Ljava/lang/String;)V
.end method

.method notice(Z)V
    .registers 5

    .prologue
    .line 19
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 24
    :cond_c
    :goto_c
    return-void

    .line 20
    :cond_d
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 21
    if-eqz p1, :cond_22

    const-string v0, "Guardando. Espera un momento."

    .line 23
    :goto_17
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_c

    .line 21
    :cond_22
    const-string v0, "Juego ocupado. Int\u00e9ntalo de nuevo."

    goto :goto_17

    .line 22
    :cond_25
    if-eqz p1, :cond_2a

    const-string v0, "Saving. Please wait."

    goto :goto_17

    :cond_2a
    const-string v0, "Game busy. Try again."

    goto :goto_17
.end method
