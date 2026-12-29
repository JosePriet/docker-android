.class Lfr/testudo/spacecorsair/mod/ModMovie$9;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->prepared(Landroid/media/MediaPlayer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

.field final synthetic val$h:I

.field final synthetic val$w:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 131
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->val$w:I

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->val$h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 133
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->val$w:I

    # setter for: Lfr/testudo/spacecorsair/mod/ModMovie;->videoWidth:I
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$1002(Lfr/testudo/spacecorsair/mod/ModMovie;I)I

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->val$h:I

    # setter for: Lfr/testudo/spacecorsair/mod/ModMovie;->videoHeight:I
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$1102(Lfr/testudo/spacecorsair/mod/ModMovie;I)I

    .line 134
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->requestLayout()V

    .line 135
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$9;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$800(Lfr/testudo/spacecorsair/mod/ModMovie;)Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    move-result-object v0

    invoke-interface {v0}, Lfr/testudo/spacecorsair/mod/ModMovie$Events;->ready()V

    .line 136
    return-void
.end method
