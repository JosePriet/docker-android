.class final Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
.super Ljava/lang/Object;
.source "ModUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plan"
.end annotation


# instance fields
.field final afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

.field final apk:Ljava/io/File;

.field final browser:Z

.field final bytes:J

.field final content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

.field final delta:Ljava/io/File;

.field final game:Z

.field final installed:Ljava/io/File;

.field final manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

.field final patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

.field final space:J


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/io/File;ILfr/testudo/spacecorsair/mod/ModUpdate$Manifest;Z)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 284
    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->manifest:Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;

    .line 285
    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->installed:Ljava/io/File;

    .line 286
    new-instance v0, Ljava/io/File;

    const-string v6, "apk"

    invoke-direct {v0, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 287
    new-instance v6, Ljava/io/File;

    const-string v7, "new.apk"

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v6, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->apk:Ljava/io/File;

    .line 288
    new-instance v6, Ljava/io/File;

    const-string v7, "update.scp"

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v6, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->delta:Ljava/io/File;

    .line 289
    iget v0, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkBuild:I

    if-le v0, p3, :cond_61

    iget-object v0, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_61

    move v0, v1

    :goto_32
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    .line 290
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v0, :cond_63

    if-eqz p5, :cond_63

    move v0, v1

    :goto_3b
    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    .line 291
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 292
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    invoke-direct {v0, p1, p4, p3, v6}, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;-><init>(Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;ILjava/util/Map;)V

    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    .line 293
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v0, :cond_65

    new-instance v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget v7, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkBuild:I

    invoke-direct {v0, p1, p4, v7, v6}, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;-><init>(Ljava/io/File;Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;ILjava/util/Map;)V

    :goto_54
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->afterInstall:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    .line 294
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-nez v0, :cond_68

    iput-object v3, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    iput-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    .line 302
    :goto_60
    return-void

    :cond_61
    move v0, v2

    .line 289
    goto :goto_32

    :cond_63
    move v0, v2

    .line 290
    goto :goto_3b

    .line 293
    :cond_65
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    goto :goto_54

    .line 295
    :cond_68
    iget-wide v6, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    cmp-long v0, v6, v4

    if-lez v0, :cond_77

    iget-wide v6, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    const-wide/32 v8, 0x7fffffff

    cmp-long v0, v6, v8

    if-lez v0, :cond_7f

    :cond_77
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid APK size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 296
    :cond_7f
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    if-nez v0, :cond_b2

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->apk:Ljava/io/File;

    iget-wide v6, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    iget-object v8, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    invoke-static {v0, v6, v7, v8}, Lfr/testudo/spacecorsair/mod/ModUpdate;->remaining(Ljava/io/File;JLjava/lang/String;)J

    move-result-wide v6

    cmp-long v0, v6, v4

    if-nez v0, :cond_b2

    .line 297
    :goto_91
    if-nez v1, :cond_97

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    if-eqz v0, :cond_b4

    :cond_97
    move-object v0, v3

    :goto_98
    iput-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    .line 298
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->browser:Z

    if-eqz v0, :cond_bd

    iget-wide v0, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    .line 299
    :goto_a0
    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    .line 301
    const-wide/32 v0, 0x1400000

    iget-wide v2, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    add-long/2addr v2, v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    if-nez v0, :cond_df

    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    :goto_ae
    add-long/2addr v0, v2

    iput-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->space:J

    goto :goto_60

    :cond_b2
    move v1, v2

    .line 296
    goto :goto_91

    .line 297
    :cond_b4
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/ModContent;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->patchFor(Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;Ljava/lang/String;)Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    move-result-object v0

    goto :goto_98

    .line 298
    :cond_bd
    if-eqz v1, :cond_c1

    move-wide v0, v4

    goto :goto_a0

    :cond_c1
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    if-nez v0, :cond_d0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->apk:Ljava/io/File;

    iget-wide v2, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    iget-object v1, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSha:Ljava/lang/String;

    invoke-static {v0, v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->partialRemaining(Ljava/io/File;JLjava/lang/String;)J

    move-result-wide v0

    goto :goto_a0

    .line 299
    :cond_d0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->delta:Ljava/io/File;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    iget-wide v2, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->size:J

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->patch:Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModUpdate$Patch;->sha:Ljava/lang/String;

    invoke-static {v0, v2, v3, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->remaining(Ljava/io/File;JLjava/lang/String;)J

    move-result-wide v0

    goto :goto_a0

    .line 301
    :cond_df
    iget-wide v0, p4, Lfr/testudo/spacecorsair/mod/ModUpdate$Manifest;->apkSize:J

    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->bytes:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_ae
.end method


# virtual methods
.method available()Z
    .registers 2

    .prologue
    .line 303
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method
