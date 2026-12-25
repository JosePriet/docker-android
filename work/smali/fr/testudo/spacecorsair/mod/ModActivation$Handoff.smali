.class Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModActivation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModActivation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Handoff"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
    }
.end annotation


# instance fields
.field private failed:Z

.field private restarting:Z

.field private saved:Z

.field private saving:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 20
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method advance(ZZ)Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 23
    if-eqz p1, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saving:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->restarting:Z

    if-eqz v0, :cond_e

    :cond_b
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->WAIT:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    .line 33
    :goto_d
    return-object v0

    .line 24
    :cond_e
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->failed:Z

    if-eqz v0, :cond_18

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->failed:Z

    .line 26
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->FAILED:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    goto :goto_d

    .line 28
    :cond_18
    if-nez p2, :cond_23

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saved:Z

    if-nez v0, :cond_23

    .line 29
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saving:Z

    .line 30
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->SAVE:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    goto :goto_d

    .line 32
    :cond_23
    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->restarting:Z

    .line 33
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;->RESTART:Lfr/testudo/spacecorsair/mod/ModActivation$Handoff$Action;

    goto :goto_d
.end method

.method changed()V
    .registers 2

    .prologue
    .line 46
    # getter for: Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModActivation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 v0, 0x0

    .line 47
    :goto_7
    if-eqz v0, :cond_c

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModActivation;->activate(Lfr/testudo/spacecorsair/mod/ModLaunch;)V

    .line 48
    :cond_c
    return-void

    .line 46
    :cond_d
    # getter for: Lfr/testudo/spacecorsair/mod/ModActivation;->owner:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModActivation;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModLaunch;

    goto :goto_7
.end method

.method done(Ljava/lang/String;)V
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 39
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saving:Z

    if-nez v1, :cond_6

    .line 44
    :goto_5
    return-void

    .line 40
    :cond_6
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saving:Z

    .line 41
    const-string v1, "saved"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saved:Z

    .line 42
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->saved:Z

    if-nez v1, :cond_15

    const/4 v0, 0x1

    :cond_15
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->failed:Z

    .line 43
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->changed()V

    goto :goto_5
.end method

.method notice(Z)V
    .registers 3

    .prologue
    .line 37
    if-nez p1, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->done(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method restartFailed()V
    .registers 2

    .prologue
    .line 36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModActivation$Handoff;->restarting:Z

    return-void
.end method
