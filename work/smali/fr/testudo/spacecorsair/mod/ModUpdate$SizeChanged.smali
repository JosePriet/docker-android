.class final Lfr/testudo/spacecorsair/mod/ModUpdate$SizeChanged;
.super Ljava/io/IOException;
.source "ModUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SizeChanged"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 441
    const-string v0, "Download size changed. Check the new size and try again."

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
