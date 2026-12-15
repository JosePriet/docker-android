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
.method canDeliver()Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 19
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    if-nez v2, :cond_7

    .line 24
    :cond_6
    :goto_6
    return v0

    .line 20
    :cond_7
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_17

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v2

    if-eqz v2, :cond_19

    :cond_17
    move v0, v1

    goto :goto_6

    .line 22
    :cond_19
    :try_start_19
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "isDestroyed"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_36
    .catch Ljava/lang/NoSuchMethodException; {:try_start_19 .. :try_end_36} :catch_3e
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_36} :catch_3b

    move-result v2

    if-eqz v2, :cond_6

    move v0, v1

    goto :goto_6

    .line 24
    :catch_3b
    move-exception v0

    move v0, v1

    goto :goto_6

    .line 23
    :catch_3e
    move-exception v1

    goto :goto_6
.end method

.method abstract done(Ljava/lang/String;)V
.end method

.method notice(Z)V
    .registers 5

    .prologue
    .line 27
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    if-nez v0, :cond_5

    .line 32
    :goto_4
    return-void

    .line 28
    :cond_5
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLang;->spanish()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 29
    if-eqz p1, :cond_1a

    const-string v0, "Guardando. Espera un momento."

    .line 31
    :goto_f
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_4

    .line 29
    :cond_1a
    const-string v0, "Juego ocupado. Int\u00e9ntalo de nuevo."

    goto :goto_f

    .line 30
    :cond_1d
    if-eqz p1, :cond_22

    const-string v0, "Saving. Please wait."

    goto :goto_f

    :cond_22
    const-string v0, "Game busy. Try again."

    goto :goto_f
.end method
