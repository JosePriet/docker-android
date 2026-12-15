.class Lfr/testudo/spacecorsair/mod/ModLan$7;
.super Ljava/lang/Object;
.source "ModLan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLan;->begin(Ljava/net/Socket;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gen:J

.field final synthetic val$in:Ljava/io/DataInputStream;

.field final synthetic val$nl:Lfr/testudo/spacecorsair/mod/ModNet$Link;


# direct methods
.method constructor <init>(JLfr/testudo/spacecorsair/mod/ModNet$Link;Ljava/io/DataInputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 736
    iput-wide p1, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$gen:J

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$nl:Lfr/testudo/spacecorsair/mod/ModNet$Link;

    iput-object p4, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$in:Ljava/io/DataInputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/high16 v9, 0x40000

    const/4 v8, 0x5

    .line 739
    :goto_3
    :try_start_3
    iget-wide v0, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_50

    .line 742
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$nl:Lfr/testudo/spacecorsair/mod/ModNet$Link;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_f} :catch_3d

    if-eqz v0, :cond_5f

    .line 744
    :try_start_11
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$nl:Lfr/testudo/spacecorsair/mod/ModNet$Link;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModNet$Link;->next(I)[B
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_18} :catch_51
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_18} :catch_3d

    move-result-object v0

    .line 745
    const/4 v1, 0x0

    :try_start_1a
    aget-byte v1, v0, v1

    and-int/lit16 v2, v1, 0xff

    .line 746
    array-length v1, v0

    add-int/lit8 v1, v1, -0x5

    .line 747
    const/4 v3, 0x5

    array-length v4, v0

    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 755
    :goto_27
    sget-wide v4, Lfr/testudo/spacecorsair/mod/ModLan;->bytesIn:J

    add-int/lit8 v1, v1, 0x5

    int-to-long v6, v1

    add-long/2addr v4, v6

    sput-wide v4, Lfr/testudo/spacecorsair/mod/ModLan;->bytesIn:J

    .line 756
    if-ne v2, v8, :cond_90

    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModLan;->byeSeen:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->access$902(Z)Z

    new-instance v0, Ljava/io/IOException;

    const-string v1, "bye"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_3d} :catch_3d

    .line 765
    :catch_3d
    move-exception v0

    .line 766
    const-string v1, "ModLan.reader"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 767
    iget-wide v2, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$gen:J

    # getter for: Lfr/testudo/spacecorsair/mod/ModLan;->linkGen:J
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLan;->access$100()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-nez v1, :cond_50

    # invokes: Lfr/testudo/spacecorsair/mod/ModLan;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLan;->access$400(Ljava/lang/Throwable;)V

    .line 769
    :cond_50
    return-void

    .line 744
    :catch_51
    move-exception v0

    :try_start_52
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$nl:Lfr/testudo/spacecorsair/mod/ModNet$Link;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModNet$Link;->finSeen()Z

    move-result v1

    if-eqz v1, :cond_5e

    const/4 v1, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModLan;->byeSeen:Z
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModLan;->access$902(Z)Z

    :cond_5e
    throw v0

    .line 749
    :cond_5f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$in:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    .line 750
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$in:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 751
    if-ltz v1, :cond_6f

    if-le v1, v9, :cond_88

    :cond_6f
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bad length "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 752
    :cond_88
    new-array v0, v1, [B

    .line 753
    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$in:Ljava/io/DataInputStream;

    invoke-virtual {v3, v0}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_8f} :catch_3d

    goto :goto_27

    .line 758
    :cond_90
    :try_start_90
    iget-wide v4, p0, Lfr/testudo/spacecorsair/mod/ModLan$7;->val$gen:J

    # invokes: Lfr/testudo/spacecorsair/mod/ModLan;->receive(I[BJ)V
    invoke-static {v2, v0, v4, v5}, Lfr/testudo/spacecorsair/mod/ModLan;->access$1000(I[BJ)V
    :try_end_95
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_95} :catch_97
    .catch Ljava/lang/Throwable; {:try_start_90 .. :try_end_95} :catch_99

    goto/16 :goto_3

    .line 759
    :catch_97
    move-exception v0

    .line 760
    :try_start_98
    throw v0

    .line 761
    :catch_99
    move-exception v0

    .line 762
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bad message "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_bd
    .catch Ljava/lang/Throwable; {:try_start_98 .. :try_end_bd} :catch_3d
.end method
