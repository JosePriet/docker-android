.class final Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;
.super Ljava/lang/Object;
.source "ModWreckData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModWreckData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hull"
.end annotation


# instance fields
.field final debris:Z

.field final variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;


# direct methods
.method constructor <init>([[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;Z)V
    .registers 3

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->variants:[[Lfr/testudo/spacecorsair/mod/ModWreckData$Piece;

    iput-boolean p2, p0, Lfr/testudo/spacecorsair/mod/ModWreckData$Hull;->debris:Z

    return-void
.end method
