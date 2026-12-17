.class final Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;
.super Ljava/lang/Object;
.source "ModUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Packs"
.end annotation


# instance fields
.field bytes:J

.field changed:Z

.field final missing:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;",
            ">;"
        }
    .end annotation
.end field

.field space:J

.field final want:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;ILjava/util/Map;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;",
            "I",
            "Ljava/util/Map",
            "<",
            "Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    .line 245
    invoke-static {p2, p3}, Lfr/testudo/spacecorsair/mod/ModUpdate;->chainFor(Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->want:Ljava/util/List;

    .line 246
    new-instance v0, Ljava/io/File;

    const-string v1, "active.txt"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->readChain(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    .line 247
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->want:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_ab

    const/4 v0, 0x1

    :goto_28
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    .line 248
    const/4 v0, 0x0

    .line 249
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->want:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v2, v0

    :cond_32
    :goto_32
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;

    .line 250
    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-nez v1, :cond_67

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v1, v1, v5

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    iget-object v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v5, 0x1

    aget-object v1, v1, v5

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    :cond_64
    const/4 v1, 0x1

    iput-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    .line 251
    :cond_67
    add-int/lit8 v2, v2, 0x1

    .line 252
    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 253
    if-nez v1, :cond_c1

    .line 254
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    const-string v5, "packs"

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".zip"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 255
    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-lez v4, :cond_a3

    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    const-wide/32 v8, 0x7fffffff

    cmp-long v4, v4, v8

    if-lez v4, :cond_ae

    :cond_a3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid pack size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 247
    :cond_ab
    const/4 v0, 0x0

    goto/16 :goto_28

    .line 256
    :cond_ae
    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    invoke-static {v1, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->complete(Ljava/io/File;JLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_ea

    const-wide/16 v4, -0x1

    :goto_ba
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 257
    invoke-interface {p4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    :cond_c1
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-ltz v4, :cond_32

    .line 260
    const/4 v4, 0x1

    iput-boolean v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    .line 261
    iget-object v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->missing:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v4, v8

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->bytes:J

    .line 263
    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    iget-wide v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    add-long/2addr v0, v8

    add-long/2addr v0, v4

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    goto/16 :goto_32

    .line 256
    :cond_ea
    iget-wide v4, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->size:J

    iget-object v7, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Pack;->sha:Ljava/lang/String;

    invoke-static {v1, v4, v5, v7}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partialRemaining(Ljava/io/File;JLjava/lang/String;)J

    move-result-wide v4

    goto :goto_ba

    .line 265
    :cond_f3
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_ff

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    const-wide/32 v2, 0x1400000

    add-long/2addr v0, v2

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->space:J

    .line 266
    :cond_ff
    return-void
.end method
