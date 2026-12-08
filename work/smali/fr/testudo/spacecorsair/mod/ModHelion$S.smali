.class final Lfr/testudo/spacecorsair/mod/ModHelion$S;
.super Ljava/lang/Object;
.source "ModHelion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModHelion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "S"
.end annotation


# instance fields
.field arrived:Z

.field target:Lfr/testudo/spacecorsair/business/Element;

.field waitLeft:J

.field x:F

.field y:F


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
