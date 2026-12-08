.class final Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;
.super Ljava/lang/Object;
.source "ModIronclad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModIronclad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snap"
.end annotation


# instance fields
.field final at:J

.field final cls:I

.field final on:Z

.field final ps:Lfr/testudo/spacecorsair/business/player/PlayerShip;

.field final sentinel:Z


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/business/player/PlayerShip;JZIZ)V
    .registers 7

    .prologue
    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->ps:Lfr/testudo/spacecorsair/business/player/PlayerShip;

    iput-wide p2, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->at:J

    iput-boolean p4, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->on:Z

    iput p5, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->cls:I

    iput-boolean p6, p0, Lfr/testudo/spacecorsair/mod/ModIronclad$Snap;->sentinel:Z

    .line 195
    return-void
.end method
