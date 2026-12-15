.class Lfr/testudo/spacecorsair/mod/ModArt$2;
.super Ljava/lang/Object;
.source "ModArt.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModArt$Source;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 552
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 553
    # getter for: Lfr/testudo/spacecorsair/mod/ModArt;->appCtx:Landroid/content/Context;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModArt;->access$000()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lfr/testudo/spacecorsair/mod/ModArt;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
