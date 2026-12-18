.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;
.super Ljava/lang/Object;
.source "ModLaunchPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->bind(Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

.field final synthetic val$id:I

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 111
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->val$id:I

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 112
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->live(I)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$2;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->go(Ljava/lang/String;)V

    :cond_11
    return-void
.end method
