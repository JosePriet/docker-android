.class Lfr/testudo/spacecorsair/mod/ModTitan$2;
.super Ljava/lang/Object;
.source "ModTitan.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModTitan;->attachUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1150
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$2;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1152
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    .line 1153
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModX0;->isDev(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModTitan;->inGame()Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModTitan$2;->val$act:Landroid/app/Activity;

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModRefitPanel;->forms(Landroid/app/Activity;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V

    .line 1154
    :cond_15
    return-void
.end method
