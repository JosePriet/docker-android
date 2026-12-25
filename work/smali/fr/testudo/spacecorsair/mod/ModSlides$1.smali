.class Lfr/testudo/spacecorsair/mod/ModSlides$1;
.super Ljava/lang/Object;
.source "ModSlides.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModSlides;->pilot()Lfr/testudo/spacecorsair/mod/ModSlides$Pilot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$owned:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Ljava/util/HashMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 194
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModSlides$1;->val$owned:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public stage(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 195
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModSlides$1;->val$owned:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_c

    const/4 v0, -0x1

    :goto_b
    return v0

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_b
.end method
