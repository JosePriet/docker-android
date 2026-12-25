.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$1;
.super Ljava/lang/Object;
.source "ModLaunchPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel;-><init>(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;)V
    .registers 2

    .prologue
    .line 42
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 43
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$1;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->closePage()V

    return-void
.end method
