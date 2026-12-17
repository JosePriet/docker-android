.class Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;
.super Ljava/lang/Object;
.source "ModPrologue.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModPrologue$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModPrologue$1;)V
    .registers 2

    .prologue
    .line 138
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 140
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    sget-object v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v1, v1, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->mainActivity:Lfr/testudo/spacecorsair/activity/Main;

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModPrologue$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModPrologue$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModPrologue$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModPrologue;->accepted:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModPrologue;->access$102(Z)Z

    .line 141
    :cond_18
    return-void
.end method
