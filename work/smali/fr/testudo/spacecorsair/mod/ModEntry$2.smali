.class Lfr/testudo/spacecorsair/mod/ModEntry$2;
.super Ljava/lang/Object;
.source "ModEntry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModEntry;->defer(Lfr/testudo/spacecorsair/engine/GameThread;IIIIZLjava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$delay:I

.field final synthetic val$force:Z

.field final synthetic val$gt:Lfr/testudo/spacecorsair/engine/GameThread;

.field final synthetic val$image:I

.field final synthetic val$name:I

.field final synthetic val$post:Ljava/lang/String;

.field final synthetic val$text:I


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/engine/GameThread;IIIIZLjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 58
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$gt:Lfr/testudo/spacecorsair/engine/GameThread;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$image:I

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$name:I

    iput p4, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$text:I

    iput p5, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$delay:I

    iput-boolean p6, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$force:Z

    iput-object p7, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$post:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 60
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$gt:Lfr/testudo/spacecorsair/engine/GameThread;

    if-eqz v0, :cond_1f

    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->gameThread:Lfr/testudo/spacecorsair/engine/GameThread;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$gt:Lfr/testudo/spacecorsair/engine/GameThread;

    if-ne v0, v1, :cond_1f

    .line 61
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$gt:Lfr/testudo/spacecorsair/engine/GameThread;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$image:I

    iget v2, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$name:I

    iget v3, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$text:I

    iget v4, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$delay:I

    iget-boolean v5, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$force:Z

    iget-object v6, p0, Lfr/testudo/spacecorsair/mod/ModEntry$2;->val$post:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lfr/testudo/spacecorsair/engine/GameThread;->showDialog(IIIIZLjava/lang/String;)V

    .line 62
    :cond_1f
    return-void
.end method
