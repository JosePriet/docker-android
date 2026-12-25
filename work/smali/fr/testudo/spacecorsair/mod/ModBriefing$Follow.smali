.class final Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;
.super Ljava/lang/Object;
.source "ModBriefing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModBriefing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Follow"
.end annotation


# static fields
.field static final STALL_MS:I = 0xfa0


# instance fields
.field private still:I

.field private top:I


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->top:I

    return-void
.end method


# virtual methods
.method restart()V
    .registers 2

    .prologue
    .line 80
    const/4 v0, -0x1

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->top:I

    const/4 v0, 0x0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->still:I

    return-void
.end method

.method step(IIII)I
    .registers 7

    .prologue
    .line 83
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->top:I

    if-le p3, v0, :cond_14

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->top:I

    const/4 v0, 0x0

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->still:I

    .line 85
    :cond_9
    add-int/lit8 v0, p4, -0x1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_13
    return v0

    .line 84
    :cond_14
    iget v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->still:I

    add-int/2addr v0, p2

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->still:I

    const/16 v1, 0xfa0

    if-lt v0, v1, :cond_9

    const/4 v0, -0x1

    goto :goto_13
.end method
