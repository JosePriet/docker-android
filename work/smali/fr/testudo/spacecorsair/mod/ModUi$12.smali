.class Lfr/testudo/spacecorsair/mod/ModUi$12;
.super Ljava/lang/Object;
.source "ModUi.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUi;->ensureBar(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final later:Ljava/lang/Runnable;

.field seen:J

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$host:Landroid/view/View;

.field final synthetic val$lbar:Landroid/view/View;

.field final synthetic val$lroot:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 254
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$host:Landroid/view/View;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lbar:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUi$12$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModUi$12$1;-><init>(Lfr/testudo/spacecorsair/mod/ModUi$12;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->later:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method attached()Z
    .registers 3

    .prologue
    .line 259
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$host:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_24

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$host:Landroid/view/View;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lbar:Landroid/view/View;

    if-eq v0, v1, :cond_22

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lbar:Landroid/view/View;

    .line 260
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$host:Landroid/view/View;

    if-ne v0, v1, :cond_24

    :cond_22
    const/4 v0, 0x1

    .line 259
    :goto_23
    return v0

    .line 260
    :cond_24
    const/4 v0, 0x0

    goto :goto_23
.end method

.method public onGlobalLayout()V
    .registers 5

    .prologue
    .line 265
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->later:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 266
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModUi$12;->attached()Z

    move-result v0

    if-nez v0, :cond_17

    .line 267
    :try_start_d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_16} :catch_39

    .line 272
    :goto_16
    return-void

    .line 270
    :cond_17
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->seen:J

    invoke-static {v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModScroll;->screenChanged(Landroid/view/View;J)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModScroll;->screenKey(Landroid/view/View;)J

    move-result-wide v0

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->seen:J

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$activity:Landroid/app/Activity;

    # invokes: Lfr/testudo/spacecorsair/mod/ModUi;->update(Landroid/app/Activity;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUi;->access$400(Landroid/app/Activity;)V

    goto :goto_16

    .line 271
    :cond_2f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->val$lroot:Landroid/view/ViewGroup;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUi$12;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_16

    .line 267
    :catch_39
    move-exception v0

    goto :goto_16
.end method
