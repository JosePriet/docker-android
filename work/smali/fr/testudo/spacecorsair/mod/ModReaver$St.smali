.class final Lfr/testudo/spacecorsair/mod/ModReaver$St;
.super Ljava/lang/Object;
.source "ModReaver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModReaver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "St"
.end annotation


# instance fields
.field budget:F

.field combat:J

.field dealtAcc:F

.field drainAcc:F

.field healAcc:F

.field hits:I

.field last:J

.field maxedAt:J

.field nextMist:J

.field npc:Z

.field vis:F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    const-wide/high16 v0, -0x2000000000000000L    # -2.6815615859885194E154

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->last:J

    .line 100
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->maxedAt:J

    .line 101
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lfr/testudo/spacecorsair/mod/ModReaver$St;->budget:F

    return-void
.end method
