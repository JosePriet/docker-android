.class Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModBriefing$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModBriefing$1;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 117
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 119
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->live(I)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->elapsed:I

    const/16 v1, 0x5dc

    if-le v0, v1, :cond_1e

    :cond_18
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->val$f:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 122
    :goto_1d
    return-void

    .line 120
    :cond_1e
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->val$f:Ljava/io/File;

    iput-object v1, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->cache:Ljava/io/File;

    .line 121
    :try_start_26
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->val$f:Ljava/io/File;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->play(Ljava/io/File;)V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_2f} :catch_30

    goto :goto_1d

    :catch_30
    move-exception v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;->this$1:Lfr/testudo/spacecorsair/mod/ModBriefing$1;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    goto :goto_1d
.end method
