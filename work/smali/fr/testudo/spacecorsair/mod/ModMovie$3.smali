.class Lfr/testudo/spacecorsair/mod/ModMovie$3;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->surfaceCreated(Landroid/view/SurfaceHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

.field final synthetic val$holder:Landroid/view/SurfaceHolder;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 71
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$3;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$3;->val$holder:Landroid/view/SurfaceHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 71
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$3;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$3;->val$holder:Landroid/view/SurfaceHolder;

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->open(Landroid/view/SurfaceHolder;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$500(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/view/SurfaceHolder;)V

    return-void
.end method
