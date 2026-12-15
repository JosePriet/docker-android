.class Lfr/testudo/spacecorsair/mod/ModLan$3;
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
    .line 307
    iput-wide p1, p0, Lfr/testudo/spacecorsair/mod/ModLan$3;->val$gen:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 309
    const/4 v2, 0x0

    .line 311
    :try_start_3
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8} :catch_f4
    .catchall {:try_start_3 .. :try_end_8} :catchall_f1

    .line 312
    const/4 v0, 0x1

    :try_start_9
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 313
    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModLan$3;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_11} :catch_c2
    .catchall {:try_start_9 .. :try_end_11} :catchall_e3

    move-result-wide v8

    cmp-long v0, v6, v8

    if-eqz v0, :cond_1c

    .line 328
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 330
    :cond_1b
    :goto_1b
    return-void

    .line 314
    :cond_1c
    :try_start_1c
    # setter for: Lfr/testudo/spacecorsair/mod/ModLan;->beacon:Ljava/net/DatagramSocket;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLan;->access$502(Ljava/net/DatagramSocket;)Ljava/net/DatagramSocket;

    .line 315
    :goto_1f
    iget-wide v6, p0, Lfr/testudo/spacecorsair/mod/ModLan$3;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v8

    cmp-long v0, v6, v8

    if-nez v0, :cond_ea

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->connected:Z

    if-nez v0, :cond_ea

    .line 316
    const-string v2, "Corsair"
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_2f} :catch_c2
    .catchall {:try_start_1c .. :try_end_2f} :catchall_e3

    .line 317
    :try_start_2f
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->currentLevel:Lfr/testudo/spacecorsair/game/levels/Level;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/Level;->id:Lfr/testudo/spacecorsair/game/levels/LevelId;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/levels/LevelId;->levelName:Ljava/lang/String;
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_39} :catch_cf
    .catchall {:try_start_2f .. :try_end_39} :catchall_e3

    .line 318
    :goto_39
    :try_start_39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SCLAN2|"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->myVersion()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "|"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->myNick()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "|"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->myCountry()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "|"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->pvpRoom:Z

    if-eqz v0, :cond_d8

    move v0, v3

    :goto_7d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v0, Lfr/testudo/spacecorsair/mod/ModLan;->lanPub:Z

    if-eqz v0, :cond_da

    move v0, v3

    :goto_8c
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 319
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->broadcasts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_a2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_dc

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;
    :try_end_ae
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_ae} :catch_c2
    .catchall {:try_start_39 .. :try_end_ae} :catchall_e3

    .line 320
    :try_start_ae
    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v2

    const v8, 0x9089

    invoke-direct {v6, v2, v7, v0, v8}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v1, v6}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_ae .. :try_end_ba} :catch_bb
    .catchall {:try_start_ae .. :try_end_ba} :catchall_e3

    goto :goto_a2

    :catch_bb
    move-exception v0

    :try_start_bc
    const-string v6, "ModLan.beacon.send"

    invoke-static {v6, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_c1
    .catch Ljava/lang/Throwable; {:try_start_bc .. :try_end_c1} :catch_c2
    .catchall {:try_start_bc .. :try_end_c1} :catchall_e3

    goto :goto_a2

    .line 324
    :catch_c2
    move-exception v0

    .line 325
    :goto_c3
    :try_start_c3
    const-string v2, "ModLan.beacon"

    invoke-static {v2, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_c8
    .catchall {:try_start_c3 .. :try_end_c8} :catchall_e3

    .line 328
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    goto/16 :goto_1b

    .line 317
    :catch_cf
    move-exception v0

    :try_start_d0
    const-string v5, "ModLan.beacon.level"

    invoke-static {v5, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v2

    goto/16 :goto_39

    :cond_d8
    move v0, v4

    .line 318
    goto :goto_7d

    :cond_da
    move v0, v4

    goto :goto_8c

    .line 322
    :cond_dc
    const-wide/16 v6, 0x3e8

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e1
    .catch Ljava/lang/Throwable; {:try_start_d0 .. :try_end_e1} :catch_c2
    .catchall {:try_start_d0 .. :try_end_e1} :catchall_e3

    goto/16 :goto_1f

    .line 328
    :catchall_e3
    move-exception v0

    :goto_e4
    if-eqz v1, :cond_e9

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 329
    :cond_e9
    throw v0

    .line 328
    :cond_ea
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    goto/16 :goto_1b

    :catchall_f1
    move-exception v0

    move-object v1, v2

    goto :goto_e4

    .line 324
    :catch_f4
    move-exception v0

    move-object v1, v2

    goto :goto_c3
.end method
