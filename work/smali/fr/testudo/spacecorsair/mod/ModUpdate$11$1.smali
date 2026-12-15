.class Lfr/testudo/spacecorsair/mod/ModUpdate$11$1;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$11;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModUpdate$11;)V
    .registers 2

    .prologue
    .line 689
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$11$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 689
    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshPanel()V
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$1000()V

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshLabel()V

    return-void
.end method
