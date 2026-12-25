.class Lfr/testudo/spacecorsair/mod/ModMovie$4;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V
    .registers 2

    .prologue
    .line 76
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$4;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 76
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$4;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->release()V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$300(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    return-void
.end method
