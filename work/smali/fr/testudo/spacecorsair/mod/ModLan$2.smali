.class Lfr/testudo/spacecorsair/mod/ModLan$2;
.super Ljava/lang/Object;
.source "ModLan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLan;->host()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gen:J


# direct methods
.method constructor <init>(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 283
    iput-wide p1, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 286
    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V

    .line 287
    # setter for: Lfr/testudo/spacecorsair/mod/ModLan;->server:Ljava/net/ServerSocket;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->access$002(Ljava/net/ServerSocket;)Ljava/net/ServerSocket;

    .line 288
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-eqz v1, :cond_16

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    .line 304
    :cond_15
    :goto_15
    return-void

    .line 289
    :cond_16
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 290
    new-instance v1, Ljava/net/InetSocketAddress;

    const v2, 0x9089

    invoke-direct {v1, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    .line 291
    :goto_25
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-nez v1, :cond_15

    .line 292
    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    .line 293
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_55

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_40} :catch_41

    goto :goto_15

    .line 300
    :catch_41
    move-exception v0

    .line 301
    const-string v1, "ModLan.accept"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 302
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-nez v1, :cond_15

    # invokes: Lfr/testudo/spacecorsair/mod/ModLan;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->access$400(Ljava/lang/Throwable;)V

    goto :goto_15

    .line 294
    :cond_55
    :try_start_55
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # invokes: Lfr/testudo/spacecorsair/mod/ModLan;->hello(Ljava/net/Socket;J)Z
    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLan;->access$200(Ljava/net/Socket;J)Z
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_55 .. :try_end_5a} :catch_41

    move-result v2

    if-nez v2, :cond_68

    :try_start_5d
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_60} :catch_61

    goto :goto_25

    :catch_61
    move-exception v1

    :try_start_62
    const-string v2, "ModLan.reject.close"

    invoke-static {v2, v1}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_25

    .line 295
    :cond_68
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_76

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_62 .. :try_end_75} :catch_41

    goto :goto_15

    .line 296
    :cond_76
    :try_start_76
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_76 .. :try_end_79} :catch_7f

    .line 297
    :goto_79
    :try_start_79
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$2;->val$gen:J

    # invokes: Lfr/testudo/spacecorsair/mod/ModLan;->begin(Ljava/net/Socket;J)V
    invoke-static {v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModLan;->access$300(Ljava/net/Socket;J)V

    goto :goto_15

    .line 296
    :catch_7f
    move-exception v0

    const-string v2, "ModLan.accept.close"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_85} :catch_41

    goto :goto_79
.end method
