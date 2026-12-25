.class Lfr/testudo/spacecorsair/mod/ModMovie$2;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->close()V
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
    .line 60
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 62
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->release()V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$300(Lfr/testudo/spacecorsair/mod/ModMovie;)V

    .line 63
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->file:Ljava/io/File;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$400(Lfr/testudo/spacecorsair/mod/ModMovie;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 64
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 65
    return-void
.end method
