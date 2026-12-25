.class Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;
.super Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;
.source "ModRefitScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->chooseForm(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;

.field final synthetic val$sBefore:I

.field final synthetic val$was:Landroid/graphics/Bitmap;

.field final synthetic val$wasArt:Ljava/lang/String;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;Landroid/app/Activity;ILandroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 805
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$sBefore:I

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$was:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$wasArt:Ljava/lang/String;

    invoke-direct {p0, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method done(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 807
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->this$0:Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$sBefore:I

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$was:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay$2;->val$wasArt:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lfr/testudo/spacecorsair/mod/ModRefitScreen$Bay;->finishForm(ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    :cond_15
    return-void
.end method
