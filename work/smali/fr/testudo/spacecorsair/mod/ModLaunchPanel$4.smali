.class Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;
.super Ljava/lang/Object;
.source "ModLaunchPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->art(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

.field final synthetic val$id:I

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel;Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 138
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$name:Ljava/lang/String;

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$request:I

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 140
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->val$name:Ljava/lang/String;

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunchArt;->model(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 141
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunchPanel;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunchPanel;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4$1;-><init>(Lfr/testudo/spacecorsair/mod/ModLaunchPanel$4;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 144
    return-void
.end method
