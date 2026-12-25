.class Lfr/testudo/spacecorsair/mod/ModMovie$11;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

.field final synthetic val$event:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 144
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$11;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$11;->val$event:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 144
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$11;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->closed:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$1300(Lfr/testudo/spacecorsair/mod/ModMovie;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$11;->val$event:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_d
    return-void
.end method
