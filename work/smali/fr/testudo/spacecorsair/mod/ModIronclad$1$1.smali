.class Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;
.super Ljava/lang/Object;
.source "ModIronclad.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad$1;->onClick(Landroid/content/DialogInterface;I)V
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
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModIronclad$1;)V
    .registers 2

    .prologue
    .line 406
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModIronclad$1;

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
    .line 406
    invoke-virtual {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 2

    .prologue
    .line 406
    # invokes: Lfr/testudo/spacecorsair/mod/ModIronclad;->repairNow()Ljava/lang/String;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModIronclad;->access$000()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
