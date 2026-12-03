.class final Lfr/testudo/spacecorsair/mod/ModReaver$Strip;
.super Ljava/lang/Object;
.source "ModReaver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModReaver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Strip"
.end annotation


# instance fields
.field at:J

.field done:I

.field shed:I

.field u:F

.field v:F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    const-wide/high16 v0, -0x2000000000000000L    # -2.6815615859885194E154

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModReaver$Strip;->at:J

    return-void
.end method
