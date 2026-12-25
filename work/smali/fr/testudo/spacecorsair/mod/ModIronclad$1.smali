.class Lfr/testudo/spacecorsair/mod/ModIronclad$1;
.super Ljava/lang/Object;
.source "ModIronclad.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad;->repairAsk(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 439
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 441
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;

    invoke-direct {v0, p0}, Lfr/testudo/spacecorsair/mod/ModIronclad$1$1;-><init>(Lfr/testudo/spacecorsair/mod/ModIronclad$1;)V

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$1;->val$a:Landroid/app/Activity;

    invoke-direct {v1, p0, v2}, Lfr/testudo/spacecorsair/mod/ModIronclad$1$2;-><init>(Lfr/testudo/spacecorsair/mod/ModIronclad$1;Landroid/app/Activity;)V

    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    .line 449
    return-void
.end method
