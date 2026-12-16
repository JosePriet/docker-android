.class Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;
.super Ljava/lang/Object;
.source "ModRefitPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModRefitPanel;->forms(Landroid/app/Activity;Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 75
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .prologue
    .line 77
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    add-int/lit8 v1, p2, 0x1

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2$1;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;->val$a:Landroid/app/Activity;

    invoke-direct {v2, p0, v3}, Lfr/testudo/spacecorsair/mod/ModRefitPanel$2$1;-><init>(Lfr/testudo/spacecorsair/mod/ModRefitPanel$2;Landroid/app/Activity;)V

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModX0;->choose(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ILfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    .line 82
    return-void
.end method
