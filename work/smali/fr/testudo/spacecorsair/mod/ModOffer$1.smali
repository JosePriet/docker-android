.class Lfr/testudo/spacecorsair/mod/ModOffer$1;
.super Ljava/lang/Object;
.source "ModOffer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModOffer;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$offer:Lfr/testudo/spacecorsair/mod/ModOffer;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModOffer;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 101
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModOffer$1;->val$offer:Lfr/testudo/spacecorsair/mod/ModOffer;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModOffer$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 102
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModOffer$1;->val$offer:Lfr/testudo/spacecorsair/mod/ModOffer;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModOffer$1;->val$a:Landroid/app/Activity;

    # invokes: Lfr/testudo/spacecorsair/mod/ModOffer;->buy(Landroid/app/Activity;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModOffer;->access$000(Lfr/testudo/spacecorsair/mod/ModOffer;Landroid/app/Activity;)V

    return-void
.end method
