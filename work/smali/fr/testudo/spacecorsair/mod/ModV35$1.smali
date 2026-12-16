.class Lfr/testudo/spacecorsair/mod/ModV35$1;
.super Ljava/lang/Object;
.source "ModV35.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModV35;->buy(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;ILfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$level:I

.field final synthetic val$ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 518
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModV35$1;->val$ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModV35$1;->val$level:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 518
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModV35$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 3

    .prologue
    .line 520
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->currentShip()Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    move-result-object v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModV35$1;->val$ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    if-ne v0, v1, :cond_12

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModV35$1;->val$ship:Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModV35;->level(Lfr/testudo/spacecorsair/business/loot/SpaceObjectType;)I

    move-result v0

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModV35$1;->val$level:I

    if-eq v0, v1, :cond_14

    :cond_12
    const/4 v0, 0x0

    .line 521
    :goto_13
    return-object v0

    :cond_14
    # invokes: Lfr/testudo/spacecorsair/mod/ModV35;->buyNow()Ljava/lang/String;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModV35;->access$000()Ljava/lang/String;

    move-result-object v0

    goto :goto_13
.end method
