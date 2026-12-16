.class Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;
.super Ljava/lang/Object;
.source "ModRefitPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModRefitPanel;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$rf:[Ljava/lang/String;

.field final synthetic val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;[Ljava/lang/String;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 49
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$rf:[Ljava/lang/String;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .prologue
    .line 51
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$t:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$rf:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;->val$a:Landroid/app/Activity;

    invoke-direct {v2, p0, v3}, Lfr/testudo/spacecorsair/mod/ModRefitPanel$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModRefitPanel$1;Landroid/app/Activity;)V

    invoke-static {v0, v1, v2}, Lfr/testudo/spacecorsair/mod/ModV35;->buy(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ILfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    .line 59
    return-void
.end method
