.class public final Lfr/testudo/spacecorsair/mod/ModDrones$Drone;
.super Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;
.source "ModDrones.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModDrones;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drone"
.end annotation


# instance fields
.field c:Lfr/testudo/spacecorsair/mod/ModDrones$Carrier;

.field friendly:Z

.field s:Lfr/testudo/spacecorsair/mod/ModDrones$Slot;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 194
    invoke-direct {p0}, Lfr/testudo/spacecorsair/mod/ModFleet$Fighter;-><init>()V

    return-void
.end method
