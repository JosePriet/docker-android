.class Lfr/testudo/spacecorsair/mod/ModEntry$1$1;
.super Ljava/lang/Object;
.source "ModEntry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModEntry$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModEntry$1;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModEntry$1;)V
    .registers 2

    .prologue
    .line 58
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModEntry$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 59
    # getter for: Lfr/testudo/spacecorsair/mod/ModEntry;->generation:I
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->access$000()I

    move-result v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModEntry$1;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModEntry$1;->val$id:I

    if-ne v0, v1, :cond_d

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModEntry;->finish()V

    :cond_d
    return-void
.end method
