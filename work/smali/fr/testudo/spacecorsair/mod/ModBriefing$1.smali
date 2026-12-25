.class Lfr/testudo/spacecorsair/mod/ModBriefing$1;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModBriefing;->movie()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModBriefing;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 113
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 115
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->extract()Ljava/io/File;

    move-result-object v0

    .line 116
    if-nez v0, :cond_9

    .line 124
    :goto_8
    return-void

    .line 117
    :cond_9
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$1;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->a:Landroid/app/Activity;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModBriefing$1;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_8
.end method
